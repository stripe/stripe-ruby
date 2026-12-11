# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceAssetService < StripeService
      # Archives a DeviceAsset object.
      def archive(device_asset, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/archive", { device_asset: CGI.escape(device_asset) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Creates a new DeviceAsset object.
      def create(params = {}, opts = {})
        request(
          method: :post,
          path: "/v1/terminal/device_assets",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Returns a list of DeviceAsset objects.
      def list(params = {}, opts = {})
        request(
          method: :get,
          path: "/v1/terminal/device_assets",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Retrieve a DeviceAsset object.
      def retrieve(device_asset, params = {}, opts = {})
        request(
          method: :get,
          path: format("/v1/terminal/device_assets/%<device_asset>s", { device_asset: CGI.escape(device_asset) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Unarchives a DeviceAsset object.
      def unarchive(device_asset, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_assets/%<device_asset>s/unarchive", { device_asset: CGI.escape(device_asset) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end
    end
  end
end
