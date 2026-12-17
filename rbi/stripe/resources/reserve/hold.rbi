# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Reserve
    # A ReserveHold holds a portion of an account's funds until it's released. Stripe or the account's platform can create a ReserveHold directly, and a ReservePlan creates ReserveHolds automatically from incoming Charges.
    class Hold < APIResource
      class ReleaseDetail < ::Stripe::StripeObject
        # The amount released by the ReserveRelease from this ReserveHold. A positive integer representing how much is released in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        sig { returns(Integer) }
        def amount; end
        # The ReserveRelease which released funds from this ReserveHold (e.g., resrel_123).
        sig { returns(String) }
        def reserve_release; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ReleaseSchedule < ::Stripe::StripeObject
        # The time after which the ReserveHold is requested to be released.
        sig { returns(T.nilable(Integer)) }
        def release_after; end
        # The time at which the ReserveHold is scheduled to be released, automatically set to midnight UTC of the day after `release_after`.
        sig { returns(T.nilable(Integer)) }
        def scheduled_release; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Amount reserved. A positive integer representing how much is reserved in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
      sig { returns(Integer) }
      def amount; end
      # Amount in cents that can be released from this ReserveHold
      sig { returns(T.nilable(Integer)) }
      def amount_releasable; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Indicates which party created this ReserveHold.
      sig { returns(String) }
      def created_by; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # The balance destination to which the reserved funds are sent.
      sig { returns(String) }
      def destination; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # Whether there are any funds available to release on this ReserveHold. Note that if the ReserveHold is in the process of being released, this could be false, even though the funds haven't been fully released yet.
      sig { returns(T.nilable(T::Boolean)) }
      def is_releasable; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def metadata; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # The reason for the ReserveHold.
      sig { returns(String) }
      def reason; end
      # List of ReserveReleases and the amounts released from this ReserveHold.
      sig { returns(T.nilable(T::Array[ReleaseDetail])) }
      def release_details; end
      # Attribute for field release_schedule
      sig { returns(ReleaseSchedule) }
      def release_schedule; end
      # The ReservePlan which produced this ReserveHold (i.e., resplan_123)
      sig { returns(T.nilable(T.any(String, ::Stripe::Reserve::Plan))) }
      def reserve_plan; end
      # The Charge which funded this ReserveHold (e.g., ch_123)
      sig { returns(T.nilable(T.any(String, ::Stripe::Charge))) }
      def source_charge; end
      # Which source balance type this ReserveHold reserves funds from. One of `bank_account`, `card`, or `fpx`.
      sig { returns(String) }
      def source_type; end
      # Returns a list of ReserveHolds on your account or on one of your connected accounts. The ReserveHolds are returned in sorted order, with the most recent ReserveHolds appearing first.
      sig {
        params(params: T.any(::Stripe::Reserve::HoldListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end
    end
  end
end