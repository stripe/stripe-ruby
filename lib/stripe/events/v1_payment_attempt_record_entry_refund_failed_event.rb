# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a refund against a payment attempt fails.
    class V1PaymentAttemptRecordEntryRefundFailedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.refund_failed"
      end
    end

    # Occurs whenever a refund against a payment attempt fails.
    class V1PaymentAttemptRecordEntryRefundFailedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.refund_failed"
      end
    end
  end
end
