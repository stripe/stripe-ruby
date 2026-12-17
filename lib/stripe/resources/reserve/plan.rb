# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Reserve
    # ReservePlans are used to automatically place holds on a merchant's funds until the plan expires. It takes a portion of each incoming Charge (including those resulting from a Transfer from a platform account).
    class Plan < APIResource
      extend Stripe::APIOperations::List

      OBJECT_NAME = "reserve.plan"
      def self.object_name
        "reserve.plan"
      end

      class FixedRelease < ::Stripe::StripeObject
        # The time after which all reserved funds are requested for release.
        attr_reader :release_after
        # The time at which reserved funds are scheduled for release, automatically set to midnight UTC of the day after `release_after`.
        attr_reader :scheduled_release

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class ManualRelease < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class RollingRelease < ::Stripe::StripeObject
        # The number of days to reserve funds before releasing.
        attr_reader :days_after_charge
        # The number of days after a payment's `fulfillment_date` to reserve funds before releasing them. The hold releases at midnight UTC that many days after the fulfillment date. Charges without a `fulfillment_date` use `days_after_charge`.
        attr_reader :days_after_fulfillment
        # The time at which the ReservePlan expires.
        attr_reader :expires_on

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # The amount, in the smallest unit of the plan's currency, at or above which the plan pauses collection. Stripe compares the threshold with the amount in the plan's destination balance in that currency. The plan stays `active` and resumes collection when the balance falls below the threshold. Omitted if no threshold is set. The plan may briefly collect above the threshold while the collection status update propagates.
      attr_reader :collection_threshold
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Indicates which party created this ReservePlan.
      attr_reader :created_by
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). An unset currency indicates that the plan applies to all currencies.
      attr_reader :currency
      # The balance destination to which the reserved funds are sent.
      attr_reader :destination
      # Time at which the ReservePlan was disabled.
      attr_reader :disabled_at
      # Attribute for field fixed_release
      attr_reader :fixed_release
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # Attribute for field manual_release
      attr_reader :manual_release
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      attr_reader :metadata
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # The percent of each Charge to reserve.
      attr_reader :percent
      # Attribute for field rolling_release
      attr_reader :rolling_release
      # The current status of the ReservePlan. The ReservePlan only affects charges if it is `active`.
      attr_reader :status
      # The type of the ReservePlan.
      attr_reader :type

      # Returns a list of ReservePlans on your account or on one of your connected accounts. The ReservePlans are returned in sorted order, with the most recent ReservePlans appearing first.
      def self.list(params = {}, opts = {})
        request_stripe_object(method: :get, path: "/v1/reserve/plans", params: params, opts: opts)
      end

      def self.inner_class_types
        @inner_class_types = {
          fixed_release: FixedRelease,
          manual_release: ManualRelease,
          rolling_release: RollingRelease,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
