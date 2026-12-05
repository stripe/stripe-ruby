# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)

module Stripe
  class RequestorTest < Test::Unit::TestCase
    context "initializing a APIRequestor" do
      should "allow a String to be passed in order to set the api key" do
        assert_equal APIRequestor.new("test_123").config.api_key, "test_123"
      end

      should "allow for overrides via a Hash" do
        config = { api_key: "test_123", open_timeout: 100 }
        client = APIRequestor.new(config)

        assert_equal client.config.api_key, "test_123"
        assert_equal client.config.open_timeout, 100
      end

      should "support passing a full configuration object" do
        config = Stripe.config.reverse_duplicate_merge({ api_key: "test_123", open_timeout: 100 })
        client = APIRequestor.new(config)
        assert_equal config, client.config
      end
    end

    context ".active_requestor" do
      should "be .default_requestor outside of #request" do
        assert_equal APIRequestor.default_requestor, APIRequestor.active_requestor
      end

      should "be active client inside of #request" do
        client = APIRequestor.new
        client.request do
          assert_equal client, APIRequestor.active_requestor
        end
      end
    end

    context ".maybe_gc_connection_managers" do
      should "garbage collect old connection managers when appropriate" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/path")
          .to_return(body: JSON.generate(object: "account"))

        # Make sure we start with a blank slate (state may have been left in
        # place by other tests).
        APIRequestor.clear_all_connection_managers

        # Establish a base time.
        t = 0.0

        # And pretend that `APIRequestor` was just initialized for the first
        # time. (Don't access instance variables like this, but it's tricky to
        # test properly otherwise.)
        APIRequestor.instance_variable_set(:@last_connection_manager_gc, t)

        #
        # t
        #
        Util.stubs(:monotonic_time).returns(t)

        # Execute an initial request to ensure that a connection manager was
        # created.
        client = APIRequestor.new("sk_test_123")
        client.execute_request(:post, "/v1/path", :api)

        # The GC shouldn't run yet  (a `nil` return indicates that GC didn't run).
        assert_equal nil, APIRequestor.maybe_gc_connection_managers

        #
        # t + APIRequestor::CONNECTION_MANAGER_GC_PERIOD - 1
        #
        # Move time to just *before* garbage collection is eligible to run.
        # Nothing should happen.
        #
        Util.stubs(:monotonic_time).returns(t + APIRequestor::CONNECTION_MANAGER_GC_PERIOD - 1)

        assert_equal nil, APIRequestor.maybe_gc_connection_managers

        #
        # t + APIRequestor::CONNECTION_MANAGER_GC_PERIOD + 1
        #
        # Move time to just *after* garbage collection is eligible to run.
        # Garbage collection will run, but because the connection manager is
        # not passed its expiry age, it will not be collected. Zero is returned
        # to indicate so.
        #
        Util.stubs(:monotonic_time).returns(t + APIRequestor::CONNECTION_MANAGER_GC_PERIOD + 1)

        assert_equal 0, APIRequestor.maybe_gc_connection_managers

        #
        # t + APIRequestor::CONNECTION_MANAGER_GC_LAST_USED_EXPIRY + 1
        #
        # Move us far enough into the future that we're passed the horizons for
        # both a GC run as well as well as the expiry age of a connection
        # manager. That means the GC will run and collect the connection
        # manager that we created above.
        #
        Util.stubs(:monotonic_time).returns(t + APIRequestor::CONNECTION_MANAGER_GC_LAST_USED_EXPIRY + 1)

        assert_equal 1, APIRequestor.maybe_gc_connection_managers

        # And as an additional check, the connection manager of the current
        # thread context should have been removed as it was GCed.
        assert_equal({}, APIRequestor.current_thread_context.default_connection_managers)
      end

      should "only garbage collect when all connection managers for a thread are expired" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/path")
          .to_return(body: JSON.generate(object: "account"))

        # Make sure we start with a blank slate (state may have been left in
        # place by other tests).
        APIRequestor.clear_all_connection_managers

        # Establish a base time.
        t = 0.0

        # And pretend that `APIRequestor` was just initialized for the first
        # time. (Don't access instance variables like this, but it's tricky to
        # test properly otherwise.)
        APIRequestor.instance_variable_set(:@last_connection_manager_gc, t)

        #
        # t
        #
        Util.stubs(:monotonic_time).returns(t)

        # Execute an initial request to ensure that a connection manager was
        # created.
        requestor = APIRequestor.new("sk_test_xyz")
        requestor.config.ca_store
        requestor.execute_request(:post, "/v1/path", :api)

        # Create a new requestor with a unique config to make sure the thread has two
        # connection managers
        active_requestor = APIRequestor.new({ api_key: "test_123", max_network_retries: 10 })
        active_requestor.config.ca_store
        active_requestor.execute_request(:post, "/v1/path", :api)

        assert_equal 2, APIRequestor.current_thread_context.default_connection_managers.keys.count
        assert_equal nil, APIRequestor.maybe_gc_connection_managers

        # t + APIRequestor::CONNECTION_MANAGER_GC_LAST_USED_EXPIRY + 1
        #
        # Move us far enough into the future that we're passed the horizons for
        # both a GC run as well as well as the expiry age of a connection
        # manager. That means the GC will run and collect the connection
        # manager that we created above.
        Util.stubs(:monotonic_time).returns(t + APIRequestor::CONNECTION_MANAGER_GC_LAST_USED_EXPIRY + 1)

        # Manually set the active_requestor's last_used time into the future to prevent GC.
        APIRequestor.default_connection_manager(active_requestor.config)
                    .instance_variable_set(:@last_used, Util.monotonic_time + 1)

        assert_equal 0, APIRequestor.maybe_gc_connection_managers

        # Move time into the future past the last GC round
        current_time = Util.monotonic_time
        Util.stubs(:monotonic_time).returns(current_time * 2)

        assert_equal 1, APIRequestor.maybe_gc_connection_managers
      end
    end

    context ".clear_all_connection_managers" do
      should "clear connection managers across all threads" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/path")
          .to_return(body: JSON.generate(object: "account"))

        num_threads = 3

        # Poorly named class -- note this is actually a concurrent queue.
        recv_queue = Queue.new
        send_queue = Queue.new

        threads = num_threads.times.map do |_|
          Thread.start do
            # Causes a connection manager to be created on this thread and a
            # connection within that manager to be created for API access.
            manager = APIRequestor.default_connection_manager
            manager.execute_request(:post, "#{Stripe::DEFAULT_API_BASE}/path")

            # Signal to the main thread we're ready.
            recv_queue << true

            # Wait for the main thread to signal continue.
            send_queue.pop

            # This check isn't great, but it's otherwise difficult to tell that
            # anything happened with just the public-facing API.
            assert_equal({}, manager.instance_variable_get(:@active_connections))
          end
        end

        # Wait for threads to start up.
        threads.each { recv_queue.pop }

        # Do the clear (the method we're actually trying to test).
        APIRequestor.clear_all_connection_managers

        # Tell threads to run their check.
        threads.each { send_queue << true }

        # And finally, give all threads time to perform their check.
        threads.each(&:join)
      end

      should "clear only connection managers with a given configuration" do
        APIRequestor.clear_all_connection_managers

        client1 = APIRequestor.new(read_timeout: 5.0)
        APIRequestor.default_connection_manager(client1.config)
        client2 = APIRequestor.new(read_timeout: 2.0)
        APIRequestor.default_connection_manager(client2.config)

        thread_contexts = APIRequestor.instance_variable_get(:@thread_contexts_with_connection_managers)
        assert_equal 1, thread_contexts.count
        thread_context = thread_contexts.first

        refute_nil thread_context.default_connection_managers[client1.config.key]
        refute_nil thread_context.default_connection_managers[client2.config.key]

        APIRequestor.clear_all_connection_managers(config: client1.config)

        assert_nil thread_context.default_connection_managers[client1.config.key]
        refute_nil thread_context.default_connection_managers[client2.config.key]
      end

      should "clear a shared connection manager through any authorization scope" do
        APIRequestor.clear_all_connection_managers
        config = StripeConfiguration.new
        first = config.reverse_duplicate_merge(stripe_account: "acct_first")
        second = config.reverse_duplicate_merge(stripe_context: "acct_second")
        separate = config.reverse_duplicate_merge(read_timeout: 5)
        shared_manager = APIRequestor.default_connection_manager(first)
        separate_manager = APIRequestor.default_connection_manager(separate)

        assert_same shared_manager, APIRequestor.default_connection_manager(second)
        APIRequestor.clear_all_connection_managers(config: second)

        assert_same separate_manager, APIRequestor.default_connection_manager(separate)
        refute_same shared_manager, APIRequestor.default_connection_manager(first)
      ensure
        APIRequestor.clear_all_connection_managers
      end
    end

    context ".default_requestor" do
      should "be a APIRequestor" do
        assert_kind_of APIRequestor, APIRequestor.default_requestor
      end

      should "be a different requestor on each thread" do
        other_thread_requestor = nil
        thread = Thread.new do
          other_thread_requestor = APIRequestor.default_requestor
        end
        thread.join
        refute_equal APIRequestor.default_requestor, other_thread_requestor
      end
    end

    context ".default_connection_manager" do
      should "be a ConnectionManager" do
        assert_kind_of ConnectionManager,
                       APIRequestor.default_connection_manager
      end

      should "be a different connection on each thread" do
        other_thread_manager = nil
        thread = Thread.new do
          other_thread_manager = APIRequestor.default_connection_manager
        end
        thread.join
        refute_equal APIRequestor.default_connection_manager, other_thread_manager
      end

      should "create a separate connection manager per configuration" do
        config = Stripe::StripeConfiguration.setup { |c| c.open_timeout = 100 }
        connection_manager_one = APIRequestor.default_connection_manager
        connection_manager_two = APIRequestor.default_connection_manager(config)

        assert_equal connection_manager_one.config.open_timeout, 30
        assert_equal connection_manager_two.config.open_timeout, 100
      end

      should "create a single connection manager for identical configurations" do
        APIRequestor.clear_all_connection_managers

        2.times { APIRequestor.default_connection_manager(Stripe::StripeConfiguration.setup) }

        assert_equal 1, APIRequestor.instance_variable_get(:@thread_contexts_with_connection_managers).first.default_connection_managers.size
      end
    end

    context ".should_retry?" do
      setup do
        Stripe::StripeConfiguration.any_instance.stubs(:max_network_retries).returns(2)
      end

      should "retry on Errno::ECONNREFUSED" do
        assert APIRequestor.should_retry?(Errno::ECONNREFUSED.new,
                                          num_retries: 0)
      end

      should "retry on EOFError" do
        assert APIRequestor.should_retry?(EOFError.new,
                                          num_retries: 0)
      end

      should "retry on Errno::ECONNRESET" do
        assert APIRequestor.should_retry?(Errno::ECONNRESET.new,
                                          num_retries: 0)
      end

      should "retry on Errno::ETIMEDOUT" do
        assert APIRequestor.should_retry?(Errno::ETIMEDOUT.new,
                                          num_retries: 0)
      end

      should "retry on Errno::EHOSTUNREACH" do
        assert APIRequestor.should_retry?(Errno::EHOSTUNREACH.new,
                                          num_retries: 0)
      end

      should "retry on Net::OpenTimeout" do
        assert APIRequestor.should_retry?(Net::OpenTimeout.new,
                                          num_retries: 0)
      end

      should "retry on Net::ReadTimeout" do
        assert APIRequestor.should_retry?(Net::ReadTimeout.new,
                                          num_retries: 0)
      end

      should "retry on Net::HTTPFatalError" do
        response = Net::HTTPResponse::CODE_TO_OBJ["503"].new("1.1", "503", "Service Unavailable")
        error = Net::HTTPFatalError.new("503 \"Service Unavailable\"", response)

        assert APIRequestor.should_retry?(error,
                                          num_retries: 0)
      end

      should "retry on SocketError" do
        assert APIRequestor.should_retry?(SocketError.new,
                                          num_retries: 0)
      end

      should "retry when the `Stripe-Should-Retry` header is `true`" do
        headers = StripeResponse::Headers.new(
          "Stripe-Should-Retry" => ["true"]
        )

        # Note we send status 400 here, which would normally not be retried.
        assert APIRequestor.should_retry?(Stripe::StripeError.new(http_headers: headers,
                                                                  http_status: 400),
                                          num_retries: 0)
      end

      should "not retry when the `Stripe-Should-Retry` header is `false`" do
        headers = StripeResponse::Headers.new(
          "Stripe-Should-Retry" => ["false"]
        )

        # Note we send status 409 here, which would normally be retried.
        refute APIRequestor.should_retry?(Stripe::StripeError.new(http_headers: headers,
                                                                  http_status: 409),
                                          num_retries: 0)
      end

      should "retry on a 409 Conflict" do
        assert APIRequestor.should_retry?(Stripe::StripeError.new(http_status: 409),
                                          num_retries: 0)
      end

      should "retry on a 429 Too Many Requests when lock timeout" do
        assert APIRequestor.should_retry?(Stripe::StripeError.new(http_status: 429,
                                                                  code: "lock_timeout"),
                                          num_retries: 0)
      end

      should "retry on a 500 Internal Server Error when non-POST" do
        assert APIRequestor.should_retry?(Stripe::StripeError.new(http_status: 500),
                                          num_retries: 0)
      end

      should "retry on a 503 Service Unavailable" do
        assert APIRequestor.should_retry?(Stripe::StripeError.new(http_status: 503),
                                          num_retries: 0)
      end

      should "not retry at maximum count" do
        refute APIRequestor.should_retry?(RuntimeError.new,
                                          num_retries: Stripe.max_network_retries)
      end

      should "not retry on a certificate validation error" do
        refute APIRequestor.should_retry?(OpenSSL::SSL::SSLError.new,
                                          num_retries: 0)
      end

      should "not retry on a 429 Too Many Requests when not lock timeout" do
        refute APIRequestor.should_retry?(Stripe::StripeError.new(http_status: 429,
                                                                  code: "rate_limited"),
                                          num_retries: 0)
      end
    end

    context ".sleep_time" do
      should "should grow exponentially" do
        APIRequestor.stubs(:rand).returns(1)
        Stripe.config.stubs(:max_network_retry_delay).returns(999)
        assert_equal(Stripe.initial_network_retry_delay, APIRequestor.sleep_time(1))
        assert_equal(Stripe.initial_network_retry_delay * 2, APIRequestor.sleep_time(2))
        assert_equal(Stripe.initial_network_retry_delay * 4, APIRequestor.sleep_time(3))
        assert_equal(Stripe.initial_network_retry_delay * 8, APIRequestor.sleep_time(4))
      end

      should "enforce the max_network_retry_delay" do
        APIRequestor.stubs(:rand).returns(1)
        Stripe.config.stubs(:initial_network_retry_delay).returns(1)
        Stripe.config.stubs(:max_network_retry_delay).returns(2)
        assert_equal(1, APIRequestor.sleep_time(1))
        assert_equal(2, APIRequestor.sleep_time(2))
        assert_equal(2, APIRequestor.sleep_time(3))
        assert_equal(2, APIRequestor.sleep_time(4))
      end

      should "add some randomness" do
        random_value = 0.8
        APIRequestor.stubs(:rand).returns(random_value)
        Stripe.config.stubs(:initial_network_retry_delay).returns(1)
        Stripe.config.stubs(:max_network_retry_delay).returns(8)

        base_value = Stripe.initial_network_retry_delay * (0.5 * (1 + random_value))

        # the initial value cannot be smaller than the base,
        # so the randomness is ignored
        assert_equal(Stripe.initial_network_retry_delay, APIRequestor.sleep_time(1))

        # after the first one, the randomness is applied
        assert_equal(base_value * 2, APIRequestor.sleep_time(2))
        assert_equal(base_value * 4, APIRequestor.sleep_time(3))
        assert_equal(base_value * 8, APIRequestor.sleep_time(4))
      end

      should "permit passing in a configuration object" do
        APIRequestor.stubs(:rand).returns(1)
        config = Stripe::StripeConfiguration.setup do |c|
          c.initial_network_retry_delay = 1
          c.max_network_retry_delay = 2
        end

        # Set the global configuration to be different than the client
        Stripe.config.stubs(:initial_network_retry_delay).returns(100)
        Stripe.config.stubs(:max_network_retry_delay).returns(200)

        assert_equal(1, APIRequestor.sleep_time(1, config: config))
        assert_equal(2, APIRequestor.sleep_time(2, config: config))
        assert_equal(2, APIRequestor.sleep_time(3, config: config))
        assert_equal(2, APIRequestor.sleep_time(4, config: config))
      end
    end

    %w[execute_request execute_request_stream].each do |request_method|
      context "request processing for #{request_method}" do
        setup do
          @read_body_chunk_block = (proc { |body_chunk| body_chunk } if request_method == "execute_request_stream")
        end

        context "headers" do
          should "support literal headers" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with(headers: { "Stripe-Account" => "bar" })
              .to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        opts: { headers: { "Stripe-Account" => "bar" } },
                        &@read_body_chunk_block)
          end

          should "support RestClient-style header keys" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with(headers: { "Stripe-Account" => "bar" })
              .to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        opts: { stripe_account: "bar" },
                        &@read_body_chunk_block)
          end
        end

        context "logging" do
          setup do
            # Freeze time for the purposes of the `elapsed` parameter that we
            # emit for responses. Mocha's `anything` parameter can't match inside
            # of a hash and is therefore not useful for this purpose. If we
            # switch over to rspec-mocks at some point, we can probably remove
            # this.
            Util.stubs(:monotonic_time).returns(0.0)
          end

          should "produce appropriate logging" do
            body = JSON.generate(object: "account")

            connection_manager_data = nil

            Util.expects(:log_debug).with do |message, data|
              connection_manager_data = data
              message == "ConnectionManager starting request" &&
                data[:path] == "/v1/account" &&
                data[:method_name] == "POST" &&
                data[:process_id] == Process.pid &&
                data[:thread_object_id] == Thread.current.object_id &&
                (data[:connection_manager_object_id].is_a? Numeric) &&
                (data[:connection_object_id].is_a? Numeric) &&
                data[:log_timestamp] == 0.0
            end

            response_object_id = nil

            Util.expects(:log_debug).with do |message, data|
              if message == "ConnectionManager request complete" &&
                 data[:path] == "/v1/account" &&
                 data[:method_name] == "POST" &&
                 data[:process_id] == Process.pid &&
                 data[:thread_object_id] == connection_manager_data[:thread_object_id] &&
                 data[:connection_manager_object_id] == connection_manager_data[:connection_manager_object_id] &&
                 data[:connection_object_id] == connection_manager_data[:connection_object_id] &&
                 (data[:response_object_id].is_a? Numeric) &&
                 data[:log_timestamp] == 0.0
                response_object_id = data[:response_object_id]
              end
            end

            Util.expects(:log_info)
                .with("Request to Stripe API",
                      has_entries(config: kind_of(Stripe::StripeConfiguration),
                                  account: "acct_123",
                                  api_version: "2010-11-12",
                                  idempotency_key: "abc",
                                  method: :post,
                                  num_retries: 0,
                                  path: "/v1/account"))
            Util.expects(:log_debug).with("Request details",
                                          has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                      body: "",
                                                      idempotency_key: "abc",
                                                      query: nil,
                                                      process_id: Process.pid,
                                                      thread_object_id: Thread.current.object_id,
                                                      log_timestamp: 0.0))

            Util.expects(:log_info).with("Response from Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: "acct_123",
                                                     api_version: "2010-11-12",
                                                     elapsed: 0.0,
                                                     idempotency_key: "abc",
                                                     method: :post,
                                                     path: "/v1/account",
                                                     request_id: "req_123",
                                                     status: 200))
            Util.expects(:log_debug).with do |message, data|
              if message == "Response details" &&
                 data[:idempotency_key] == "abc" &&
                 data[:request_id] == "req_123" &&
                 data[:config].is_a?(Stripe::StripeConfiguration) &&
                 data[:process_id] == Process.pid &&
                 data[:thread_object_id] == Thread.current.object_id &&
                 data[:response_object_id] == response_object_id &&
                 data[:log_timestamp] == 0.0
                # Streaming requests have a different body.
                if request_method == "execute_request_stream"
                  data[:body].is_a? Net::ReadAdapter
                else
                  data[:body] == body
                end
              end
            end
            Util.expects(:log_debug).with("Dashboard link for request",
                                          has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                      idempotency_key: "abc",
                                                      request_id: "req_123",
                                                      url: Util.request_id_dashboard_url("req_123", Stripe.api_key)))

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .to_return(
                body: body,
                headers: {
                  "Idempotency-Key" => "abc",
                  "Request-Id" => "req_123",
                  "Stripe-Account" => "acct_123",
                  "Stripe-Version" => "2010-11-12",
                }
              )

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        opts: { headers: {
                          "Idempotency-Key" => "abc",
                          "Stripe-Account" => "acct_123",
                          "Stripe-Version" => "2010-11-12",
                        } },
                        &@read_body_chunk_block)
          end

          should "produce logging on API error" do
            Util.expects(:log_info).with("Request to Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: Stripe.api_version,
                                                     idempotency_key: nil,
                                                     method: :post,
                                                     num_retries: 0,
                                                     path: "/v1/account"))

            Util.expects(:log_info).with("Response from Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: nil,
                                                     elapsed: 0.0,
                                                     idempotency_key: nil,
                                                     method: :post,
                                                     path: "/v1/account",
                                                     request_id: nil,
                                                     status: 500))

            error = {
              code: "code",
              message: "message",
              param: "param",
              type: "type",
            }
            Util.expects(:log_error).with("Stripe API error",
                                          has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                      status: 500,
                                                      error_code: error[:code],
                                                      error_message: error[:message],
                                                      error_param: error[:param],
                                                      error_type: error[:type],
                                                      idempotency_key: nil,
                                                      request_id: nil))

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .to_return(
                body: JSON.generate(error: error),
                status: 500
              )

            client = APIRequestor.new({ api_key: "sk_test_123", max_network_retries: 0 })

            # TODO: Why is this sending a request to Stripe.api_base?
            assert_raises Stripe::APIError do
              client.send(request_method, :post, "/v1/account", :api,
                          &@read_body_chunk_block)
            end
          end

          should "produce logging on v2 error" do
            path = "/v2/foo"
            Util.expects(:log_info).with("Request to Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: Stripe::ApiVersion::CURRENT,
                                                     idempotency_key: nil,
                                                     method: :get,
                                                     num_retries: 0,
                                                     path: path))

            Util.expects(:log_info).with("Response from Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: nil,
                                                     elapsed: 0.0,
                                                     idempotency_key: nil,
                                                     method: :get,
                                                     path: path,
                                                     request_id: nil,
                                                     status: 400))

            error_response = {
              error: {
                type: "temporary_session_expired",
                code: "billing_meter_event_session_expired",
                message: "you messed up",
                param: "bar",
              },
            }
            error = error_response[:error]
            Util.expects(:log_error).with("Stripe v2 API error",
                                          has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                      status: 400,
                                                      error_code: error[:code],
                                                      error_message: error[:message],
                                                      error_param: error[:param],
                                                      error_type: error[:type],
                                                      idempotency_key: nil,
                                                      request_id: nil))

            stub_request(:get, Stripe::DEFAULT_API_BASE + path)
              .to_return(status: 400, body: error_response.to_json, headers: {})

            client = APIRequestor.new("sk_test_123")

            assert_raises Stripe::TemporarySessionExpiredError do
              client.send(request_method, :get, path, :api, &@read_body_chunk_block)
            end
          end

          should "produce logging on OAuth error" do
            Util.expects(:log_info).with("Request to Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: Stripe.api_version,
                                                     idempotency_key: nil,
                                                     method: :post,
                                                     num_retries: 0,
                                                     path: "/oauth/token"))
            Util.expects(:log_info).with("Response from Stripe API",
                                         has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                     account: nil,
                                                     api_version: nil,
                                                     elapsed: 0.0,
                                                     idempotency_key: nil,
                                                     method: :post,
                                                     path: "/oauth/token",
                                                     request_id: nil,
                                                     status: 400))

            Util.expects(:log_error).with("Stripe OAuth error",
                                          has_entries(config: kind_of(Stripe::StripeConfiguration),
                                                      status: 400,
                                                      error_code: "invalid_request",
                                                      error_description: "No grant type specified",
                                                      idempotency_key: nil,
                                                      request_id: nil))

            stub_request(:post, "#{Stripe.connect_base}/oauth/token")
              .to_return(body: JSON.generate(error: "invalid_request",
                                             error_description: "No grant type specified"), status: 400)

            client = APIRequestor.new({ api_key: "sk_test_123", max_network_retries: 0 })
            assert_raises Stripe::OAuth::InvalidRequestError do
              client.send(request_method, :post, "/oauth/token", :connect,
                          &@read_body_chunk_block)
            end
          end
        end

        context "Stripe-Account header" do
          should "use a globally set header" do
            old = Stripe.stripe_account
            Stripe.stripe_account = "acct_1234"

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with(headers: { "Stripe-Account" => Stripe.stripe_account })
              .to_return(body: JSON.generate(object: "account"))

            Stripe::Account.create
          ensure
            Stripe.stripe_account = old
          end

          should "use a local request set header" do
            stripe_account = "acct_0000"
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with(headers: { "Stripe-Account" => stripe_account })
              .to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        opts: { stripe_account: stripe_account },
                        &@read_body_chunk_block)
          end

          should "use a requestor set header" do
            stripe_account = "acct_0000"
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with(headers: { "Stripe-Account" => stripe_account })
              .to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new(api_key: "sk_test_123", stripe_account: stripe_account)
            client.send(request_method, :post, "/v1/account", :api,
                        opts: { stripe_account: stripe_account },
                        &@read_body_chunk_block)
          end

          should "not send it otherwise" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with do |req|
                req.headers["Stripe-Account"].nil?
              end.to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        &@read_body_chunk_block)
          end

          should "not send it when it is set to nil on construction" do
            client = APIRequestor.new({ api_key: "sk_test_123", stripe_account: nil })
            headers = client.send(:request_headers, :get, :v2, { stripe_account: nil, headers: {} })
            refute(headers.include?("Stripe-Account"))
          end

          should "not send it when it is set to nil after construction" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with do |req|
                req.headers["Stripe-Account"].nil?
              end.to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.config.stripe_account = nil
            client.send(request_method, :post, "/v1/account", :api,
                        &@read_body_chunk_block)
          end
        end

        context "app_info" do
          should "send app_info if set" do
            old = Stripe.app_info

            APIRequestor::SystemProfiler.stubs(:detect_ai_agent).returns("")

            Stripe.set_app_info(
              "MyAwesomePlugin",
              partner_id: "partner_1234",
              url: "https://myawesomeplugin.info",
              version: "1.2.34"
            )

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with do |req|
                assert_equal \
                  "Stripe/v1 RubyBindings/#{Stripe::VERSION} " \
                  "MyAwesomePlugin/1.2.34 (https://myawesomeplugin.info)",
                  req.headers["User-Agent"]

                data = JSON.parse(req.headers["X-Stripe-Client-User-Agent"],
                                  symbolize_names: true)

                assert_equal({
                  name: "MyAwesomePlugin",
                  partner_id: "partner_1234",
                  url: "https://myawesomeplugin.info",
                  version: "1.2.34",
                }, data[:application])

                true
              end.to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        &@read_body_chunk_block)
          ensure
            Stripe.app_info = old
          end
        end

        context "ai_agent" do
          should "include AI agent in request headers" do
            APIRequestor::SystemProfiler.stubs(:detect_ai_agent).returns("cursor")

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account")
              .with do |req|
                assert_match(%r{AIAgent/cursor$}, req.headers["User-Agent"])

                data = JSON.parse(req.headers["X-Stripe-Client-User-Agent"])
                assert_equal "cursor", data["ai_agent"]

                true
              end.to_return(body: JSON.generate(object: "account"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/account", :api,
                        &@read_body_chunk_block)
          end
        end

        context "error handling" do
          should "handle error response with empty body" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: "", status: 500)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::APIError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal '(Status 500) Invalid response object from API: "" (HTTP response code was 500)', e.message
          end

          should "feed a request ID through to the error object" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_missing_id_error),
                         headers: { "Request-Id": "req_123" },
                         status: 400)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::InvalidRequestError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal("req_123", e.request_id)
          end

          should "handle low level error" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_raise(Errno::ECONNREFUSED.new)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::APIConnectionError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_match(/Request was retried 2 times\.\n\n\(Network error: .*refused/i,
                         e.message)
          end

          should "handle error response with unknown value" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(bar: "foo"), status: 500)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::APIError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal '(Status 500) Invalid response object from API: "{\"bar\":\"foo\"}" (HTTP response code was 500)', e.message
          end

          should "raise IdempotencyError on 400 of type idempotency_error" do
            data = make_missing_id_error
            data[:error][:type] = "idempotency_error"

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(data), status: 400)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::IdempotencyError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(400, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise InvalidRequestError on other 400s" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_missing_id_error), status: 400)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::InvalidRequestError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(400, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise AuthenticationError on 401" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_missing_id_error), status: 401)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::AuthenticationError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(401, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise AuthenticationError without making a request when given the serialization placeholder" do
            client = APIRequestor.new(RequestOptions::API_KEY_SERIALIZATION_CONSTANT)

            e = assert_raises Stripe::AuthenticationError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_match(/reattach_api_key/, e.message)
            assert_not_requested(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          end

          should "raise CardError on 402" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_invalid_exp_year_error), status: 402)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::CardError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(402, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
            assert_equal("invalid_expiry_year", e.code)
            assert_equal("exp_year", e.param)
          end

          should "raise PermissionError on 403" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_missing_id_error), status: 403)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::PermissionError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(403, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise InvalidRequestError on 404" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_missing_id_error), status: 404)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::InvalidRequestError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(404, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise RateLimitError on 429" do
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return(body: JSON.generate(make_rate_limit_error), status: 429)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::RateLimitError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_equal(429, e.http_status)
            assert_equal(true, e.json_body.is_a?(Hash))
          end

          should "raise OAuth::InvalidRequestError when error is a string with value 'invalid_request'" do
            stub_request(:post, "#{Stripe.connect_base}/oauth/token")
              .to_return(body: JSON.generate(error: "invalid_request",
                                             error_description: "No grant type specified"), status: 400)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::OAuth::InvalidRequestError do
              client.send(request_method, :post, "/oauth/token", :connect,
                          &@read_body_chunk_block)
            end

            assert_equal(400, e.http_status)
            assert_equal("(Status 400) No grant type specified", e.message)
          end

          should "raise OAuth::InvalidGrantError when error is a string with value 'invalid_grant'" do
            stub_request(:post, "#{Stripe.connect_base}/oauth/token")
              .to_return(body: JSON.generate(error: "invalid_grant",
                                             error_description: "This authorization code has already been used. All tokens issued with this code have been revoked."), status: 400)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::OAuth::InvalidGrantError do
              client.send(request_method, :post, "/oauth/token", :connect,
                          &@read_body_chunk_block)
            end

            assert_equal(400, e.http_status)
            assert_equal("invalid_grant", e.code)
            assert_equal("(Status 400) This authorization code has already been used. All tokens issued with this code have been revoked.", e.message)
          end

          should "raise OAuth::InvalidClientError when error is a string with value 'invalid_client'" do
            stub_request(:post, "#{Stripe.connect_base}/oauth/deauthorize")
              .to_return(body: JSON.generate(error: "invalid_client",
                                             error_description: "This application is not connected to stripe account acct_19tLK7DSlTMT26Mk, or that account does not exist."), status: 401)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::OAuth::InvalidClientError do
              client.send(request_method, :post, "/oauth/deauthorize", :connect,
                          &@read_body_chunk_block)
            end

            assert_equal(401, e.http_status)
            assert_equal("invalid_client", e.code)
            assert_equal("(Status 401) This application is not connected to stripe account acct_19tLK7DSlTMT26Mk, or that account does not exist.", e.message)
          end

          should "raise Stripe::OAuthError on indeterminate OAuth error" do
            stub_request(:post, "#{Stripe.connect_base}/oauth/deauthorize")
              .to_return(body: JSON.generate(error: "new_code_not_recognized",
                                             error_description: "Something."), status: 401)

            client = APIRequestor.new("sk_test_123")

            e = assert_raises Stripe::OAuth::OAuthError do
              client.send(request_method, :post, "/oauth/deauthorize", :connect,
                          &@read_body_chunk_block)
            end

            assert_equal(401, e.http_status)
            assert_equal("new_code_not_recognized", e.code)
            assert_equal("(Status 401) Something.", e.message)
          end
        end

        context "idempotency keys" do
          setup do
            Stripe::StripeConfiguration.any_instance.stubs(:max_network_retries).returns(2)
          end

          should "not add an idempotency key to GET requests" do
            # Telemetry also generates UUIDs, so turn it off to isolate idempotency keys.
            Stripe::StripeConfiguration.any_instance.stubs(:enable_telemetry?).returns(false)
            SecureRandom.expects(:uuid).times(0)
            stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_123")
              .with do |req|
                req.headers["Idempotency-Key"].nil?
              end.to_return(body: JSON.generate(object: "charge"))
            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :get, "/v1/charges/ch_123", :api,
                        &@read_body_chunk_block)
          end

          should "ensure there is always an idempotency_key on POST requests" do
            SecureRandom.expects(:uuid).at_least_once.returns("random_key")
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .with(headers: { "Idempotency-Key" => "random_key" })
              .to_return(body: JSON.generate(object: "charge"))
            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/charges", :api,
                        &@read_body_chunk_block)
          end

          should "ensure there is always an idempotency_key on DELETE requests" do
            SecureRandom.expects(:uuid).at_least_once.returns("random_key")
            stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_123")
              .with(headers: { "Idempotency-Key" => "random_key" })
              .to_return(body: JSON.generate(object: "charge"))
            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :delete, "/v1/charges/ch_123", :api,
                        &@read_body_chunk_block)
          end

          should "not override a provided idempotency_key" do
            # Note that this expectation looks like `:idempotency_key` instead of
            # the header `Idempotency-Key` because it's user provided as seen
            # below. The ones injected by the library itself look like headers
            # (`Idempotency-Key`), but rest-client does allow this symbol
            # formatting and will properly override the system generated one as
            # expected.
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .with(headers: { "Idempotency-Key" => "provided_key" })
              .to_return(body: JSON.generate(object: "charge"))

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/charges", :api,
                        opts: { idempotency_key: "provided_key" },
                        &@read_body_chunk_block)
          end
        end

        context "idempotency key generation" do
          should "should generate an idempotency key for all v2 write requests" do
            client = APIRequestor.new({ max_network_retries: 10 })
            headers = client.send(:request_headers, :post, :v2, { headers: {} })
            assert(headers["Idempotency-Key"])
          end
          should "should generate an idempotency key for all v2 write requests, even if no retry" do
            client = APIRequestor.new({ max_network_retries: 0 })
            headers = client.send(:request_headers, :post, :v2, { headers: {} })
            assert(headers["Idempotency-Key"])
          end
          should "should generate an idempotency key for v1 requests that get retried" do
            client = APIRequestor.new({ max_network_retries: 10 })
            headers = client.send(:request_headers, :post, :v1, { headers: {} })
            assert(headers["Idempotency-Key"])
          end
          # we want to change v1 key generation behavior long term, but we'll at least test in the meantime
          should "should not generate an idempotency key for v1 requests that don't get retried" do
            client = APIRequestor.new({  max_network_retries: 0 })
            headers = client.send(:request_headers, :post, :v1, { headers: {} })
            assert_nil(headers["Idempotency-Key"])
          end
        end

        context "idempotency keys across retries" do
          setup do
            @original_max_network_retries = Stripe.max_network_retries
            Stripe.max_network_retries = 2
            APIRequestor.stubs(:sleep_time).returns(0)
          end

          teardown do
            Stripe.max_network_retries = @original_max_network_retries
          end

          {
            "v1" => ["/v1/charges", { object: "charge" }],
            "v2" => ["/v2/billing/meter_event_session", { object: "v2.billing.meter_event_session" }],
          }.each do |api_version, (path, body)|
            should "send the same generated idempotency key on every attempt of a #{api_version} POST" do
              keys = stub_flaky_post(path, body)

              APIRequestor.active_requestor.send(request_method, :post, path, :api, &@read_body_chunk_block)

              assert_equal 3, keys.length
              assert_not_empty keys.first.to_s
              assert_equal [keys.first] * 3, keys
            end

            should "reuse a provided idempotency key on every attempt of a #{api_version} POST" do
              keys = stub_flaky_post(path, body)

              APIRequestor.active_requestor.send(request_method, :post, path, :api,
                                                 opts: { idempotency_key: "provided_key" },
                                                 &@read_body_chunk_block)

              assert_equal ["provided_key"] * 3, keys
            end
          end
        end

        context "retry logic" do
          setup do
            Stripe::StripeConfiguration.any_instance.stubs(:max_network_retries).returns(2)
          end

          should "retry failed requests and raise if error persists" do
            APIRequestor.expects(:sleep_time).at_least_once.returns(0)
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_raise(Errno::ECONNREFUSED.new)

            client = APIRequestor.new("sk_test_123")
            err = assert_raises Stripe::APIConnectionError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_match(/Request was retried 2 times/, err.message)
          end

          should "retry Net::HTTPFatalError failures and raise APIConnectionError if error persists" do
            APIRequestor.expects(:sleep_time).at_least_once.returns(0)

            response = Net::HTTPResponse::CODE_TO_OBJ["503"].new("1.1", "503", "Service Unavailable")
            error = Net::HTTPFatalError.new("503 \"Service Unavailable\"", response)

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_raise(error)

            client = APIRequestor.new("sk_test_123")
            err = assert_raises Stripe::APIConnectionError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
            assert_match(/Request was retried 2 times/, err.message)
          end

          should "retry failed requests and return successful response" do
            APIRequestor.expects(:sleep_time).at_least_once.returns(0)

            i = 0
            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_return do |_|
                if i < 2
                  i += 1
                  raise Errno::ECONNREFUSED
                else
                  { body: JSON.generate("id" => "myid") }
                end
              end

            client = APIRequestor.new("sk_test_123")
            client.send(request_method, :post, "/v1/charges", :api,
                        &@read_body_chunk_block)
          end

          should "pass the client configuration when retrying" do
            APIRequestor.expects(:sleep_time)
                        .with(any_of(1, 2),
                              has_entry(:config, kind_of(Stripe::StripeConfiguration)))
                        .at_least_once.returns(0)

            stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
              .to_raise(Errno::ECONNREFUSED.new)

            client = APIRequestor.new("sk_test_123")
            assert_raises Stripe::APIConnectionError do
              client.send(request_method, :post, "/v1/charges", :api,
                          &@read_body_chunk_block)
            end
          end
        end

        context "params serialization" do
          should "allows empty strings in params" do
            stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?customer=cus_123&coupon=").to_return(body: JSON.generate(object: "test_resource"))
            requestor = APIRequestor.new("sk_test_123")
            requestor.send(request_method, :get, "/v1/test_resource", :api,
                           params: { customer: "cus_123", coupon: "" },
                           &@read_body_chunk_block)

            assert_requested(
              :get,
              "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?",
              query: {
                customer: "cus_123",
                coupon: "",
              }
            )
          end

          should "filter nils in params" do
            stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?customer=cus_123")
              .to_return(body: JSON.generate(object: "test_resource"))
            requestor = APIRequestor.new("sk_test_123")
            requestor.send(request_method, :get, "/v1/test_resource", :api,
                           params: { customer: "cus_123", coupon: nil },
                           &@read_body_chunk_block)
            assert_requested(
              :get,
              "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?",
              query: {
                customer: "cus_123",
              }
            )
          end

          should "merge query parameters in URL and params" do
            stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?coupon=25OFF&customer=cus_123")
              .to_return(body: JSON.generate(object: "account"))

            requestor = APIRequestor.new("sk_test_123")
            requestor.send(request_method, :get, "/v1/test_resource?coupon=25OFF", :api,
                           params: { customer: "cus_123" },
                           &@read_body_chunk_block)
            assert_requested(
              :get,
              "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?",
              query: {
                coupon: "25OFF",
                customer: "cus_123",
              }
            )
          end

          should "prefer query parameters in params when specified in URL as well" do
            stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?customer=cus_param")
              .to_return(body: JSON.generate(object: "account"))

            requestor = APIRequestor.new("sk_test_123")
            requestor.send(request_method, :get, "/v1/test_resource?customer=cus_query", :api,
                           params: { customer: "cus_param" },
                           &@read_body_chunk_block)
            assert_requested(
              :get,
              "#{Stripe::DEFAULT_API_BASE}/v1/test_resource?",
              query: {
                customer: "cus_param",
              }
            )
          end
        end
      end
    end

    context "#execute_request" do
      context "Stripe-Notice header" do
        should "emit a warning when the header is present" do
          stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
            .to_return(
              body: JSON.generate(object: "charge"),
              headers: { "Stripe-Notice" => "This is a notice" }
            )

          requestor = APIRequestor.new("sk_test_123")
          APIRequestor::SystemProfiler.stubs(:detect_ai_agent).returns("codex_cli")
          requestor.expects(:warn).with("WARNING: This is a notice")
          requestor.execute_request(:post, "/v1/charges", :api)
        end

        should "tell humans how to suppress notices" do
          requestor = APIRequestor.new("sk_test_123")
          requestor.expects(:warn).with(
            "WARNING: This is a notice\n" \
            "To suppress Stripe notices in test and sandbox environments, " \
            "set the STRIPE_SUPPRESS_NOTICES environment variable to true."
          )

          requestor.send(:maybe_emit_stripe_notice, "This is a notice", {})
        end

        %w[true TRUE].each do |suppression_value|
          should "suppress notices for humans when STRIPE_SUPPRESS_NOTICES=#{suppression_value}" do
            requestor = APIRequestor.new("sk_test_123")
            requestor.expects(:warn).never

            requestor.send(
              :maybe_emit_stripe_notice,
              "This is a notice",
              { "STRIPE_SUPPRESS_NOTICES" => suppression_value }
            )
          end
        end

        ["", "false", "1", "invalid"].each do |suppression_value|
          should "not suppress notices when STRIPE_SUPPRESS_NOTICES=#{suppression_value}" do
            requestor = APIRequestor.new("sk_test_123")
            requestor.expects(:warn).once

            requestor.send(
              :maybe_emit_stripe_notice,
              "This is a notice",
              { "STRIPE_SUPPRESS_NOTICES" => suppression_value }
            )
          end
        end

        should "not suppress notices for AI agents" do
          requestor = APIRequestor.new("sk_test_123")
          requestor.expects(:warn).with("WARNING: This is a notice")

          requestor.send(
            :maybe_emit_stripe_notice,
            "This is a notice",
            { "STRIPE_SUPPRESS_NOTICES" => "true", "CODEX_SANDBOX" => "1" }
          )
        end

        should "not emit a warning when the header is absent" do
          stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
            .to_return(body: JSON.generate(object: "charge"))

          requestor = APIRequestor.new("sk_test_123")
          requestor.expects(:warn).never
          requestor.execute_request(:post, "/v1/charges", :api)
        end
      end

      should "handle success response with empty body" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: "", status: 200)

        requestor = APIRequestor.new("sk_test_123")

        e = assert_raises Stripe::APIError do
          requestor.execute_request(:post, "/v1/charges", :api)
        end
        assert_equal '(Status 200) Invalid response object from API: "" (HTTP response code was 200)', e.message
      end

      should "send JSON content body on post requests for v2 endpoints" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/foo")
          .with(headers: { "Content-Type" => "application/json" })
          .to_return(body: JSON.generate(object: "foo"), status: 200)

        requestor = APIRequestor.new("sk_test_123")

        requestor.execute_request(:post, "/v2/foo", :api, params: { foo: "bar" })

        assert_requested(
          :post,
          "#{Stripe::DEFAULT_API_BASE}/v2/foo",
          body: "{\"foo\":\"bar\"}"
        )
      end

      %w[v1 v2].each do |mode|
        should "correctly handle #{mode} delete request responses" do
          stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/#{mode}/foo")
            .to_return(body: JSON.generate(object: "customer", id: "abc_123"), status: 200)

          requestor = APIRequestor.new("sk_test_123")

          response = requestor.execute_request(:delete, "/#{mode}/foo", :api)

          if mode == "v1"
            assert_instance_of Stripe::Customer, response
          else
            assert_instance_of Stripe::V2::DeletedObject, response
          end
        end
      end
    end

    context "#execute_request_stream" do
      should "requires a block" do
        client = APIRequestor.new("sk_test_123")

        e = assert_raises ArgumentError do
          client.execute_request_stream(:post, "/v1/charges", :api)
        end
        assert_equal "execute_request_stream requires a read_body_chunk_block", e.message
      end

      should "executes the read_body_chunk_block when passed" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: "response body", status: 200)

        client = APIRequestor.new("sk_test_123")

        accumulated_body = +""

        resp, = client.execute_request_stream(:post, "/v1/charges", :api) do |body_chunk|
          accumulated_body << body_chunk
        end

        assert_instance_of Stripe::StripeHeadersOnlyResponse, resp
        assert_equal "response body", accumulated_body
      end
    end

    context "#request" do
      should "return a result and response object" do
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: JSON.generate(object: "charge"))

        client = APIRequestor.new("sk_test_123")
        charge, resp = client.request { Charge.create }

        assert charge.is_a?(Charge)
        assert resp.is_a?(StripeResponse)
        assert_equal 200, resp.http_status
      end

      should "return the value of given block" do
        client = APIRequestor.new("sk_test_123")
        ret, = client.request { 7 }
        assert_equal 7, ret
      end

      should "reset local thread state after a call" do
        APIRequestor.current_thread_context.active_requestor = :api_requestor

        client = APIRequestor.new("sk_test_123")
        client.request { 0 }

        assert_equal :api_requestor,
                     APIRequestor.current_thread_context.active_requestor
      ensure
        APIRequestor.current_thread_context.active_requestor = nil
      end

      should "correctly return last responses despite multiple clients" do
        charge_resp = { object: "charge" }
        coupon_resp = { object: "coupon" }

        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: JSON.generate(charge_resp))
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons")
          .to_return(body: JSON.generate(coupon_resp))

        client1 = APIRequestor.new("sk_test_123")
        client2 = APIRequestor.new("sk_test_123")

        client2_resp = nil
        _charge, client1_resp = client1.request do
          Charge.create

          # This is contrived, but we run one client nested in the `request`
          # block of another one just to ensure that the parent is still
          # unwinding when this goes through. If the parent's last response
          # were to be overridden by this client (through a bug), then it would
          # happen here.
          _coupon, client2_resp = client2.request do
            Coupon.create
          end
        end

        assert_equal charge_resp, client1_resp.data
        assert_equal coupon_resp, client2_resp.data
      end

      should "correctly return last responses despite multiple threads" do
        charge_resp = { object: "charge" }
        coupon_resp = { object: "coupon" }

        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: JSON.generate(charge_resp))
        stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons")
          .to_return(body: JSON.generate(coupon_resp))

        client = APIRequestor.new("sk_test_123")

        # Poorly named class -- note this is actually a concurrent queue.
        recv_queue = Queue.new
        send_queue = Queue.new

        # Start a thread, make an API request, but then idle in the `request`
        # block until the main thread has been able to make its own API request
        # and signal that it's done. If this thread's last response were to be
        # overridden by the main thread (through a bug), then this routine
        # should suss it out.
        resp1 = nil
        thread = Thread.start do
          _charge, resp1 = client.request do
            Charge.create

            # Idle in `request` block until main thread signals.
            send_queue.pop
          end

          # Signal main thread that we're done and it can run its checks.
          recv_queue << true
        end

        # Make an API request.
        _coupon, resp2 = client.request do
          Coupon.create
        end

        # Tell background thread to finish `request`, then wait for it to
        # signal back to us that it's ready.
        send_queue << true
        recv_queue.pop

        assert_equal charge_resp, resp1.data
        assert_equal coupon_resp, resp2.data

        # And for maximum hygiene, make sure that our thread rejoins.
        thread.join
      end

      should "record the last response across requestors independently of the block result" do
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_123")
          .to_return(body: JSON.generate(object: "charge", id: "ch_123"))
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/cpn_123")
          .to_return(body: JSON.generate(object: "coupon", id: "cpn_123"))
        client = APIRequestor.new("sk_test_123")
        other = APIRequestor.new("sk_other")

        result, response = client.request do
          client.execute_request(:get, "/v1/charges/ch_123", :api)
          other.execute_request(:get, "/v1/coupons/cpn_123", :api)
          :finished
        end

        assert_equal :finished, result
        assert_equal "cpn_123", response.data[:id]
      end

      should "isolate responses at three depths including repeated requestors" do
        %w[outer middle inner].each do |id|
          stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_#{id}")
            .to_return(body: JSON.generate(object: "product", id: "prod_#{id}"))
        end
        client = APIRequestor.new("sk_test_123")
        other = APIRequestor.new("sk_other")
        original_active = APIRequestor.current_thread_context.active_requestor
        middle_response = inner_response = nil

        outer_result, outer_response = client.request do
          client.execute_request(:get, "/v1/products/prod_outer", :api)
          middle_result, middle_response = other.request do
            client.execute_request(:get, "/v1/products/prod_middle", :api)
            inner_result, inner_response = client.request do
              other.execute_request(:get, "/v1/products/prod_inner", :api)
              :inner
            end
            assert_equal :inner, inner_result
            assert_equal other, APIRequestor.active_requestor
            :middle
          end
          assert_equal :middle, middle_result
          assert_equal client, APIRequestor.active_requestor
          :outer
        end

        assert_equal :outer, outer_result
        assert_equal "prod_outer", outer_response.data[:id]
        assert_equal "prod_middle", middle_response.data[:id]
        assert_equal "prod_inner", inner_response.data[:id]
        assert_equal original_active, APIRequestor.current_thread_context.active_requestor
      end

      should "return nil for an empty nested block without borrowing the outer response" do
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_123")
          .to_return(body: JSON.generate(object: "product", id: "prod_123"))
        client = APIRequestor.new("sk_test_123")

        _, response = client.request do
          client.execute_request(:get, "/v1/products/prod_123", :api)
          result, inner_response = client.request { :empty }
          assert_equal :empty, result
          assert_nil inner_response
        end

        assert_equal "prod_123", response.data[:id]
      end

      should "resume tracking the outer block after a rescued inner exception" do
        %w[before inner after].each do |id|
          stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_#{id}")
            .to_return(body: JSON.generate(object: "product", id: "prod_#{id}"))
        end
        client = APIRequestor.new("sk_test_123")
        other = APIRequestor.new("sk_other")

        _, response = client.request do
          client.execute_request(:get, "/v1/products/prod_before", :api)
          assert_raises(RuntimeError) do
            other.request do
              client.execute_request(:get, "/v1/products/prod_inner", :api)
              raise "inner failed"
            end
          end
          assert_equal client, APIRequestor.active_requestor
          other.execute_request(:get, "/v1/products/prod_after", :api)
        end

        assert_equal "prod_after", response.data[:id]
      end

      should "discard tracking after an outer exception and ignore requests outside blocks" do
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_123")
          .to_return(body: JSON.generate(object: "product", id: "prod_123"))
        client = APIRequestor.new("sk_test_123")
        original_active = APIRequestor.current_thread_context.active_requestor

        assert_raises(RuntimeError) do
          client.request do
            client.execute_request(:get, "/v1/products/prod_123", :api)
            raise "outer failed"
          end
        end
        assert_equal original_active, APIRequestor.current_thread_context.active_requestor
        assert_empty APIRequestor.current_thread_context.last_responses
        assert_empty APIRequestor.current_thread_context.request_block_stack

        client.execute_request(:get, "/v1/products/prod_123", :api)
        assert_empty APIRequestor.current_thread_context.last_responses
        assert_empty APIRequestor.current_thread_context.request_block_stack
        result, response = client.request { :empty }
        assert_equal :empty, result
        assert_nil response
      end

      should "record streamed responses from another requestor in the active block" do
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: "streamed body", headers: { "Request-Id" => "req_stream" })
        client = APIRequestor.new("sk_test_123")
        other = APIRequestor.new("sk_other")
        chunks = []

        result, response = client.request do
          other.execute_request_stream(:get, "/v1/charges", :api) { |chunk| chunks << chunk }
          :streamed
        end

        assert_equal :streamed, result
        assert_equal ["streamed body"], chunks
        assert_instance_of StripeHeadersOnlyResponse, response
        assert_equal "req_stream", response.request_id
      end

      should "record raw responses from another client in the active block" do
        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_123")
          .to_return(body: JSON.generate(object: "product", id: "prod_123"))
        client = StripeClient.new("sk_test_123")
        other = StripeClient.new("sk_other")
        raw_response = nil

        result, response = client.request do
          raw_response = other.raw_request(:get, "/v1/products/prod_123")
          :fetched
        end

        assert_equal :fetched, result
        assert_same raw_response, response
      end
    end

    context "#proxy" do
      should "run the request through the proxy" do
        APIRequestor.clear_all_connection_managers

        Stripe.proxy = "http://user:pass@localhost:8080"

        client = APIRequestor.new("sk_test_123")
        client.request { 0 }

        connection = Stripe::APIRequestor.default_connection_manager.connection_for(Stripe::DEFAULT_API_BASE)

        assert_equal "localhost", connection.proxy_address
        assert_equal 8080, connection.proxy_port
        assert_equal "user", connection.proxy_user
        assert_equal "pass", connection.proxy_pass
      ensure
        Stripe.proxy = nil

        APIRequestor.clear_all_connection_managers
      end
    end

    UUID_PATTERN = /\A\h{8}-\h{4}-4\h{3}-[89ab]\h{3}-\h{12}\z/i

    # Stubs the given responses, in order, for GET /v1/charges, performs one
    # request per response plus one more, and returns the
    # `last_request_metrics` carried by the final request's telemetry header.
    def telemetry_carried_after(*responses)
      headers = []
      stub_request(:get, %r{/v1/charges})
        .with do |req|
        headers << req.headers["X-Stripe-Client-Telemetry"]
        true
      end.to_return(*responses, { body: JSON.generate(object: "charge") })
      responses.each do
        Stripe::Charge.list
      rescue Stripe::StripeError
        nil
      end
      Stripe::Charge.list
      assert_nil(headers[0])
      JSON.parse(headers.last)["last_request_metrics"]
    end

    def assert_common_fields(sample, retry_count: 0)
      assert_match(UUID_PATTERN, sample["request_metric_id"])
      assert_kind_of(Integer, sample["request_duration_ms"])
      assert(sample["request_duration_ms"] >= 0)
      assert_kind_of(Integer, sample["request_start_ms"])
      assert_equal(retry_count, sample["retry_count"])
    end

    context "#telemetry" do
      teardown do
        # make sure to always set telemetry back to false
        # to not mutate global state
        Stripe.enable_telemetry = false
      end

      should "not send metrics if enable trace flag is not set" do
        Stripe.enable_telemetry = false

        trace_metrics_header = nil
        # TODO: For this and below instrumentation tests, this should be
        # reverted back to DEFAULT_API_BASE once base_addresses are
        # fixed. Right now # api_base isn't set so it's sending to stripe-mock.
        stub_request(:get, %r{/*/v1/charges})
          .with do |req|
          trace_metrics_header = req.headers["X-Stripe-Client-Telemetry"]
          false
        end.to_return(body: JSON.generate(object: "charge"))

        Stripe::Charge.list
        assert(trace_metrics_header.nil?)

        Stripe::Charge.list
        assert(trace_metrics_header.nil?)
      end

      should "send metrics if enabled telemetry is true" do
        Stripe.enable_telemetry = true

        trace_metrics_header = nil
        stub_request(:get, %r{/*/v1/charges})
          .with do |req|
          trace_metrics_header = req.headers["X-Stripe-Client-Telemetry"]
          false
        end.to_return(body: JSON.generate(object: "charge"))

        cus = Stripe::Customer.new("cus_xyz")
        cus.description = "hello"
        cus.save
        Stripe::Charge.list

        assert(!trace_metrics_header.nil?)

        trace_payload = JSON.parse(trace_metrics_header)

        assert(trace_payload["last_request_metrics"]["request_id"] == "req_123")
        assert(!trace_payload["last_request_metrics"]["request_duration_ms"].nil?)
        assert(trace_payload["last_request_metrics"]["usage"] == ["save"])

        Stripe::Charge.list
        trace_payload = JSON.parse(trace_metrics_header)
        assert(trace_payload["last_request_metrics"]["request_id"] == "req_123")
        assert(!trace_payload["last_request_metrics"]["request_duration_ms"].nil?)
        assert(trace_payload["last_request_metrics"]["usage"].nil?)
      end

      context "outcomes" do
        setup do
          Stripe.enable_telemetry = true
          @original_max_network_retries = Stripe.max_network_retries
          Stripe.max_network_retries = 0
          Stripe::APIRequestor.active_requestor.instance_variable_set(:@last_request_metrics, Queue.new)
        end

        teardown do
          Stripe.max_network_retries = @original_max_network_retries
        end

        should "report a successful response without a request ID" do
          sample = telemetry_carried_after({ status: 200, body: "{}" })
          assert_common_fields(sample)
          assert_equal(200, sample["http_status"])
          assert_equal(%w[http_status request_duration_ms request_metric_id request_start_ms retry_count],
                       sample.keys.sort)
        end

        should "report an API error response" do
          body = JSON.generate(error: { type: "invalid_request_error", message: "secret-message" })
          sample = telemetry_carried_after({ status: 400, body: body,
                                             headers: { "Request-Id" => "req_example" }, })
          assert_common_fields(sample)
          assert_equal(400, sample["http_status"])
          assert_equal("api_error", sample["error"])
          assert_equal("req_example", sample["request_id"])
          assert(!sample.to_s.include?("secret-message"))
        end

        should "report a non-JSON error response as an invalid response" do
          sample = telemetry_carried_after({ status: 502, body: "<html>bad gateway</html>" })
          assert_common_fields(sample)
          assert_equal(502, sample["http_status"])
          assert_equal("invalid_response", sample["error"])
        end

        should "report a successful response with an invalid body as an invalid response" do
          sample = telemetry_carried_after({ status: 200, body: "invalid" })
          assert_common_fields(sample)
          assert_equal(200, sample["http_status"])
          assert_equal("invalid_response", sample["error"])
        end

        should "report timeouts" do
          sample = telemetry_carried_after({ exception: Net::ReadTimeout.new })
          assert_common_fields(sample)
          assert_equal("timeout", sample["error"])
          assert_nil(sample["http_status"])
          assert_nil(sample["request_id"])
        end

        should "report connection errors" do
          sample = telemetry_carried_after({ exception: Errno::ECONNRESET.new })
          assert_common_fields(sample)
          assert_equal("connection_error", sample["error"])
          assert_nil(sample["http_status"])
          assert_nil(sample["request_id"])
        end

        should "report only the final outcome and the retry count when retrying" do
          Stripe.max_network_retries = 1
          Stripe::APIRequestor.stubs(:sleep_time).returns(0)
          stub_request(:get, %r{/v1/charges})
            .to_return({ exception: Errno::ECONNRESET.new }, { status: 201, body: "{}" })
          Stripe::Charge.list
          headers = nil
          stub_request(:get, %r{/v1/charges})
            .with do |req|
            headers = req.headers["X-Stripe-Client-Telemetry"]
            true
          end.to_return(body: "{}")
          Stripe::Charge.list
          sample = JSON.parse(headers)["last_request_metrics"]
          assert_common_fields(sample, retry_count: 1)
          assert_equal(201, sample["http_status"])
          assert_nil(sample["error"])
        end

        should "not record a metric when UUID generation fails" do
          SecureRandom.stubs(:uuid).raises(StandardError, "random unavailable")
          stub_request(:get, %r{/v1/charges}).to_return(body: JSON.generate(object: "charge"))
          Stripe::Charge.list
          SecureRandom.unstub(:uuid)
          headers = nil
          stub_request(:get, %r{/v1/charges})
            .with do |req|
            headers = req.headers["X-Stripe-Client-Telemetry"]
            true
          end.to_return(body: JSON.generate(object: "charge"))
          Stripe::Charge.list
          assert_nil(headers)
        end

        should "not send metrics when telemetry is disabled" do
          Stripe.enable_telemetry = false
          headers = []
          stub_request(:get, %r{/v1/charges})
            .with do |req|
            headers << req.headers["X-Stripe-Client-Telemetry"]
            true
          end.to_return(exception: Net::ReadTimeout.new).then.to_return(body: "{}")
          assert_raises(Stripe::APIConnectionError) { Stripe::Charge.list }
          Stripe::Charge.list
          assert_equal([nil, nil], headers)
        end
      end

      # TODO: (http://go/j/DEVSDK-2318): This test fails intermittently in jruby/truffle
      # so we have thread safety issues. Commenting out until we can
      # fix it.
      # should "check for thread safety" do
      #   Stripe.enable_telemetry = true
      #   metrics = Queue.new
      #   to_return = 10.times.map do |i|
      #     { body: "{}", headers: { "Request-ID": "req_#{i}" } }
      #   end

      #   stub_request(:any, /.*/)
      #     .with do |req|
      #       metrics_header = req.headers["X-Stripe-Client-Telemetry"]
      #       metrics.push(JSON.parse(metrics_header)["last_request_metrics"]["request_id"]) if metrics_header

      #       true
      #     end.to_return(to_return)

      #   t1 = Thread.start do
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #   end

      #   t2 = Thread.start do
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #     Stripe::Charge.list
      #   end

      #   t1.join
      #   t2.join
      #   expected_size = metrics.size
      #   metrics_array = Array.new(metrics.size) { metrics.pop }
      #   assert_equal expected_size, metrics_array.uniq.size
      # end
    end

    context "instrumentation" do
      teardown do
        Stripe::Instrumentation.unsubscribe(:request, :test)
      end

      should "notify a subscribe on HTTP request start" do
        events = []
        Stripe::Instrumentation.subscribe(:request_end, :test) { |event| events << event }

        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: JSON.generate(object: "charge"))
        Stripe::Charge.list

        assert_equal(1, events.size)
        event = events.first
        assert_equal(:get, event.method)
        assert_equal("/v1/charges", event.path)
      end

      should "notify a subscriber of a successful HTTP request" do
        events = []
        Stripe::Instrumentation.subscribe(:request_end, :test) { |event| events << event }
        stub_response_body = JSON.generate(object: "charge")

        stub_request(:post, %r{/*/v1/charges})
          .with(body: { "amount" => "50", "currency" => "usd", "card" => "sc_token" })
          .to_return(body: stub_response_body, headers: { "Request-ID": "req_123" })

        Stripe::Charge.create(amount: 50, currency: "usd", card: "sc_token")

        assert_equal(1, events.size)
        event = events.first
        assert_equal(:post, event.method)
        assert_equal("/v1/charges", event.path)
        assert_equal(200, event.http_status)
        assert(event.duration.positive?)
        assert_equal(0, event.num_retries)
        assert_equal("req_123", event.request_id)
        assert_equal(stub_response_body, event.response_body)
        assert_equal("amount=50&currency=usd&card=sc_token", event.request_body)
        assert(event.request_header)
      end

      should "notify a subscriber of a StripeError" do
        events = []
        Stripe::Instrumentation.subscribe(:request_end, :test) { |event| events << event }

        error = {
          code: "code",
          message: "message",
          param: "param",
          type: "type",
        }
        stub_request(:get, %r{/*/v1/charges})
          .to_return(
            body: JSON.generate(error: error),
            status: 500
          )
        assert_raises(Stripe::APIError) do
          Stripe::Charge.list
        end

        assert_equal(3, events.size) # accounting for retries
        event = events.first
        assert_equal(:get, event.method)
        assert_equal("/v1/charges", event.path)
        assert_equal(500, event.http_status)
        assert(event.duration.positive?)
        assert_equal(0, event.num_retries)
        assert_equal(JSON.generate(error: error), event.response_body)
      end

      should "notify a subscriber of a network error" do
        events = []
        Stripe::Instrumentation.subscribe(:request_end, :test) { |event| events << event }

        stub_request(:get, %r{/*/v1/charges})
          .to_raise(Net::OpenTimeout)
        assert_raises(Stripe::APIConnectionError) do
          Stripe::Charge.list
        end

        assert_equal(3, events.size) # accounting for retries
        event = events.first
        assert_equal(:get, event.method)
        assert_equal("/v1/charges", event.path)
        assert_nil(event.http_status)
        assert(event.duration.positive?)
        assert_equal(0, event.num_retries)
      end

      should "pass `user_data` from `request_begin` to `request_end`" do
        actual_user_data = nil

        Stripe::Instrumentation.subscribe(:request_begin) do |event|
          event.user_data[:foo] = :bar
        end
        Stripe::Instrumentation.subscribe(:request_end) do |event|
          actual_user_data = event.user_data
        end

        stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges")
          .to_return(body: JSON.generate(object: "charge"))
        Stripe::Charge.list

        assert_equal({ foo: :bar }, actual_user_data)
      end

      should "provide backward compatibility on `request` topic" do
        events = []
        Stripe::Instrumentation.subscribe(:request, :test) { |event| events << event }

        stub_response_body = JSON.generate(object: "charge")
        stub_request(:get, %r{/*/v1/charges})
          .to_return(body: stub_response_body)
        Stripe::Charge.list

        assert_equal(1, events.size)
        event = events.first
        assert_equal(:get, event.method)
        assert_equal("/v1/charges", event.path)
        assert_equal(200, event.http_status)
        assert(event.duration.positive?)
        assert_equal(0, event.num_retries)
        assert_equal(stub_response_body, event.response_body)
        assert(event.request_header)
      end
    end

    context "#inspect" do
      should "not expose the API key" do
        refute_includes APIRequestor.new("sk_test_secret").inspect, "sk_test_secret"
      end
    end

    context "#encode_with" do
      should "not expose the API key or proxy credentials in YAML" do
        requestor = APIRequestor.new(api_key: "sk_test_secret", proxy: "http://user:proxy_secret@localhost:8080")

        yaml = YAML.dump(requestor)
        refute_includes yaml, "sk_test_secret"
        refute_includes yaml, "proxy_secret"
      end
    end

    # Fails the first two attempts with a retryable connection error and
    # returns the Idempotency-Key header seen on each attempt.
    private def stub_flaky_post(path, body)
      keys = []
      stub_request(:post, "#{Stripe.api_base}#{path}").to_return do |request|
        keys << request.headers["Idempotency-Key"]
        raise Errno::ECONNREFUSED if keys.length < 3

        { body: JSON.generate(body) }
      end
      keys
    end
  end

  class SystemProfilerTest < Test::Unit::TestCase
    context ".user_agent" do
      should "omit platform when telemetry is disabled" do
        Stripe.enable_telemetry = false
        ua = APIRequestor::SystemProfiler.user_agent
        assert_nil ua[:platform]
      ensure
        Stripe.enable_telemetry = false
      end

      should "include platform when telemetry is enabled" do
        Stripe.enable_telemetry = true
        ua = APIRequestor::SystemProfiler.user_agent
        assert_equal RUBY_PLATFORM, ua[:platform]
      ensure
        Stripe.enable_telemetry = false
      end

      should "include telemetry_id when telemetry is enabled" do
        Stripe.enable_telemetry = true
        TelemetryId.stubs(:get).returns("abc123def456")
        ua = APIRequestor::SystemProfiler.user_agent
        assert_equal "abc123def456", ua[:telemetry_id]
      ensure
        Stripe.enable_telemetry = false
      end

      should "omit telemetry_id when telemetry is disabled" do
        Stripe.enable_telemetry = false
        ua = APIRequestor::SystemProfiler.user_agent
        refute ua.key?(:telemetry_id)
      ensure
        Stripe.enable_telemetry = false
      end

      should "omit telemetry_id when TelemetryId.get returns nil" do
        Stripe.enable_telemetry = true
        TelemetryId.stubs(:get).returns(nil)
        ua = APIRequestor::SystemProfiler.user_agent
        refute ua.key?(:telemetry_id)
      ensure
        Stripe.enable_telemetry = false
      end
    end

    context ".detect_ai_agent" do
      should "detect agent when env var is set" do
        assert_equal "claude_code", APIRequestor::SystemProfiler.detect_ai_agent({ "CLAUDECODE" => "1" })
      end

      should "return empty string when no agent env vars are set" do
        assert_equal "", APIRequestor::SystemProfiler.detect_ai_agent({})
      end

      should "return first matching agent when multiple env vars are set" do
        assert_equal "cursor", APIRequestor::SystemProfiler.detect_ai_agent({ "CURSOR_AGENT" => "1", "OPENCODE" => "1" })
      end

      should "ignore empty string env vars" do
        assert_equal "", APIRequestor::SystemProfiler.detect_ai_agent({ "CLAUDECODE" => "" })
      end
    end

    ORIGIN_RELATIVE_PATHS = [
      "/v1/customers/cus_123",
      "/v1/customers",
      "/v2/core/accounts?page=page_123&limit=2",
      # "@" is legal inside a path or query string -- it only opens an authority
      # when it precedes the first "/".
      "/v1/customers?email=user%40example.com",
      "/v1/%5Cevil.example",
      # Dots are fine anywhere other than a whole "." or ".." segment.
      "/v1/reporting/report_types/balance.summary.1",
      "/v1/customers/...",
      "/v1/customers/.cus_123",
      "/v1/customers/cus_123..",
      "/v1/customers?email=a..b%40example.com",
      # A double-encoded dot reaches the API as the literal "%2E".
      "/v1/customers/%252E",
      # An encoded slash is fine as long as no piece around it is a dot segment.
      "/v1/coupons/summer%2F2017",
    ].freeze

    HOSTILE_PATHS = [
      # Concatenated onto a base address with no trailing slash, each of these
      # moves the request's authority off api.stripe.com.
      "@evil.example/v1/leak",
      ":pw@evil.example/v1/leak",
      ":80@evil.example/v1/leak",
      # Extends the host into an attacker-owned subdomain
      # (api.stripe.com.evil.example), which has a valid certificate.
      ".evil.example/v1/leak",
      "-evil.example/v1/leak",
      "https://evil.example/v1/leak",
      "//evil.example/v1/leak",
      "",
      "v1/customers",
      nil,
      42,
    ].freeze

    DOT_SEGMENT_PATHS = [
      # Proxies and servers may remove these segments, so each request could
      # reach a different endpoint than the one the path was built for.
      "/v1/checkout/sessions/.",
      "/v1/checkout/sessions/..",
      "/v1/customers/../payment_methods/pm_123",
      "/v1/customers/./payment_methods/pm_123",
      "/v1/customers/cus_123/sources/..?expand[]=customer",
      "/v2/core/accounts/.",
      # Some decode "%2E" to "." before removing dot segments.
      "/v1/checkout/sessions/%2E",
      "/v1/checkout/sessions/%2e%2E",
      "/v1/checkout/sessions/.%2E",
      # A proxy that decodes "%2F" before removing dot segments turns these into
      # real path separators.
      "/v1/coupons/x%2F..%2F..%2Fcustomers%2Fcus_B",
      "/v1/customers/cus_123/sources/..%2F..%2Fcus_B",
      "/v1/coupons/..%2fsummer",
    ].freeze

    context "request path validation" do
      should "accept origin-relative paths" do
        ORIGIN_RELATIVE_PATHS.each do |path|
          Util.validate_path!(path)
        end
      end

      should "reject paths that could move the request's authority" do
        HOSTILE_PATHS.each do |path|
          assert_raises(ArgumentError, "expected #{path.inspect} to be rejected") do
            Util.validate_path!(path)
          end
        end
      end

      should "reject a hostile path without issuing a request" do
        # WebMock blocks any unstubbed connection, so no stub plus no WebMock
        # error is the assertion that nothing left the process.
        HOSTILE_PATHS.each do |path|
          assert_raises(ArgumentError, "expected #{path.inspect} to be rejected") do
            Stripe::StripeClient.new("sk_test_123").raw_request(:get, path)
          end
        end
      end

      should "reject paths with a dot segment" do
        DOT_SEGMENT_PATHS.each do |path|
          e = assert_raises(ArgumentError, "expected #{path.inspect} to be rejected") do
            Util.validate_path!(path)
          end
          assert_equal "path may not contain a \".\" or \"..\" segment, got: #{path.split(/[?#]/).first.inspect}",
                       e.message
        end
      end

      should "leave the query string out of the dot segment error" do
        e = assert_raises(ArgumentError) do
          Util.validate_path!("/v1/payment_intents/..?client_secret=pi_123_secret_456")
        end
        assert_includes e.message, "\"/v1/payment_intents/..\""
        refute_includes e.message, "pi_123_secret_456"
      end

      should "reject a dot segment path without issuing a request" do
        DOT_SEGMENT_PATHS.each do |path|
          assert_raises(ArgumentError, "expected #{path.inspect} to be rejected") do
            Stripe::StripeClient.new("sk_test_123").raw_request(:get, path)
          end
        end
        assert_not_requested(:any, /.*/)
      end

      should "reject a dot ID in a service method without issuing a request" do
        client = Stripe::StripeClient.new("sk_test_123")

        [".", ".."].each do |id|
          assert_raises(ArgumentError, "expected #{id.inspect} to be rejected") do
            client.v1.checkout.sessions.retrieve(id)
          end
        end
        assert_raises(ArgumentError) do
          client.v1.customers.payment_methods.retrieve("..", "pm_123")
        end
        assert_not_requested(:any, /.*/)
      end

      should "reject an ID with encoded dot segments without issuing a request" do
        client = Stripe::StripeClient.new("sk_test_123")

        assert_raises(ArgumentError) do
          client.v1.coupons.retrieve("x/../../customers/cus_B")
        end
        assert_not_requested(:any, /.*/)
      end

      should "reject a dot ID in a resource method without issuing a request" do
        [".", ".."].each do |id|
          assert_raises(ArgumentError, "expected #{id.inspect} to be rejected") do
            Stripe::Checkout::Session.retrieve(id)
          end
        end
        assert_not_requested(:any, /.*/)
      end

      should "reject a hostile related_object.url without issuing a request" do
        payload = JSON.generate(
          id: "evt_123",
          object: "v2.core.event",
          type: "v2.core.account.created",
          created: "2026-01-01T00:00:00Z",
          related_object: {
            id: "acct_123",
            type: "account",
            url: "@evil.example/v1/leak",
          }
        )
        header = Test::WebhookHelpers.generate_header(payload: payload)

        client = Stripe::StripeClient.new("sk_test_123")
        notification = client.parse_event_notification(
          payload, header, Test::WebhookHelpers::SECRET
        )

        assert_raises(ArgumentError) do
          notification.fetch_related_object
        end
      end

      should "reject a hostile list object url without issuing a request" do
        # A signature-verified v1 webhook body is attacker-shaped, and nested
        # collections in it become ListObjects whose `url` is used as a path.
        list = Util.convert_to_stripe_object(
          {
            object: "list",
            data: [{ id: "il_123" }],
            has_more: true,
            url: "@evil.example/v1/leak",
          },
          {}
        )

        assert_raises(ArgumentError) do
          list.next_page
        end
      end
    end
  end
end
