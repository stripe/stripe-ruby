# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceDeployGroupUpdateParams < ::Stripe::RequestParams
      # List of compatible device types for this device deploy group.
      attr_accessor :compatible_device_types
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # Name of the device deploy group.
      attr_accessor :name

      def initialize(compatible_device_types: nil, expand: nil, name: nil)
        @compatible_device_types = compatible_device_types
        @expand = expand
        @name = name
      end
    end
  end
end
