# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeployPlanService < StripeService
      # Moving DeployPlan to activated state.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanActivateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def activate(deploy_plan, params = {}, opts = {}); end

      # Advancing progress DeployPlan object to next rollout stage.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanAdvanceParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def advance(deploy_plan, params = {}, opts = {}); end

      # Creates a new DeployPlan object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def create(params = {}, opts = {}); end

      # Returns a list of DeployPlan objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list(params = {}, opts = {}); end

      # Moving DeployPlan to paused state.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanPauseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def pause(deploy_plan, params = {}, opts = {}); end

      # Retrieve a DeployPlan object.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def retrieve(deploy_plan, params = {}, opts = {}); end
    end
  end
end