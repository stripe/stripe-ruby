# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class CustomerSessionCreateParams < ::Stripe::RequestParams
    class Components < ::Stripe::RequestParams
      class ActiveEntitlements < ::Stripe::RequestParams
        # Whether the active entitlements is enabled.
        attr_accessor :enabled

        def initialize(enabled: nil)
          @enabled = enabled
        end
      end

      class BuyButton < ::Stripe::RequestParams
        # Whether the buy button is enabled.
        attr_accessor :enabled

        def initialize(enabled: nil)
          @enabled = enabled
        end
      end

      class CustomerPortal < ::Stripe::RequestParams
        # Whether the customer portal is enabled.
        attr_accessor :enabled

        def initialize(enabled: nil)
          @enabled = enabled
        end
      end

      class CustomerSheet < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the customer sheet displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          attr_accessor :payment_method_allow_redisplay_filters
          # Controls whether the customer sheet displays the option to remove a saved payment method."
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          attr_accessor :payment_method_remove

          def initialize(payment_method_allow_redisplay_filters: nil, payment_method_remove: nil)
            @payment_method_allow_redisplay_filters = payment_method_allow_redisplay_filters
            @payment_method_remove = payment_method_remove
          end
        end
        # Whether the customer sheet is enabled.
        attr_accessor :enabled
        # This hash defines whether the customer sheet supports certain features.
        attr_accessor :features

        def initialize(enabled: nil, features: nil)
          @enabled = enabled
          @features = features
        end
      end

      class MobilePaymentElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the mobile payment element displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          attr_accessor :payment_method_allow_redisplay_filters
          # Controls whether or not the mobile payment element shows saved payment methods.
          attr_accessor :payment_method_redisplay
          # Controls whether the mobile payment element displays the option to remove a saved payment method."
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          attr_accessor :payment_method_remove
          # Controls whether the mobile payment element displays a checkbox offering to save a new payment method.
          #
          # If a customer checks the box, the [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) value on the PaymentMethod is set to `'always'` at confirmation time. For PaymentIntents, the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value is also set to the value defined in `payment_method_save_usage`.
          attr_accessor :payment_method_save
          # Allows overriding the value of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) when saving a new payment method when payment_method_save is set to disabled. Use values: "always", "limited", or "unspecified".
          #
          # If not specified, defaults to `nil` (no override value).
          attr_accessor :payment_method_save_allow_redisplay_override

          def initialize(
            payment_method_allow_redisplay_filters: nil,
            payment_method_redisplay: nil,
            payment_method_remove: nil,
            payment_method_save: nil,
            payment_method_save_allow_redisplay_override: nil
          )
            @payment_method_allow_redisplay_filters = payment_method_allow_redisplay_filters
            @payment_method_redisplay = payment_method_redisplay
            @payment_method_remove = payment_method_remove
            @payment_method_save = payment_method_save
            @payment_method_save_allow_redisplay_override = payment_method_save_allow_redisplay_override
          end
        end
        # Whether the mobile payment element is enabled.
        attr_accessor :enabled
        # This hash defines whether the mobile payment element supports certain features.
        attr_accessor :features

        def initialize(enabled: nil, features: nil)
          @enabled = enabled
          @features = features
        end
      end

      class PaymentElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the Payment Element displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          attr_accessor :payment_method_allow_redisplay_filters
          # The ID of a saved payment method to select when the Payment Element renders, for example `pm_1MqLiJLkdIwHu7ixUEgbFdYF`. Takes precedence over the customer's default payment method. If the ID doesn't match one of the payment methods the Element is displaying, the Element selects a payment method as it normally would and no error is returned. Preselecting a payment method never changes which payment methods the Element displays, and never modifies the payment method, the customer, or this session. Customer Sessions can't be updated, so create a new one to change the preselection.
          attr_accessor :payment_method_preselect
          # Controls whether or not the Payment Element shows saved payment methods. This parameter defaults to `disabled`.
          attr_accessor :payment_method_redisplay
          # Determines the max number of saved payment methods for the Payment Element to display. This parameter defaults to `3`. The maximum redisplay limit is `10`.
          attr_accessor :payment_method_redisplay_limit
          # Controls whether the Payment Element displays the option to remove a saved payment method. This parameter defaults to `disabled`.
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          attr_accessor :payment_method_remove
          # Controls whether the Payment Element displays a checkbox offering to save a new payment method. This parameter defaults to `disabled`.
          #
          # If a customer checks the box, the [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) value on the PaymentMethod is set to `'always'` at confirmation time. For PaymentIntents, the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value is also set to the value defined in `payment_method_save_usage`.
          attr_accessor :payment_method_save
          # When using PaymentIntents and the customer checks the save checkbox, this field determines the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value used to confirm the PaymentIntent.
          #
          # When using SetupIntents, directly configure the [`usage`](https://docs.stripe.com/api/setup_intents/object#setup_intent_object-usage) value on SetupIntent creation.
          attr_accessor :payment_method_save_usage

          def initialize(
            payment_method_allow_redisplay_filters: nil,
            payment_method_preselect: nil,
            payment_method_redisplay: nil,
            payment_method_redisplay_limit: nil,
            payment_method_remove: nil,
            payment_method_save: nil,
            payment_method_save_usage: nil
          )
            @payment_method_allow_redisplay_filters = payment_method_allow_redisplay_filters
            @payment_method_preselect = payment_method_preselect
            @payment_method_redisplay = payment_method_redisplay
            @payment_method_redisplay_limit = payment_method_redisplay_limit
            @payment_method_remove = payment_method_remove
            @payment_method_save = payment_method_save
            @payment_method_save_usage = payment_method_save_usage
          end
        end
        # Whether the Payment Element is enabled.
        attr_accessor :enabled
        # This hash defines whether the Payment Element supports certain features.
        attr_accessor :features

        def initialize(enabled: nil, features: nil)
          @enabled = enabled
          @features = features
        end
      end

      class PricingTable < ::Stripe::RequestParams
        # Whether the pricing table is enabled.
        attr_accessor :enabled

        def initialize(enabled: nil)
          @enabled = enabled
        end
      end

      class TaxIdElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # Controls whether the Tax ID Element displays saved tax IDs for the customer. This parameter defaults to `disabled`.
          #
          # When enabled, the Tax ID Element will show existing tax IDs associated with the customer, allowing them to select from previously saved tax identification numbers.
          attr_accessor :tax_id_redisplay
          # Controls whether the Tax ID Element allows merchants to save new tax IDs for their customer. This parameter defaults to `disabled`.
          #
          # When enabled, customers can enter and save new tax identification numbers during the payment flow, which will be stored securely and associated with their customer object for future use.
          attr_accessor :tax_id_save

          def initialize(tax_id_redisplay: nil, tax_id_save: nil)
            @tax_id_redisplay = tax_id_redisplay
            @tax_id_save = tax_id_save
          end
        end
        # Whether the Tax ID Element is enabled.
        attr_accessor :enabled
        # This hash defines whether the Tax ID Element supports certain features.
        attr_accessor :features

        def initialize(enabled: nil, features: nil)
          @enabled = enabled
          @features = features
        end
      end
      # Configuration for active entitlements.
      attr_accessor :active_entitlements
      # Configuration for buy button.
      attr_accessor :buy_button
      # Configuration for customer portal.
      attr_accessor :customer_portal
      # Configuration for the customer sheet.
      attr_accessor :customer_sheet
      # Configuration for the mobile payment element.
      attr_accessor :mobile_payment_element
      # Configuration for the Payment Element.
      attr_accessor :payment_element
      # Configuration for the pricing table.
      attr_accessor :pricing_table
      # Configuration for the Tax ID Element.
      attr_accessor :tax_id_element

      def initialize(
        active_entitlements: nil,
        buy_button: nil,
        customer_portal: nil,
        customer_sheet: nil,
        mobile_payment_element: nil,
        payment_element: nil,
        pricing_table: nil,
        tax_id_element: nil
      )
        @active_entitlements = active_entitlements
        @buy_button = buy_button
        @customer_portal = customer_portal
        @customer_sheet = customer_sheet
        @mobile_payment_element = mobile_payment_element
        @payment_element = payment_element
        @pricing_table = pricing_table
        @tax_id_element = tax_id_element
      end
    end
    # Configuration for each component. At least 1 component must be enabled.
    attr_accessor :components
    # The ID of an existing customer for which to create the Customer Session.
    attr_accessor :customer
    # The ID of an existing Account for which to create the Customer Session.
    attr_accessor :customer_account
    # Specifies which fields in the response should be expanded.
    attr_accessor :expand

    def initialize(components: nil, customer: nil, customer_account: nil, expand: nil)
      @components = components
      @customer = customer
      @customer_account = customer_account
      @expand = expand
    end
  end
end
