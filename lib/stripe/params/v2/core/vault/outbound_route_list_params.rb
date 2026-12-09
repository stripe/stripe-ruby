# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Vault
        class OutboundRouteListParams < ::Stripe::RequestParams
          # The maximum number of routes to return.
          attr_accessor :limit

          def initialize(limit: nil)
            @limit = limit
          end
        end
      end
    end
  end
end
