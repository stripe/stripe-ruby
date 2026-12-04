# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      class AccountUpdateTaxInformationRequirementsParams < ::Stripe::RequestParams
        class UsW8OrW9 < ::Stripe::RequestParams
          # Whether to block payouts until collection is complete. Defaults to false; currently has no effect.
          sig { returns(T.nilable(T::Boolean)) }
          def block_payouts; end
          sig { params(_block_payouts: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean)) }
          def block_payouts=(_block_payouts); end
          # Whether to enroll in W-8/W-9 collection. Setting this to true creates or reuses a tax information request.
          # Setting this to false disables enrollment and discards a pending request, preserving completed requests.
          sig { returns(T::Boolean) }
          def requested; end
          sig { params(_requested: T::Boolean).returns(T::Boolean) }
          def requested=(_requested); end
          sig { params(block_payouts: T.nilable(T::Boolean), requested: T::Boolean).void }
          def initialize(block_payouts: nil, requested: nil); end
        end
        # W-8/W-9 collection options. Requires a recipient configuration when provided.
        # Omitting these options leaves enrollment and tax information requests unchanged.
        sig {
          returns(T.nilable(::Stripe::V2::Core::AccountUpdateTaxInformationRequirementsParams::UsW8OrW9))
         }
        def us_w8_or_w9; end
        sig {
          params(_us_w8_or_w9: T.nilable(::Stripe::V2::Core::AccountUpdateTaxInformationRequirementsParams::UsW8OrW9)).returns(T.nilable(::Stripe::V2::Core::AccountUpdateTaxInformationRequirementsParams::UsW8OrW9))
         }
        def us_w8_or_w9=(_us_w8_or_w9); end
        sig {
          params(us_w8_or_w9: T.nilable(::Stripe::V2::Core::AccountUpdateTaxInformationRequirementsParams::UsW8OrW9)).void
         }
        def initialize(us_w8_or_w9: nil); end
      end
    end
  end
end