# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      class ExtensionListParams < ::Stripe::RequestParams
        # Only return Extensions implementing this interface.
        attr_accessor :interface_id
        # Maximum number of results to return, from 1 to 100. Defaults to 10.
        attr_accessor :limit

        def initialize(interface_id: nil, limit: nil)
          @interface_id = interface_id
          @limit = limit
        end
      end
    end
  end
end
