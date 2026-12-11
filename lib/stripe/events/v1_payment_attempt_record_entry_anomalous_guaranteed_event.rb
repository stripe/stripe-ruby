# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is marked anomalously guaranteed.
    class V1PaymentAttemptRecordEntryAnomalousGuaranteedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.anomalous_guaranteed"
      end
    end

    # Occurs whenever a payment attempt is marked anomalously guaranteed.
    class V1PaymentAttemptRecordEntryAnomalousGuaranteedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.anomalous_guaranteed"
      end
    end
  end
end
