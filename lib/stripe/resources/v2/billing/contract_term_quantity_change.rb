# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      # A quantity change records the number of units of a licensed `recurring_price` term from a point in time. For example,
      # if a customer starts with 50 seats and later adds 10 seats, the term has two quantity changes: 50 from the term's
      # start, and 60 from the time that the customer added the seats.
      class ContractTermQuantityChange < APIResource
        OBJECT_NAME = "v2.billing.contract_term_quantity_change"
        def self.object_name
          "v2.billing.contract_term_quantity_change"
        end

        # The ID of the contract that the term belongs to.
        attr_reader :contract
        # Time at which the quantity change was created.
        attr_reader :created
        # The time from which `quantity` applies.
        attr_reader :effective_at
        # Unique identifier for the quantity change.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # The number of units from `effective_at`, as a decimal string. For example, `"60"` for 60 seats.
        attr_reader :quantity
        # The ID of the `recurring_price` term that the quantity change belongs to.
        attr_reader :term

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = { quantity: :decimal_string }
        end
      end
    end
  end
end
