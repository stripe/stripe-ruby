# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class DeviceDeployGroupCreateParams < ::Stripe::RequestParams
      # List of compatible device types for this device deploy group.
      sig { returns(T::Array[String]) }
      def compatible_device_types; end
      sig { params(_compatible_device_types: T::Array[String]).returns(T::Array[String]) }
      def compatible_device_types=(_compatible_device_types); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # Whether or not this is the default device deploy group.
      sig { returns(T.nilable(T::Boolean)) }
      def is_default; end
      sig { params(_is_default: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean)) }
      def is_default=(_is_default); end
      # Name of the device deploy group.
      sig { returns(String) }
      def name; end
      sig { params(_name: String).returns(String) }
      def name=(_name); end
      sig {
        params(compatible_device_types: T::Array[String], expand: T.nilable(T::Array[String]), is_default: T.nilable(T::Boolean), name: String).void
       }
      def initialize(compatible_device_types: nil, expand: nil, is_default: nil, name: nil); end
    end
  end
end