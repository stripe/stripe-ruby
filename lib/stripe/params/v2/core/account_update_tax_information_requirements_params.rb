# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      class AccountUpdateTaxInformationRequirementsParams < ::Stripe::RequestParams
        class UsW8OrW9 < ::Stripe::RequestParams
          # Whether to block payouts until collection is complete. Defaults to false; currently has no effect.
          attr_accessor :block_payouts
          # Whether to enroll in W-8/W-9 collection. Setting this to true creates or reuses a tax information request.
          # Setting this to false disables enrollment and discards a pending request, preserving completed requests.
          attr_accessor :requested

          def initialize(block_payouts: nil, requested: nil)
            @block_payouts = block_payouts
            @requested = requested
          end
        end
        # W-8/W-9 collection options. Requires a recipient configuration when provided.
        # Omitting these options leaves enrollment and tax information requests unchanged.
        attr_accessor :us_w8_or_w9

        def initialize(us_w8_or_w9: nil)
          @us_w8_or_w9 = us_w8_or_w9
        end
      end
    end
  end
end
