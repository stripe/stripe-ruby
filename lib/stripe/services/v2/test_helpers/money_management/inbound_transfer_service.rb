# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module TestHelpers
      module MoneyManagement
        class InboundTransferService < StripeService
          # Fails an InboundTransfer for testing purposes in a Sandbox environment.
          def fail(id, params = {}, opts = {})
            request(
              method: :post,
              path: format("/v2/test_helpers/money_management/inbound_transfers/%<id>s/fail", { id: CGI.escape(id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Succeeds an InboundTransfer for testing purposes in a Sandbox environment.
          def succeed(id, params = {}, opts = {})
            request(
              method: :post,
              path: format("/v2/test_helpers/money_management/inbound_transfers/%<id>s/succeed", { id: CGI.escape(id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end
        end
      end
    end
  end
end
