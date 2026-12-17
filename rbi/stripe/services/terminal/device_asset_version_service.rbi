# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceAssetVersionService < StripeService
      # Archives a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def archive(device_asset_version, params = {}, opts = {}); end

      # Creates a new DeviceAssetVersion object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def create(params = {}, opts = {}); end

      # Returns a list of DeviceAssetVersion objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetVersionListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list(params = {}, opts = {}); end

      # Retrieve a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def retrieve(device_asset_version, params = {}, opts = {}); end

      # Unarchives a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def unarchive(device_asset_version, params = {}, opts = {}); end

      # Update a DeviceAssetVersion object.
      sig {
        params(device_asset_version: String, params: T.any(::Stripe::Terminal::DeviceAssetVersionUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAssetVersion)
       }
      def update(device_asset_version, params = {}, opts = {}); end
    end
  end
end