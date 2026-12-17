# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      class ContractRetrieveParams < ::Stripe::RequestParams
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        attr_accessor :include

        def initialize(include: nil)
          @include = include
        end
      end
    end
  end
end
