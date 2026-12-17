# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Billing
    module Analytics
      # A billing meter usage object represents an aggregated view of a customer's billing meter events within a specified timeframe.
      class MeterUsage < SingletonAPIResource
        # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value.
        sig { returns(String) }
        def object; end
        # The timestamp to indicate data freshness, measured in seconds since the Unix epoch.
        sig { returns(Integer) }
        def refreshed_at; end
        # Attribute for field rows
        sig { returns(::Stripe::ListObject) }
        def rows; end
      end
    end
  end
end