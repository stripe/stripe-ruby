# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module TestHelpers
    module Issuing
      class DisputeService < StripeService
        # Test helper: closes an Issuing dispute in a sandbox as won or lost.
        sig {
          params(dispute: String, params: T.any(::Stripe::TestHelpers::Issuing::DisputeCloseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Dispute)
         }
        def close(dispute, params = {}, opts = {}); end

        # Test helper: overrides the grant_deadline and revocable_after timestamps on an Issuing dispute's provisional credit in a sandbox, allowing tests to simulate timer-driven status transitions without waiting for real regulatory deadlines to pass.
        sig {
          params(dispute: String, params: T.any(::Stripe::TestHelpers::Issuing::DisputeProvisionalCreditParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Dispute)
         }
        def provisional_credit(dispute, params = {}, opts = {}); end

        # Test helper: populates network_lifecycle.dispute_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        sig {
          params(dispute: String, params: T.any(::Stripe::TestHelpers::Issuing::DisputeSimulateNetworkLifecycleDisputeResponseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Dispute)
         }
        def simulate_network_lifecycle_dispute_response(dispute, params = {}, opts = {}); end

        # Test helper: populates network_lifecycle.pre_arbitration_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes in the collaboration flow.
        sig {
          params(dispute: String, params: T.any(::Stripe::TestHelpers::Issuing::DisputeSimulateNetworkLifecyclePreArbitrationResponseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Dispute)
         }
        def simulate_network_lifecycle_pre_arbitration_response(
          dispute,
          params = {},
          opts = {}
        ); end

        # Test helper: populates network_lifecycle.pre_arbitration_submission on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        sig {
          params(dispute: String, params: T.any(::Stripe::TestHelpers::Issuing::DisputeSimulateNetworkLifecyclePreArbitrationSubmissionParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Dispute)
         }
        def simulate_network_lifecycle_pre_arbitration_submission(
          dispute,
          params = {},
          opts = {}
        ); end
      end
    end
  end
end