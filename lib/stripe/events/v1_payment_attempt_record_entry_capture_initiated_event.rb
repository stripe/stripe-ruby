# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever capture of a payment attempt is initiated.
    class V1PaymentAttemptRecordEntryCaptureInitiatedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.capture_initiated"
      end
    end

    # Occurs whenever capture of a payment attempt is initiated.
    class V1PaymentAttemptRecordEntryCaptureInitiatedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.capture_initiated"
      end
    end
  end
end
