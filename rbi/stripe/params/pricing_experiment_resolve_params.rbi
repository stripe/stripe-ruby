# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  class PricingExperimentResolveParams < ::Stripe::RequestParams
    # Specifies which fields in the response should be expanded.
    sig { returns(T.nilable(T::Array[String])) }
    def expand; end
    sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
    def expand=(_expand); end
    # A stable, opaque identifier for the visitor, such as a first-party cookie value. Don't send direct
    # identifiers such as email addresses. Stripe stores only a keyed hash scoped to your account, mode and this
    # experiment, and never returns the value.
    sig { returns(String) }
    def visitor; end
    sig { params(_visitor: String).returns(String) }
    def visitor=(_visitor); end
    sig { params(expand: T.nilable(T::Array[String]), visitor: String).void }
    def initialize(expand: nil, visitor: nil); end
  end
end