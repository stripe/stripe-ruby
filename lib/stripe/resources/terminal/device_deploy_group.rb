# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    # A device deploy group represents the deployable device assets for a set of readers with the same device type at a particular location.
    class DeviceDeployGroup < APIResource
      extend Stripe::APIOperations::Create
      include Stripe::APIOperations::Delete
      extend Stripe::APIOperations::List
      include Stripe::APIOperations::Save

      OBJECT_NAME = "terminal.device_deploy_group"
      def self.object_name
        "terminal.device_deploy_group"
      end

      class PreferredDeviceAssets < ::Stripe::StripeObject
        class AndroidApk < ::Stripe::StripeObject
          # ID of the DeviceAsset for the app that launches automatically when the device starts
          attr_reader :default_launch_app

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Preferred Android APK device assets
        attr_reader :android_apk

        def self.inner_class_types
          @inner_class_types = { android_apk: AndroidApk }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # List of compatible device types for this deploy group
      attr_reader :compatible_device_types
      # Number of devices served assets from this device deploy group within the last 24 hours.
      attr_reader :connected_devices_last_24_hours_count
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # A list of device asset versions currently in this device deploy group
      attr_reader :current_device_asset_versions
      # Always true for a deleted object
      attr_reader :deleted
      # Unique identifier for the object.
      attr_reader :id
      # Whether or not this is the default device deploy group
      attr_reader :is_default
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # Name of this device deploy group
      attr_reader :name
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Preferred device assets to use for the deployment
      attr_reader :preferred_device_assets
      # Number of devices assigned to this device deploy group.
      attr_reader :total_device_count

      # Creates a new DeviceDeployGroup object.
      def self.create(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: "/v1/terminal/device_deploy_groups",
          params: params,
          opts: opts
        )
      end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      def self.delete(device_deploy_group, params = {}, opts = {})
        request_stripe_object(
          method: :delete,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(device_deploy_group) }),
          params: params,
          opts: opts
        )
      end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      def delete(params = {}, opts = {})
        request_stripe_object(
          method: :delete,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Returns a list of DeviceDeployGroup objects.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/terminal/device_deploy_groups",
          params: params,
          opts: opts
        )
      end

      # Updates a new DeviceDeployGroup object.
      def self.update(device_deploy_group, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(device_deploy_group) }),
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = { preferred_device_assets: PreferredDeviceAssets }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
