# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module TestHelpers
    module Issuing
      class TransactionRefundParams < ::Stripe::RequestParams
        class AtmData < ::Stripe::RequestParams
          # The ATM location to simulate, such as a street address or branch descriptor.
          attr_accessor :location_descriptor
          # The ATM institution or operator name, label, or identifier to simulate.
          attr_accessor :name_descriptor

          def initialize(location_descriptor: nil, name_descriptor: nil)
            @location_descriptor = location_descriptor
            @name_descriptor = name_descriptor
          end
        end
        # Details about ATM activity to simulate on the refund Transaction. Omitted or null fields fall back to the original Transaction's `atm_data`. Only allowed when the original Transaction's `merchant_data.category` is `automated_cash_disburse`.
        attr_accessor :atm_data
        # Specifies which fields in the response should be expanded.
        attr_accessor :expand
        # The total amount to attempt to refund. This amount is in the provided currency, or defaults to the cards currency, and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_accessor :refund_amount

        def initialize(atm_data: nil, expand: nil, refund_amount: nil)
          @atm_data = atm_data
          @expand = expand
          @refund_amount = refund_amount
        end
      end
    end
  end
end
