# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module TestHelpers
    module Issuing
      class AuthorizationService < StripeService
        # Capture an Authorization in a sandbox.
        def capture(authorization, params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::TestHelpers::Issuing::AuthorizationCaptureParams.coerce_params(params)
          end

          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/capture", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Create an Authorization in a sandbox.
        def create(params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::TestHelpers::Issuing::AuthorizationCreateParams.coerce_params(params)
          end

          request(
            method: :post,
            path: "/v1/test_helpers/issuing/authorizations",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Expire an Authorization in a sandbox.
        def expire(authorization, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/expire", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Finalize the amount on an Authorization prior to capture, when the initial authorization was for an estimated amount.
        def finalize_amount(authorization, params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::TestHelpers::Issuing::AuthorizationFinalizeAmountParams.coerce_params(params)
          end

          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/finalize_amount", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Increment an Authorization in a sandbox.
        def increment(authorization, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/increment", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Respond to a fraud challenge on an Issuing Authorization in a sandbox, simulating either a confirmation of fraud or a correction of legitimacy.
        def respond(authorization, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/fraud_challenges/respond", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Reverse an Authorization in a sandbox.
        def reverse(authorization, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/reverse", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end
      end
    end
  end
end
