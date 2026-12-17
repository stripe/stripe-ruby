# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    # A DeviceAsset includes metadata to define an asset class for a device.
    class DeviceAsset < APIResource
      class AndroidApk < ::Stripe::StripeObject
        # Package name of this Android APK
        sig { returns(String) }
        def package_name; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field android_apk
      sig { returns(T.nilable(AndroidApk)) }
      def android_apk; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Name of this device asset
      sig { returns(String) }
      def name; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # Status of this device asset
      sig { returns(String) }
      def status; end
      # Type of this device asset
      sig { returns(String) }
      def type; end
      # Archives a DeviceAsset object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def archive(params = {}, opts = {}); end

      # Archives a DeviceAsset object.
      sig {
        params(device_asset: String, params: T.any(::Stripe::Terminal::DeviceAssetArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def self.archive(device_asset, params = {}, opts = {}); end

      # Creates a new DeviceAsset object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def self.create(params = {}, opts = {}); end

      # Returns a list of DeviceAsset objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Unarchives a DeviceAsset object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def unarchive(params = {}, opts = {}); end

      # Unarchives a DeviceAsset object.
      sig {
        params(device_asset: String, params: T.any(::Stripe::Terminal::DeviceAssetUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def self.unarchive(device_asset, params = {}, opts = {}); end
    end
  end
end