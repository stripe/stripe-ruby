# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever an external account is errored.
    class V1AccountExternalAccountErroredEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.account.external_account.errored"
      end
    end

    # Occurs whenever an external account is errored.
    class V1AccountExternalAccountErroredEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.account.external_account.errored"
      end
    end
  end
end
