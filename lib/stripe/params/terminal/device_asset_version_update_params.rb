# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class DeviceAssetVersionUpdateParams < ::Stripe::RequestParams
      class AppReview < ::Stripe::RequestParams
        # Optional instructions and test credentials for the app reviewer to complete review
        attr_accessor :instructions

        def initialize(instructions: nil)
          @instructions = instructions
        end
      end
      # Field that contains app review related data
      attr_accessor :app_review
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand

      def initialize(app_review: nil, expand: nil)
        @app_review = app_review
        @expand = expand
      end
    end
  end
end
