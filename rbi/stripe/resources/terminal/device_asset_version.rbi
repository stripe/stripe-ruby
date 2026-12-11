# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    # A DeviceAssetVersion defines a unique version of a DeviceAsset.
    class DeviceAssetVersion < APIResource
      class AndroidApk < ::Stripe::StripeObject
        class AppReview < ::Stripe::StripeObject
          # Optional instructions and test credentials for the app reviewer to complete review
          sig { returns(T.nilable(String)) }
          def instructions; end
          # Current P2PE compliance status.
          sig { returns(String) }
          def p2pe_compliance_status; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field app_review
        sig { returns(AppReview) }
        def app_review; end
        # Positive integer used to determine whether one version is more recent than another, with higher numbers indicating more recent versions
        sig { returns(T.nilable(Integer)) }
        def version_code; end
        # String version number shown to users
        sig { returns(T.nilable(String)) }
        def version_name; end
        def self.inner_class_types
          @inner_class_types = {app_review: AppReview}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field android_apk
      sig { returns(T.nilable(AndroidApk)) }
      def android_apk; end
      # List of compatible device types for this object
      sig { returns(T::Array[String]) }
      def compatible_device_types; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # ID of this object's DeviceAsset
      sig { returns(String) }
      def device_asset; end
      # ID of the File containing the APK used to create this DeviceAssetVersion.
      sig { returns(T.nilable(String)) }
      def file; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # The status of this device asset version.
      sig { returns(String) }
      def status; end
      # The asset type of the File object used when creating this object
      sig { returns(String) }
      def type; end
      # Archives a DeviceAssetVersion object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def archive(params = {}, opts = {}); end

      # Archives a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def self.archive(device_asset_version, params = {}, opts = {}); end

      # Creates a new DeviceAssetVersion object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def self.create(params = {}, opts = {}); end

      # Returns a list of DeviceAssetVersion objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Unarchives a DeviceAssetVersion object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def unarchive(params = {}, opts = {}); end

      # Unarchives a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def self.unarchive(device_asset_version, params = {}, opts = {}); end

      # Update a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def self.update(device_asset_version, params = {}, opts = {}); end
    end
  end
end