# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Vault
        class OutboundRouteService < StripeService
          # Creates an outbound route.
          def create(params = {}, opts = {})
            request(
              method: :post,
              path: "/v2/core/vault/outbound_routes",
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Deletes an outbound route.
          def delete(id, params = {}, opts = {})
            request(
              method: :delete,
              path: format("/v2/core/vault/outbound_routes/%<id>s", { id: CGI.escape(id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Lists a page of the account's outbound routes.
          def list(params = {}, opts = {})
            request(
              method: :get,
              path: "/v2/core/vault/outbound_routes",
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Retrieves an outbound route by its resource ID.
          def retrieve(id, params = {}, opts = {})
            request(
              method: :get,
              path: format("/v2/core/vault/outbound_routes/%<id>s", { id: CGI.escape(id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Updates an outbound route. Omitted fields remain unchanged.
          def update(id, params = {}, opts = {})
            request(
              method: :post,
              path: format("/v2/core/vault/outbound_routes/%<id>s", { id: CGI.escape(id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end
        end
      end
    end
  end
end
