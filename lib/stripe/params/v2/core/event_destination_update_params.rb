# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      class EventDestinationUpdateParams < ::Stripe::RequestParams
        class EventFilters < ::Stripe::RequestParams
          class Typescript < ::Stripe::RequestParams
            # TypeScript expression evaluated against the thin event. Must return a boolean.
            attr_accessor :source

            def initialize(source: nil)
              @source = source
            end
          end
          # The language of the filter expression.
          attr_accessor :language
          # The TypeScript expression. Present when language is typescript.
          attr_accessor :typescript

          def initialize(language: nil, typescript: nil)
            @language = language
            @typescript = typescript
          end
        end

        class WebhookEndpoint < ::Stripe::RequestParams
          # The URL where Stripe sends matching events. Live mode requires HTTPS; sandbox mode also supports HTTP.
          attr_accessor :url

          def initialize(url: nil)
            @url = url
          end
        end
        # An optional user-defined description of the destination's purpose; it does not control routing.
        attr_accessor :description
        # The list of event types enabled for delivery to this destination. Event scopes are configured when the destination is created.
        attr_accessor :enabled_events
        # Filters keyed by event type. Omit this field to leave stored filters unchanged. A null value
        # removes the filter for that event type. Null for the whole field is invalid.
        attr_accessor :event_filters
        # Stripe API version used to compile filters changed by this update. When omitted, the stored
        # version is kept. The first filters added to a destination use the request Stripe-Version when
        # this field is omitted.
        attr_accessor :event_filters_api_version
        # Include the normally redacted `webhook_endpoint.url` in the response.
        attr_accessor :include
        # Metadata.
        attr_accessor :metadata
        # A user-defined label for identifying the destination; it does not control routing.
        attr_accessor :name
        # New delivery target for the webhook endpoint. Live mode requires HTTPS; sandbox mode also supports HTTP.
        attr_accessor :webhook_endpoint

        def initialize(
          description: nil,
          enabled_events: nil,
          event_filters: nil,
          event_filters_api_version: nil,
          include: nil,
          metadata: nil,
          name: nil,
          webhook_endpoint: nil
        )
          @description = description
          @enabled_events = enabled_events
          @event_filters = event_filters
          @event_filters_api_version = event_filters_api_version
          @include = include
          @metadata = metadata
          @name = name
          @webhook_endpoint = webhook_endpoint
        end
      end
    end
  end
end
