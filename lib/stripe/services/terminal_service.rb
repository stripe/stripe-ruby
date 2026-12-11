# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class TerminalService < StripeService
    attr_reader :configurations, :connection_tokens, :deploy_plans, :device_assets, :device_asset_versions, :device_deploy_groups, :locations, :onboarding_links, :readers, :reader_collected_data

    def initialize(requestor)
      super
      @configurations = Stripe::Terminal::ConfigurationService.new(@requestor)
      @connection_tokens = Stripe::Terminal::ConnectionTokenService.new(@requestor)
      @deploy_plans = Stripe::Terminal::DeployPlanService.new(@requestor)
      @device_assets = Stripe::Terminal::DeviceAssetService.new(@requestor)
      @device_asset_versions = Stripe::Terminal::DeviceAssetVersionService.new(@requestor)
      @device_deploy_groups = Stripe::Terminal::DeviceDeployGroupService.new(@requestor)
      @locations = Stripe::Terminal::LocationService.new(@requestor)
      @onboarding_links = Stripe::Terminal::OnboardingLinkService.new(@requestor)
      @readers = Stripe::Terminal::ReaderService.new(@requestor)
      @reader_collected_data = Stripe::Terminal::ReaderCollectedDataService.new(@requestor)
    end
  end
end
