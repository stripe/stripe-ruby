# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever an external account's tokenized account number is deactivated.
    class V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.account.external_account.tokenized_account_number_deactivated"
      end
    end

    # Occurs whenever an external account's tokenized account number is deactivated.
    class V1AccountExternalAccountTokenizedAccountNumberDeactivatedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.account.external_account.tokenized_account_number_deactivated"
      end
    end
  end
end
