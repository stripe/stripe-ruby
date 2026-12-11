# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a source mandate notification is created in pending state.
    class V1SourceMandateNotificationPendingEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.source.mandate_notification.pending"
      end
    end

    # Occurs whenever a source mandate notification is created in pending state.
    class V1SourceMandateNotificationPendingEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.source.mandate_notification.pending"
      end
    end
  end
end
