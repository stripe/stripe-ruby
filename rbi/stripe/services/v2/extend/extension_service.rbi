# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      class ExtensionService < StripeService
        attr_reader :versions
        # List Extensions visible to the target account. Optionally filter by interface.
        sig {
          params(params: T.any(::Stripe::V2::Extend::ExtensionListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
         }
        def list(params = {}, opts = {}); end

        # Retrieve the current details of an Extension visible to the target account.
        sig {
          params(extension_id: String, params: T.any(::Stripe::V2::Extend::ExtensionRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Extend::Extension)
         }
        def retrieve(extension_id, params = {}, opts = {}); end
      end
    end
  end
end