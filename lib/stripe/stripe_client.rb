# frozen_string_literal: true

require "json"
require "stripe/events/unknown_event_notification"

module Stripe
  class StripeClient
    # attr_readers: The beginning of the section generated from our OpenAPI spec
    attr_reader :v1
    attr_reader :v2
    # attr_readers: The end of the section generated from our OpenAPI spec

    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    attr_reader :requestor

    # For internal use only. Does not provide a stable API and may be broken
    # with future non-major changes.
    CLIENT_OPTIONS = Set.new(%i[api_key authenticator stripe_account stripe_context api_version api_base uploads_base connect_base meter_events_base client_id])

    # Initializes a new StripeClient
    def initialize(api_key,
                   stripe_account: nil,
                   stripe_context: nil,
                   stripe_version: nil,
                   api_base: nil,
                   uploads_base: nil,
                   connect_base: nil,
                   meter_events_base: nil,
                   client_id: nil,
                   authenticator: nil)
      raise AuthenticationError, "Can't specify both api_key and authenticator." if api_key && authenticator

      unless api_key || authenticator
        raise AuthenticationError, "No API key provided. " \
                                   'Set your API key using "client = Stripe::StripeClient.new(<API-KEY>)". ' \
                                   "You can generate API keys from the Stripe web interface. " \
                                   "See https://stripe.com/api for details, or email " \
                                   "support@stripe.com if you have any questions."
      end

      config_opts = {
        api_key: api_key,
        authenticator: authenticator,
        stripe_account: stripe_account,
        stripe_context: stripe_context,
        api_version: stripe_version,
        api_base: api_base,
        uploads_base: uploads_base,
        connect_base: connect_base,
        meter_events_base: meter_events_base,
        client_id: client_id,
      }.compact

      config = StripeConfiguration.client_init(config_opts)
      @requestor = APIRequestor.new(config)

      # top-level services: The beginning of the section generated from our OpenAPI spec
      @v1 = Stripe::V1Services.new(@requestor)
      @v2 = Stripe::V2Services.new(@requestor)
      # top-level services: The end of the section generated from our OpenAPI spec
    end

    # Builds a StripeClient that authenticates using workload identity:
    # instead of a long-lived API key, requests are signed with a short-lived
    # restricted key obtained by exchanging an identity assertion from
    # `identity_provider` (e.g. an instance from a separately-packaged cloud
    # provider adapter gem such as `stripe-workload-identity`).
    #
    # `workload_client_id` identifies the workload identity configuration in
    # the Stripe Dashboard; it is unrelated to the `client_id:` option used
    # for Connect OAuth, which can still be passed via `client_options`.
    def self.for_workload_identity(workload_client_id, identity_provider, **client_options)
      if client_options.key?(:api_key) || client_options.key?(:authenticator)
        raise ArgumentError, "Stripe::StripeClient.for_workload_identity does not accept :api_key or " \
                             ":authenticator; credentials are derived from the workload identity provider."
      end

      WorkloadIdentity.validate_provider!(identity_provider)
      credentials = WorkloadIdentity::Credentials.new(workload_client_id, identity_provider)
      new(nil, authenticator: WorkloadIdentity::Authenticator.new(credentials), **client_options)
    end

    def request(&block)
      @requestor.request(&block)
    end
    extend Gem::Deprecate
    deprecate :request, :raw_request, 2024, 9

    # Constructs a [thin event notification](https://docs.stripe.com/event-destinations#thin-payload) from
    # an incoming webhook after verifying its authenticity. To work with a webhook that has already been
    # verified (i.e. one from a cloud provider, an asynchronous queue, or during testing), see
    # `parse_event_notification_without_verification`.
    def parse_event_notification(payload, sig_header, secret, tolerance: Webhook::DEFAULT_TOLERANCE)
      payload = payload.force_encoding("UTF-8").dup if payload.respond_to?(:force_encoding)

      # v2 events use the same signing mechanism as v1 events
      Webhook::Signature.verify_header(payload, sig_header, secret, tolerance: tolerance)
      build_event_notification(payload)
    end

    # Constructs a [thin event notification](https://docs.stripe.com/event-destinations#thin-payload) from
    # an incoming webhook without first verifying its authenticity. Should be used after calling
    # `Webhook::Signature.verify_header` or with input from a trusted source (such as
    # [AWS EventBridge](https://docs.stripe.com/event-destinations/eventbridge), or
    # [Azure Event Grid](https://docs.stripe.com/event-destinations/eventgrid) payload). Or, to verify &
    # parse in a single call, use `parse_event_notification` instead.
    def parse_event_notification_without_verification(payload)
      build_event_notification(Webhook.send(:_maybe_extract_from_cloud_provider_envelope, payload))
    end

    private def build_event_notification(payload)
      parsed = if payload.is_a?(String)
                 JSON.parse(payload, symbolize_names: true)
               else
                 payload
               end

      if parsed[:object] == "event"
        raise ArgumentError,
              "You passed a webhook payload to a method that expects a thin event notification. Use the corresponding construct_event* method instead."
      end

      if parsed[:object] != "v2.core.event"
        raise ArgumentError,
              "Unexpected object type '#{parsed[:object]}'. Expected 'v2.core.event' for an event notification."
      end

      cls = Util.event_notification_classes.fetch(parsed[:type], Stripe::Events::UnknownEventNotification)

      cls.new(parsed, self)
    end

    def raw_request(method, url, base_address: :api, params: {}, opts: {}, usage: nil)
      opts = Util.normalize_opts(opts)
      req_opts = RequestOptions.extract_opts_from_hash(opts)

      params = params.to_h if params.is_a?(Stripe::RequestParams)
      http_resp, merged_opts, record_metric = @requestor.send(:execute_request_internal, method, url, base_address, params, req_opts, usage: usage || ["raw_request"])

      resp = @requestor.interpret_response(http_resp, record_metric)
      resp.raw_request_scope = RawRequestScope.from_request(url, params, merged_opts, resp.data)
      resp
    end

    # Pass a `raw_request` response to keep that request's options on the object.
    def deserialize(data, api_mode: nil)
      if data.is_a?(StripeResponse)
        scope = data.raw_request_scope
        if scope.nil?
          raise ArgumentError,
                "Only a StripeResponse returned by StripeClient#raw_request can be deserialized."
        end

        return Util.convert_to_stripe_object_with_params(data.data, scope.params, scope.opts, data,
                                                         api_mode: api_mode || scope.api_mode,
                                                         requestor: @requestor.with_authorization_scope(scope.authorization))
      end

      data = JSON.parse(data) if data.is_a?(String)
      Util.convert_to_stripe_object(data, {}, api_mode: api_mode || :v1, requestor: @requestor)
    end

    # Returns a new StripeClient with the same configuration as this one, but
    # scoped to the given Stripe-Context. Useful when handling event
    # notifications, where each event may carry its own context.
    def with_stripe_context(context)
      config = @requestor.config
      StripeClient.new(
        config.api_key,
        stripe_context: context,
        stripe_version: config.api_version,
        api_base: config.api_base,
        uploads_base: config.uploads_base,
        connect_base: config.connect_base,
        meter_events_base: config.meter_events_base,
        client_id: config.client_id,
        authenticator: config.authenticator
      )
    end

    # The default inspect renders every instance variable, which would
    # include the API key held by the requestor's configuration.
    def inspect
      "#<#{self.class}:0x#{object_id.to_s(16)}>"
    end

    # Keep the service graph out of JSON diagnostics.
    def as_json(*)
      { "requestor" => @requestor.as_json }
    end

    def notification_handler(webhook_secret, &fallback_callback)
      ::Stripe::StripeEventNotificationHandler.new(self, webhook_secret, &fallback_callback)
    end

    def notification_handler_without_verification(&fallback_callback)
      ::Stripe::StripeEventNotificationHandler.without_verification(self, &fallback_callback)
    end
  end
end
