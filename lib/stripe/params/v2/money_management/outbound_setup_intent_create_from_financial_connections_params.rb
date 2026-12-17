# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateFromFinancialConnectionsParams < ::Stripe::RequestParams
        # Used to create a US Bank Account directly from a Financial Connections Account.
        attr_accessor :financial_connections_account
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        attr_accessor :usage_intent

        def initialize(financial_connections_account: nil, usage_intent: nil)
          @financial_connections_account = financial_connections_account
          @usage_intent = usage_intent
        end
      end
    end
  end
end
