# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt reaches guaranteed status.
    class V1PaymentAttemptRecordEntryGuaranteedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.guaranteed"
      end
    end

    # Occurs whenever a payment attempt reaches guaranteed status.
    class V1PaymentAttemptRecordEntryGuaranteedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.guaranteed"
      end
    end
  end
end
