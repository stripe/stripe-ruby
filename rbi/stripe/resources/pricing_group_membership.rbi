# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # A connected account's effective pricing groups.
  class PricingGroupMembership < APIResource
    # Effective instant payouts pricing group. Null for custom pricing or when no default group exists.
    sig { returns(T.nilable(T.any(String, ::Stripe::PricingGroup))) }
    def instant_payouts_pricing_group; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Effective payments pricing group. Null for custom pricing or when no default group exists.
    sig { returns(T.nilable(T.any(String, ::Stripe::PricingGroup))) }
    def payments_pricing_group; end
  end
end