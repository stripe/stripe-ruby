# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      class ExtensionService < StripeService
        attr_reader :versions

        def initialize(requestor)
          super
          @versions = Stripe::V2::Extend::Extensions::VersionService.new(@requestor)
        end

        # List Extensions visible to the target account. Optionally filter by interface.
        def list(params = {}, opts = {})
          request(
            method: :get,
            path: "/v2/extend/extensions",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Retrieve the current details of an Extension visible to the target account.
        def retrieve(extension_id, params = {}, opts = {})
          request(
            method: :get,
            path: format("/v2/extend/extensions/%<extension_id>s", { extension_id: CGI.escape(extension_id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end
      end
    end
  end
end
