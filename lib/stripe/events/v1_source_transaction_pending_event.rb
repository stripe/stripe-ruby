# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a source transaction is received in pending state.
    class V1SourceTransactionPendingEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.source.transaction.pending"
      end
    end

    # Occurs whenever a source transaction is received in pending state.
    class V1SourceTransactionPendingEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.source.transaction.pending"
      end
    end
  end
end
