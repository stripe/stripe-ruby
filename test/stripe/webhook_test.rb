# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)

module Stripe
  class WebhookTest < Test::Unit::TestCase
    EVENT_PAYLOAD = <<~PAYLOAD
      {
        "id": "evt_test_webhook",
        "object": "event"
      }
    PAYLOAD

    V2_EVENT_PAYLOAD = JSON.generate({
      "id" => "evt_234",
      "object" => "v2.core.event",
      "type" => "v1.billing.meter.error_report_triggered",
      "created" => "2022-02-15T00:27:45.330Z",
      "related_object" => {
        "id" => "mtr_123",
        "type" => "billing.meter",
        "url" => "/v1/billing/meters/mtr_123",
      },
    })

    context ".compute_signature" do
      should "compute a signature which can then be verified" do
        timestamp = Time.now
        signature = Stripe::Webhook::Signature.compute_signature(
          timestamp,
          EVENT_PAYLOAD,
          Test::WebhookHelpers::SECRET
        )
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, timestamp: timestamp, signature: signature)
        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET))
      end
    end

    context ".generate_header" do
      should "generate a header in valid format" do
        timestamp = Time.now
        signature = Stripe::Webhook::Signature.compute_signature(
          timestamp,
          EVENT_PAYLOAD,
          Test::WebhookHelpers::SECRET
        )
        scheme = "v1"
        header = Stripe::Webhook::Signature.generate_header(
          timestamp,
          signature,
          scheme: scheme
        )
        assert_equal("t=#{timestamp.to_i},#{scheme}=#{signature}", header)
      end

      should "include debug metadata when supplied" do
        opts = { payload: EVENT_PAYLOAD, timestamp: Time.at(123), signature: "test_signature", debug_metadata: { secret: "whsec_**abcd", destination: "we_example", payload: "12345678" } }
        assert_equal(
          "t=123,v1=test_signature,secret=whsec_**abcd,destination=we_example,payload=12345678",
          Test::WebhookHelpers.generate_header(opts)
        )
      end
    end

    context ".construct_event" do
      should "return an Event instance from a valid JSON payload and valid signature header" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD)
        event = Stripe::Webhook.construct_event(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
        assert event.is_a?(Stripe::Event)
      end

      should "build the event from the payload that was verified when the caller's string changes during verification" do
        verified = JSON.generate({ "id" => "evt_aaaa", "object" => "event" })
        swapped = JSON.generate({ "id" => "evt_bbbb", "object" => "event" })
        header = Test::WebhookHelpers.generate_header(payload: verified)
        signature = header[/v1=([^,]+)/, 1]

        caller_payload = verified.dup
        Test::WebhookHelpers.overwrite_payload_during_verification(caller_payload, swapped, signature)

        event = Stripe::Webhook.construct_event(caller_payload, header, Test::WebhookHelpers::SECRET)
        assert_equal "evt_aaaa", event.id
      end

      should "reject a payload that differs from the signed payload" do
        signed = JSON.generate({ "id" => "evt_aaaa", "object" => "event" })
        swapped = JSON.generate({ "id" => "evt_bbbb", "object" => "event" })
        header = Test::WebhookHelpers.generate_header(payload: signed)

        assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook.construct_event(swapped, header, Test::WebhookHelpers::SECRET)
        end
      end

      should "raise a JSON::ParserError from an invalid JSON payload" do
        assert_raises JSON::ParserError do
          payload = "this is not valid JSON"
          header = Test::WebhookHelpers.generate_header(payload: payload)
          Stripe::Webhook.construct_event(payload, header, Test::WebhookHelpers::SECRET)
        end
      end

      should "raise a SignatureVerificationError from a valid JSON payload and an invalid signature header" do
        header = "bad_header"
        assert_raises Stripe::SignatureVerificationError do
          Stripe::Webhook.construct_event(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
        end
      end

      should "raise an ArgumentError when given a v2 payload" do
        v2_payload = { "id" => "evt_234", "object" => "v2.core.event", "type" => "some.event" }.to_json
        header = Test::WebhookHelpers.generate_header(payload: v2_payload)
        e = assert_raises(ArgumentError) do
          Stripe::Webhook.construct_event(v2_payload, header, Test::WebhookHelpers::SECRET)
        end
        assert_match(/parse_event_notification/, e.message)
      end

      should "can call refresh on Event data object" do
        payload = {
          id: "evt_123",
          object: "event",
          data: {
            object: {
              id: "cus_123",
              object: "customer",
            },
          },
        }.to_json

        header = Test::WebhookHelpers.generate_header(payload: payload)
        event = Stripe::Webhook.construct_event(payload, header, Test::WebhookHelpers::SECRET)
        assert event.is_a?(Stripe::Event)

        event.data.object.refresh
        assert_equal("cus_123", event.data.object.id)
      end
    end

    context ".parse_event_notification" do
      should "return a typed notification from a valid v2 payload with a valid signature" do
        header = Test::WebhookHelpers.generate_header(payload: V2_EVENT_PAYLOAD)
        client = Stripe::StripeClient.new("sk_test_fake")
        notification = client.parse_event_notification(V2_EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
        assert notification.is_a?(Stripe::V2::Core::EventNotification)
        assert_equal "evt_234", notification.id
        assert_equal "v1.billing.meter.error_report_triggered", notification.type
      end

      should "raise an ArgumentError when given a v1 event payload and suggest construct_event" do
        payload = EVENT_PAYLOAD.dup
        header = Test::WebhookHelpers.generate_header(payload: payload)
        client = Stripe::StripeClient.new("sk_test_fake")
        e = assert_raises(ArgumentError) do
          client.parse_event_notification(payload, header, Test::WebhookHelpers::SECRET)
        end
        assert_match(/construct_event/, e.message)
      end

      should "raise a SignatureVerificationError when the signature is invalid" do
        header = Test::WebhookHelpers.generate_header(payload: V2_EVENT_PAYLOAD, signature: "bad_signature")
        client = Stripe::StripeClient.new("sk_test_fake")
        assert_raises(Stripe::SignatureVerificationError) do
          client.parse_event_notification(V2_EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
        end
      end
    end

    context ".verify_signature_header" do
      should "raise a SignatureVerificationError when the header does not have the expected format" do
        header = "i'm not even a real signature header"
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, "secret")
        end
        assert_match("Unable to extract timestamp and signatures from header", e.message)
      end

      should "raise a SignatureVerificationError when there are no signatures with the expected scheme" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, scheme: "v0")
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, "secret")
        end
        assert_match("No signatures found with expected scheme", e.message)
      end

      should "raise a SignatureVerificationError when a required header value is missing or invalid" do
        [
          ["t", "Unable to extract timestamp and signatures from header"],
          ["t=now", "Unable to extract timestamp and signatures from header"],
          ["t=now,v1=123", "Unable to extract timestamp and signatures from header"],
          ["t=12345678,v1", "No signatures found with expected scheme v1"],
        ].each do |header, expected_message|
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
          end
          assert_equal(expected_message, e.message)
        end
      end

      should "raise a SignatureVerificationError when there are no valid signatures for the payload" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, signature: "bad_signature")
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, "secret")
        end
        assert_match("No signatures found matching the expected signature for payload", e.message)
      end

      should "raise a SignatureVerificationError when the secret is an empty string" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD)
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, "")
        end
        assert_match("No webhook secret value was provided. It should start with `whsec_`", e.message)
      end

      should "raise a SignatureVerificationError when the secret is nil" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD)
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, nil)
        end
        assert_match("No webhook secret value was provided. It should start with `whsec_`", e.message)
      end

      should "raise a SignatureVerificationError when the secret contains only ASCII whitespace" do
        [" ", "\t", "\r", "\n", "\f", "\v", " \t\r\n\f\v"].each do |secret|
          header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, secret: secret)
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, secret)
          end
          assert_match("No webhook secret value was provided. It should start with `whsec_`", e.message)
        end
      end

      should "use surrounding ASCII whitespace as part of a nonblank secret" do
        secret = " \t#{Test::WebhookHelpers::SECRET}\r\n"
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, secret: secret)

        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, secret))
      end

      should "allow a non-breaking-space-only secret" do
        secret = "\u00A0"
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, secret: secret)

        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, secret))
      end

      should "raise a SignatureVerificationError when the timestamp is not within the tolerance" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, timestamp: Time.now - 15)
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET, tolerance: 10)
        end
        assert_match("Timestamp outside the tolerance zone", e.message)
      end

      should "return true when the header contains a valid signature and the timestamp is within the tolerance" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD)
        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET, tolerance: 10))
      end

      should "return true when the header contains at least one valid signature" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD) + ",v1=bad_signature"
        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET, tolerance: 10))
      end

      should "raise a SignatureVerificationError when the timestamp is older than the default tolerance and no tolerance is provided" do
        timestamp = Time.now - Stripe::Webhook::DEFAULT_TOLERANCE - 1
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, timestamp: timestamp)
        e = assert_raises(Stripe::SignatureVerificationError) do
          Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
        end
        assert_match("Timestamp outside the tolerance zone", e.message)
      end

      should "return true when the timestamp is within the default tolerance and no tolerance is provided" do
        timestamp = Time.now - Stripe::Webhook::DEFAULT_TOLERANCE + 10
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, timestamp: timestamp)
        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET))
      end

      should "return true when the header contains a valid signature and the timestamp is off but tolerance is explicitly nil" do
        header = Test::WebhookHelpers.generate_header(payload: EVENT_PAYLOAD, timestamp: Time.at(12_345))
        assert(Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET, tolerance: nil))
      end

      context "with debug metadata" do
        correct_payload_hash = OpenSSL::Digest::SHA256.hexdigest(EVENT_PAYLOAD)[-8, 8]

        should "diagnose a secret mismatch" do
          header = Test::WebhookHelpers.generate_header(
            payload: EVENT_PAYLOAD,
            debug_metadata: { secret: "whsec_****************************1q84", destination: "we_example", payload: correct_payload_hash }
          )
          secret = "whsec_abcdefghijklmnopqrstuvwxyz"

          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, secret)
          end
          assert_equal(<<~MESSAGE.chomp, e.message)
            Webhook signature verification failed. This request may not have originated from Stripe.

            The signing secret you provided is 32 characters long and ends in `wxyz`. However, the signing secret for this destination is 38 characters long and looks like `whsec_****************************1q84`. Ensure you're using the signing secret for this destination, as shown on the Dashboard: https://dashboard.stripe.com/webhooks/we_example

            Learn more: https://docs.stripe.com/webhooks/signature
          MESSAGE
        end

        should "diagnose a secret mismatch with missing destination" do
          header = Test::WebhookHelpers.generate_header(
            payload: EVENT_PAYLOAD,
            debug_metadata: { secret: "whsec_****************************1q84", payload: correct_payload_hash }
          )
          secret = "whsec_abcdefghijklmnopqrstuvwxyz"
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, secret)
          end
          # Signing secret error shown, but without a specific event destination in the URL
          assert_match(/The signing secret you provided/, e.message)
          assert_match(%r{Dashboard: https://dashboard.stripe.com/webhooks\n}, e.message)
        end

        should "diagnose a payload mismatch based on its hash" do
          header = Test::WebhookHelpers.generate_header(
            payload: EVENT_PAYLOAD,
            debug_metadata: { secret: "whsec_*******cret", payload: correct_payload_hash.upcase }
          )

          # User supplies the payload with errant whitespace
          user_payload = EVENT_PAYLOAD + " "
          user_payload_hash = OpenSSL::Digest::SHA256.hexdigest(user_payload)[-8, 8]
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(user_payload, header, Test::WebhookHelpers::SECRET)
          end
          assert_equal(<<~MESSAGE.chomp, e.message)
            Webhook signature verification failed.

            The request body you passed to this function differs from the request body sent by Stripe to this webhook destination.
            The SHA-256 hash of the body should end in `#{correct_payload_hash}`. However, the SHA-256 hash of the body you provided ends in `#{user_payload_hash}`.

            Make sure your code does not reformat or otherwise alter the raw HTTP request body before passing it to this function.

            Learn more: https://docs.stripe.com/webhooks/signature
          MESSAGE
        end

        should "not show secret mismatch info, if provided with invalid metadata" do
          ["whsec_unmasked", "whsec_long#{'*' * 100}long"].each do |masked_secret|
            header = Test::WebhookHelpers.generate_header(
              payload: EVENT_PAYLOAD, signature: "bad_signature",
              debug_metadata: { secret: masked_secret, payload: correct_payload_hash }
            )
            e = assert_raises(Stripe::SignatureVerificationError) do
              Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
            end
            # Fall through to generic error
            assert_equal("No signatures found matching the expected signature for payload", e.message)
          end
        end

        should "not show payload mismatch info, if provided with invalid metadata" do
          header = Test::WebhookHelpers.generate_header(
            payload: EVENT_PAYLOAD, signature: "bad_signature",
            debug_metadata: { secret: "whsec_*******cret", payload: "abcde#{'f' * 100}" }
          )
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
          end
          # Fall through to generic error
          assert_equal("No signatures found matching the expected signature for payload", e.message)
        end

        should "ignore malformed debug key-value pairs" do
          header = "t=123,v1=123456,secret,destination,payload"
          e = assert_raises(Stripe::SignatureVerificationError) do
            Stripe::Webhook::Signature.verify_header(EVENT_PAYLOAD, header, Test::WebhookHelpers::SECRET)
          end
          assert_equal("No signatures found matching the expected signature for payload", e.message)
        end
      end
    end
  end
end
