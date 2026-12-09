# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # Snapshot events allow you to track and react to activity in your Stripe integration. When
  # the state of another API resource changes, Stripe creates an `Event` object that contains
  # all the relevant information associated with that action, including the affected API
  # resource. For example, a successful payment triggers a `charge.succeeded` event, which
  # contains the `Charge` in the event's data property. Some actions trigger multiple events.
  # For example, if you create a new subscription for a customer, it triggers both a
  # `customer.subscription.created` event and a `charge.succeeded` event.
  #
  # Configure an event destination in your account to listen for events that represent actions
  # your integration needs to respond to. Additionally, you can retrieve an individual event or
  # a list of events from the API.
  #
  # [Connect](https://docs.stripe.com/connect) platforms can also receive event notifications
  # that occur in their connected accounts. These events include an account attribute that
  # identifies the relevant connected account.
  #
  # You can access events through the [Retrieve Event API](https://docs.stripe.com/api/events#retrieve_event)
  # for 30 days.
  class Event < APIResource
    class Data < ::Stripe::StripeObject
      # Object containing the API resource relevant to the event. For example, an `invoice.created` event will have a full [invoice object](https://docs.stripe.com/api#invoice_object) as the value of the object key.
      sig { returns(T::Hash[String, T.untyped]) }
      def object; end
      # Object containing the names of the updated attributes and their values prior to the event (only included in events of type `*.updated`). If an array attribute has any updated elements, this object contains the entire array. In Stripe API versions 2017-04-06 or earlier, an updated array attribute in this object includes only the updated array elements.
      sig { returns(T.nilable(T::Hash[String, T.untyped])) }
      def previous_attributes; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Reason < ::Stripe::StripeObject
      class AutomationAction < ::Stripe::StripeObject
        class StripeSendWebhookCustomEvent < ::Stripe::StripeObject
          # Set of key-value pairs attached to the action when creating an Automation.
          sig { returns(T.nilable(T::Hash[String, String])) }
          def custom_data; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field stripe_send_webhook_custom_event
        sig { returns(T.nilable(StripeSendWebhookCustomEvent)) }
        def stripe_send_webhook_custom_event; end
        # The trigger name of the automation that triggered this action.
        #  Please visit [Revenue and retention automations](https://docs.stripe.com/billing/automations#choose-a-trigger) for all possible trigger names.
        sig { returns(String) }
        def trigger; end
        # The type of the `automation_action`.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {stripe_send_webhook_custom_event: StripeSendWebhookCustomEvent}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Request < ::Stripe::StripeObject
        # ID of the API request that caused the event. If null, the event was automatic (e.g., Stripe's automatic subscription handling). Request logs are available in the [dashboard](https://dashboard.stripe.com/logs), but currently not in the API.
        sig { returns(T.nilable(String)) }
        def id; end
        # The idempotency key transmitted during the request, if any. *Note: This property is populated only for events on or after May 23, 2017*.
        sig { returns(T.nilable(String)) }
        def idempotency_key; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field automation_action
      sig { returns(T.nilable(AutomationAction)) }
      def automation_action; end
      # Attribute for field request
      sig { returns(T.nilable(Request)) }
      def request; end
      # The type of the reason for the event.
      sig { returns(String) }
      def type; end
      def self.inner_class_types
        @inner_class_types = {automation_action: AutomationAction, request: Request}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Request < ::Stripe::StripeObject
      # ID of the API request that caused the event. If null, the event was automatic (e.g., Stripe's automatic subscription handling). Request logs are available in the [dashboard](https://dashboard.stripe.com/logs), but currently not in the API.
      sig { returns(T.nilable(String)) }
      def id; end
      # The idempotency key transmitted during the request, if any. *Note: This property is populated only for events on or after May 23, 2017*.
      sig { returns(T.nilable(String)) }
      def idempotency_key; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # The connected account that originates the event.
    sig { returns(T.nilable(String)) }
    def account; end
    # The Stripe API version used to render `data` when the event was created. The contents of `data` never change, so this value remains static regardless of the API version currently in use. This property is populated only for events created on or after October 31, 2014.
    sig { returns(T.nilable(String)) }
    def api_version; end
    # Authentication context needed to fetch the event or related object.
    sig { returns(T.nilable(String)) }
    def context; end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def created; end
    # Attribute for field data
    sig { returns(Data) }
    def data; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Number of webhooks that haven't been successfully delivered (for example, to return a 20x response). This count can include deliveries to endpoints that belong to Connect platforms or apps with access to your account. These endpoints don't appear when you list your account's webhook endpoints or event destinations. To see the delivery status for each endpoint, view the event in [Workbench](https://docs.stripe.com/workbench/overview#events).
    sig { returns(Integer) }
    def pending_webhooks; end
    # Information about the action that causes the event. Only present when the event is triggered by an API request or an [Automation](https://docs.stripe.com/billing/automations) action.
    sig { returns(T.nilable(Reason)) }
    def reason; end
    # Information on the API request that triggers the event.
    sig { returns(T.nilable(Request)) }
    def request; end
    # Description of the event (for example, `invoice.created` or `charge.refunded`).
    sig { returns(String) }
    def type; end
    # List events, going back up to 30 days. Each event data is rendered according to Stripe API version at its creation time, specified in [event object api_version attribute (not according to your current Stripe API version or Stripe-Version header). The list includes only events for the account that makes the request. A platform's list doesn't include events from its connected accounts. To list a connected account's events, make the request <a href="https://docs.stripe.com/connect/authentication">as the connected account](https://docs.stripe.com/api/events/object) using the Stripe-Account header.
    sig {
      params(params: T.any(::Stripe::EventListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
     }
    def self.list(params = {}, opts = {}); end
  end
end