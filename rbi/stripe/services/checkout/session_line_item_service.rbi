# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Checkout
    class SessionLineItemService < StripeService
      # When retrieving a Checkout Session, expanding line_items includes only the first 10 items. Check has_more and use this endpoint to retrieve the remaining items with pagination.
      sig {
        params(session: String, params: T.any(::Stripe::Checkout::SessionLineItemListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list(session, params = {}, opts = {}); end
    end
  end
end