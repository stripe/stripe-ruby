# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeployPlanCreateParams < ::Stripe::RequestParams
      class MandatoryUpdateConfiguration < ::Stripe::RequestParams
        class Deferred < ::Stripe::RequestParams
          # A timestamp (measured in seconds since the Unix epoch) representing when the updates should be enforced.
          attr_accessor :mandatory_at

          def initialize(mandatory_at: nil)
            @mandatory_at = mandatory_at
          end
        end

        class Immediate < ::Stripe::RequestParams; end
        class Never < ::Stripe::RequestParams; end
        # Configuration for updates that become mandatory at a specified future time.
        attr_accessor :deferred
        # Configuration for updates that become mandatory immediately.
        attr_accessor :immediate
        # Configuration for updates that never become mandatory.
        attr_accessor :never
        # The type of mandatory update configuration.
        attr_accessor :type

        def initialize(deferred: nil, immediate: nil, never: nil, type: nil)
          @deferred = deferred
          @immediate = immediate
          @never = never
          @type = type
        end
      end

      class PreferredDeviceAssets < ::Stripe::RequestParams
        class AndroidApk < ::Stripe::RequestParams
          # ID of the DeviceAsset for the app that launches automatically when the device starts
          attr_accessor :default_launch_app

          def initialize(default_launch_app: nil)
            @default_launch_app = default_launch_app
          end
        end
        # Preferred Android APK device assets
        attr_accessor :android_apk

        def initialize(android_apk: nil)
          @android_apk = android_apk
        end
      end
      # Detailed explanation about changes introduced in the deploy plan
      attr_accessor :description
      # A list of IDs of DeviceAssetVersion objects to install.
      attr_accessor :device_asset_versions_to_install
      # A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
      attr_accessor :device_assets_to_uninstall
      # The ID of DeviceDeployGroup to deploy asset versions to
      attr_accessor :device_deploy_group
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # An object representing when updates should be enforced. Set `type` to `immediate`, `deferred`, or `never`.
      attr_accessor :mandatory_update_configuration
      # Brief explanation about changes introduced in the deploy plan
      attr_accessor :name
      # Preferred device assets to use for the deployment
      attr_accessor :preferred_device_assets
      # Percentages that deploy plan should go through during rollout
      attr_accessor :rollout_percentages

      def initialize(
        description: nil,
        device_asset_versions_to_install: nil,
        device_assets_to_uninstall: nil,
        device_deploy_group: nil,
        expand: nil,
        mandatory_update_configuration: nil,
        name: nil,
        preferred_device_assets: nil,
        rollout_percentages: nil
      )
        @description = description
        @device_asset_versions_to_install = device_asset_versions_to_install
        @device_assets_to_uninstall = device_assets_to_uninstall
        @device_deploy_group = device_deploy_group
        @expand = expand
        @mandatory_update_configuration = mandatory_update_configuration
        @name = name
        @preferred_device_assets = preferred_device_assets
        @rollout_percentages = rollout_percentages
      end
    end
  end
end
