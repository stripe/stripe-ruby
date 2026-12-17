# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceDeployGroupUpdateParams < ::Stripe::RequestParams
      # List of compatible device types for this device deploy group.
      sig { returns(T.nilable(T::Array[String])) }
      def compatible_device_types; end
      sig {
        params(_compatible_device_types: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
       }
      def compatible_device_types=(_compatible_device_types); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # Name of the device deploy group.
      sig { returns(T.nilable(String)) }
      def name; end
      sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
      def name=(_name); end
      sig {
        params(compatible_device_types: T.nilable(T::Array[String]), expand: T.nilable(T::Array[String]), name: T.nilable(String)).void
       }
      def initialize(compatible_device_types: nil, expand: nil, name: nil); end
    end
  end
end