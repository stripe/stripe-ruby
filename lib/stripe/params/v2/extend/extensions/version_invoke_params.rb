# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      module Extensions
        class VersionInvokeParams < ::Stripe::RequestParams
          # Input to pass to the invoke method. Must satisfy the version's input schema.
          attr_accessor :input

          def initialize(input: nil)
            @input = input
          end
        end
      end
    end
  end
end
