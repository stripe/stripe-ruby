# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      module Contracts
        module Terms
          class QuantityChangeService < StripeService
            # Returns the quantity history of a `recurring_price` term that uses a licensed (per-seat) price.
            # Each entry shows a quantity and the time it takes effect, ordered by `effective_at`. For example, a term that
            # started with 50 seats and later grew to 60 seats has two entries.
            def list_contract_term_quantity_changes(contract_id, term, params = {}, opts = {})
              request(
                method: :get,
                path: format("/v2/billing/contracts/%<contract_id>s/terms/%<term>s/quantity_changes", { contract_id: CGI.escape(contract_id), term: CGI.escape(term) }),
                params: params,
                opts: opts,
                base_address: :api
              )
            end
          end
        end
      end
    end
  end
end
