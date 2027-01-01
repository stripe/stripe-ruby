# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # A connected account's effective pricing groups.
  class PricingGroupMembership < APIResource
    OBJECT_NAME = "pricing_group_membership"
    def self.object_name
      "pricing_group_membership"
    end

    # Effective instant payouts pricing group. Null for custom pricing or when no default group exists.
    attr_reader :instant_payouts_pricing_group
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    attr_reader :livemode
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # Effective payments pricing group. Null for custom pricing or when no default group exists.
    attr_reader :payments_pricing_group

    def self.inner_class_types
      @inner_class_types = {}
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
