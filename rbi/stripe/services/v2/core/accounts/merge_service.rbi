# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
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
          sig {
            params(account_id: String, params: T.any(::Stripe::V2::Core::Accounts::MergeCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::AccountMerge)
           }
          def create(account_id, params = {}, opts = {}); end

          # Retrieves an Account Merge associated with an Account.
          # Returns the Account Merge object with its current status and any recorded errors.
          # Retrieving the merge doesn't recompute its errors.
          #
          # ** raises RateLimitError
          sig {
            params(account_id: String, id: String, params: T.any(::Stripe::V2::Core::Accounts::MergeRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Core::AccountMerge)
           }
          def retrieve(account_id, id, params = {}, opts = {}); end
        end
      end
    end
  end
end