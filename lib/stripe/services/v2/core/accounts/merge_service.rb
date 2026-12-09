# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Accounts
        class MergeService < StripeService
          # Submits a request to merge a source resource onto a target Account. The merge runs asynchronously.
          # To resubmit a failed merge, call this endpoint again with the same source and target.
          # Returns the Account Merge object, not the merged Account. The response includes any merge errors
          # Stripe found during submission. If the merge is `pending`, later validation can add errors to the object.
          #
          # ** raises RateLimitError
          def create(account_id, params = {}, opts = {})
            request(
              method: :post,
              path: format("/v2/core/accounts/%<account_id>s/merges", { account_id: CGI.escape(account_id) }),
              params: params,
              opts: opts,
              base_address: :api
            )
          end

          # Retrieves an Account Merge associated with an Account.
          # Returns the Account Merge object with its current status and any recorded errors.
          # Retrieving the merge doesn't recompute its errors.
          #
          # ** raises RateLimitError
          def retrieve(account_id, id, params = {}, opts = {})
            request(
              method: :get,
              path: format("/v2/core/accounts/%<account_id>s/merges/%<id>s", { account_id: CGI.escape(account_id), id: CGI.escape(id) }),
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
