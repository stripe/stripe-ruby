# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is refunded.
    class V1PaymentAttemptRecordEntryRefundedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.refunded"
      end
    end

    # Occurs whenever a payment attempt is refunded.
    class V1PaymentAttemptRecordEntryRefundedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.refunded"
      end
    end
  end
end
