# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Reserve
    # A ReserveHold holds a portion of an account's funds until it's released. Stripe or the account's platform can create a ReserveHold directly, and a ReservePlan creates ReserveHolds automatically from incoming Charges.
    class Hold < APIResource
      extend Stripe::APIOperations::List

      OBJECT_NAME = "reserve.hold"
      def self.object_name
        "reserve.hold"
      end

      class ReleaseDetail < ::Stripe::StripeObject
        # The amount released by the ReserveRelease from this ReserveHold. A positive integer representing how much is released in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :amount
        # The ReserveRelease which released funds from this ReserveHold (e.g., resrel_123).
        attr_reader :reserve_release

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class ReleaseSchedule < ::Stripe::StripeObject
        # The time after which the ReserveHold is requested to be released.
        attr_reader :release_after
        # The time at which the ReserveHold is scheduled to be released, automatically set to midnight UTC of the day after `release_after`.
        attr_reader :scheduled_release

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Amount reserved. A positive integer representing how much is reserved in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
      attr_reader :amount
      # Amount in cents that can be released from this ReserveHold
      attr_reader :amount_releasable
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Indicates which party created this ReserveHold.
      attr_reader :created_by
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # The balance destination to which the reserved funds are sent.
      attr_reader :destination
      # Unique identifier for the object.
      attr_reader :id
      # Whether there are any funds available to release on this ReserveHold. Note that if the ReserveHold is in the process of being released, this could be false, even though the funds haven't been fully released yet.
      attr_reader :is_releasable
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      attr_reader :metadata
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # The reason for the ReserveHold.
      attr_reader :reason
      # List of ReserveReleases and the amounts released from this ReserveHold.
      attr_reader :release_details
      # Attribute for field release_schedule
      attr_reader :release_schedule
      # The ReservePlan which produced this ReserveHold (i.e., resplan_123)
      attr_reader :reserve_plan
      # The Charge which funded this ReserveHold (e.g., ch_123)
      attr_reader :source_charge
      # Which source balance type this ReserveHold reserves funds from. One of `bank_account`, `card`, or `fpx`.
      attr_reader :source_type

      # Returns a list of ReserveHolds on your account or on one of your connected accounts. The ReserveHolds are returned in sorted order, with the most recent ReserveHolds appearing first.
      def self.list(params = {}, opts = {})
        request_stripe_object(method: :get, path: "/v1/reserve/holds", params: params, opts: opts)
      end

      def self.inner_class_types
        @inner_class_types = { release_details: ReleaseDetail, release_schedule: ReleaseSchedule }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
