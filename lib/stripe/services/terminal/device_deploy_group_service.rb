# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceDeployGroupService < StripeService
      # Creates a new DeviceDeployGroup object.
      def create(params = {}, opts = {})
        request(
          method: :post,
          path: "/v1/terminal/device_deploy_groups",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      def delete(device_deploy_group, params = {}, opts = {})
        request(
          method: :delete,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(device_deploy_group) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Returns a list of DeviceDeployGroup objects.
      def list(params = {}, opts = {})
        request(
          method: :get,
          path: "/v1/terminal/device_deploy_groups",
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Retrieves a DeviceDeployGroup object.
      def retrieve(device_deploy_group, params = {}, opts = {})
        request(
          method: :get,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(device_deploy_group) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end

      # Updates a new DeviceDeployGroup object.
      def update(device_deploy_group, params = {}, opts = {})
        request(
          method: :post,
          path: format("/v1/terminal/device_deploy_groups/%<device_deploy_group>s", { device_deploy_group: CGI.escape(device_deploy_group) }),
          params: params,
          opts: opts,
          base_address: :api
        )
      end
    end
  end
end
