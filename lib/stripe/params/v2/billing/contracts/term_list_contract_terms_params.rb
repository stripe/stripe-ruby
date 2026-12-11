# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      module Contracts
        class TermListContractTermsParams < ::Stripe::RequestParams
          # The maximum number of terms to return on one page.
          attr_accessor :limit
          # Only return terms of this type, for example `pricing_override`.
          attr_accessor :type

          def initialize(limit: nil, type: nil)
            @limit = limit
            @type = type
          end
        end
      end
    end
  end
end
