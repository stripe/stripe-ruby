# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeployPlanService < StripeService
      # Moving DeployPlan to activated state.
      def activate(deploy_plan, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/activate", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Advancing progress DeployPlan object to next rollout stage.
      def advance(deploy_plan, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/advance", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Creates a new DeployPlan object.
      def create(params = {}, opts = {})
        request(
          method: :post,
          path: "/v1/terminal/deploy_plans",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Returns a list of DeployPlan objects.
      def list(params = {}, opts = {})
        request(
          method: :get,
          path: "/v1/terminal/deploy_plans",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Moving DeployPlan to paused state.
      def pause(deploy_plan, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/pause", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Retrieve a DeployPlan object.
      def retrieve(deploy_plan, params = {}, opts = {})
        request(
          method: :get,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end
    end
  end
end
