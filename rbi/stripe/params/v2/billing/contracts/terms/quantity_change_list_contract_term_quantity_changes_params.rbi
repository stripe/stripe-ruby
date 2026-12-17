# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      module Contracts
        module Terms
          class QuantityChangeListContractTermQuantityChangesParams < ::Stripe::RequestParams
            # The maximum number of quantity changes to return on one page.
            sig { returns(T.nilable(Integer)) }
            def limit; end
            sig { params(_limit: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def limit=(_limit); end
            sig { params(limit: T.nilable(Integer)).void }
            def initialize(limit: nil); end
          end
        end
      end
    end
  end
end