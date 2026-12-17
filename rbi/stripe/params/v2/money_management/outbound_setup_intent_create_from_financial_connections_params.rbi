# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateFromFinancialConnectionsParams < ::Stripe::RequestParams
        # Used to create a US Bank Account directly from a Financial Connections Account.
        sig { returns(T.nilable(String)) }
        def financial_connections_account; end
        sig { params(_financial_connections_account: T.nilable(String)).returns(T.nilable(String)) }
        def financial_connections_account=(_financial_connections_account); end
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        sig { returns(T.nilable(String)) }
        def usage_intent; end
        sig { params(_usage_intent: T.nilable(String)).returns(T.nilable(String)) }
        def usage_intent=(_usage_intent); end
        sig {
          params(financial_connections_account: T.nilable(String), usage_intent: T.nilable(String)).void
         }
        def initialize(financial_connections_account: nil, usage_intent: nil); end
      end
    end
  end
end