# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceAssetVersionCreateParams < ::Stripe::RequestParams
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
      sig { returns(T.nilable(::Stripe::Terminal::DeviceAssetVersionCreateParams::AppReview)) }
      def app_review; end
      sig {
        params(_app_review: T.nilable(::Stripe::Terminal::DeviceAssetVersionCreateParams::AppReview)).returns(T.nilable(::Stripe::Terminal::DeviceAssetVersionCreateParams::AppReview))
       }
      def app_review=(_app_review); end
      # List of compatible device types for this object
      sig { returns(T::Array[String]) }
      def compatible_device_types; end
      sig { params(_compatible_device_types: T::Array[String]).returns(T::Array[String]) }
      def compatible_device_types=(_compatible_device_types); end
      # ID of this object's DeviceAsset
      sig { returns(String) }
      def device_asset; end
      sig { params(_device_asset: String).returns(String) }
      def device_asset=(_device_asset); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # ID of File object used to create this object
      sig { returns(String) }
      def file; end
      sig { params(_file: String).returns(String) }
      def file=(_file); end
      sig {
        params(app_review: T.nilable(::Stripe::Terminal::DeviceAssetVersionCreateParams::AppReview), compatible_device_types: T::Array[String], device_asset: String, expand: T.nilable(T::Array[String]), file: String).void
       }
      def initialize(
        app_review: nil,
        compatible_device_types: nil,
        device_asset: nil,
        expand: nil,
        file: nil
      ); end
    end
  end
end