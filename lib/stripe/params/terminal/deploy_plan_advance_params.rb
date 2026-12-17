# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeployPlanAdvanceParams < ::Stripe::RequestParams
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # Rollout percentage to which the deploy plan should advance.
      attr_accessor :target_rollout_percentage

      def initialize(expand: nil, target_rollout_percentage: nil)
        @expand = expand
        @target_rollout_percentage = target_rollout_percentage
      end
    end
  end
end
