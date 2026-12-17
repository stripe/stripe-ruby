# frozen_string_literal: true

require "stripe"
require "active_support"
require "active_support/json"
require "test/unit"
require "webmock/test_unit"

WebMock.disable_net_connect!

class StripeActiveSupportJsonSerializationTest < Test::Unit::TestCase
  API_KEY = "sk_test_serialization_client"
  GLOBAL_KEY = "sk_test_serialization_global"
  REQUEST_KEY = "sk_test_serialization_request"
  WEBHOOK_SECRET = "whsec_serialization_handler"
  PROXY_PASSWORD = "serialization_proxy_password"
  EVENT_TYPE = "v1.billing.meter.error_report_triggered"

  setup do
    Stripe.api_key = GLOBAL_KEY
    @client = Stripe::StripeClient.new(API_KEY)
  end

  def test_credentials_are_omitted_from_direct_and_nested_json
    requestor = Stripe::APIRequestor.new(API_KEY)
    requestor.config.proxy = "http://user:#{PROXY_PASSWORD}@proxy.example"
    verifying_handler = @client.notification_handler(WEBHOOK_SECRET) { nil }
    unverified_handler = @client.notification_handler_without_verification { nil }
    verifying_handler.on_v1_billing_meter_error_report_triggered { nil }
    unverified_handler.on_v1_billing_meter_error_report_triggered { nil }
    notification = @client.parse_event_notification_without_verification(
      JSON.generate(id: "evt_serialization", object: "v2.core.event", type: EVENT_TYPE, livemode: false)
    )
    stub_request(:get, "https://api.stripe.com/v1/customers/cus_serialization")
      .to_return(body: JSON.generate(id: "cus_serialization", object: "customer"))
    raw_response = @client.raw_request(:get, "/v1/customers/cus_serialization", opts: { api_key: REQUEST_KEY })

    holders = {
      client: @client,
      notification: notification,
      verifying_handler: verifying_handler,
      unverified_handler: unverified_handler,
      service: @client.v1.customers,
      requestor: requestor,
      configuration: requestor.config,
      global_configuration: Stripe.config,
      raw_response: raw_response,
    }
    holders.each do |name, holder|
      [holder, { "holder" => holder }, [holder]].each do |input|
        outputs = { "as_json" => JSON.generate(input.as_json), "to_json" => input.to_json }
        outputs.each do |method, output|
          [API_KEY, GLOBAL_KEY, REQUEST_KEY, WEBHOOK_SECRET, PROXY_PASSWORD].each do |credential|
            refute output.include?(credential), "#{name}: #{input.class}##{method} included a credential"
          end
        end
      end
    end

    assert_equal({ "registered_event_types" => [EVENT_TYPE] }, JSON.parse(verifying_handler.to_json))
    assert_equal "evt_serialization", JSON.parse(notification.to_json)["id"]
  end

  def test_json_exposes_only_allowlisted_configuration_diagnostics
    version = "2024-06-20"
    key = "sk_test_placeholderabcd"
    requestor = Stripe::APIRequestor.new(api_key: key, api_version: version)
    client = Stripe::StripeClient.new(key, stripe_version: version)
    config_json = {
      "api_key" => "sk_test_***********abcd",
      "api_version" => version,
      "enable_telemetry" => true,
      "max_network_retries" => 2,
      "open_timeout" => 30,
      "read_timeout" => 80,
      "verify_ssl_certs" => true,
      "write_timeout" => 30,
    }
    requestor_json = { "config" => config_json }
    client_json = { "requestor" => requestor_json }

    assert_equal config_json, requestor.config.as_json
    assert_equal requestor_json, requestor.as_json
    assert_equal client_json, client.as_json
    assert_equal({ "client" => client_json }, JSON.parse({ "client" => client }.to_json))
  end

  def test_config_json_fully_redacts_short_or_unrecognized_keys
    config = Stripe::StripeConfiguration.new
    assert_nil config.as_json["api_key"]

    %w[sk_live_abcd rk_test_unrecognized_formatabcd unrecognizedabcd].each do |key|
      config.api_key = key
      assert_equal "[redacted]", config.as_json["api_key"]
    end
  end

  def test_json_does_not_change_request_authentication_or_resource_json
    url = "https://api.stripe.com/v1/customers/cus_serialization"
    stub_request(:get, url)
      .with(headers: { "Authorization" => "Bearer #{API_KEY}" })
      .to_return(body: JSON.generate(id: "cus_serialization", object: "customer"))

    @client.as_json
    @client.to_json
    customer = @client.v1.customers.retrieve("cus_serialization")

    expected = { "id" => "cus_serialization", "object" => "customer" }
    assert_equal expected, customer.as_json
    assert_equal expected, JSON.parse(customer.to_json)
  end
end
