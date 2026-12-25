# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # A platform-owned group of accounts that inherit a pricing configuration.
  class PricingGroup < APIResource
    OBJECT_NAME = "pricing_group"
    def self.object_name
      "pricing_group"
    end

    # Name of the group. Default groups are named Default.
    attr_reader :display_name
    # Unique identifier for the object.
    attr_reader :id
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    attr_reader :livemode
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # Product pricing governed by this group.
    attr_reader :pricing_type
    # ID of the pricing configuration assigned to this group. Null if no configuration is assigned or its ID is unavailable.
    attr_reader :profile_config
    # Kind of pricing group.
    attr_reader :type

    def self.inner_class_types
      @inner_class_types = {}
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
