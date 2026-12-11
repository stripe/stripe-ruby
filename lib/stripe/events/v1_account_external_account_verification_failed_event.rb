# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever an external account's verification fails.
    class V1AccountExternalAccountVerificationFailedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.account.external_account.verification_failed"
      end
    end

    # Occurs whenever an external account's verification fails.
    class V1AccountExternalAccountVerificationFailedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.account.external_account.verification_failed"
      end
    end
  end
end
