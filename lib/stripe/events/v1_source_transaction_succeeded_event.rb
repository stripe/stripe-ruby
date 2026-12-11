# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a source transaction is confirmed.
    class V1SourceTransactionSucceededEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.source.transaction.succeeded"
      end
    end

    # Occurs whenever a source transaction is confirmed.
    class V1SourceTransactionSucceededEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.source.transaction.succeeded"
      end
    end
  end
end
