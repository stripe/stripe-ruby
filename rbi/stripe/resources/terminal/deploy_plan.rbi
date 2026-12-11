# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    # A DeployPlan includes deployment instructions and to-be-deployed assets for a given deploy group.
    class DeployPlan < APIResource
      class ActivatedRolloutStage < ::Stripe::StripeObject
        # Time at which the rollout stage completed. Measured in seconds since the Unix epoch.
        sig { returns(T.nilable(Integer)) }
        def completed_at; end
        # Total number of devices in deploy group checking for updates since this stage was activated
        sig { returns(Integer) }
        def connected_device_count; end
        # Total number of devices served for this deploy plan
        sig { returns(Integer) }
        def cumulative_served_device_count; end
        # Percent value of stage from rollout plan
        sig { returns(Integer) }
        def rollout_percent; end
        # Total number of devices in deploy group served updates from this deploy plan since the stage was activated
        sig { returns(Integer) }
        def served_device_count; end
        # Time at which the rollout stage started. Measured in seconds since the Unix epoch.
        sig { returns(Integer) }
        def started_at; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CurrentRolloutStage < ::Stripe::StripeObject
        # Time at which the rollout stage completed. Measured in seconds since the Unix epoch.
        sig { returns(T.nilable(Integer)) }
        def completed_at; end
        # Total number of devices in deploy group checking for updates since this stage was activated
        sig { returns(Integer) }
        def connected_device_count; end
        # Total number of devices served for this deploy plan
        sig { returns(Integer) }
        def cumulative_served_device_count; end
        # Percent value of stage from rollout plan
        sig { returns(Integer) }
        def rollout_percent; end
        # Total number of devices in deploy group served updates from this deploy plan since the stage was activated
        sig { returns(Integer) }
        def served_device_count; end
        # Time at which the rollout stage started. Measured in seconds since the Unix epoch.
        sig { returns(Integer) }
        def started_at; end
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
          sig { returns(Integer) }
          def applied; end
          # The number of devices on which the asset version failed to install.
          sig { returns(Integer) }
          def error; end
          # The number of devices that have not yet checked the Terminal backend for updates.
          sig { returns(Integer) }
          def pending; end
          # The number of devices to which the asset version has been served.
          sig { returns(Integer) }
          def served; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Device asset version id this status associated to
        sig { returns(String) }
        def device_asset_version; end
        # Attribute for field progress
        sig { returns(Progress) }
        def progress; end
        def self.inner_class_types
          @inner_class_types = {progress: Progress}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class MandatoryUpdateConfiguration < ::Stripe::StripeObject
        class Deferred < ::Stripe::StripeObject
          # A timestamp (measured in seconds since the Unix epoch) representing when the updates should be enforced.
          sig { returns(Integer) }
          def mandatory_at; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Configuration for updates that become mandatory at a specified future time.
        sig { returns(T.nilable(Deferred)) }
        def deferred; end
        # Configuration for updates that become mandatory immediately.
        sig { returns(T.nilable(T::Hash[String, T.untyped])) }
        def immediate; end
        # Configuration for updates that never become mandatory.
        sig { returns(T.nilable(T::Hash[String, T.untyped])) }
        def never; end
        # The type of mandatory update configuration.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {deferred: Deferred}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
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
      class UninstallDeployStatus < ::Stripe::StripeObject
        class Progress < ::Stripe::StripeObject
          # The number of devices on which the asset was successfully uninstalled.
          sig { returns(Integer) }
          def applied; end
          # The number of devices on which the asset failed to uninstall.
          sig { returns(Integer) }
          def error; end
          # The number of devices that have not yet checked the Terminal backend for the asset uninstallation request.
          sig { returns(Integer) }
          def pending; end
          # The number of devices to which the asset uninstallation request has been served.
          sig { returns(Integer) }
          def served; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Device asset id this status associated to
        sig { returns(String) }
        def device_asset; end
        # Attribute for field progress
        sig { returns(Progress) }
        def progress; end
        def self.inner_class_types
          @inner_class_types = {progress: Progress}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # List of activated rollout stages and device counts. For non-progressive plans, `rollout_percent` defaults to `100` and device counts default to `0`. `0` means the count is unavailable, not that no devices checked for or received updates. To see device counts by stage for your next deployment, create a new plan with progressive rollout.
      sig { returns(T::Array[ActivatedRolloutStage]) }
      def activated_rollout_stages; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Rollout state info
      sig { returns(CurrentRolloutStage) }
      def current_rollout_stage; end
      # Detailed explanation about changes brought by this deploy plan
      sig { returns(T.nilable(String)) }
      def description; end
      # A list of IDs of DeviceAssetVersion objects to install.
      sig { returns(T::Array[String]) }
      def device_asset_versions_to_install; end
      # A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
      sig { returns(T::Array[String]) }
      def device_assets_to_uninstall; end
      # The ID of DeviceDeployGroup this deploy plan points to
      sig { returns(String) }
      def device_deploy_group; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # Aggregate installation status for each DeviceAssetVersion in this deploy plan. Defaults to an empty array when stats are unavailable.
      sig { returns(T::Array[InstallDeployStatus]) }
      def install_deploy_statuses; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Mandatory update configuration for a deploy plan.
      sig { returns(MandatoryUpdateConfiguration) }
      def mandatory_update_configuration; end
      # Brief explanation about changes brought by this deploy plan
      sig { returns(String) }
      def name; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # Preferred device assets to use for the deployment
      sig { returns(PreferredDeviceAssets) }
      def preferred_device_assets; end
      # List of stages in percentages which deploy plan should follow
      sig { returns(T::Array[Integer]) }
      def rollout_percentages; end
      # The current status of the deploy plan.
      sig { returns(String) }
      def status; end
      # Total device count affected by this deploy plan. Defaults to 0 when stats are unavailable.
      sig { returns(Integer) }
      def total_device_count; end
      # Aggregate uninstallation status for each DeviceAsset in this deploy plan. Defaults to an empty array when stats are unavailable.
      sig { returns(T::Array[UninstallDeployStatus]) }
      def uninstall_deploy_statuses; end
      # Moving DeployPlan to activated state.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanActivateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def activate(params = {}, opts = {}); end

      # Moving DeployPlan to activated state.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanActivateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def self.activate(deploy_plan, params = {}, opts = {}); end

      # Advancing progress DeployPlan object to next rollout stage.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanAdvanceParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def advance(params = {}, opts = {}); end

      # Advancing progress DeployPlan object to next rollout stage.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanAdvanceParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def self.advance(deploy_plan, params = {}, opts = {}); end

      # Creates a new DeployPlan object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def self.create(params = {}, opts = {}); end

      # Returns a list of DeployPlan objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Moving DeployPlan to paused state.
      sig {
        params(params: T.any(::Stripe::Terminal::DeployPlanPauseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def pause(params = {}, opts = {}); end

      # Moving DeployPlan to paused state.
      sig {
        params(deploy_plan: String, params: T.any(::Stripe::Terminal::DeployPlanPauseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeployPlan)
       }
      def self.pause(deploy_plan, params = {}, opts = {}); end
    end
  end
end