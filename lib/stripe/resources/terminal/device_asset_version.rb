# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    # A DeviceAssetVersion defines a unique version of a DeviceAsset.
    class DeviceAssetVersion < APIResource
      OBJECT_NAME = "terminal.device_asset_version"
      def self.object_name
        "terminal.device_asset_version"
      end

      class AndroidApk < ::Stripe::StripeObject
        class AppReview < ::Stripe::StripeObject
          # Optional instructions and test credentials for the app reviewer to complete review
          attr_reader :instructions
          # Current P2PE compliance status.
          attr_reader :p2pe_compliance_status

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field app_review
        attr_reader :app_review
        # Positive integer used to determine whether one version is more recent than another, with higher numbers indicating more recent versions
        attr_reader :version_code
        # String version number shown to users
        attr_reader :version_name

        def self.inner_class_types
          @inner_class_types = { app_review: AppReview }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field android_apk
      attr_reader :android_apk
      # List of compatible device types for this object
      attr_reader :compatible_device_types
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # ID of this object's DeviceAsset
      attr_reader :device_asset
      # ID of the File containing the APK used to create this DeviceAssetVersion.
      attr_reader :file
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # The status of this device asset version.
      attr_reader :status
      # The asset type of the File object used when creating this object
      attr_reader :type

      def self.inner_class_types
        @inner_class_types = { android_apk: AndroidApk }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
