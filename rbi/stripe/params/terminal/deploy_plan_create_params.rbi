# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeployPlanCreateParams < ::Stripe::RequestParams
      class MandatoryUpdateConfiguration < ::Stripe::RequestParams
        class Deferred < ::Stripe::RequestParams
          # A timestamp (measured in seconds since the Unix epoch) representing when the updates should be enforced.
          sig { returns(Integer) }
          def mandatory_at; end
          sig { params(_mandatory_at: Integer).returns(Integer) }
          def mandatory_at=(_mandatory_at); end
          sig { params(mandatory_at: Integer).void }
          def initialize(mandatory_at: nil); end
        end
        class Immediate < ::Stripe::RequestParams; end
        class Never < ::Stripe::RequestParams; end
        # Configuration for updates that become mandatory at a specified future time.
        sig {
          returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Deferred))
         }
        def deferred; end
        sig {
          params(_deferred: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Deferred)).returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Deferred))
         }
        def deferred=(_deferred); end
        # Configuration for updates that become mandatory immediately.
        sig {
          returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Immediate))
         }
        def immediate; end
        sig {
          params(_immediate: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Immediate)).returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Immediate))
         }
        def immediate=(_immediate); end
        # Configuration for updates that never become mandatory.
        sig {
          returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Never))
         }
        def never; end
        sig {
          params(_never: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Never)).returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Never))
         }
        def never=(_never); end
        # The type of mandatory update configuration.
        sig { returns(String) }
        def type; end
        sig { params(_type: String).returns(String) }
        def type=(_type); end
        sig {
          params(deferred: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Deferred), immediate: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Immediate), never: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration::Never), type: String).void
         }
        def initialize(deferred: nil, immediate: nil, never: nil, type: nil); end
      end
      class PreferredDeviceAssets < ::Stripe::RequestParams
        class AndroidApk < ::Stripe::RequestParams
          # ID of the DeviceAsset for the app that launches automatically when the device starts
          sig { returns(T.nilable(String)) }
          def default_launch_app; end
          sig { params(_default_launch_app: T.nilable(String)).returns(T.nilable(String)) }
          def default_launch_app=(_default_launch_app); end
          sig { params(default_launch_app: T.nilable(String)).void }
          def initialize(default_launch_app: nil); end
        end
        # Preferred Android APK device assets
        sig {
          returns(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets::AndroidApk)
         }
        def android_apk; end
        sig {
          params(_android_apk: ::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets::AndroidApk).returns(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets::AndroidApk)
         }
        def android_apk=(_android_apk); end
        sig {
          params(android_apk: ::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets::AndroidApk).void
         }
        def initialize(android_apk: nil); end
      end
      # Detailed explanation about changes introduced in the deploy plan
      sig { returns(T.nilable(String)) }
      def description; end
      sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
      def description=(_description); end
      # A list of IDs of DeviceAssetVersion objects to install.
      sig { returns(T.nilable(T::Array[String])) }
      def device_asset_versions_to_install; end
      sig {
        params(_device_asset_versions_to_install: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
       }
      def device_asset_versions_to_install=(_device_asset_versions_to_install); end
      # A list of IDs of DeviceAsset objects to uninstall. Any version of this asset will be uninstalled.
      sig { returns(T.nilable(T::Array[String])) }
      def device_assets_to_uninstall; end
      sig {
        params(_device_assets_to_uninstall: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
       }
      def device_assets_to_uninstall=(_device_assets_to_uninstall); end
      # The ID of DeviceDeployGroup to deploy asset versions to
      sig { returns(String) }
      def device_deploy_group; end
      sig { params(_device_deploy_group: String).returns(String) }
      def device_deploy_group=(_device_deploy_group); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # An object representing when updates should be enforced. Set `type` to `immediate`, `deferred`, or `never`.
      sig { returns(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration) }
      def mandatory_update_configuration; end
      sig {
        params(_mandatory_update_configuration: ::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration).returns(::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration)
       }
      def mandatory_update_configuration=(_mandatory_update_configuration); end
      # Brief explanation about changes introduced in the deploy plan
      sig { returns(T.nilable(String)) }
      def name; end
      sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
      def name=(_name); end
      # Preferred device assets to use for the deployment
      sig { returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets)) }
      def preferred_device_assets; end
      sig {
        params(_preferred_device_assets: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets)).returns(T.nilable(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets))
       }
      def preferred_device_assets=(_preferred_device_assets); end
      # Percentages that deploy plan should go through during rollout
      sig { returns(T.nilable(T::Array[Integer])) }
      def rollout_percentages; end
      sig {
        params(_rollout_percentages: T.nilable(T::Array[Integer])).returns(T.nilable(T::Array[Integer]))
       }
      def rollout_percentages=(_rollout_percentages); end
      sig {
        params(description: T.nilable(String), device_asset_versions_to_install: T.nilable(T::Array[String]), device_assets_to_uninstall: T.nilable(T::Array[String]), device_deploy_group: String, expand: T.nilable(T::Array[String]), mandatory_update_configuration: ::Stripe::Terminal::DeployPlanCreateParams::MandatoryUpdateConfiguration, name: T.nilable(String), preferred_device_assets: T.nilable(::Stripe::Terminal::DeployPlanCreateParams::PreferredDeviceAssets), rollout_percentages: T.nilable(T::Array[Integer])).void
       }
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
      ); end
    end
  end
end