# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Accounts
        class MergeCreateParams < ::Stripe::RequestParams
          class Source < ::Stripe::RequestParams
            # ID of the [Customer](https://docs.stripe.com/api/customers/object). Required when `source.type` is `customer`.
            sig { returns(T.nilable(String)) }
            def customer; end
            sig { params(_customer: T.nilable(String)).returns(T.nilable(String)) }
            def customer=(_customer); end
            # The type of source resource to merge.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig { params(customer: T.nilable(String), type: String).void }
            def initialize(customer: nil, type: nil); end
          end
          # Whether to fill `null` fields on the target Account with corresponding values from the source when those fields would otherwise cause a conflict.
          # If `true`, Stripe uses the source values, which may change the status of capabilities on the target Account.
          # If `false`, Stripe reports those conflicts instead. Defaults to `false` for a new merge.
          # If omitted when resubmitting a failed merge, Stripe uses the previously set value.
          sig { returns(T.nilable(T::Boolean)) }
          def populate_null_target_fields_from_source; end
          sig {
            params(_populate_null_target_fields_from_source: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean))
           }
          def populate_null_target_fields_from_source=(
            _populate_null_target_fields_from_source
          ); end
          # The source resource to merge onto the target Account.
          sig { returns(::Stripe::V2::Core::Accounts::MergeCreateParams::Source) }
          def source; end
          sig {
            params(_source: ::Stripe::V2::Core::Accounts::MergeCreateParams::Source).returns(::Stripe::V2::Core::Accounts::MergeCreateParams::Source)
           }
          def source=(_source); end
          sig {
            params(populate_null_target_fields_from_source: T.nilable(T::Boolean), source: ::Stripe::V2::Core::Accounts::MergeCreateParams::Source).void
           }
          def initialize(populate_null_target_fields_from_source: nil, source: nil); end
        end
      end
    end
  end
end