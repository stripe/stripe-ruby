# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module TestHelpers
    module Issuing
      class DisputeService < StripeService
        # Test helper: closes an Issuing dispute in a sandbox as won or lost.
        def close(dispute, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/close", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Test helper: overrides the grant_deadline and revocable_after timestamps on an Issuing dispute's provisional credit in a sandbox, allowing tests to simulate timer-driven status transitions without waiting for real regulatory deadlines to pass.
        def provisional_credit(dispute, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/provisional_credit", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Test helper: populates network_lifecycle.dispute_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def simulate_network_lifecycle_dispute_response(dispute, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_dispute_response", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes in the collaboration flow.
        def simulate_network_lifecycle_pre_arbitration_response(dispute, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_response", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_submission on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def simulate_network_lifecycle_pre_arbitration_submission(dispute, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_submission", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end
      end
    end
  end
end
