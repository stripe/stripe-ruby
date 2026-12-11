# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module TestHelpers
    module Issuing
      class TransactionRefundParams < ::Stripe::RequestParams
        class AtmData < ::Stripe::RequestParams
          # The ATM location to simulate, such as a street address or branch descriptor.
          sig { returns(T.nilable(String)) }
          def location_descriptor; end
          sig { params(_location_descriptor: T.nilable(String)).returns(T.nilable(String)) }
          def location_descriptor=(_location_descriptor); end
          # The ATM institution or operator name, label, or identifier to simulate.
          sig { returns(T.nilable(String)) }
          def name_descriptor; end
          sig { params(_name_descriptor: T.nilable(String)).returns(T.nilable(String)) }
          def name_descriptor=(_name_descriptor); end
          sig {
            params(location_descriptor: T.nilable(String), name_descriptor: T.nilable(String)).void
           }
          def initialize(location_descriptor: nil, name_descriptor: nil); end
        end
        # Details about ATM activity to simulate on the refund Transaction. Omitted or null fields fall back to the original Transaction's `atm_data`. Only allowed when the original Transaction's `merchant_data.category` is `automated_cash_disburse`.
        sig { returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionRefundParams::AtmData)) }
        def atm_data; end
        sig {
          params(_atm_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionRefundParams::AtmData)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionRefundParams::AtmData))
         }
        def atm_data=(_atm_data); end
        # Specifies which fields in the response should be expanded.
        sig { returns(T.nilable(T::Array[String])) }
        def expand; end
        sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def expand=(_expand); end
        # The total amount to attempt to refund. This amount is in the provided currency, or defaults to the cards currency, and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        sig { returns(T.nilable(Integer)) }
        def refund_amount; end
        sig { params(_refund_amount: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def refund_amount=(_refund_amount); end
        sig {
          params(atm_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionRefundParams::AtmData), expand: T.nilable(T::Array[String]), refund_amount: T.nilable(Integer)).void
         }
        def initialize(atm_data: nil, expand: nil, refund_amount: nil); end
      end
    end
  end
end