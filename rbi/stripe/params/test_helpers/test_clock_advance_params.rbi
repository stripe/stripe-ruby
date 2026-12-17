# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module TestHelpers
    class TestClockAdvanceParams < ::Stripe::RequestParams
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # The time to advance the test clock. Must be after the test clock's current frozen time. Cannot be more than two intervals in the future from the shortest subscription in this test clock. If the test clock has no subscriptions, subscription schedules or other objects that bill on a recurring interval, it cannot be more than six years (72 months) in the future.
      sig { returns(Integer) }
      def frozen_time; end
      sig { params(_frozen_time: Integer).returns(Integer) }
      def frozen_time=(_frozen_time); end
      sig { params(expand: T.nilable(T::Array[String]), frozen_time: Integer).void }
      def initialize(expand: nil, frozen_time: nil); end
    end
  end
end