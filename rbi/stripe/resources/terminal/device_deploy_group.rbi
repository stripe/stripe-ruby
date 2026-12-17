# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    # A device deploy group represents the deployable device assets for a set of readers with the same device type at a particular location.
    class DeviceDeployGroup < APIResource
      class PreferredDeviceAssets < ::Stripe::StripeObject
        class AndroidApk < ::Stripe::StripeObject
          # ID of the DeviceAsset for the app that launches automatically when the device starts
          sig { returns(T.nilable(String)) }
          def default_launch_app; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Preferred Android APK device assets
        sig { returns(AndroidApk) }
        def android_apk; end
        def self.inner_class_types
          @inner_class_types = {android_apk: AndroidApk}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # List of compatible device types for this deploy group
      sig { returns(T::Array[String]) }
      def compatible_device_types; end
      # Number of devices served assets from this device deploy group within the last 24 hours.
      sig { returns(Integer) }
      def connected_devices_last_24_hours_count; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # A list of device asset versions currently in this device deploy group
      sig { returns(T::Array[T.any(String, ::Stripe::Terminal::DeviceAssetVersion)]) }
      def current_device_asset_versions; end
      # Always true for a deleted object
      sig { returns(T.nilable(T::Boolean)) }
      def deleted; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # Whether or not this is the default device deploy group
      sig { returns(T::Boolean) }
      def is_default; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Name of this device deploy group
      sig { returns(String) }
      def name; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # Preferred device assets to use for the deployment
      sig { returns(PreferredDeviceAssets) }
      def preferred_device_assets; end
      # Number of devices assigned to this device deploy group.
      sig { returns(Integer) }
      def total_device_count; end
      # Creates a new DeviceDeployGroup object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceDeployGroupCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def self.create(params = {}, opts = {}); end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      sig {
        params(device_deploy_group: String, params: T.any(::Stripe::Terminal::DeviceDeployGroupDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def self.delete(device_deploy_group, params = {}, opts = {}); end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceDeployGroupDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def delete(params = {}, opts = {}); end

      # Returns a list of DeviceDeployGroup objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceDeployGroupListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Updates a new DeviceDeployGroup object.
      sig {
        params(device_deploy_group: String, params: T.any(::Stripe::Terminal::DeviceDeployGroupUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def self.update(device_deploy_group, params = {}, opts = {}); end
    end
  end
end