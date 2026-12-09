# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  class PricingExperimentService < StripeService
    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    sig {
      params(id: String, params: T.any(::Stripe::PricingExperimentResolveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::PricingExperimentAssignment)
     }
    def resolve(id, params = {}, opts = {}); end

    # Retrieves a pricing experiment, including its status, end time, and variants.
    sig {
      params(id: String, params: T.any(::Stripe::PricingExperimentRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::PricingExperiment)
     }
    def retrieve(id, params = {}, opts = {}); end
  end
end