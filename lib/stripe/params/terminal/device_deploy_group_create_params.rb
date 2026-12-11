# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceDeployGroupCreateParams < ::Stripe::RequestParams
      # List of compatible device types for this device deploy group.
      attr_accessor :compatible_device_types
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # Whether or not this is the default device deploy group.
      attr_accessor :is_default
      # Name of the device deploy group.
      attr_accessor :name

      def initialize(compatible_device_types: nil, expand: nil, is_default: nil, name: nil)
        @compatible_device_types = compatible_device_types
        @expand = expand
        @is_default = is_default
        @name = name
      end
    end
  end
end
