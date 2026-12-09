# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      class AccountService < StripeService
        attr_reader :merges, :persons, :person_tokens

        def initialize(requestor)
          super
          @merges = Stripe::V2::Core::Accounts::MergeService.new(@requestor)
          @persons = Stripe::V2::Core::Accounts::PersonService.new(@requestor)
          @person_tokens = Stripe::V2::Core::Accounts::PersonTokenService.new(@requestor)
        end

        # Removes access to the Account and its associated resources. Closed Accounts can no longer be operated on, but limited information can still be retrieved through the API in order to be able to track their history.
        #
        # ** raises RateLimitError
        def close(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/core/accounts/%<id>s/close", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Create an Account that represents a company, individual, or other entity that your business interacts with. Accounts contain identifying information about the entity, and configurations that store the features an account has access to. An account can be configured as any or all of the following configurations: Customer, Merchant and/or Recipient.
        #
        # ** raises RateLimitError
        def create(params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::V2::Core::AccountCreateParams.coerce_params(params)
          end

          request(
            method: :post,
            path: "/v2/core/accounts",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Returns a list of Accounts.
        #
        # ** raises RateLimitError
        def list(params = {}, opts = {})
          request(
            method: :get,
            path: "/v2/core/accounts",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Rejects an Account and prevents it from operating across its configurations.
        #
        # ** raises RateLimitError
        def reject(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/core/accounts/%<id>s/reject", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Retrieves the details of an Account.
        #
        # ** raises RateLimitError
        def retrieve(id, params = {}, opts = {})
          request(
            method: :get,
            path: format("/v2/core/accounts/%<id>s", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Reverses a platform rejection on an Account. Restrictions applied by Stripe or other risk controls remain in place.
        #
        # ** raises RateLimitError
        def unreject(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/core/accounts/%<id>s/unreject", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Updates the details of an Account.
        #
        # ** raises RateLimitError
        def update(id, params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::V2::Core::AccountUpdateParams.coerce_params(params)
          end

          request(
            method: :post,
            path: format("/v2/core/accounts/%<id>s", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Updates W-8/W-9 collection enrollment for an Account with a recipient configuration.
        # Requesting collection is not supported for Accounts with a merchant configuration.
        #
        # ** raises RateLimitError
        def update_tax_information_requirements(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/core/accounts/%<id>s/update_tax_information_requirements", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end
      end
    end
  end
end
