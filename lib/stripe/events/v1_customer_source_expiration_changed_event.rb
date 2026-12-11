# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a card attached to a customer has its expiration date updated.
    class V1CustomerSourceExpirationChangedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.customer.source.expiration_changed"
      end
    end

    # Occurs whenever a card attached to a customer has its expiration date updated.
    class V1CustomerSourceExpirationChangedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.customer.source.expiration_changed"
      end
    end
  end
end
