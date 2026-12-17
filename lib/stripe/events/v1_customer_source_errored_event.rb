# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a bank account attached to a customer enters an errored state after a failed payout.
    class V1CustomerSourceErroredEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.customer.source.errored"
      end
    end

    # Occurs whenever a bank account attached to a customer enters an errored state after a failed payout.
    class V1CustomerSourceErroredEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.customer.source.errored"
      end
    end
  end
end
