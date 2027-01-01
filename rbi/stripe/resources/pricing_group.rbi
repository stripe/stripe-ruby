# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # A platform-owned group of accounts that inherit a pricing configuration.
  class PricingGroup < APIResource
    # Name of the group. Default groups are named Default.
    sig { returns(String) }
    def display_name; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Product pricing governed by this group.
    sig { returns(String) }
    def pricing_type; end
    # ID of the pricing configuration assigned to this group. Null if no configuration is assigned or its ID is unavailable.
    sig { returns(T.nilable(String)) }
    def profile_config; end
    # Kind of pricing group.
    sig { returns(String) }
    def type; end
  end
end