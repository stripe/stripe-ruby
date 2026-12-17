# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Reserve
    # ReservePlans are used to automatically place holds on a merchant's funds until the plan expires. It takes a portion of each incoming Charge (including those resulting from a Transfer from a platform account).
    class Plan < APIResource
      class FixedRelease < ::Stripe::StripeObject
        # The time after which all reserved funds are requested for release.
        sig { returns(Integer) }
        def release_after; end
        # The time at which reserved funds are scheduled for release, automatically set to midnight UTC of the day after `release_after`.
        sig { returns(Integer) }
        def scheduled_release; end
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
        sig { returns(Integer) }
        def days_after_charge; end
        # The number of days after a payment's `fulfillment_date` to reserve funds before releasing them. The hold releases at midnight UTC that many days after the fulfillment date. Charges without a `fulfillment_date` use `days_after_charge`.
        sig { returns(T.nilable(Integer)) }
        def days_after_fulfillment; end
        # The time at which the ReservePlan expires.
        sig { returns(T.nilable(Integer)) }
        def expires_on; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # The amount, in the smallest unit of the plan's currency, at or above which the plan pauses collection. Stripe compares the threshold with the amount in the plan's destination balance in that currency. The plan stays `active` and resumes collection when the balance falls below the threshold. Omitted if no threshold is set. The plan may briefly collect above the threshold while the collection status update propagates.
      sig { returns(T.nilable(Integer)) }
      def collection_threshold; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Indicates which party created this ReservePlan.
      sig { returns(String) }
      def created_by; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). An unset currency indicates that the plan applies to all currencies.
      sig { returns(T.nilable(String)) }
      def currency; end
      # The balance destination to which the reserved funds are sent.
      sig { returns(String) }
      def destination; end
      # Time at which the ReservePlan was disabled.
      sig { returns(T.nilable(Integer)) }
      def disabled_at; end
      # Attribute for field fixed_release
      sig { returns(T.nilable(FixedRelease)) }
      def fixed_release; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Attribute for field manual_release
      sig { returns(T.nilable(ManualRelease)) }
      def manual_release; end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def metadata; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # The percent of each Charge to reserve.
      sig { returns(Integer) }
      def percent; end
      # Attribute for field rolling_release
      sig { returns(T.nilable(RollingRelease)) }
      def rolling_release; end
      # The current status of the ReservePlan. The ReservePlan only affects charges if it is `active`.
      sig { returns(String) }
      def status; end
      # The type of the ReservePlan.
      sig { returns(String) }
      def type; end
      # Returns a list of ReservePlans on your account or on one of your connected accounts. The ReservePlans are returned in sorted order, with the most recent ReservePlans appearing first.
      sig {
        params(params: T.any(::Stripe::Reserve::PlanListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end
    end
  end
end