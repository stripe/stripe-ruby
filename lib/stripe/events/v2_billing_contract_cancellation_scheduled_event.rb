# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs when cancellation of a Contract is scheduled or rescheduled for a future timestamp.
    # Not emitted for immediate cancellation, failed scheduling, or `draft` Contracts.
    class V2BillingContractCancellationScheduledEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v2.billing.contract.cancellation_scheduled"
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

    # Occurs when cancellation of a Contract is scheduled or rescheduled for a future timestamp.
    # Not emitted for immediate cancellation, failed scheduling, or `draft` Contracts.
    class V2BillingContractCancellationScheduledEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v2.billing.contract.cancellation_scheduled"
      end

      attr_reader :related_object

      # Retrieves the Contract related to this EventNotification from the Stripe API. Makes an API request on every call.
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
