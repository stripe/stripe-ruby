# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever an external account's default_for_currency value changes.
    class V1AccountExternalAccountDefaultForCurrencyChangedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.account.external_account.default_for_currency_changed"
      end
    end

    # Occurs whenever an external account's default_for_currency value changes.
    class V1AccountExternalAccountDefaultForCurrencyChangedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.account.external_account.default_for_currency_changed"
      end
    end
  end
end
