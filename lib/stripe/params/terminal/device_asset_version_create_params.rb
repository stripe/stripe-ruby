# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceAssetVersionCreateParams < ::Stripe::RequestParams
      class AppReview < ::Stripe::RequestParams
        # Optional instructions and test credentials for the app reviewer to complete review
        attr_accessor :instructions

        def initialize(instructions: nil)
          @instructions = instructions
        end
      end
      # Field that contains app review related data
      attr_accessor :app_review
      # List of compatible device types for this object
      attr_accessor :compatible_device_types
      # ID of this object's DeviceAsset
      attr_accessor :device_asset
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # ID of File object used to create this object
      attr_accessor :file

      def initialize(
        app_review: nil,
        compatible_device_types: nil,
        device_asset: nil,
        expand: nil,
        file: nil
      )
        @app_review = app_review
        @compatible_device_types = compatible_device_types
        @device_asset = device_asset
        @expand = expand
        @file = file
      end
    end
  end
end
