# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a payment attempt is authorized.
    class V1PaymentAttemptRecordEntryAuthorizedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.payment_attempt_record_entry.authorized"
      end
    end

    # Occurs whenever a payment attempt is authorized.
    class V1PaymentAttemptRecordEntryAuthorizedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.payment_attempt_record_entry.authorized"
      end
    end
  end
end
