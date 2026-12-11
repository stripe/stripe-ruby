# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is authenticated.
    class V1PaymentAttemptRecordEntryAuthenticatedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.authenticated"
      end
    end

    # Occurs whenever a payment attempt is authenticated.
    class V1PaymentAttemptRecordEntryAuthenticatedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.authenticated"
      end
    end
  end
end
