# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      # A quantity change records the number of units of a licensed `recurring_price` term from a point in time. For example,
      # if a customer starts with 50 seats and later adds 10 seats, the term has two quantity changes: 50 from the term's
      # start, and 60 from the time that the customer added the seats.
      class ContractTermQuantityChange < APIResource
        # The ID of the contract that the term belongs to.
        sig { returns(String) }
        def contract; end
        # Time at which the quantity change was created.
        sig { returns(String) }
        def created; end
        # The time from which `quantity` applies.
        sig { returns(String) }
        def effective_at; end
        # Unique identifier for the quantity change.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The number of units from `effective_at`, as a decimal string. For example, `"60"` for 60 seats.
        sig { returns(BigDecimal) }
        def quantity; end
        # The ID of the `recurring_price` term that the quantity change belongs to.
        sig { returns(String) }
        def term; end
      end
    end
  end
end