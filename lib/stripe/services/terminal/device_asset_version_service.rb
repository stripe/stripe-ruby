# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceAssetVersionService < StripeService
      # Archives a DeviceAssetVersion object.
      def archive(device_asset_version, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_asset_versions/%<device_asset_version>s/archive", { device_asset_version: CGI.escape(device_asset_version) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Creates a new DeviceAssetVersion object.
      def create(params = {}, opts = {})
        request(
          method: :post,
          path: "/v1/terminal/device_asset_versions",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Returns a list of DeviceAssetVersion objects.
      def list(params = {}, opts = {})
        request(
          method: :get,
          path: "/v1/terminal/device_asset_versions",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Retrieve a DeviceAssetVersion object.
      def retrieve(device_asset_version, params = {}, opts = {})
        request(
          method: :get,
          path: format("/v1/terminal/device_asset_versions/%<device_asset_version>s", { device_asset_version: CGI.escape(device_asset_version) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Unarchives a DeviceAssetVersion object.
      def unarchive(device_asset_version, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_asset_versions/%<device_asset_version>s/unarchive", { device_asset_version: CGI.escape(device_asset_version) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Update a DeviceAssetVersion object.
      def update(device_asset_version, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_asset_versions/%<device_asset_version>s", { device_asset_version: CGI.escape(device_asset_version) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end
    end
  end
end
