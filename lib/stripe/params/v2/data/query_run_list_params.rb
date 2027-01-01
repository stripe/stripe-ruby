# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Data
      class QueryRunListParams < ::Stripe::RequestParams
        class Created < ::Stripe::RequestParams
          # Only return runs created after this time.
          attr_accessor :gt
          # Only return runs created at or after this time.
          attr_accessor :gte
          # Only return runs created before this time.
          attr_accessor :lt
          # Only return runs created at or before this time.
          attr_accessor :lte

          def initialize(gt: nil, gte: nil, lt: nil, lte: nil)
            @gt = gt
            @gte = gte
            @lt = lt
            @lte = lte
          end
        end
        # If supplied, only return query runs created within this time range.
        attr_accessor :created
        # Any optional includes (see [include-dependent response values](https://docs.stripe.com/api-includable-response-values)).
        attr_accessor :include
        # The maximum number of results per page. Defaults to 10. Maximum is 100.
        attr_accessor :limit
        # If supplied, only return query runs that have any of these statuses.
        attr_accessor :statuses

        def initialize(created: nil, include: nil, limit: nil, statuses: nil)
          @created = created
          @include = include
          @limit = limit
          @statuses = statuses
        end
      end
    end
  end
end
