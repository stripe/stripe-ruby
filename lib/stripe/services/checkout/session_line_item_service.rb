# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Checkout
    class SessionLineItemService < StripeService
      # When retrieving a Checkout Session, expanding line_items includes only the first 10 items. Check has_more and use this endpoint to retrieve the remaining items with pagination.
      def list(session, params = {}, opts = {})
        request(
          method: :get,
          path: format("/v1/checkout/sessions/%<session>s/line_items", { session: CGI.escape(session) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end
    end
  end
end
