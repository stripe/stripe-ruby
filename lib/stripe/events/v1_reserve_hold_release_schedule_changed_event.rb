# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs when the release schedule for a reserve hold changes.
    class V1ReserveHoldReleaseScheduleChangedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.reserve.hold.release_schedule_changed"
      end
    end

    # Occurs when the release schedule for a reserve hold changes.
    class V1ReserveHoldReleaseScheduleChangedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.reserve.hold.release_schedule_changed"
      end
    end
  end
end
