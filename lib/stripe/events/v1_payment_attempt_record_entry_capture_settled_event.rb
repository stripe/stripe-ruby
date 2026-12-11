# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt's capture settles.
    class V1PaymentAttemptRecordEntryCaptureSettledEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.capture_settled"
      end
    end

    # Occurs whenever a payment attempt's capture settles.
    class V1PaymentAttemptRecordEntryCaptureSettledEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.capture_settled"
      end
    end
  end
end
