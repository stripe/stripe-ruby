# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)
require "json"
require "yaml"

module Stripe
  class StripeEventNotificationHandlerTest < Test::Unit::TestCase
    V1_BILLING_METER_PAYLOAD = {
      "id" => "evt_123",
      "object" => "v2.core.event",
      "type" => "v1.billing.meter.error_report_triggered",
      "livemode" => false,
      "created" => "2022-02-15T00:27:45.330Z",
      "context" => "event_context_456",
      "related_object" => {
        "id" => "mtr_123",
        "type" => "billing.meter",
        "url" => "/v1/billing/meters/mtr_123",
      },
    }.to_json

    V2_ACCOUNT_CREATED_PAYLOAD = {
      "id" => "evt_789",
      "object" => "v2.core.event",
      "type" => "v2.core.account.created",
      "livemode" => false,
      "created" => "2022-02-15T00:27:45.330Z",
      "context" => nil,
      "related_object" => {
        "id" => "acct_abc",
        "type" => "account",
        "url" => "/v2/core/accounts/acct_abc",
      },
    }.to_json

    V2_ACCOUNT_UPDATED_PAYLOAD = {
      "id" => "evt_999",
      "object" => "v2.core.event",
      "type" => "v2.core.account.updated",
      "livemode" => false,
      "created" => "2022-02-15T00:27:45.330Z",
      "context" => "event_context_999",
      "related_object" => {
        "id" => "acct_xyz",
        "type" => "account",
        "url" => "/v2/core/accounts/acct_xyz",
      },
    }.to_json

    UNKNOWN_EVENT_PAYLOAD = {
      "id" => "evt_unknown",
      "object" => "v2.core.event",
      "type" => "llama.created",
      "livemode" => false,
      "created" => "2022-02-15T00:27:45.330Z",
      "context" => "event_context_unknown",
      "related_object" => {
        "id" => "llama_123",
        "type" => "llama",
        "url" => "/v1/llamas/llama_123",
      },
    }.to_json

    setup do
      @client = StripeClient.new("sk_test_123")
      @on_unhandled_calls = []
      @on_unhandled_handler = lambda { |notif, client, details|
        @on_unhandled_calls << { notif: notif, client: client, details: details }
      }
    end

    context "StripeEventNotificationHandler" do
      should "dump only registered event types to YAML" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)
        handler.on_v2_core_account_updated { flunk "YAML dump called a registered handler" }
        handler.on_v2_core_account_created { flunk "YAML dump called a registered handler" }

        yaml = YAML.dump(handler)
        refute_includes yaml, Test::WebhookHelpers::SECRET
        refute_includes yaml, "sk_test_123"
        fields = YAML.parse(yaml).root.children
        assert_equal(["registered_event_types"], fields.each_slice(2).map { |key, _| key.value })
        assert_equal ["v2.core.account.created", "v2.core.account.updated"], fields[1].children.map(&:value)
      end

      should "raise ArgumentError when initialized without block" do
        assert_raises(ArgumentError, "You must pass a block to respond to unhandled events") do
          StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET)
        end
      end

      should "route event to registered handler" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler_called = false
        received_notif = nil
        received_client = nil

        handler.on_v1_billing_meter_error_report_triggered do |notif, client|
          handler_called = true
          received_notif = notif
          received_client = client
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert handler_called
        assert_not_nil received_notif
        assert received_notif.is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        assert_equal "v1.billing.meter.error_report_triggered", received_notif.type
        assert_equal "evt_123", received_notif.id
        assert_not_nil received_client
        assert_equal 0, @on_unhandled_calls.length
      end

      should "route different events to correct handlers" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        billing_handler_called = false
        account_handler_num_calls = 0

        handler.on_v1_billing_meter_error_report_triggered do |notif, _client|
          billing_handler_called = true
          assert notif.is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        end

        handler.on_v2_core_account_created do |notif, _client|
          account_handler_num_calls += 1
          assert notif.is_a?(Stripe::Events::V2CoreAccountCreatedEventNotification)
        end

        sig_header1 = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header1)

        sig_header2 = Test::WebhookHelpers.generate_header(payload: V2_ACCOUNT_CREATED_PAYLOAD)
        handler.handle(V2_ACCOUNT_CREATED_PAYLOAD, sig_header2)

        sig_header2 = Test::WebhookHelpers.generate_header(payload: V2_ACCOUNT_CREATED_PAYLOAD)
        handler.handle(V2_ACCOUNT_CREATED_PAYLOAD, sig_header2)

        assert billing_handler_called
        assert_equal 2, account_handler_num_calls
        assert_equal 0, @on_unhandled_calls.length
      end

      should "handler receives correct event type and data" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        received_event = nil
        received_client = nil

        handler.on_v1_billing_meter_error_report_triggered do |notif, client|
          received_event = notif
          received_client = client
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert received_event.is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        assert_equal "v1.billing.meter.error_report_triggered", received_event.type
        assert_equal "evt_123", received_event.id
        assert_equal "mtr_123", received_event.related_object.id
        assert received_client.is_a?(StripeClient)
      end

      should "not allow registering handlers after handling events" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # Handler body
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        e = assert_raises(RuntimeError) do
          handler.on_v2_core_account_created do |_notif, _client|
            # Handler body
          end
        end
        assert_match(/Cannot register new callbacks after an event has been handled\. This is indicative of a bug\./, e.message)
      end

      should "not allow registering handlers after a failed parse" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        assert_raises(Stripe::SignatureVerificationError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, "t=1,v1=not-a-sig")
        end

        e = assert_raises(RuntimeError) do
          handler.on_v2_core_account_created do |_notif, _client|
            # Handler body
          end
        end
        assert_match(/Cannot register new callbacks after an event has been handled\. This is indicative of a bug\./, e.message)
      end

      should "not allow registering duplicate handlers" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # First handler
        end

        e = assert_raises(ArgumentError) do
          handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
            # Duplicate handler
          end
        end
        assert_match(/Callback for event type ".*" is already registered/, e.message)
      end

      should "route unknown event to on_unhandled handler" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        sig_header = Test::WebhookHelpers.generate_header(payload: UNKNOWN_EVENT_PAYLOAD)
        handler.handle(UNKNOWN_EVENT_PAYLOAD, sig_header)

        assert_equal 1, @on_unhandled_calls.length

        call = @on_unhandled_calls[0]
        assert call[:notif].is_a?(Stripe::Events::UnknownEventNotification)
        assert_equal "llama.created", call[:notif].type
        assert call[:client].is_a?(StripeClient)
        assert call[:details].is_a?(UnhandledNotificationDetails)
        assert_equal false, call[:details].is_known_event_type
      end

      should "route known unregistered event to on_unhandled handler" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal 1, @on_unhandled_calls.length

        call = @on_unhandled_calls[0]
        assert call[:notif].is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        assert_equal "v1.billing.meter.error_report_triggered", call[:notif].type
        assert call[:client].is_a?(StripeClient)
        assert call[:details].is_a?(UnhandledNotificationDetails)
        assert_equal true, call[:details].is_known_event_type
      end

      should "not call on_unhandled for registered events" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # Handler body
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal 0, @on_unhandled_calls.length
      end

      should "raise error when handler is registered without block" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        e = assert_raises(ArgumentError) do
          handler.on_v1_billing_meter_error_report_triggered
        end
        assert_match(/Block required to register a callback/, e.message)
      end

      should "validate webhook signature" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        assert_raises(Stripe::SignatureVerificationError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, "invalid_signature")
        end
      end

      should "return empty list when no event types registered" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        assert_equal [], handler.registered_event_types
      end

      should "return single registered event type" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # Handler body
        end

        assert_equal ["v1.billing.meter.error_report_triggered"], handler.registered_event_types
      end

      should "return multiple registered event types" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        # Register in non-alphabetical order
        handler.on_v2_core_account_updated do |_notif, _client|
          # Handler body
        end
        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # Handler body
        end
        handler.on_v2_core_account_created do |_notif, _client|
          # Handler body
        end

        assert_equal ["v1.billing.meter.error_report_triggered", "v2.core.account.created", "v2.core.account.updated"], handler.registered_event_types
      end

      should "handler can raise errors without breaking handler" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          raise StandardError, "Handler error!"
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)

        e = assert_raises(StandardError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)
        end
        assert_equal "Handler error!", e.message
      end

      should "on_unhandled handler can raise errors" do
        error_handler = lambda { |_notif, _client, _details|
          raise StandardError, "Unhandled error!"
        }

        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &error_handler)

        sig_header = Test::WebhookHelpers.generate_header(payload: UNKNOWN_EVENT_PAYLOAD)

        e = assert_raises(StandardError) do
          handler.handle(UNKNOWN_EVENT_PAYLOAD, sig_header)
        end
        assert_equal "Unhandled error!", e.message
      end

      should "raise ArgumentError when initialized with nil webhook_secret" do
        e = assert_raises(ArgumentError) do
          StripeEventNotificationHandler.new(@client, nil, &@on_unhandled_handler)
        end
        assert_match(/webhook_secret must be a non-empty string/, e.message)
      end

      should "raise ArgumentError when initialized with empty webhook_secret" do
        e = assert_raises(ArgumentError) do
          StripeEventNotificationHandler.new(@client, "", &@on_unhandled_handler)
        end
        assert_match(/webhook_secret must be a non-empty string/, e.message)
      end

      should "raise ArgumentError when initialized with an ASCII-whitespace-only webhook_secret" do
        [" ", "\t", "\r", "\n", "\f", "\v", " \t\r\n\f\v"].each do |webhook_secret|
          e = assert_raises(ArgumentError) do
            StripeEventNotificationHandler.new(@client, webhook_secret, &@on_unhandled_handler)
          end
          assert_equal "webhook_secret must be a non-empty string", e.message
        end
      end

      should "preserve surrounding ASCII whitespace in a nonblank webhook_secret" do
        webhook_secret = " \t#{Test::WebhookHelpers::SECRET}\r\n"
        handler = StripeEventNotificationHandler.new(@client, webhook_secret, &@on_unhandled_handler)

        assert_equal webhook_secret, handler.instance_variable_get(:@webhook_secret)
      end

      should "allow a non-breaking-space-only webhook_secret" do
        webhook_secret = "\u00A0"
        handler = StripeEventNotificationHandler.new(@client, webhook_secret, &@on_unhandled_handler)

        assert_equal webhook_secret, handler.instance_variable_get(:@webhook_secret)
      end

      should "handler uses event stripe_context" do
        client_with_context = StripeClient.new(
          "sk_test_123",
          stripe_account: "acct_123",
          stripe_context: "original_context_123"
        )
        handler = StripeEventNotificationHandler.new(client_with_context, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        received_account = nil
        received_context = nil

        handler.on_v1_billing_meter_error_report_triggered do |_notif, client|
          received_account = client.instance_variable_get(:@requestor).config.stripe_account
          received_context = client.instance_variable_get(:@requestor).config.stripe_context
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal "event_context_456", received_context.to_s
        assert_nil received_account
      end

      should "restore stripe_context after handler success" do
        client_with_context = StripeClient.new("sk_test_123", stripe_context: "original_context_123")
        handler = StripeEventNotificationHandler.new(client_with_context, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, client|
          assert_equal "event_context_456", client.instance_variable_get(:@requestor).config.stripe_context.to_s
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "restore stripe_context after handler error" do
        client_with_context = StripeClient.new("sk_test_123", stripe_context: "original_context_123")
        handler = StripeEventNotificationHandler.new(client_with_context, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.on_v1_billing_meter_error_report_triggered do |_notif, client|
          assert_equal "event_context_456", client.instance_variable_get(:@requestor).config.stripe_context.to_s
          raise StandardError, "Handler error!"
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)

        e = assert_raises(StandardError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)
        end
        assert_equal "Handler error!", e.message

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "set stripe_context to nil when event has no context" do
        client_with_context = StripeClient.new("sk_test_123", stripe_context: "original_context_123")
        handler = StripeEventNotificationHandler.new(client_with_context, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        received_context = "not_nil"

        handler.on_v2_core_account_created do |_notif, client|
          received_context = client.instance_variable_get(:@requestor).config.stripe_context
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        sig_header = Test::WebhookHelpers.generate_header(payload: V2_ACCOUNT_CREATED_PAYLOAD)
        handler.handle(V2_ACCOUNT_CREATED_PAYLOAD, sig_header)

        assert_nil received_context
        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "handler client retains configuration except context" do
        api_key = "sk_test_custom_key"
        original_context = "original_context_xyz"

        client_with_config = StripeClient.new(api_key, stripe_context: original_context)
        handler = StripeEventNotificationHandler.new(client_with_config, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        received_api_key = nil
        received_context = nil

        handler.on_v1_billing_meter_error_report_triggered do |_notif, client|
          received_api_key = client.instance_variable_get(:@requestor).config.api_key
          received_context = client.instance_variable_get(:@requestor).config.stripe_context
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal api_key, received_api_key
        assert_equal "event_context_456", received_context.to_s
        assert_equal original_context, client_with_config.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "run the registered handler as usual when no pre_handle hook is registered" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler_called = false
        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          handler_called = true
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert handler_called
      end

      should "run the pre_handle hook before the registered handler when it returns true" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        call_order = []

        handler.pre_handle do |_notif, _client|
          call_order << :pre_handle
          true
        end

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          call_order << :handler
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal %i[pre_handle handler], call_order
      end

      should "not run the registered handler when the pre_handle hook returns false" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler_called = false

        handler.pre_handle do |_notif, _client|
          false
        end

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          handler_called = true
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        refute handler_called
      end

      should "not run the fallback when the pre_handle hook returns false for an unknown event" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.pre_handle do |_notif, _client|
          false
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: UNKNOWN_EVENT_PAYLOAD)
        handler.handle(UNKNOWN_EVENT_PAYLOAD, sig_header)

        assert_equal 0, @on_unhandled_calls.length
      end

      should "give the pre_handle hook the context-scoped client without mutating the handler's own client" do
        client_with_context = StripeClient.new("sk_test_123", stripe_context: "original_context_123")
        handler = StripeEventNotificationHandler.new(client_with_context, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        received_context = nil

        handler.pre_handle do |_notif, client|
          received_context = client.instance_variable_get(:@requestor).config.stripe_context
          true
        end

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          # Handler body
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        assert_equal "event_context_456", received_context.to_s
        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "propagate an error raised by the pre_handle hook without running any callback" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler_called = false

        handler.pre_handle do |_notif, _client|
          raise StandardError, "pre_handle error!"
        end

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          handler_called = true
        end

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)

        e = assert_raises(StandardError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)
        end
        assert_equal "pre_handle error!", e.message
        refute handler_called
        assert_equal 0, @on_unhandled_calls.length
      end

      should "not allow registering a pre_handle hook after handling events" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        sig_header = Test::WebhookHelpers.generate_header(payload: V1_BILLING_METER_PAYLOAD)
        handler.handle(V1_BILLING_METER_PAYLOAD, sig_header)

        e = assert_raises(RuntimeError) do
          handler.pre_handle do |_notif, _client|
            true
          end
        end
        assert_match(/Cannot register new callbacks after an event has been handled\. This is indicative of a bug\./, e.message)
      end

      should "not allow registering more than one pre_handle hook" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        handler.pre_handle do |_notif, _client|
          true
        end

        e = assert_raises(ArgumentError) do
          handler.pre_handle do |_notif, _client|
            true
          end
        end
        assert_match(/A pre_handle callback is already registered/, e.message)
      end

      should "raise ArgumentError when pre_handle is registered without a block" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)

        e = assert_raises(ArgumentError) do
          handler.pre_handle
        end
        assert_match(/Block required to register a callback/, e.message)
      end
    end

    context "StripeEventNotificationHandlerWithoutVerification" do
      should "dump only registered event types to YAML" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)
        handler.on_v2_core_account_created { flunk "YAML dump called a registered handler" }

        yaml = YAML.dump(handler)
        refute_includes yaml, "sk_test_123"
        fields = YAML.parse(yaml).root.children
        assert_equal(["registered_event_types"], fields.each_slice(2).map { |key, _| key.value })
        assert_equal ["v2.core.account.created"], fields[1].children.map(&:value)
      end

      should "raise ArgumentError when initialized without block" do
        e = assert_raises(ArgumentError) do
          StripeEventNotificationHandler.without_verification(@client)
        end
        assert_match(/You must pass a block to act as a fallback/, e.message)
      end

      should "route event to registered handler without signature" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        handler_called = false
        received_notif = nil
        received_client = nil

        handler.on_v1_billing_meter_error_report_triggered do |notif, client|
          handler_called = true
          received_notif = notif
          received_client = client
        end

        handler.handle(V1_BILLING_METER_PAYLOAD)

        assert handler_called
        assert_not_nil received_notif
        assert received_notif.is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        assert_equal "v1.billing.meter.error_report_triggered", received_notif.type
        assert_equal "evt_123", received_notif.id
        assert_not_nil received_client
        assert_equal 0, @on_unhandled_calls.length
      end

      should "handle accepts only webhook body with no signature header argument" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        # Calling handle with only the body must succeed
        assert_nothing_raised { handler.handle(V1_BILLING_METER_PAYLOAD) }

        # Calling handle with a second argument must raise ArgumentError
        assert_raises(ArgumentError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, "unexpected_sig_header")
        end
      end

      should "route known unregistered event to fallback with is_known_event_type true" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        handler.handle(V1_BILLING_METER_PAYLOAD)

        assert_equal 1, @on_unhandled_calls.length

        call = @on_unhandled_calls[0]
        assert call[:notif].is_a?(Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification)
        assert_equal "v1.billing.meter.error_report_triggered", call[:notif].type
        assert call[:client].is_a?(StripeClient)
        assert call[:details].is_a?(UnhandledNotificationDetails)
        assert_equal true, call[:details].is_known_event_type
      end

      should "route unknown event type to fallback with is_known_event_type false" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        handler.handle(UNKNOWN_EVENT_PAYLOAD)

        assert_equal 1, @on_unhandled_calls.length

        call = @on_unhandled_calls[0]
        assert call[:notif].is_a?(Stripe::Events::UnknownEventNotification)
        assert_equal "llama.created", call[:notif].type
        assert call[:client].is_a?(StripeClient)
        assert call[:details].is_a?(UnhandledNotificationDetails)
        assert_equal false, call[:details].is_known_event_type
      end

      should "propagate event stripe_context to callback client" do
        client_with_context = StripeClient.new("sk_test_123", stripe_context: "original_context_123")
        handler = StripeEventNotificationHandler.without_verification(client_with_context, &@on_unhandled_handler)

        received_context = nil

        handler.on_v1_billing_meter_error_report_triggered do |_notif, client|
          received_context = client.instance_variable_get(:@requestor).config.stripe_context
        end

        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s

        handler.handle(V1_BILLING_METER_PAYLOAD)

        assert_equal "event_context_456", received_context.to_s
        assert_equal "original_context_123", client_with_context.instance_variable_get(:@requestor).config.stripe_context.to_s
      end

      should "class method factory returns StripeEventNotificationHandlerWithoutVerification" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)
        assert_instance_of StripeEventNotificationHandlerWithoutVerification, handler
      end

      should "client factory method returns StripeEventNotificationHandlerWithoutVerification" do
        handler = @client.notification_handler_without_verification(&@on_unhandled_handler)
        assert_instance_of StripeEventNotificationHandlerWithoutVerification, handler
      end

      should "does not expose the verifying two-argument handle" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)
        assert_raises(ArgumentError) do
          handler.handle(V1_BILLING_METER_PAYLOAD, "some-sig-header")
        end
      end

      should "cannot be instantiated directly" do
        assert_raises(NoMethodError) do
          StripeEventNotificationHandlerWithoutVerification.new(@client, &@on_unhandled_handler)
        end
      end

      should "not allow registering handlers after a failed parse" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        assert_raises(JSON::ParserError) do
          handler.handle("not json")
        end

        e = assert_raises(RuntimeError) do
          handler.on_v2_core_account_created do |_notif, _client|
            # Handler body
          end
        end
        assert_match(/Cannot register new callbacks after an event has been handled\. This is indicative of a bug\./, e.message)
      end

      # neither handler is substitutable for the other, so neither should be a
      # subclass of the other; each defines its own `handle` over a shared base
      should "is a sibling of StripeEventNotificationHandler, not an ancestor" do
        refute StripeEventNotificationHandler < StripeEventNotificationHandlerWithoutVerification
        refute StripeEventNotificationHandlerWithoutVerification < StripeEventNotificationHandler
      end

      should "gate both the registered handler and the fallback with a pre_handle hook" do
        handler = StripeEventNotificationHandler.without_verification(@client, &@on_unhandled_handler)

        handler_called = false

        handler.pre_handle do |_notif, _client|
          false
        end

        handler.on_v1_billing_meter_error_report_triggered do |_notif, _client|
          handler_called = true
        end

        handler.handle(V1_BILLING_METER_PAYLOAD)
        refute handler_called
        assert_equal 0, @on_unhandled_calls.length

        handler.handle(UNKNOWN_EVENT_PAYLOAD)
        assert_equal 0, @on_unhandled_calls.length
      end
    end

    context "#handle" do
      should "dispatch the payload that was verified when the caller's string changes during verification" do
        handler = StripeEventNotificationHandler.new(@client, Test::WebhookHelpers::SECRET, &@on_unhandled_handler)
        verified = V1_BILLING_METER_PAYLOAD
        swapped = V1_BILLING_METER_PAYLOAD.sub("evt_123", "evt_456")
        sig_header = Test::WebhookHelpers.generate_header(payload: verified)
        signature = sig_header[/v1=([^,]+)/, 1]

        received_ids = []
        handler.on_v1_billing_meter_error_report_triggered do |notif, _client|
          received_ids << notif.id
        end

        caller_payload = verified.dup
        Test::WebhookHelpers.overwrite_payload_during_verification(caller_payload, swapped, signature)

        handler.handle(caller_payload, sig_header)

        assert_equal ["evt_123"], received_ids
      end
    end

    context "#inspect" do
      should "show only the masked signing secret identifier" do
        secret = "whsec_0123456789012345678901234567abcd"
        handler = StripeClient.new("sk_test_secret").notification_handler(secret) { nil }

        assert_includes handler.inspect, "whsec_...abcd"
        refute_includes handler.inspect, "sk_test_secret"
        refute_includes handler.inspect, secret
      end

      should "fully redact a signing secret that does not match the expected format" do
        handler = @client.notification_handler("whsec_short") { nil }

        assert_includes handler.inspect, "[redacted]"
        refute_includes handler.inspect, "whsec_short"
      end
    end

    context "YAML loading" do
      should "reject both handler variants with instructions to rebuild them" do
        [
          @client.notification_handler(Test::WebhookHelpers::SECRET) { nil },
          @client.notification_handler_without_verification { nil },
        ].each do |handler|
          error = assert_raises(ArgumentError) { YAML.unsafe_load(YAML.dump(handler)) }
          assert_includes error.message, "Build a new handler at startup."
        end
      end
    end
  end
end
