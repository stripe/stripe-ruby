# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Data
      class ReportRunService < StripeService
        # Initiates the generation of a `ReportRun` based on the specified `Report` and
        # caller-provided parameters. Returns a `ReportRun` object which can be used to track
        # the progress and retrieve the results of the report.
        sig {
          params(params: T.any(::Stripe::V2::Data::ReportRunCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Data::ReportRun)
         }
        def create(params = {}, opts = {}); end

        # Returns a list of `ReportRun` objects created through the API, most recent first. Listed
        # `ReportRun` objects don't include `result` or `sql`. Retrieve a `ReportRun` to access them.
        # Returns a `404` error if `report` doesn't match an existing `Report`.
        sig {
          params(params: T.any(::Stripe::V2::Data::ReportRunListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::ListObject)
         }
        def list(params = {}, opts = {}); end

        # Fetches the current state and details of a previously created `ReportRun`. If the
        # `ReportRun` has succeeded, the endpoint provides details for how to retrieve the results.
        # Returns a `404` error if the `ReportRun` doesn't exist or its retention period has ended.
        sig {
          params(id: String, params: T.any(::Stripe::V2::Data::ReportRunRetrieveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::V2::Data::ReportRun)
         }
        def retrieve(id, params = {}, opts = {}); end
      end
    end
  end
end