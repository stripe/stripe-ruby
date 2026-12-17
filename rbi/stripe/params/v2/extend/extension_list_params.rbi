# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      class ExtensionListParams < ::Stripe::RequestParams
        # Only return Extensions implementing this interface.
        sig { returns(T.nilable(String)) }
        def interface_id; end
        sig { params(_interface_id: T.nilable(String)).returns(T.nilable(String)) }
        def interface_id=(_interface_id); end
        # Maximum number of results to return, from 1 to 100. Defaults to 10.
        sig { returns(T.nilable(Integer)) }
        def limit; end
        sig { params(_limit: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def limit=(_limit); end
        sig { params(interface_id: T.nilable(String), limit: T.nilable(Integer)).void }
        def initialize(interface_id: nil, limit: nil); end
      end
    end
  end
end