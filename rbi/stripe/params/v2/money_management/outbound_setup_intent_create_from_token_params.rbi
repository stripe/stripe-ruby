# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateFromTokenParams < ::Stripe::RequestParams
        # Used to reference the token the user wants to create an OSI off of.
        sig { returns(String) }
        def token; end
        sig { params(_token: String).returns(String) }
        def token=(_token); end
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        sig { returns(T.nilable(String)) }
        def usage_intent; end
        sig { params(_usage_intent: T.nilable(String)).returns(T.nilable(String)) }
        def usage_intent=(_usage_intent); end
        sig { params(token: String, usage_intent: T.nilable(String)).void }
        def initialize(token: nil, usage_intent: nil); end
      end
    end
  end
end