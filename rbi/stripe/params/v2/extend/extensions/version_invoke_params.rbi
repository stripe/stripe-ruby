# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      module Extensions
        class VersionInvokeParams < ::Stripe::RequestParams
          # Input to pass to the invoke method. Must satisfy the version's input schema.
          sig { returns(T.nilable(T::Hash[String, T.untyped])) }
          def input; end
          sig {
            params(_input: T.nilable(T::Hash[String, T.untyped])).returns(T.nilable(T::Hash[String, T.untyped]))
           }
          def input=(_input); end
          sig { params(input: T.nilable(T::Hash[String, T.untyped])).void }
          def initialize(input: nil); end
        end
      end
    end
  end
end