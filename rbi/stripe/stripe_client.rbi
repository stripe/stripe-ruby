# frozen_string_literal: true
# typed: true

module Stripe
  class StripeClient
    # Constructs a [thin event notification](https://docs.stripe.com/event-destinations#thin-payload) from
    # an incoming webhook after verifying its authenticity. To work with a webhook that has already been
    # verified (i.e. one from a cloud provider, an asynchronous queue, or during testing), see
    # `parse_event_notification_without_verification`.
    sig do
      params(
        payload: String,
        sig_header: String,
        secret: String,
        tolerance: T.nilable(Integer)
      )
        .returns(::Stripe::V2::Core::EventNotification)
    end
    def parse_event_notification(payload, sig_header, secret, tolerance: ::Stripe::Webhook::DEFAULT_TOLERANCE); end

    # Constructs a [thin event notification](https://docs.stripe.com/event-destinations#thin-payload) from
    # an incoming webhook without first verifying its authenticity. Should be used after calling
    # `Webhook::Signature.verify_header` or with input from a trusted source (such as
    # [AWS EventBridge](https://docs.stripe.com/event-destinations/eventbridge), or
    # [Azure Event Grid](https://docs.stripe.com/event-destinations/eventgrid) payload). Or, to verify &
    # parse in a single call, use `parse_event_notification` instead.
    sig { params(payload: String).returns(::Stripe::V2::Core::EventNotification) }
    def parse_event_notification_without_verification(payload); end

    # Sends a request to any Stripe API endpoint and returns the
    # `StripeResponse`. Pass the response to `deserialize` to get an object
    # whose follow-up calls use this request's options.
    sig do
      params(
        method: Symbol,
        url: String,
        base_address: Symbol,
        params: T.nilable(T.any(T::Hash[T.untyped, T.untyped], ::Stripe::RequestParams)),
        opts: T::Hash[T.untyped, T.untyped],
        usage: T.nilable(T::Array[String])
      )
        .returns(::Stripe::StripeResponse)
    end
    def raw_request(method, url, base_address: :api, params: {}, opts: {}, usage: nil); end

    # Converts a `StripeResponse` from `raw_request`, a JSON string or a Hash
    # into a `StripeObject`.
    #
    # Objects built from a `raw_request` response use that request's account,
    # context and API key on follow-up calls, and lists keep its filters. Its
    # API mode is inferred from the request path unless `api_mode` is given.
    # Objects built from a string or Hash use the client's defaults, and
    # `api_mode` defaults to `:v1`.
    sig do
      params(
        data: T.any(::Stripe::StripeResponse, String, T::Hash[T.untyped, T.untyped]),
        api_mode: T.nilable(Symbol)
      )
        .returns(T.untyped)
    end
    def deserialize(data, api_mode: nil); end

    # Returns a new StripeClient with the same configuration as this one, but
    # scoped to the given Stripe-Context. Useful when handling event
    # notifications, where each event may carry its own context.
    sig do
      params(context: T.nilable(T.any(String, ::Stripe::StripeContext)))
        .returns(::Stripe::StripeClient)
    end
    def with_stripe_context(context); end

    sig do
      params(
        webhook_secret: String,
        blk: T.proc.params(
          event_notification: ::Stripe::V2::Core::EventNotification,
          client: ::Stripe::StripeClient,
          details: ::Stripe::UnhandledNotificationDetails
        ).void
      )
      .returns(::Stripe::StripeEventNotificationHandler)
    end
    def notification_handler(webhook_secret, &blk); end

    sig do
      params(
        blk: T.proc.params(
          event_notification: ::Stripe::V2::Core::EventNotification,
          client: ::Stripe::StripeClient,
          details: ::Stripe::UnhandledNotificationDetails
        ).void
      )
      .returns(::Stripe::StripeEventNotificationHandlerWithoutVerification)
    end
    def notification_handler_without_verification(&blk); end
  end
end
