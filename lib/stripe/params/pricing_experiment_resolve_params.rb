# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class PricingExperimentResolveParams < ::Stripe::RequestParams
    # Specifies which fields in the response should be expanded.
    attr_accessor :expand
    # A stable, opaque identifier for the visitor, such as a first-party cookie value. Don't send direct
    # identifiers such as email addresses. Stripe stores only a keyed hash scoped to your account, mode and this
    # experiment, and never returns the value.
    attr_accessor :visitor

    def initialize(expand: nil, visitor: nil)
      @expand = expand
      @visitor = visitor
    end
  end
end
