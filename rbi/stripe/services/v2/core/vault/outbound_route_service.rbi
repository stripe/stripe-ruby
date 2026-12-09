# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Vault
        class OutboundRouteService < StripeService
          # Creates an outbound route.
          sig {
            params(params: T.any(::Stripe::V2::Core::Vault::OutboundRouteCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Vault::OutboundRoute)
           }
          def create(params = {}, opts = {}); end

          # Deletes an outbound route.
          sig {
            params(id: String, params: T.any(::Stripe::V2::Core::Vault::OutboundRouteDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::DeletedObject)
           }
          def delete(id, params = {}, opts = {}); end

          # Lists a page of the account's outbound routes.
          sig {
            params(params: T.any(::Stripe::V2::Core::Vault::OutboundRouteListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
           }
          def list(params = {}, opts = {}); end

          # Retrieves an outbound route by its resource ID.
          sig {
            params(id: String, params: T.any(::Stripe::V2::Core::Vault::OutboundRouteRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Vault::OutboundRoute)
           }
          def retrieve(id, params = {}, opts = {}); end

          # Updates an outbound route. Omitted fields remain unchanged.
          sig {
            params(id: String, params: T.any(::Stripe::V2::Core::Vault::OutboundRouteUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Vault::OutboundRoute)
           }
          def update(id, params = {}, opts = {}); end
        end
      end
    end
  end
end