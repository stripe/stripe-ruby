# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceAssetCreateParams < ::Stripe::RequestParams
      class AndroidApk < ::Stripe::RequestParams
        # The app's Android application ID. Must contain at least two dot-separated segments, each starting with an ASCII letter and containing only ASCII letters, digits, or underscores. Must be 95 characters or fewer.
        attr_accessor :package_name

        def initialize(package_name: nil)
          @package_name = package_name
        end
      end
      # Metadata about the DeviceAsset if the type is android_apk
      attr_accessor :android_apk
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # Name of this DeviceAsset
      attr_accessor :name
      # Type of this DeviceAsset
      attr_accessor :type

      def initialize(android_apk: nil, expand: nil, name: nil, type: nil)
        @android_apk = android_apk
        @expand = expand
        @name = name
        @type = type
      end
    end
  end
end
