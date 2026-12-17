# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever an external account is added as a payout method.
    class V1AccountExternalAccountPayoutMethodAddedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.account.external_account.payout_method_added"
      end
    end

    # Occurs whenever an external account is added as a payout method.
    class V1AccountExternalAccountPayoutMethodAddedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.account.external_account.payout_method_added"
      end
    end
  end
end
