# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module TestHelpers
      module MoneyManagement
        class InboundTransferService < StripeService
          # Fails an InboundTransfer for testing purposes in a Sandbox environment.
          sig {
            params(id: String, params: T.any(::Stripe::V2::TestHelpers::MoneyManagement::InboundTransferFailParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::MoneyManagement::InboundTransfer)
           }
          def fail(id, params = {}, opts = {}); end

          # Succeeds an InboundTransfer for testing purposes in a Sandbox environment.
          sig {
            params(id: String, params: T.any(::Stripe::V2::TestHelpers::MoneyManagement::InboundTransferSucceedParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::MoneyManagement::InboundTransfer)
           }
          def succeed(id, params = {}, opts = {}); end
        end
      end
    end
  end
end