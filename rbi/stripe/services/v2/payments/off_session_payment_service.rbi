# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Payments
      class OffSessionPaymentService < StripeService
        # Cancels an OffSessionPayment in `pending_initial_attempt`, `pending_retry`, or `paused` status.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Payments::OffSessionPaymentCancelParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def cancel(id, params = {}, opts = {}); end

        # Creates an OffSessionPayment object.
        sig {
          params(params: T.any(::Stripe::V2::Payments::OffSessionPaymentCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def create(params = {}, opts = {}); end

        # Returns a list of OffSessionPayments matching a filter.
        sig {
          params(params: T.any(::Stripe::V2::Payments::OffSessionPaymentListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
         }
        def list(params = {}, opts = {}); end

        # Pauses an OffSessionPayment that has previously been created.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Payments::OffSessionPaymentPauseParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def pause(id, params = {}, opts = {}); end

        # Resumes an OffSessionPayment that has previously been paused.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Payments::OffSessionPaymentResumeParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def resume(id, params = {}, opts = {}); end

        # Retrieves the details of an OffSessionPayment that has previously been created.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Payments::OffSessionPaymentRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def retrieve(id, params = {}, opts = {}); end

        # Updates the metadata and description of an OffSessionPayment in any status.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Payments::OffSessionPaymentUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Payments::OffSessionPayment)
         }
        def update(id, params = {}, opts = {}); end
      end
    end
  end
end