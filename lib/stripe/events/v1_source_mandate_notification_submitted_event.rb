# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs whenever a mandate notification is successfully submitted.
    class V1SourceMandateNotificationSubmittedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.source.mandate_notification.submitted"
      end
    end

    # Occurs whenever a mandate notification is successfully submitted.
    class V1SourceMandateNotificationSubmittedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.source.mandate_notification.submitted"
      end
    end
  end
end
