# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a refund requires additional action to complete.
    class V1RefundRequiresActionEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.refund.requires_action"
      end

      # Retrieves the related object from the API. Makes an API request on every call.
      def fetch_related_object
        _request(
          method: :get,
          path: related_object.url,
          base_address: :api,
          opts: { stripe_context: context, "Stripe-Request-Trigger": "event=#{id}" }
        )
      end
      attr_reader :related_object
    end

    # Occurs whenever a refund requires additional action to complete.
    class V1RefundRequiresActionEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.refund.requires_action"
      end

      attr_reader :related_object

      # Retrieves the Refund related to this EventNotification from the Stripe API. Makes an API request on every call.
      def fetch_related_object
        resp = @client.raw_request(
          :get,
          related_object.url,
          opts: { stripe_context: context, "Stripe-Request-Trigger": "event=#{id}" },
          usage: ["fetch_related_object"]
        )
        @client.deserialize(resp.http_body, api_mode: Util.get_api_mode(related_object.url))
      end
    end
  end
end
