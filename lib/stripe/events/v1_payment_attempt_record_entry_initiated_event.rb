# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is initiated.
    class V1PaymentAttemptRecordEntryInitiatedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.initiated"
      end
    end

    # Occurs whenever a payment attempt is initiated.
    class V1PaymentAttemptRecordEntryInitiatedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.initiated"
      end
    end
  end
end
