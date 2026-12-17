# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceAssetCreateParams < ::Stripe::RequestParams
      class AndroidApk < ::Stripe::RequestParams
        # The app's Android application ID. Must contain at least two dot-separated segments, each starting with an ASCII letter and containing only ASCII letters, digits, or underscores. Must be 95 characters or fewer.
        sig { returns(String) }
        def package_name; end
        sig { params(_package_name: String).returns(String) }
        def package_name=(_package_name); end
        sig { params(package_name: String).void }
        def initialize(package_name: nil); end
      end
      # Metadata about the DeviceAsset if the type is android_apk
      sig { returns(T.nilable(::Stripe::Terminal::DeviceAssetCreateParams::AndroidApk)) }
      def android_apk; end
      sig {
        params(_android_apk: T.nilable(::Stripe::Terminal::DeviceAssetCreateParams::AndroidApk)).returns(T.nilable(::Stripe::Terminal::DeviceAssetCreateParams::AndroidApk))
       }
      def android_apk=(_android_apk); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # Name of this DeviceAsset
      sig { returns(String) }
      def name; end
      sig { params(_name: String).returns(String) }
      def name=(_name); end
      # Type of this DeviceAsset
      sig { returns(String) }
      def type; end
      sig { params(_type: String).returns(String) }
      def type=(_type); end
      sig {
        params(android_apk: T.nilable(::Stripe::Terminal::DeviceAssetCreateParams::AndroidApk), expand: T.nilable(T::Array[String]), name: String, type: String).void
       }
      def initialize(android_apk: nil, expand: nil, name: nil, type: nil); end
    end
  end
end