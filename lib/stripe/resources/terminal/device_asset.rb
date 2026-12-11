# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    # A DeviceAsset includes metadata to define an asset class for a device.
    class DeviceAsset < APIResource
      extend Stripe::APIOperations::Create
      extend Stripe::APIOperations::List

      OBJECT_NAME = "terminal.device_asset"
      def self.object_name
        "terminal.device_asset"
      end

      class AndroidApk < ::Stripe::StripeObject
        # Package name of this Android APK
        attr_reader :package_name

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field android_apk
      attr_reader :android_apk
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # Name of this device asset
      attr_reader :name
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Status of this device asset
      attr_reader :status
      # Type of this device asset
      attr_reader :type

      # Archives a DeviceAsset object.
      def archive(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/archive", { device_asset: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Archives a DeviceAsset object.
      def self.archive(device_asset, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/archive", { device_asset: CGI.escape(device_asset) }),
          params: params,
          opts: opts
        )
      end

      # Creates a new DeviceAsset object.
      def self.create(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: "/v1/terminal/device_assets",
          params: params,
          opts: opts
        )
      end

      # Returns a list of DeviceAsset objects.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/terminal/device_assets",
          params: params,
          opts: opts
        )
      end

      # Unarchives a DeviceAsset object.
      def unarchive(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/unarchive", { device_asset: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Unarchives a DeviceAsset object.
      def self.unarchive(device_asset, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/unarchive", { device_asset: CGI.escape(device_asset) }),
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = { android_apk: AndroidApk }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
