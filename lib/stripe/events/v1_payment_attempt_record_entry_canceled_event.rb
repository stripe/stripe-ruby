# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is canceled.
    class V1PaymentAttemptRecordEntryCanceledEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.canceled"
      end
    end

    # Occurs whenever a payment attempt is canceled.
    class V1PaymentAttemptRecordEntryCanceledEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.canceled"
      end
    end
  end
end
