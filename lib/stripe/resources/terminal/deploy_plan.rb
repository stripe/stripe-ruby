# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    # A DeployPlan includes deployment instructions and to-be-deployed assets for a given deploy group.
    class DeployPlan < APIResource
      extend Stripe::APIOperations::Create
      extend Stripe::APIOperations::List

      OBJECT_NAME = "terminal.deploy_plan"
      def self.object_name
        "terminal.deploy_plan"
      end

      class ActivatedRolloutStage < ::Stripe::StripeObject
        # Time at which the rollout stage completed. Measured in seconds since the Unix epoch.
        attr_reader :completed_at
        # Total number of devices in deploy group checking for updates since this stage was activated
        attr_reader :connected_device_count
        # Total number of devices served for this deploy plan
        attr_reader :cumulative_served_device_count
        # Percent value of stage from rollout plan
        attr_reader :rollout_percent
        # Total number of devices in deploy group served updates from this deploy plan since the stage was activated
        attr_reader :served_device_count
        # Time at which the rollout stage started. Measured in seconds since the Unix epoch.
        attr_reader :started_at

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class CurrentRolloutStage < ::Stripe::StripeObject
        # Time at which the rollout stage completed. Measured in seconds since the Unix epoch.
        attr_reader :completed_at
        # Total number of devices in deploy group checking for updates since this stage was activated
        attr_reader :connected_device_count
        # Total number of devices served for this deploy plan
        attr_reader :cumulative_served_device_count
        # Percent value of stage from rollout plan
        attr_reader :rollout_percent
        # Total number of devices in deploy group served updates from this deploy plan since the stage was activated
        attr_reader :served_device_count
        # Time at which the rollout stage started. Measured in seconds since the Unix epoch.
        attr_reader :started_at

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class InstallDeployStatus < ::Stripe::StripeObject
        class Progress < ::Stripe::StripeObject
          # The number of devices on which the asset version was successfully installed.
          attr_reader :applied
          # The number of devices on which the asset version failed to install.
          attr_reader :error
          # The number of devices that have not yet checked the Terminal backend for updates.
          attr_reader :pending
          # The number of devices to which the asset version has been served.
          attr_reader :served

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Device asset version id this status associated to
        attr_reader :device_asset_version
        # Attribute for field progress
        attr_reader :progress

        def self.inner_class_types
          @inner_class_types = { progress: Progress }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class MandatoryUpdateConfiguration < ::Stripe::StripeObject
        class Deferred < ::Stripe::StripeObject
          # A timestamp (measured in seconds since the Unix epoch) representing when the updates should be enforced.
          attr_reader :mandatory_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Configuration for updates that become mandatory at a specified future time.
        attr_reader :deferred
        # Configuration for updates that become mandatory immediately.
        attr_reader :immediate
        # Configuration for updates that never become mandatory.
        attr_reader :never
        # The type of mandatory update configuration.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = { deferred: Deferred }
        end

        def self.field_remappings
          @field_remappings = {}
        end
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

      class UninstallDeployStatus < ::Stripe::StripeObject
        class Progress < ::Stripe::StripeObject
          # The number of devices on which the asset was successfully uninstalled.
          attr_reader :applied
          # The number of devices on which the asset failed to uninstall.
          attr_reader :error
          # The number of devices that have not yet checked the Terminal backend for the asset uninstallation request.
          attr_reader :pending
          # The number of devices to which the asset uninstallation request has been served.
          attr_reader :served

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Device asset id this status associated to
        attr_reader :device_asset
        # Attribute for field progress
        attr_reader :progress

        def self.inner_class_types
          @inner_class_types = { progress: Progress }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # List of activated rollout stages and device counts. For non-progressive plans, `rollout_percent` defaults to `100` and device counts default to `0`. `0` means the count is unavailable, not that no devices checked for or received updates. To see device counts by stage for your next deployment, create a new plan with progressive rollout.
      attr_reader :activated_rollout_stages
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Rollout state info
      attr_reader :current_rollout_stage
      # Detailed explanation about changes brought by this deploy plan
      attr_reader :description
      # A list of IDs of DeviceAssetVersion objects to install.
      attr_reader :device_asset_versions_to_install
      # A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
      attr_reader :device_assets_to_uninstall
      # The ID of DeviceDeployGroup this deploy plan points to
      attr_reader :device_deploy_group
      # Unique identifier for the object.
      attr_reader :id
      # Aggregate installation status for each DeviceAssetVersion in this deploy plan. Defaults to an empty array when stats are unavailable.
      attr_reader :install_deploy_statuses
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # Mandatory update configuration for a deploy plan.
      attr_reader :mandatory_update_configuration
      # Brief explanation about changes brought by this deploy plan
      attr_reader :name
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Preferred device assets to use for the deployment
      attr_reader :preferred_device_assets
      # List of stages in percentages which deploy plan should follow
      attr_reader :rollout_percentages
      # The current status of the deploy plan.
      attr_reader :status
      # Total device count affected by this deploy plan. Defaults to 0 when stats are unavailable.
      attr_reader :total_device_count
      # Aggregate uninstallation status for each DeviceAsset in this deploy plan. Defaults to an empty array when stats are unavailable.
      attr_reader :uninstall_deploy_statuses

      # Moving DeployPlan to activated state.
      def activate(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/activate", { deploy_plan: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Moving DeployPlan to activated state.
      def self.activate(deploy_plan, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/activate", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts
        )
      end

      # Advancing progress DeployPlan object to next rollout stage.
      def advance(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/advance", { deploy_plan: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Advancing progress DeployPlan object to next rollout stage.
      def self.advance(deploy_plan, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/advance", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts
        )
      end

      # Creates a new DeployPlan object.
      def self.create(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: "/v1/terminal/deploy_plans",
          params: params,
          opts: opts
        )
      end

      # Returns a list of DeployPlan objects.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/terminal/deploy_plans",
          params: params,
          opts: opts
        )
      end

      # Moving DeployPlan to paused state.
      def pause(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/pause", { deploy_plan: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Moving DeployPlan to paused state.
      def self.pause(deploy_plan, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/terminal/deploy_plans/%<deploy_plan>s/pause", { deploy_plan: CGI.escape(deploy_plan) }),
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = {
          activated_rollout_stages: ActivatedRolloutStage,
          current_rollout_stage: CurrentRolloutStage,
          install_deploy_statuses: InstallDeployStatus,
          mandatory_update_configuration: MandatoryUpdateConfiguration,
          preferred_device_assets: PreferredDeviceAssets,
          uninstall_deploy_statuses: UninstallDeployStatus,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
