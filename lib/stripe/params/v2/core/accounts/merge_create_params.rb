# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Accounts
        class MergeCreateParams < ::Stripe::RequestParams
          class Source < ::Stripe::RequestParams
            # ID of the [Customer](https://docs.stripe.com/api/customers/object). Required when `source.type` is `customer`.
            attr_accessor :customer
            # The type of source resource to merge.
            attr_accessor :type

            def initialize(customer: nil, type: nil)
              @customer = customer
              @type = type
            end
          end
          # Whether to fill `null` fields on the target Account with corresponding values from the source when those fields would otherwise cause a conflict.
          # If `true`, Stripe uses the source values, which may change the status of capabilities on the target Account.
          # If `false`, Stripe reports those conflicts instead. Defaults to `false` for a new merge.
          # If omitted when resubmitting a failed merge, Stripe uses the previously set value.
          attr_accessor :populate_null_target_fields_from_source
          # The source resource to merge onto the target Account.
          attr_accessor :source

          def initialize(populate_null_target_fields_from_source: nil, source: nil)
            @populate_null_target_fields_from_source = populate_null_target_fields_from_source
            @source = source
          end
        end
      end
    end
  end
end
