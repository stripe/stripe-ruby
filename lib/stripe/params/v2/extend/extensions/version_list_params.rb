# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      module Extensions
        class VersionListParams < ::Stripe::RequestParams
          # Maximum number of results to return, from 1 to 100. Defaults to 10.
          attr_accessor :limit

          def initialize(limit: nil)
            @limit = limit
          end
        end
      end
    end
  end
end
