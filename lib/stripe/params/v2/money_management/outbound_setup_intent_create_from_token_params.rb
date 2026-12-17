# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateFromTokenParams < ::Stripe::RequestParams
        # Used to reference the token the user wants to create an OSI off of.
        attr_accessor :token
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        attr_accessor :usage_intent

        def initialize(token: nil, usage_intent: nil)
          @token = token
          @usage_intent = usage_intent
        end
      end
    end
  end
end
