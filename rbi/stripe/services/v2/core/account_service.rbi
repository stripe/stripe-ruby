# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      class AccountService < StripeService
        attr_reader :merges
        attr_reader :persons
        attr_reader :person_tokens
        # Removes access to the Account and its associated resources. Closed Accounts can no longer be operated on, but limited information can still be retrieved through the API in order to be able to track their history.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountCloseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def close(id, params = {}, opts = {}); end

        # Create an Account that represents a company, individual, or other entity that your business interacts with. Accounts contain identifying information about the entity, and configurations that store the features an account has access to. An account can be configured as any or all of the following configurations: Customer, Merchant and/or Recipient.
        #
        # ** raises RateLimitError
        sig {
          params(params: T.any(::Stripe::V2::Core::AccountCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def create(params = {}, opts = {}); end

        # Returns a list of Accounts.
        #
        # ** raises RateLimitError
        sig {
          params(params: T.any(::Stripe::V2::Core::AccountListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
         }
        def list(params = {}, opts = {}); end

        # Rejects an Account and prevents it from operating across its configurations.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountRejectParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def reject(id, params = {}, opts = {}); end

        # Retrieves the details of an Account.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def retrieve(id, params = {}, opts = {}); end

        # Reverses a platform rejection on an Account. Restrictions applied by Stripe or other risk controls remain in place.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountUnrejectParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def unreject(id, params = {}, opts = {}); end

        # Updates the details of an Account.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::Account)
         }
        def update(id, params = {}, opts = {}); end

        # Updates W-8/W-9 collection enrollment for an Account with a recipient configuration.
        # Requesting collection is not supported for Accounts with a merchant configuration.
        #
        # ** raises RateLimitError
        sig {
          params(id: String, params: T.any(::Stripe::V2::Core::AccountUpdateTaxInformationRequirementsParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::AccountTaxInformationRequirementsUpdateResult)
         }
        def update_tax_information_requirements(id, params = {}, opts = {}); end
      end
    end
  end
end