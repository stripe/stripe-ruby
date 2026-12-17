# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      class ContractService < StripeService
        attr_reader :terms

        def initialize(requestor)
          super
          @terms = Stripe::V2::Billing::Contracts::TermService.new(@requestor)
        end

        # Activates a `draft` contract so that it starts billing the customer.
        # After activation, the contract status changes to `active` and Stripe creates invoices on the schedule that the
        # contract's terms define. You can only activate a contract in `draft` status, and the contract must have at least
        # one `recurring_price` or `scheduled_fee` term.
        #
        # ** raises RateLimitError
        # ** raises CannotProceedError
        def activate(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/billing/contracts/%<id>s/activate", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Cancels an `active` contract. The contract status changes to `canceled`, and the contract stops billing.
        # By default, Stripe prorates partial service periods when the cancellation takes effect. For example, it credits the
        # unused part of a period that the customer already paid for. Use `proration_behavior` to turn off proration for the
        # whole contract or for specific terms.
        #
        # ** raises RateLimitError
        # ** raises CannotProceedError
        def cancel(id, params = {}, opts = {})
          request(
            method: :post,
            path: format("/v2/billing/contracts/%<id>s/cancel", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Creates a contract in `draft` status.
        # A contract records what you agreed to sell a customer: which prices they pay, how much, and for how long. You
        # describe the agreement with `terms`, and each term is one part of the deal. For example, a contract can have three
        # terms: a `recurring_price` term that bills 50 seats of a monthly price for one year, a `scheduled_fee` term that
        # bills a one-time setup fee, and a `pricing_override` term of type `multiply` that gives the customer 20% off for
        # the first three months.
        # A draft contract doesn't bill the customer. You can review it, change it, or delete it. When it's ready, activate
        # it to start billing.
        #
        # ** raises AlreadyExistsError
        def create(params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::V2::Billing::ContractCreateParams.coerce_params(params)
          end

          request(
            method: :post,
            path: "/v2/billing/contracts",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Permanently deletes a contract. You can delete a contract only when its status is `draft`. You can't undo this.
        # To stop billing an `active` contract, cancel it instead.
        #
        # ** raises RateLimitError
        # ** raises CannotProceedError
        def delete(id, params = {}, opts = {})
          request(
            method: :delete,
            path: format("/v2/billing/contracts/%<id>s", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Returns a list of your contracts, with the most recently created contracts first. To get the contracts of one
        # customer, pass the customer's ID in `customer`.
        # By default, the response doesn't contain the terms or billing settings of the contracts. To get them, pass `terms`
        # or `billing_settings` in the `include` parameter.
        def list(params = {}, opts = {})
          request(
            method: :get,
            path: "/v2/billing/contracts",
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Retrieves a contract by its ID.
        # By default, the response doesn't contain the contract's terms. To get them, pass `terms` in the `include`
        # parameter.
        def retrieve(id, params = {}, opts = {})
          request(
            method: :get,
            path: format("/v2/billing/contracts/%<id>s", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end

        # Updates a `draft` or `active` contract.
        # You can change the contract's details (such as `metadata` or `billing_settings`) and change its terms with
        # `actions`. For example, you can add a recurring price term, change a seat quantity, or end a pricing override term
        # early. Stripe applies all actions in one request together: if one action fails, Stripe applies none of them.
        # Updating a term is more limited than adding one. You can change some attributes of a term but not others. For
        # example, you can change the `quantity` of a `recurring_price` term, but not its `price`. For details, see
        # `update_term`.
        # Stripe prorates changes to an `active` contract. You can't update a contract that is `ended` or `canceled`.
        #
        # ** raises RateLimitError
        # ** raises AlreadyExistsError
        # ** raises CannotProceedError
        def update(id, params = {}, opts = {})
          unless params.is_a?(Stripe::RequestParams)
            params = ::Stripe::V2::Billing::ContractUpdateParams.coerce_params(params)
          end

          request(
            method: :post,
            path: format("/v2/billing/contracts/%<id>s", { id: CGI.escape(id) }),
            params: params,
            opts: opts,
            base_address: :api
          )
        end
      end
    end
  end
end
