# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module TestHelpers
    module Issuing
      class AuthorizationService < StripeService
        # Capture an Authorization in a sandbox.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationCaptureParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def capture(authorization, params = {}, opts = {}); end

        # Create an Authorization in a sandbox.
        sig {
          params(params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def create(params = {}, opts = {}); end

        # Expire an Authorization in a sandbox.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationExpireParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def expire(authorization, params = {}, opts = {}); end

        # Finalize the amount on an Authorization prior to capture, when the initial authorization was for an estimated amount.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationFinalizeAmountParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def finalize_amount(authorization, params = {}, opts = {}); end

        # Increment an Authorization in a sandbox.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationIncrementParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def increment(authorization, params = {}, opts = {}); end

        # Respond to a fraud challenge on an Issuing Authorization in a sandbox, simulating either a confirmation of fraud or a correction of legitimacy.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationRespondParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def respond(authorization, params = {}, opts = {}); end

        # Reverse an Authorization in a sandbox.
        sig {
          params(authorization: String, params: T.any(::Stripe::TestHelpers::Issuing::AuthorizationReverseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Authorization)
         }
        def reverse(authorization, params = {}, opts = {}); end
      end
    end
  end
end