# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      module Contracts
        module Terms
          class QuantityChangeService < StripeService
            # Returns the quantity history of a `recurring_price` term that uses a licensed (per-seat) price.
            # Each entry shows a quantity and the time it takes effect, ordered by `effective_at`. For example, a term that
            # started with 50 seats and later grew to 60 seats has two entries.
            sig {
              params(contract_id: String, term: String, params: T.any(::Stripe::V2::Billing::Contracts::Terms::QuantityChangeListContractTermQuantityChangesParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
             }
            def list_contract_term_quantity_changes(contract_id, term, params = {}, opts = {}); end
          end
        end
      end
    end
  end
end