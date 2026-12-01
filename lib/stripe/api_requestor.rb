# frozen_string_literal: true

require "socket"
require "stripe/instrumentation"

module Stripe
  # APIRequestor executes requests against the Stripe API and allows a user to
  # recover both a resource a call returns as well as a response object that
  # contains information on the HTTP call.
  class APIRequestor
    # A set of all known thread contexts across all threads and a mutex to
    # synchronize global access to them.
    @thread_contexts_with_connection_managers = Set.new
    @thread_contexts_with_connection_managers_mutex = Mutex.new
    @last_connection_manager_gc = Util.monotonic_time

    # Initializes a new APIRequestor
    def initialize(config_arg = {})
      @last_request_metrics = Queue.new

      @config = case config_arg
                when Hash
                  StripeConfiguration.new.reverse_duplicate_merge(config_arg)
                when Stripe::StripeConfiguration
                  config_arg
                when String
                  StripeConfiguration.new.reverse_duplicate_merge(
                    { api_key: config_arg }
                  )
                else
                  raise ArgumentError, "Can't handle argument: #{config_arg}"
                end
    end

    attr_reader :config, :options

    # Snapshot authorization defaults while retaining the transport's telemetry.
    def with_authorization_scope(scope)
      scope = RequestOptions.snapshot_authorization_selectors(scope)
      dup.tap do |requestor|
        requestor.instance_variable_set(:@config, config.reverse_duplicate_merge(scope))
      end
    end

    # The default inspect renders every instance variable, which would
    # include the API key held by the configuration.
    def inspect
      "#<#{self.class}:0x#{object_id.to_s(16)}>"
    end

    # Implements custom encoding for YAML (Psych). Without it, Psych dumps
    # every instance variable, including the API key and any proxy
    # credentials in the configuration. Clients reach the configuration
    # through their requestor, so this also keeps it out of their YAML dumps.
    def encode_with(coder)
      (instance_variables - [:@config]).each do |ivar|
        coder[ivar.to_s.delete_prefix("@")] = instance_variable_get(ivar)
      end
    end

    # Gets a currently active `APIRequestor`. Set for the current thread when
    # `APIRequestor#request` is being run so that API operations being executed
    # inside of that block can find the currently active requestor. It's reset to
    # the original value (hopefully `nil`) after the block ends.
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    def self.active_requestor
      current_thread_context.active_requestor || default_requestor
    end

    # Finishes any active connections by closing their TCP connection and
    # clears them from internal tracking in all connection managers across all
    # threads.
    #
    # If passed a `config` object, only clear connection managers for that
    # particular configuration.
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    def self.clear_all_connection_managers(config: nil)
      # Just a quick path for when configuration is being set for the first
      # time before any connections have been opened. There is technically some
      # potential for thread raciness here, but not in a practical sense.
      return if @thread_contexts_with_connection_managers.empty?

      @thread_contexts_with_connection_managers_mutex.synchronize do
        pruned_contexts = Set.new

        @thread_contexts_with_connection_managers.each do |thread_context|
          # Note that the thread context itself is not destroyed, but we clear
          # its connection manager and remove our reference to it. If it ever
          # makes a new request we'll give it a new connection manager and
          # it'll go back into `@thread_contexts_with_connection_managers`.
          thread_context.default_connection_managers.reject! do |cm_config, cm|
            if config.nil? || config.key == cm_config
              cm.clear
              true
            end
          end

          pruned_contexts << thread_context if thread_context.default_connection_managers.empty?
        end

        @thread_contexts_with_connection_managers.subtract(pruned_contexts)
      end
    end

    # A default requestor for the current thread.
    def self.default_requestor
      current_thread_context.default_requestor ||= APIRequestor.new(Stripe.config)
    end

    # A default connection manager for the current thread scoped to the
    # configuration object that may be provided.
    def self.default_connection_manager(config = Stripe.config)
      current_thread_context.default_connection_managers[config.key] ||= begin
        connection_manager = ConnectionManager.new(config)

        @thread_contexts_with_connection_managers_mutex.synchronize do
          maybe_gc_connection_managers
          @thread_contexts_with_connection_managers << current_thread_context
        end

        connection_manager
      end
    end

    # Checks if an error is a problem that we should retry on. This includes
    # both socket errors that may represent an intermittent problem and some
    # special HTTP statuses.
    def self.should_retry?(error,
                           num_retries:, config: Stripe.config)
      return false if num_retries >= config.max_network_retries

      case error
      when Net::OpenTimeout, Net::ReadTimeout, Net::HTTPFatalError
        # Retry on timeout-related problems (either on open or read).
        true
      when EOFError, Errno::ECONNREFUSED, Errno::ECONNRESET, # rubocop:todo Lint/DuplicateBranch
            Errno::EHOSTUNREACH, Errno::ETIMEDOUT, SocketError
        # Destination refused the connection, the connection was reset, or a
        # variety of other connection failures. This could occur from a single
        # saturated server, so retry in case it's intermittent.
        true
      when Stripe::StripeError
        # The API may ask us not to retry (e.g. if doing so would be a no-op),
        # or advise us to retry (e.g. in cases of lock timeouts). Defer to
        # those instructions if given.
        return false if error.http_headers["stripe-should-retry"] == "false"
        return true if error.http_headers["stripe-should-retry"] == "true"

        # 409 Conflict
        return true if error.http_status == 409

        # 429 Too Many Requests
        #
        # There are a few different problems that can lead to a 429. The most
        # common is rate limiting, on which we *don't* want to retry because
        # that'd likely contribute to more contention problems. However, some
        # 429s are lock timeouts, which is when a request conflicted with
        # another request or an internal process on some particular object.
        # These 429s are safe to retry.
        return true if error.http_status == 429 && error.code == "lock_timeout"

        # Retry on 500, 503, and other internal errors.
        #
        # Note that we expect the stripe-should-retry header to be false
        # in most cases when a 500 is returned, since our idempotency framework
        # would typically replay it anyway.
        true if error.http_status >= 500
      else
        false
      end
    end

    def self.sleep_time(num_retries, config: Stripe.config)
      # Apply exponential backoff with initial_network_retry_delay on the
      # number of num_retries so far as inputs. Do not allow the number to
      # exceed max_network_retry_delay.
      sleep_seconds = [
        config.initial_network_retry_delay * (2**(num_retries - 1)),
        config.max_network_retry_delay,
      ].min

      # Apply some jitter by randomizing the value in the range of
      # (sleep_seconds / 2) to (sleep_seconds).
      sleep_seconds *= (0.5 * (1 + rand))

      # But never sleep less than the base sleep seconds.
      [config.initial_network_retry_delay, sleep_seconds].max
    end

    # Executes the API call within the given block. Usage looks like:
    #
    #     client = APIRequestor.new
    #     charge, resp = client.request { Charge.create }
    #
    def request
      context = self.class.current_thread_context
      old_api_requestor = context.active_requestor
      block_id = Object.new
      context.request_block_stack ||= []
      context.last_responses ||= {}
      context.request_block_stack.push(block_id)
      context.last_responses[block_id] = nil
      context.active_requestor = self

      begin
        res = yield
        [res, context.last_responses[block_id]]
      ensure
        context.active_requestor = old_api_requestor
        context.last_responses.delete(block_id)
        context.request_block_stack.pop
      end
    end
    extend Gem::Deprecate
    deprecate :request, "StripeClient#raw_request", 2024, 9

    def execute_request(method, path, base_address,
                        params: {}, opts: {}, usage: [])
      params = params.to_h if params.is_a?(RequestParams)
      http_resp, req_opts, record_metric = execute_request_internal(
        method, path, base_address, params, opts, usage
      )
      req_opts = RequestOptions.extract_opts_from_hash(req_opts)

      notice = http_resp["stripe-notice"]
      maybe_emit_stripe_notice(notice)

      resp = interpret_response(http_resp, record_metric)

      api_mode = Util.get_api_mode(path)
      Util.convert_to_stripe_object_with_params(resp.data, params, RequestOptions.persistable(req_opts), resp,
                                                api_mode: api_mode, requestor: self,
                                                v2_deleted_object: method == :delete && api_mode == :v2)
    end

    private def maybe_emit_stripe_notice(notice, env = ENV)
      return unless notice

      ai_agent = SystemProfiler.detect_ai_agent(env)
      return if ai_agent.empty? && env.fetch("STRIPE_SUPPRESS_NOTICES", "").downcase == "true"

      if ai_agent.empty?
        notice += "\nTo suppress Stripe notices in test and sandbox environments, " \
                  "set the STRIPE_SUPPRESS_NOTICES environment variable to true."
      end

      warn("WARNING: #{notice}")
    end

    # Execute request without instantiating a new object if the relevant object's name matches the class
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    def execute_request_initialize_from(method, path, base_address, object,
                                        params: {}, opts: {}, usage: [])
      opts = RequestOptions.combine_opts(object.instance_variable_get(:@opts) || {}, opts)
      opts = Util.normalize_opts(opts)

      params = params.to_h if params.is_a?(RequestParams)

      http_resp, req_opts, record_metric = execute_request_internal(
        method, path, base_address, params, opts, usage
      )
      req_opts = RequestOptions.extract_opts_from_hash(req_opts)

      resp = interpret_response(http_resp, record_metric)

      if Util.object_name_matches_class?(resp.data[:object], object.class)
        object.send(:initialize_from,
                    resp.data, RequestOptions.persistable(req_opts), resp,
                    api_mode: :v1, requestor: self)
      else
        Util.convert_to_stripe_object_with_params(resp.data, params,
                                                  RequestOptions.persistable(req_opts),
                                                  resp, api_mode: :v1, requestor: self)
      end
    end

    # Parses a response body. `record_metric` is the callback returned by
    # `execute_request_internal`; it is invoked here so that telemetry reflects
    # whether the body was a valid response.
    def interpret_response(http_resp, record_metric = nil)
      resp = StripeResponse.from_net_http(http_resp)
      store_last_response(resp)
      record_metric&.call
      resp
    rescue JSON::ParserError
      record_metric&.call(:invalid_response)
      raise general_api_error(http_resp.code.to_i, http_resp.body)
    end

    # Executes a request and returns the body as a stream instead of converting
    # it to a StripeObject. This should be used for any request where we expect
    # an arbitrary binary response.
    #
    # A `read_body_chunk` block can be passed, which will be called repeatedly
    # with the body chunks read from the socket.
    #
    # If a block is passed, a StripeHeadersOnlyResponse is returned as the
    # block is expected to do all the necessary body processing. If no block is
    # passed, then a StripeStreamResponse is returned containing an IO stream
    # with the response body.
    def execute_request_stream(method, path,
                               base_address,
                               params: {}, opts: {}, usage: [],
                               &read_body_chunk_block)
      unless block_given?
        raise ArgumentError,
              "execute_request_stream requires a read_body_chunk_block"
      end

      params = params.to_h if params.is_a?(RequestParams)
      http_resp, api_key = execute_request_internal(
        method, path, base_address, params, opts, usage, &read_body_chunk_block
      )

      # When the read_body_chunk_block is given, we no longer have access to the
      # response body at this point and so return a response object containing
      # only the headers. This is because the body was consumed by the block.
      resp = StripeHeadersOnlyResponse.from_net_http(http_resp)
      store_last_response(resp)

      [resp, api_key]
    end

    def store_last_response(resp)
      context = self.class.current_thread_context
      # Responses belong to the innermost request block, regardless of which requestor sent the request.
      block_id = context.request_block_stack&.last
      return unless block_id

      context.last_responses[block_id] = resp
    end

    #
    # private
    #

    # Time (in seconds) that a connection manager has not been used before it's
    # eligible for garbage collection.
    CONNECTION_MANAGER_GC_LAST_USED_EXPIRY = 120

    # How often to check (in seconds) for connection managers that haven't been
    # used in a long time and which should be garbage collected.
    CONNECTION_MANAGER_GC_PERIOD = 60

    ERROR_MESSAGE_CONNECTION =
      "Unexpected error communicating when trying to connect to " \
      "Stripe (%s). You may be seeing this message because your DNS is not " \
      "working or you don't have an internet connection.  To check, try " \
      "running `host stripe.com` from the command line."
    ERROR_MESSAGE_SSL =
      "Could not establish a secure connection to Stripe (%s), you " \
      "may need to upgrade your OpenSSL version. To check, try running " \
      "`openssl s_client -connect api.stripe.com:443` from the command " \
      "line."

    # Common error suffix sared by both connect and read timeout messages.
    ERROR_MESSAGE_TIMEOUT_SUFFIX =
      "Please check your internet connection and try again. " \
      "If this problem persists, you should check Stripe's service " \
      "status at https://status.stripe.com, or let us know at " \
      "support@stripe.com."

    ERROR_MESSAGE_TIMEOUT_CONNECT = (
      "Timed out connecting to Stripe (%s). " +
      ERROR_MESSAGE_TIMEOUT_SUFFIX
    ).freeze

    ERROR_MESSAGE_TIMEOUT_READ = (
      "Timed out communicating with Stripe (%s). " +
      ERROR_MESSAGE_TIMEOUT_SUFFIX
    ).freeze

    # Maps types of exceptions that we're likely to see during a network
    # request to more user-friendly messages that we put in front of people.
    # The original error message is also appended onto the final exception for
    # full transparency.
    NETWORK_ERROR_MESSAGES_MAP = {
      EOFError => ERROR_MESSAGE_CONNECTION,
      Errno::ECONNREFUSED => ERROR_MESSAGE_CONNECTION,
      Errno::ECONNRESET => ERROR_MESSAGE_CONNECTION,
      Errno::EHOSTUNREACH => ERROR_MESSAGE_CONNECTION,
      Errno::ETIMEDOUT => ERROR_MESSAGE_TIMEOUT_CONNECT,
      SocketError => ERROR_MESSAGE_CONNECTION,

      Net::HTTPFatalError => ERROR_MESSAGE_CONNECTION,
      Net::OpenTimeout => ERROR_MESSAGE_TIMEOUT_CONNECT,
      Net::ReadTimeout => ERROR_MESSAGE_TIMEOUT_READ,

      OpenSSL::SSL::SSLError => ERROR_MESSAGE_SSL,
    }.freeze
    private_constant :NETWORK_ERROR_MESSAGES_MAP

    # A record representing any data that `APIRequestor` puts into
    # `Thread.current`. Making it a class likes this gives us a little extra
    # type safety and lets us document what each field does.
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    class ThreadContext
      # A `APIRequestor` that's been flagged as currently active within a
      # thread by `APIRequestor#request`. A requestor stays active until the
      # completion of the request block.
      attr_accessor :active_requestor

      # A default `APIRequestor` object for the thread. Used in all cases where
      # the user hasn't specified their own.
      attr_accessor :default_requestor

      # A stack of unique block IDs keeps nested request blocks isolated,
      # including blocks using the same requestor.
      attr_accessor :request_block_stack

      # A temporary map of block IDs to responses from last executed API
      # calls. Used to return responses from calls to `APIRequestor#request`.
      #
      # Stored in the thread data to make the use of a single `APIRequestor`
      # object safe across multiple threads. Each nested block has its own
      # response entry, independent of the requestors used to make requests.
      #
      # Responses are only left in as long as they're needed, which means
      # they're removed as soon as a call leaves `APIRequestor#request`, and
      # because that's wrapped in an `ensure` block, they should never leave
      # garbage in `Thread.current`.
      attr_accessor :last_responses

      # A map of connection mangers for the thread. Normally shared between
      # all `APIRequestor` objects on a particular thread, and created so as to
      # minimize the number of open connections that an application needs.
      def default_connection_managers
        @default_connection_managers ||= {}
      end

      def reset_connection_managers
        @default_connection_managers = {}
      end
    end

    # Access data stored for `APIRequestor` within the thread's current
    # context. Returns `ThreadContext`.
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    def self.current_thread_context
      Thread.current[:api_requestor__internal_use_only] ||= ThreadContext.new
    end

    # Garbage collects connection managers that haven't been used in some time,
    # with the idea being that we want to remove old connection managers that
    # belong to dead threads and the like.
    #
    # Prefixed with `maybe_` because garbage collection will only run
    # periodically so that we're not constantly engaged in busy work. If
    # connection managers live a little passed their useful age it's not
    # harmful, so it's not necessary to get them right away.
    #
    # For testability, returns `nil` if it didn't run and the number of
    # connection managers that were garbage collected otherwise.
    #
    # IMPORTANT: This method is not thread-safe and expects to be called inside
    # a lock on `@thread_contexts_with_connection_managers_mutex`.
    #
    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    def self.maybe_gc_connection_managers
      next_gc_time = @last_connection_manager_gc + CONNECTION_MANAGER_GC_PERIOD
      return nil if next_gc_time > Util.monotonic_time

      last_used_threshold =
        Util.monotonic_time - CONNECTION_MANAGER_GC_LAST_USED_EXPIRY

      pruned_contexts = []
      @thread_contexts_with_connection_managers.each do |thread_context|
        thread_context
          .default_connection_managers
          .each do |config_key, connection_manager|
            next if connection_manager.last_used > last_used_threshold

            connection_manager.clear
            thread_context.default_connection_managers.delete(config_key)
          end
      end

      @thread_contexts_with_connection_managers.each do |thread_context|
        next unless thread_context.default_connection_managers.empty?

        pruned_contexts << thread_context
      end

      @thread_contexts_with_connection_managers -= pruned_contexts
      @last_connection_manager_gc = Util.monotonic_time

      pruned_contexts.count
    end

    private def execute_request_internal(method, path,
                                         base_address, params, opts, usage,
                                         &read_body_chunk_block)
      Util.validate_path!(path)

      api_mode = Util.get_api_mode(path)
      opts = RequestOptions.merge_config_and_opts(config, opts)

      raise ArgumentError, "method should be a symbol" \
      unless method.is_a?(Symbol)

      base_url ||= config.base_addresses[base_address]

      raise ArgumentError, "api_base cannot be empty" if base_url.nil? || base_url.empty?

      api_key ||= opts[:api_key]

      RequestOptions.assert_api_key_attached!(api_key)
      check_api_key!(api_key)

      body_params = nil
      query_params = nil
      case method
      when :get, :head, :delete
        query_params = Util.objects_to_ids(params)
      else
        # For v2 body params, serialize nil values to preserve explicit nulls
        body_params = Util.objects_to_ids(params, serialize_empty: api_mode == :v2)
      end

      query_params, path = merge_query_params(query_params, path)

      headers = request_headers(method, api_mode, opts)
      url = api_url(path, base_url)

      # Merge given query parameters with any already encoded in the path.
      query = query_params ? Util.encode_parameters(query_params, api_mode) : nil

      # Encoding body parameters is a little more complex because we may have
      # to send a multipart-encoded body. `body_log` is produced separately as
      # a log-friendly variant of the encoded form. File objects are displayed
      # as such instead of as their file contents.
      body, body_log =
        body_params ? encode_body(body_params, headers, api_mode) : [nil, nil]

      # stores information on the request we're about to make so that we don't
      # have to pass as many parameters around for logging.
      context = RequestLogContext.new
      context.account         = headers["Stripe-Account"]
      context.api_key         = api_key
      context.api_version     = headers["Stripe-Version"]
      context.body            = body_log
      context.idempotency_key = headers["Idempotency-Key"]
      context.method          = method
      context.path            = path
      context.query           = query

      # A block can be passed in to read the content directly from the response.
      # We want to execute this block only when the response was actually
      # successful. When it wasn't, we defer to the standard error handling as
      # we have to read the body and parse the error JSON.
      response_block =
        if block_given?
          lambda do |response|
            response.read_body(&read_body_chunk_block) unless should_handle_as_error(response.code.to_i)
          end
        end

      http_resp, record_metric =
        execute_request_with_rescues(base_url, headers, api_mode, usage, context, defer_metric: !block_given?) do
          self.class
              .default_connection_manager(config)
              .execute_request(method, url,
                               body: body,
                               headers: headers,
                               query: query,
                               &response_block)
        end

      [http_resp, opts, record_metric]
    end

    private def api_url(url, base_url)
      base_url + url
    end

    private def check_api_key!(api_key)
      unless api_key
        raise AuthenticationError, "No API key provided. " \
                                   'Set your API key using "Stripe.api_key = <API-KEY>". ' \
                                   "You can generate API keys from the Stripe web interface. " \
                                   "See https://stripe.com/api for details, or email " \
                                   "support@stripe.com if you have any questions."
      end

      return unless api_key =~ /\s/

      raise AuthenticationError, "Your API key is invalid, as it contains " \
                                 "whitespace. (HINT: You can double-check your API key from the " \
                                 "Stripe web interface. See https://stripe.com/api for details, or " \
                                 "email support@stripe.com if you have any questions.)"
    end

    # Encodes a set of body parameters using multipart if `Content-Type` is set
    # for that, or standard form-encoding otherwise. Returns the encoded body
    # and a version of the encoded body that's safe to be logged.
    private def encode_body(body_params, headers, api_mode)
      body = nil
      flattened_params = Util.flatten_params(body_params, api_mode)

      if headers["Content-Type"] == MultipartEncoder::MULTIPART_FORM_DATA
        body, content_type = MultipartEncoder.encode(flattened_params)

        # Set a new content type that also includes the multipart boundary.
        # See `MultipartEncoder` for details.
        headers["Content-Type"] = content_type

        # `#to_s` any complex objects like files and the like to build output
        # that's more conducive to logging.
        flattened_params =
          # https://go/j/RUN_DEVSDK-1956 - this is probably a bug
          # once fixed, you can remove the exclusions referencing this ticket in .rubocop.yml
          flattened_params.map { |k, v| [k, v.is_a?(String) ? v : v.to_s] }.to_h

      elsif api_mode == :v2
        body = JSON.generate(body_params)
        headers["Content-Type"] = "application/json"
      else
        body = Util.encode_parameters(body_params, api_mode)
        headers["Content-Type"] = "application/x-www-form-urlencoded"
      end

      body_log = if api_mode == :v2
                   body
                 else
                   # We don't use `Util.encode_parameters` partly as an optimization (to
                   # not redo work we've already done), and partly because the encoded
                   # forms of certain characters introduce a lot of visual noise and it's
                   # nice to have a clearer format for logs.
                   flattened_params.map { |k, v| "#{k}=#{v}" }.join("&")
                 end

      [body, body_log]
    end

    private def should_handle_as_error(http_status)
      http_status >= 400
    end

    # Returns the response and, when `defer_metric` is set, a callback that
    # records the telemetry for it. Deferring lets the caller report a body that
    # turns out not to be valid JSON as an invalid response.
    private def execute_request_with_rescues(base_url, headers, api_mode, usage, context, defer_metric: false)
      num_retries = 0
      record_metric = nil

      begin
        request_start = nil
        request_start_ms = nil
        user_data = nil

        log_request(context, num_retries)
        user_data = notify_request_begin(context)

        request_start_ms = (Time.now.to_f * 1000).to_i
        request_start = Util.monotonic_time
        resp = yield
        request_duration = Util.monotonic_time - request_start

        http_status = resp.code.to_i
        context = context.dup_from_response_headers(resp)

        handle_error_response(resp, context, api_mode) if should_handle_as_error(http_status)

        log_response(context, request_start, http_status, resp.body, resp)
        notify_request_end(context, request_duration, http_status,
                           num_retries, user_data, resp, headers)

        outcome = { request_id: context.request_id, http_status: http_status,
                    request_start_ms: request_start_ms, retry_count: num_retries, }
        record_metric = lambda do |error = nil|
          record_request_metrics(outcome.merge(error: error), request_duration, usage)
        end
        record_metric.call unless defer_metric

      # We rescue all exceptions from a request so that we have an easy spot to
      # implement our retry logic across the board. We'll re-raise if it's a
      # type of exception that we didn't expect to handle.
      rescue StandardError => e
        # If we modify context we copy it into a new variable so as not to
        # taint the original on a retry.
        error_context = context
        http_status = nil
        request_duration = Util.monotonic_time - request_start if request_start

        if e.is_a?(Stripe::StripeError)
          error_context = context.dup_from_response_headers(e.http_headers)
          http_status = resp.code.to_i
          log_response(error_context, request_start,
                       e.http_status, e.http_body, resp)
        else
          log_response_error(error_context, request_start, e)
        end
        notify_request_end(context, request_duration, http_status, num_retries,
                           user_data, resp, headers)

        if self.class.should_retry?(e,
                                    num_retries: num_retries,
                                    config: config)
          num_retries += 1
          sleep self.class.sleep_time(num_retries, config: config)
          retry
        end

        record_failed_request_metrics(e, error_context, request_start_ms, num_retries,
                                      request_duration, usage)

        case e
        when Stripe::StripeError
          raise
        when *NETWORK_ERROR_MESSAGES_MAP.keys
          handle_network_error(e, error_context, num_retries, base_url)

        # Only handle errors when we know we can do so, and re-raise otherwise.
        # This should be pretty infrequent.
        else # rubocop:todo Lint/DuplicateBranch
          raise
        end
      end

      [resp, defer_metric ? record_metric : nil]
    end

    # Records telemetry for a request that failed terminally. Network errors
    # that we don't map to a message are not recorded, as they are re-raised
    # unchanged.
    private def record_failed_request_metrics(error, context, request_start_ms, num_retries,
                                              request_duration, usage)
      outcome = { request_start_ms: request_start_ms, retry_count: num_retries }
      case error
      when Stripe::StripeError
        outcome[:request_id] = context.request_id
        outcome[:http_status] = error.http_status
        outcome[:error] = error.json_body.nil? ? :invalid_response : :api_error
      when *NETWORK_ERROR_MESSAGES_MAP.keys
        outcome[:error] = timeout_error?(error) ? :timeout : :connection_error
      else
        return
      end

      record_request_metrics(outcome, request_duration, usage)
    end

    private def timeout_error?(error)
      [Net::OpenTimeout, Net::ReadTimeout, Errno::ETIMEDOUT].any? { |klass| error.is_a?(klass) }
    end

    # Telemetry must never change the result of the API request, so any
    # failure to record a metric is swallowed.
    private def record_request_metrics(outcome, request_duration, usage)
      return unless config.enable_telemetry?

      request_duration_ms = ((request_duration || 0) * 1000).to_i
      @last_request_metrics << StripeRequestMetrics.new(
        outcome[:request_id], request_duration_ms,
        usage: usage,
        http_status: outcome[:http_status],
        error: outcome[:error],
        request_start_ms: outcome[:request_start_ms],
        retry_count: outcome[:retry_count],
        request_metric_id: SecureRandom.uuid
      )
    rescue StandardError
      nil
    end

    private def notify_request_begin(context)
      return unless Instrumentation.any_subscribers?(:request_begin)

      event = Instrumentation::RequestBeginEvent.new(
        method: context.method,
        path: context.path,
        user_data: {}
      )
      Stripe::Instrumentation.notify(:request_begin, event)

      # This field may be set in the `request_begin` callback. If so, we'll
      # forward it onto `request_end`.
      event.user_data
    end

    private def notify_request_end(context, duration, http_status, num_retries,
                                   user_data, resp, headers)
      return if !Instrumentation.any_subscribers?(:request_end) &&
                !Instrumentation.any_subscribers?(:request)

      request_context = Stripe::Instrumentation::RequestContext.new(
        duration: duration,
        context: context,
        header: headers
      )
      response_context = Stripe::Instrumentation::ResponseContext.new(
        http_status: http_status,
        response: resp
      )

      event = Instrumentation::RequestEndEvent.new(
        request_context: request_context,
        response_context: response_context,
        num_retries: num_retries,
        user_data: user_data || {}
      )
      Stripe::Instrumentation.notify(:request_end, event)

      # The name before `request_begin` was also added. Provided for backwards
      # compatibility.
      Stripe::Instrumentation.notify(:request, event)
    end

    private def general_api_error(status, body)
      APIError.new("Invalid response object from API: #{body.inspect} " \
                   "(HTTP response code was #{status})",
                   http_status: status, http_body: body)
    end

    # Formats a plugin "app info" hash into a string that we can tack onto the
    # end of a User-Agent string where it'll be fairly prominent in places like
    # the Dashboard. Note that this formatting has been implemented to match
    # other libraries, and shouldn't be changed without universal consensus.
    private def format_app_info(info)
      str = info[:name]
      str = "#{str}/#{info[:version]}" unless info[:version].nil?
      str = "#{str} (#{info[:url]})" unless info[:url].nil?
      str
    end

    private def handle_error_response(http_resp, context, api_mode)
      begin
        resp = StripeResponse.from_net_http(http_resp)
        error_data = resp.data[:error]

        raise StripeError, "Indeterminate error" unless error_data
      rescue JSON::ParserError, StripeError
        raise general_api_error(http_resp.code.to_i, http_resp.body)
      end

      error = if error_data.is_a?(String)
                specific_oauth_error(resp, error_data, context)
              elsif api_mode == :v2
                specific_v2_api_error(resp, error_data, context)
              else
                specific_api_error(resp, error_data, context)
              end

      error.response = resp
      raise(error)
    end

    # Works around an edge case where we end up with both query parameters from
    # parameteers and query parameters that were appended onto the end of the
    # given path.
    #
    # Decode any parameters that were added onto the end of a path and add them
    # to a unified query parameter hash so that all parameters end up in one
    # place and all of them are correctly included in the final request.
    private def merge_query_params(query_params, path)
      u = URI.parse(path)

      # Return original results if there was nothing to be found.
      return query_params, path if u.query.nil?

      query_params ||= {}
      query_params = Hash[URI.decode_www_form(u.query)].merge(query_params)

      # Reset the path minus any query parameters that were specified.
      path = u.path

      [query_params, path]
    end

    private def specific_api_error(resp, error_data, context)
      Util.log_error("Stripe API error",
                     status: resp.http_status,
                     error_code: error_data[:code],
                     error_message: error_data[:message],
                     error_param: error_data[:param],
                     error_type: error_data[:type],
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     config: config)

      # The standard set of arguments that can be used to initialize most of
      # the exceptions.
      opts = {
        http_body: resp.http_body,
        http_headers: resp.http_headers,
        http_status: resp.http_status,
        json_body: resp.data,
        code: error_data[:code],
      }

      case resp.http_status
      when 400, 404
        case error_data[:type]
        when "idempotency_error"
          IdempotencyError.new(error_data[:message], **opts)
        else
          InvalidRequestError.new(
            error_data[:message], error_data[:param],
            **opts
          )
        end
      when 401
        AuthenticationError.new(error_data[:message], **opts)
      when 402
        CardError.new(
          error_data[:message], error_data[:param],
          **opts
        )
      when 403
        PermissionError.new(error_data[:message], **opts)
      when 429
        RateLimitError.new(error_data[:message], **opts)
      else
        APIError.new(error_data[:message], **opts)
      end
    end

    private def specific_v2_api_error(resp, error_data, context)
      Util.log_error("Stripe v2 API error",
                     status: resp.http_status,
                     error_code: error_data[:code],
                     error_message: error_data[:message],
                     error_param: error_data[:param],
                     error_type: error_data[:type],
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     config: config)

      # The standard set of arguments that can be used to initialize most of
      # the exceptions.
      opts = {
        http_body: resp.http_body,
        http_headers: resp.http_headers,
        http_status: resp.http_status,
        json_body: resp.data,
        code: error_data[:code],
      }

      case error_data[:type]
      when "idempotency_error"
        IdempotencyError.new(error_data[:message], **opts)
      # switch cases: The beginning of the section generated from our OpenAPI spec
      when "already_canceled"
        AlreadyCanceledError.new(error_data[:message], **opts)
      when "blocked_by_stripe"
        BlockedByStripeError.new(error_data[:message], **opts)
      when "cannot_proceed"
        CannotProceedError.new(error_data[:message], **opts, reason: error_data[:reason])
      when "capability_not_enabled"
        CapabilityNotEnabledError.new(error_data[:message], **opts)
      when "controlled_by_alternate_resource"
        ControlledByAlternateResourceError.new(error_data[:message], **opts)
      when "feature_not_enabled"
        FeatureNotEnabledError.new(error_data[:message], **opts)
      when "financial_account_not_open"
        FinancialAccountNotOpenError.new(error_data[:message], **opts)
      when "fx_quote_needs_refresh"
        FxQuoteNeedsRefreshError.new(error_data[:message], **opts)
      when "insufficient_funds"
        InsufficientFundsError.new(error_data[:message], **opts)
      when "invalid_payment_method"

        InvalidPaymentMethodError.new(
          error_data[:message],
          **opts,
          invalid_param: error_data[:invalid_param]
        )

      when "invalid_payout_method"
        InvalidPayoutMethodError.new(error_data[:message], **opts)
      when "invalid_vaulted_credential"

        InvalidVaultedCredentialError.new(
          error_data[:message],
          **opts,
          invalid_param: error_data[:invalid_param]
        )

      when "not_cancelable"
        NotCancelableError.new(error_data[:message], **opts)
      when "quota_exceeded"
        QuotaExceededError.new(error_data[:message], **opts)
      when "rate_limit"
        RateLimitError.new(error_data[:message], **opts)
      when "recipient_not_notifiable"
        RecipientNotNotifiableError.new(error_data[:message], **opts)
      when "temporary_session_expired"
        TemporarySessionExpiredError.new(error_data[:message], **opts)
      when "verification_attempt_failed"

        VerificationAttemptFailedError.new(
          error_data[:message],
          **opts,
          verification_status: error_data[:verification_status]
        )

      when "verification_expired"

        VerificationExpiredError.new(
          error_data[:message],
          **opts,
          verification_status: error_data[:verification_status]
        )

      when "verification_not_initiated"

        VerificationNotInitiatedError.new(
          error_data[:message],
          **opts,
          verification_status: error_data[:verification_status]
        )

      # switch cases: The end of the section generated from our OpenAPI spec
      else
        specific_api_error(resp, error_data, context)
      end
    end

    # Attempts to look at a response's error code and return an OAuth error if
    # one matches. Will return `nil` if the code isn't recognized.
    private def specific_oauth_error(resp, error_code, context)
      description = resp.data[:error_description] || error_code

      Util.log_error("Stripe OAuth error",
                     status: resp.http_status,
                     error_code: error_code,
                     error_description: description,
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     config: config)

      args = {
        http_status: resp.http_status, http_body: resp.http_body,
        json_body: resp.data, http_headers: resp.http_headers,
      }

      case error_code
      when "invalid_client"
        OAuth::InvalidClientError.new(error_code, description, **args)
      when "invalid_grant"
        OAuth::InvalidGrantError.new(error_code, description, **args)
      when "invalid_request"
        OAuth::InvalidRequestError.new(error_code, description, **args)
      when "invalid_scope"
        OAuth::InvalidScopeError.new(error_code, description, **args)
      when "unsupported_grant_type"
        OAuth::UnsupportedGrantTypeError.new(error_code, description, **args)
      when "unsupported_response_type"
        OAuth::UnsupportedResponseTypeError.new(error_code, description, **args)
      else
        # We'd prefer that all errors are typed, but we create a generic
        # OAuthError in case we run into a code that we don't recognize.
        OAuth::OAuthError.new(error_code, description, **args)
      end
    end

    private def handle_network_error(error, context, num_retries,
                                     base_url)
      Util.log_error("Stripe network error",
                     error_message: error.message,
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     config: config)

      errors, message = NETWORK_ERROR_MESSAGES_MAP.detect do |(e, _)|
        error.is_a?(e)
      end

      if errors.nil?
        message = "Unexpected error #{error.class.name} communicating " \
                  "with Stripe. Please let us know at support@stripe.com."
      end

      message %= base_url

      message += " Request was retried #{num_retries} times." if num_retries > 0

      raise APIConnectionError,
            message + "\n\n(Network error: #{error.message})"
    end

    private def request_headers(method, api_mode, req_opts)
      user_agent = "Stripe/#{api_mode} RubyBindings/#{Stripe::VERSION}"
      user_agent += " " + format_app_info(Stripe.app_info) unless Stripe.app_info.nil?

      ai_agent = SystemProfiler.detect_ai_agent
      user_agent += " AIAgent/#{ai_agent}" unless ai_agent.empty?

      headers = {
        "User-Agent" => user_agent,
        "Authorization" => "Bearer #{req_opts[:api_key]}",
      }

      if config.enable_telemetry?
        begin
          headers["X-Stripe-Client-Telemetry"] = JSON.generate(
            last_request_metrics: @last_request_metrics.pop(true)&.payload
          )
        rescue ThreadError
          # last_request_metrics is best effort, ignore failures when queue
          # is empty. should fail if this is the first request ever sent
          # on a requestor
        end
      end

      headers["Idempotency-Key"] = req_opts[:idempotency_key] if req_opts[:idempotency_key]
      # It is only safe to retry network failures on post and delete
      # requests if we add an Idempotency-Key header
      if %i[post delete].include?(method) && (api_mode == :v2 || config.max_network_retries > 0)
        headers["Idempotency-Key"] ||= SecureRandom.uuid
      end

      headers["Stripe-Version"] = req_opts[:stripe_version] if req_opts[:stripe_version]
      headers["Stripe-Account"] = req_opts[:stripe_account] if req_opts[:stripe_account]
      headers["Stripe-Context"] = req_opts[:stripe_context] if req_opts[:stripe_context]

      user_agent = SystemProfiler.user_agent
      begin
        headers.update(
          "X-Stripe-Client-User-Agent" => JSON.generate(user_agent)
        )
      rescue StandardError => e
        headers.update(
          "X-Stripe-Client-Raw-User-Agent" => user_agent.inspect,
          :error => "#{e} (#{e.class})"
        )
      end

      headers.update(req_opts[:headers])
    end

    private def log_request(context, num_retries)
      Util.log_info("Request to Stripe API",
                    account: context.account,
                    api_version: context.api_version,
                    idempotency_key: context.idempotency_key,
                    method: context.method,
                    num_retries: num_retries,
                    path: context.path,
                    config: config)
      Util.log_debug("Request details",
                     body: context.body,
                     idempotency_key: context.idempotency_key,
                     query: context.query,
                     config: config,
                     process_id: Process.pid,
                     thread_object_id: Thread.current.object_id,
                     log_timestamp: Util.monotonic_time)
    end

    private def log_response(context, request_start, status, body, resp)
      Util.log_info("Response from Stripe API",
                    account: context.account,
                    api_version: context.api_version,
                    elapsed: Util.monotonic_time - request_start,
                    idempotency_key: context.idempotency_key,
                    method: context.method,
                    path: context.path,
                    request_id: context.request_id,
                    status: status,
                    config: config)
      Util.log_debug("Response details",
                     body: body,
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     config: config,
                     process_id: Process.pid,
                     thread_object_id: Thread.current.object_id,
                     response_object_id: resp.object_id,
                     log_timestamp: Util.monotonic_time)

      return unless context.request_id

      Util.log_debug("Dashboard link for request",
                     idempotency_key: context.idempotency_key,
                     request_id: context.request_id,
                     url: Util.request_id_dashboard_url(context.request_id,
                                                        context.api_key),
                     config: config)
    end

    private def log_response_error(context, request_start, error)
      elapsed = request_start ? Util.monotonic_time - request_start : nil
      Util.log_error("Request error",
                     elapsed: elapsed,
                     error_message: error.message,
                     idempotency_key: context.idempotency_key,
                     method: context.method,
                     path: context.path,
                     config: config)
    end

    # RequestLogContext stores information about a request that's begin made so
    # that we can log certain information. It's useful because it means that we
    # don't have to pass around as many parameters.
    class RequestLogContext
      attr_accessor :body, :account, :api_key, :api_version, :idempotency_key, :method, :path, :query, :request_id

      # The idea with this method is that we might want to update some of
      # context information because a response that we've received from the API
      # contains information that's more authoritative than what we started
      # with for a request. For example, we should trust whatever came back in
      # a `Stripe-Version` header beyond what configuration information that we
      # might have had available.
      def dup_from_response_headers(headers)
        context = dup
        context.account = headers["Stripe-Account"]
        context.api_version = headers["Stripe-Version"]
        context.idempotency_key = headers["Idempotency-Key"]
        context.request_id = headers["Request-Id"]
        context
      end
    end

    # SystemProfiler extracts information about the system that we're running
    # in so that we can generate a rich user agent header to help debug
    # integrations.
    class SystemProfiler
      AI_AGENTS = [
        # aiAgents: The beginning of the section generated from our OpenAPI spec
        %w[ANTIGRAVITY_CLI_ALIAS antigravity],
        %w[CLAUDECODE claude_code],
        %w[CLINE_ACTIVE cline],
        %w[CODEX_SANDBOX codex_cli],
        %w[CODEX_THREAD_ID codex_cli],
        %w[CODEX_SANDBOX_NETWORK_DISABLED codex_cli],
        %w[CODEX_CI codex_cli],
        %w[CURSOR_AGENT cursor],
        %w[GEMINI_CLI gemini_cli],
        %w[HERMES_AGENT hermes],
        %w[OPENCLAW_SHELL openclaw],
        %w[OPENCODE open_code],
        # aiAgents: The end of the section generated from our OpenAPI spec
      ].freeze

      def self.detect_ai_agent(env = ENV)
        AI_AGENTS.each do |env_var, agent_name|
          return agent_name if env[env_var] && !env[env_var].empty?
        end
        ""
      end

      def self.user_agent
        lang_version = "#{RUBY_VERSION} p#{RUBY_PATCHLEVEL} " \
                       "(#{RUBY_RELEASE_DATE})"

        ua = {
          application: Stripe.app_info,
          bindings_version: Stripe::VERSION,
          lang: "ruby",
          lang_version: lang_version,
          engine: defined?(RUBY_ENGINE) ? RUBY_ENGINE : "",
        }.delete_if { |_k, v| v.nil? }

        if Stripe.enable_telemetry?
          ua[:platform] = RUBY_PLATFORM
          tid = TelemetryId.get
          ua[:telemetry_id] = tid if tid
        end

        ai_agent = detect_ai_agent
        ua[:ai_agent] = ai_agent unless ai_agent.empty?

        ua
      end
    end

    # StripeRequestMetrics tracks metadata to be reported to stripe for metrics
    # collection
    class StripeRequestMetrics
      # The Stripe request ID of the response, if there was one.
      attr_accessor :request_id

      # The HTTP status of the response, if one was received.
      attr_accessor :http_status

      # One of :timeout, :connection_error, :invalid_response or :api_error
      # when the request did not complete successfully.
      attr_accessor :error

      # Request start time as epoch milliseconds.
      attr_accessor :request_start_ms

      # Number of times the request was retried.
      attr_accessor :retry_count

      # A unique identifier for this metric.
      attr_accessor :request_metric_id

      # Request duration in milliseconds
      attr_accessor :request_duration_ms

      # list of names of tracked behaviors associated with this request
      attr_accessor :usage

      def initialize(request_id, request_duration_ms, usage: [], http_status: nil,
                     error: nil, request_start_ms: nil, retry_count: nil,
                     request_metric_id: nil)
        self.request_id = request_id
        self.request_duration_ms = request_duration_ms
        self.usage = usage
        self.http_status = http_status
        self.error = error
        self.request_start_ms = request_start_ms
        self.retry_count = retry_count
        self.request_metric_id = request_metric_id
      end

      def payload
        ret = {
          request_id: request_id.to_s.empty? ? nil : request_id,
          http_status: http_status,
          error: error&.to_s,
          request_start_ms: request_start_ms,
          retry_count: retry_count,
          request_duration_ms: request_duration_ms,
          request_metric_id: request_metric_id,
        }.compact
        ret[:usage] = usage if !usage.nil? && !usage.empty?
        ret
      end
    end
  end
end
