# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class PricingExperimentService < StripeService
    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    def resolve(id, params = {}, opts = {})
      request(
        method: :post,
        path: format("/v1/pricing_experiments/%<id>s/resolve", { id: CGI.escape(id) }),
        params: params,
        opts: opts,
        base_address: :api
      )
    end

    # Retrieves a pricing experiment, including its status, end time, and variants.
    def retrieve(id, params = {}, opts = {})
      request(
        method: :get,
        path: format("/v1/pricing_experiments/%<id>s", { id: CGI.escape(id) }),
        params: params,
        opts: opts,
        base_address: :api
      )
    end
  end
end
