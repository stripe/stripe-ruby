# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      class ContractListParams < ::Stripe::RequestParams
        # Only return contracts for this customer, for example `cus_123`.
        attr_accessor :customer
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        attr_accessor :include
        # The maximum number of contracts to return on one page.
        attr_accessor :limit

        def initialize(customer: nil, include: nil, limit: nil)
          @customer = customer
          @include = include
          @limit = limit
        end
      end
    end
  end
end
