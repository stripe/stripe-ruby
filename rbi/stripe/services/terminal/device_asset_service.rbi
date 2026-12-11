# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceAssetService < StripeService
      # Archives a DeviceAsset object.
      sig {
        params(device_asset: String, params: T.any(::Stripe::Terminal::DeviceAssetArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def archive(device_asset, params = {}, opts = {}); end

      # Creates a new DeviceAsset object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def create(params = {}, opts = {}); end

      # Returns a list of DeviceAsset objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceAssetListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list(params = {}, opts = {}); end

      # Retrieve a DeviceAsset object.
      sig {
        params(device_asset: String, params: T.any(::Stripe::Terminal::DeviceAssetRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def retrieve(device_asset, params = {}, opts = {}); end

      # Unarchives a DeviceAsset object.
      sig {
        params(device_asset: String, params: T.any(::Stripe::Terminal::DeviceAssetUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceAsset)
       }
      def unarchive(device_asset, params = {}, opts = {}); end
    end
  end
end