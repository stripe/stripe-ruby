# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      class EventDestinationUpdateParams < ::Stripe::RequestParams
        class EventFilters < ::Stripe::RequestParams
          class Typescript < ::Stripe::RequestParams
            # TypeScript expression evaluated against the thin event. Must return a boolean.
            sig { returns(String) }
            def source; end
            sig { params(_source: String).returns(String) }
            def source=(_source); end
            sig { params(source: String).void }
            def initialize(source: nil); end
          end
          # The language of the filter expression.
          sig { returns(String) }
          def language; end
          sig { params(_language: String).returns(String) }
          def language=(_language); end
          # The TypeScript expression. Present when language is typescript.
          sig {
            returns(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters::Typescript)
           }
          def typescript; end
          sig {
            params(_typescript: ::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters::Typescript).returns(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters::Typescript)
           }
          def typescript=(_typescript); end
          sig {
            params(language: String, typescript: ::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters::Typescript).void
           }
          def initialize(language: nil, typescript: nil); end
        end
        class WebhookEndpoint < ::Stripe::RequestParams
          # The URL where Stripe sends matching events. Live mode requires HTTPS; sandbox mode also supports HTTP.
          sig { returns(String) }
          def url; end
          sig { params(_url: String).returns(String) }
          def url=(_url); end
          sig { params(url: String).void }
          def initialize(url: nil); end
        end
        # An optional user-defined description of the destination's purpose; it does not control routing.
        sig { returns(T.nilable(String)) }
        def description; end
        sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
        def description=(_description); end
        # The list of event types enabled for delivery to this destination. Event scopes are configured when the destination is created.
        sig { returns(T.nilable(T::Array[String])) }
        def enabled_events; end
        sig {
          params(_enabled_events: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
         }
        def enabled_events=(_enabled_events); end
        # Filters keyed by event type. Omit this field to leave stored filters unchanged. A null value
        # removes the filter for that event type. Null for the whole field is invalid.
        sig {
          returns(T.nilable(T::Hash[String, T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters)]))
         }
        def event_filters; end
        sig {
          params(_event_filters: T.nilable(T::Hash[String, T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters)])).returns(T.nilable(T::Hash[String, T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters)]))
         }
        def event_filters=(_event_filters); end
        # Stripe API version used to compile filters changed by this update. When omitted, the stored
        # version is kept. The first filters added to a destination use the request Stripe-Version when
        # this field is omitted.
        sig { returns(T.nilable(String)) }
        def event_filters_api_version; end
        sig { params(_event_filters_api_version: T.nilable(String)).returns(T.nilable(String)) }
        def event_filters_api_version=(_event_filters_api_version); end
        # Include the normally redacted `webhook_endpoint.url` in the response.
        sig { returns(T.nilable(T::Array[String])) }
        def include; end
        sig { params(_include: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def include=(_include); end
        # Metadata.
        sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, T.nilable(String)])).returns(T.nilable(T::Hash[String, T.nilable(String)]))
         }
        def metadata=(_metadata); end
        # A user-defined label for identifying the destination; it does not control routing.
        sig { returns(T.nilable(String)) }
        def name; end
        sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
        def name=(_name); end
        # New delivery target for the webhook endpoint. Live mode requires HTTPS; sandbox mode also supports HTTP.
        sig {
          returns(T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::WebhookEndpoint))
         }
        def webhook_endpoint; end
        sig {
          params(_webhook_endpoint: T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::WebhookEndpoint)).returns(T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::WebhookEndpoint))
         }
        def webhook_endpoint=(_webhook_endpoint); end
        sig {
          params(description: T.nilable(String), enabled_events: T.nilable(T::Array[String]), event_filters: T.nilable(T::Hash[String, T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::EventFilters)]), event_filters_api_version: T.nilable(String), include: T.nilable(T::Array[String]), metadata: T.nilable(T::Hash[String, T.nilable(String)]), name: T.nilable(String), webhook_endpoint: T.nilable(::Stripe::V2::Core::EventDestinationUpdateParams::WebhookEndpoint)).void
         }
        def initialize(
          description: nil,
          enabled_events: nil,
          event_filters: nil,
          event_filters_api_version: nil,
          include: nil,
          metadata: nil,
          name: nil,
          webhook_endpoint: nil
        ); end
      end
    end
  end
end