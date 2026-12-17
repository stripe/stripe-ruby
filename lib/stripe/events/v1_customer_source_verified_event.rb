# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a bank account attached to a customer passes full verification.
    class V1CustomerSourceVerifiedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.customer.source.verified"
      end
    end

    # Occurs whenever a bank account attached to a customer passes full verification.
    class V1CustomerSourceVerifiedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.customer.source.verified"
      end
    end
  end
end
