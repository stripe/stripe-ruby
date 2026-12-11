# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceDeployGroupService < StripeService
      # Creates a new DeviceDeployGroup object.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceDeployGroupCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def create(params = {}, opts = {}); end

      # Deletes a DeviceDeployGroup object. Remove all location assignments from the deploy group before deleting it.
      sig {
        params(device_deploy_group: String, params: T.any(::Stripe::Terminal::DeviceDeployGroupDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def delete(device_deploy_group, params = {}, opts = {}); end

      # Returns a list of DeviceDeployGroup objects.
      sig {
        params(params: T.any(::Stripe::Terminal::DeviceDeployGroupListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list(params = {}, opts = {}); end

      # Retrieves a DeviceDeployGroup object.
      sig {
        params(device_deploy_group: String, params: T.any(::Stripe::Terminal::DeviceDeployGroupRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def retrieve(device_deploy_group, params = {}, opts = {}); end

      # Updates a new DeviceDeployGroup object.
      sig {
        params(device_deploy_group: String, params: T.any(::Stripe::Terminal::DeviceDeployGroupUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Terminal::DeviceDeployGroup)
       }
      def update(device_deploy_group, params = {}, opts = {}); end
    end
  end
end