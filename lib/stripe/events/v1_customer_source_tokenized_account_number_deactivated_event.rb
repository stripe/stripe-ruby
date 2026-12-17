# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a bank account's tokenized account number attached to a customer is deactivated.
    class V1CustomerSourceTokenizedAccountNumberDeactivatedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.customer.source.tokenized_account_number_deactivated"
      end
    end

    # Occurs whenever a bank account's tokenized account number attached to a customer is deactivated.
    class V1CustomerSourceTokenizedAccountNumberDeactivatedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.customer.source.tokenized_account_number_deactivated"
      end
    end
  end
end
