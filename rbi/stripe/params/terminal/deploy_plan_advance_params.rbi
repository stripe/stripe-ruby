# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeployPlanAdvanceParams < ::Stripe::RequestParams
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # Rollout percentage to which the deploy plan should advance.
      sig { returns(Integer) }
      def target_rollout_percentage; end
      sig { params(_target_rollout_percentage: Integer).returns(Integer) }
      def target_rollout_percentage=(_target_rollout_percentage); end
      sig { params(expand: T.nilable(T::Array[String]), target_rollout_percentage: Integer).void }
      def initialize(expand: nil, target_rollout_percentage: nil); end
    end
  end
end