# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs when the reserve percentage per charge on a reserve plan changes.
    class V1ReservePlanPercentChangedEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v1.reserve.plan.percent_changed"
      end
    end

    # Occurs when the reserve percentage per charge on a reserve plan changes.
    class V1ReservePlanPercentChangedEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v1.reserve.plan.percent_changed"
      end
    end
  end
end
