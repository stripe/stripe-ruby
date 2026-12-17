# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceAssetVersionUpdateParams < ::Stripe::RequestParams
      class AppReview < ::Stripe::RequestParams
        # Optional instructions and test credentials for the app reviewer to complete review
        sig { returns(T.nilable(String)) }
        def instructions; end
        sig { params(_instructions: T.nilable(String)).returns(T.nilable(String)) }
        def instructions=(_instructions); end
        sig { params(instructions: T.nilable(String)).void }
        def initialize(instructions: nil); end
      end
      # Field that contains app review related data
      sig { returns(T.nilable(::Stripe::Terminal::DeviceAssetVersionUpdateParams::AppReview)) }
      def app_review; end
      sig {
        params(_app_review: T.nilable(::Stripe::Terminal::DeviceAssetVersionUpdateParams::AppReview)).returns(T.nilable(::Stripe::Terminal::DeviceAssetVersionUpdateParams::AppReview))
       }
      def app_review=(_app_review); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      sig {
        params(app_review: T.nilable(::Stripe::Terminal::DeviceAssetVersionUpdateParams::AppReview), expand: T.nilable(T::Array[String])).void
       }
      def initialize(app_review: nil, expand: nil); end
    end
  end
end