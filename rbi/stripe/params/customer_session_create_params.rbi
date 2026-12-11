# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  class CustomerSessionCreateParams < ::Stripe::RequestParams
    class Components < ::Stripe::RequestParams
      class ActiveEntitlements < ::Stripe::RequestParams
        # Whether the active entitlements is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        sig { params(enabled: T::Boolean).void }
        def initialize(enabled: nil); end
      end
      class BuyButton < ::Stripe::RequestParams
        # Whether the buy button is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        sig { params(enabled: T::Boolean).void }
        def initialize(enabled: nil); end
      end
      class CustomerPortal < ::Stripe::RequestParams
        # Whether the customer portal is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        sig { params(enabled: T::Boolean).void }
        def initialize(enabled: nil); end
      end
      class CustomerSheet < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the customer sheet displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          sig { returns(T.nilable(T::Array[String])) }
          def payment_method_allow_redisplay_filters; end
          sig {
            params(_payment_method_allow_redisplay_filters: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
           }
          def payment_method_allow_redisplay_filters=(_payment_method_allow_redisplay_filters); end
          # Controls whether the customer sheet displays the option to remove a saved payment method."
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          sig { returns(T.nilable(String)) }
          def payment_method_remove; end
          sig { params(_payment_method_remove: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_remove=(_payment_method_remove); end
          sig {
            params(payment_method_allow_redisplay_filters: T.nilable(T::Array[String]), payment_method_remove: T.nilable(String)).void
           }
          def initialize(
            payment_method_allow_redisplay_filters: nil,
            payment_method_remove: nil
          ); end
        end
        # Whether the customer sheet is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        # This hash defines whether the customer sheet supports certain features.
        sig {
          returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet::Features))
         }
        def features; end
        sig {
          params(_features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet::Features)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet::Features))
         }
        def features=(_features); end
        sig {
          params(enabled: T::Boolean, features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet::Features)).void
         }
        def initialize(enabled: nil, features: nil); end
      end
      class MobilePaymentElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the mobile payment element displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          sig { returns(T.nilable(T::Array[String])) }
          def payment_method_allow_redisplay_filters; end
          sig {
            params(_payment_method_allow_redisplay_filters: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
           }
          def payment_method_allow_redisplay_filters=(_payment_method_allow_redisplay_filters); end
          # Controls whether or not the mobile payment element shows saved payment methods.
          sig { returns(T.nilable(String)) }
          def payment_method_redisplay; end
          sig { params(_payment_method_redisplay: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_redisplay=(_payment_method_redisplay); end
          # Controls whether the mobile payment element displays the option to remove a saved payment method."
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          sig { returns(T.nilable(String)) }
          def payment_method_remove; end
          sig { params(_payment_method_remove: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_remove=(_payment_method_remove); end
          # Controls whether the mobile payment element displays a checkbox offering to save a new payment method.
          #
          # If a customer checks the box, the [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) value on the PaymentMethod is set to `'always'` at confirmation time. For PaymentIntents, the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value is also set to the value defined in `payment_method_save_usage`.
          sig { returns(T.nilable(String)) }
          def payment_method_save; end
          sig { params(_payment_method_save: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_save=(_payment_method_save); end
          # Allows overriding the value of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) when saving a new payment method when payment_method_save is set to disabled. Use values: "always", "limited", or "unspecified".
          #
          # If not specified, defaults to `nil` (no override value).
          sig { returns(T.nilable(String)) }
          def payment_method_save_allow_redisplay_override; end
          sig {
            params(_payment_method_save_allow_redisplay_override: T.nilable(String)).returns(T.nilable(String))
           }
          def payment_method_save_allow_redisplay_override=(
            _payment_method_save_allow_redisplay_override
          ); end
          sig {
            params(payment_method_allow_redisplay_filters: T.nilable(T::Array[String]), payment_method_redisplay: T.nilable(String), payment_method_remove: T.nilable(String), payment_method_save: T.nilable(String), payment_method_save_allow_redisplay_override: T.nilable(String)).void
           }
          def initialize(
            payment_method_allow_redisplay_filters: nil,
            payment_method_redisplay: nil,
            payment_method_remove: nil,
            payment_method_save: nil,
            payment_method_save_allow_redisplay_override: nil
          ); end
        end
        # Whether the mobile payment element is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        # This hash defines whether the mobile payment element supports certain features.
        sig {
          returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement::Features))
         }
        def features; end
        sig {
          params(_features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement::Features)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement::Features))
         }
        def features=(_features); end
        sig {
          params(enabled: T::Boolean, features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement::Features)).void
         }
        def initialize(enabled: nil, features: nil); end
      end
      class PaymentElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # A list of [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) values that controls which saved payment methods the Payment Element displays by filtering to only show payment methods with an `allow_redisplay` value that is present in this list.
          #
          # If not specified, defaults to ["always"]. In order to display all saved payment methods, specify ["always", "limited", "unspecified"].
          sig { returns(T.nilable(T::Array[String])) }
          def payment_method_allow_redisplay_filters; end
          sig {
            params(_payment_method_allow_redisplay_filters: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
           }
          def payment_method_allow_redisplay_filters=(_payment_method_allow_redisplay_filters); end
          # The ID of a saved payment method to select when the Payment Element renders, for example `pm_1MqLiJLkdIwHu7ixUEgbFdYF`. Takes precedence over the customer's default payment method. If the ID doesn't match one of the payment methods the Element is displaying, the Element selects a payment method as it normally would and no error is returned. Preselecting a payment method never changes which payment methods the Element displays, and never modifies the payment method, the customer, or this session. Customer Sessions can't be updated, so create a new one to change the preselection.
          sig { returns(T.nilable(String)) }
          def payment_method_preselect; end
          sig { params(_payment_method_preselect: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_preselect=(_payment_method_preselect); end
          # Controls whether or not the Payment Element shows saved payment methods. This parameter defaults to `disabled`.
          sig { returns(T.nilable(String)) }
          def payment_method_redisplay; end
          sig { params(_payment_method_redisplay: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_redisplay=(_payment_method_redisplay); end
          # Determines the max number of saved payment methods for the Payment Element to display. This parameter defaults to `3`. The maximum redisplay limit is `10`.
          sig { returns(T.nilable(Integer)) }
          def payment_method_redisplay_limit; end
          sig {
            params(_payment_method_redisplay_limit: T.nilable(Integer)).returns(T.nilable(Integer))
           }
          def payment_method_redisplay_limit=(_payment_method_redisplay_limit); end
          # Controls whether the Payment Element displays the option to remove a saved payment method. This parameter defaults to `disabled`.
          #
          # Allowing buyers to remove their saved payment methods impacts subscriptions that depend on that payment method. Removing the payment method detaches the [`customer` object](https://docs.stripe.com/api/payment_methods/object#payment_method_object-customer) from that [PaymentMethod](https://docs.stripe.com/api/payment_methods).
          sig { returns(T.nilable(String)) }
          def payment_method_remove; end
          sig { params(_payment_method_remove: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_remove=(_payment_method_remove); end
          # Controls whether the Payment Element displays a checkbox offering to save a new payment method. This parameter defaults to `disabled`.
          #
          # If a customer checks the box, the [`allow_redisplay`](https://docs.stripe.com/api/payment_methods/object#payment_method_object-allow_redisplay) value on the PaymentMethod is set to `'always'` at confirmation time. For PaymentIntents, the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value is also set to the value defined in `payment_method_save_usage`.
          sig { returns(T.nilable(String)) }
          def payment_method_save; end
          sig { params(_payment_method_save: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_save=(_payment_method_save); end
          # When using PaymentIntents and the customer checks the save checkbox, this field determines the [`setup_future_usage`](https://docs.stripe.com/api/payment_intents/object#payment_intent_object-setup_future_usage) value used to confirm the PaymentIntent.
          #
          # When using SetupIntents, directly configure the [`usage`](https://docs.stripe.com/api/setup_intents/object#setup_intent_object-usage) value on SetupIntent creation.
          sig { returns(T.nilable(String)) }
          def payment_method_save_usage; end
          sig { params(_payment_method_save_usage: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method_save_usage=(_payment_method_save_usage); end
          sig {
            params(payment_method_allow_redisplay_filters: T.nilable(T::Array[String]), payment_method_preselect: T.nilable(String), payment_method_redisplay: T.nilable(String), payment_method_redisplay_limit: T.nilable(Integer), payment_method_remove: T.nilable(String), payment_method_save: T.nilable(String), payment_method_save_usage: T.nilable(String)).void
           }
          def initialize(
            payment_method_allow_redisplay_filters: nil,
            payment_method_preselect: nil,
            payment_method_redisplay: nil,
            payment_method_redisplay_limit: nil,
            payment_method_remove: nil,
            payment_method_save: nil,
            payment_method_save_usage: nil
          ); end
        end
        # Whether the Payment Element is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        # This hash defines whether the Payment Element supports certain features.
        sig {
          returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement::Features))
         }
        def features; end
        sig {
          params(_features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement::Features)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement::Features))
         }
        def features=(_features); end
        sig {
          params(enabled: T::Boolean, features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement::Features)).void
         }
        def initialize(enabled: nil, features: nil); end
      end
      class PricingTable < ::Stripe::RequestParams
        # Whether the pricing table is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        sig { params(enabled: T::Boolean).void }
        def initialize(enabled: nil); end
      end
      class TaxIdElement < ::Stripe::RequestParams
        class Features < ::Stripe::RequestParams
          # Controls whether the Tax ID Element displays saved tax IDs for the customer. This parameter defaults to `disabled`.
          #
          # When enabled, the Tax ID Element will show existing tax IDs associated with the customer, allowing them to select from previously saved tax identification numbers.
          sig { returns(T.nilable(String)) }
          def tax_id_redisplay; end
          sig { params(_tax_id_redisplay: T.nilable(String)).returns(T.nilable(String)) }
          def tax_id_redisplay=(_tax_id_redisplay); end
          # Controls whether the Tax ID Element allows merchants to save new tax IDs for their customer. This parameter defaults to `disabled`.
          #
          # When enabled, customers can enter and save new tax identification numbers during the payment flow, which will be stored securely and associated with their customer object for future use.
          sig { returns(T.nilable(String)) }
          def tax_id_save; end
          sig { params(_tax_id_save: T.nilable(String)).returns(T.nilable(String)) }
          def tax_id_save=(_tax_id_save); end
          sig { params(tax_id_redisplay: T.nilable(String), tax_id_save: T.nilable(String)).void }
          def initialize(tax_id_redisplay: nil, tax_id_save: nil); end
        end
        # Whether the Tax ID Element is enabled.
        sig { returns(T::Boolean) }
        def enabled; end
        sig { params(_enabled: T::Boolean).returns(T::Boolean) }
        def enabled=(_enabled); end
        # This hash defines whether the Tax ID Element supports certain features.
        sig {
          returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement::Features))
         }
        def features; end
        sig {
          params(_features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement::Features)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement::Features))
         }
        def features=(_features); end
        sig {
          params(enabled: T::Boolean, features: T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement::Features)).void
         }
        def initialize(enabled: nil, features: nil); end
      end
      # Configuration for active entitlements.
      sig {
        returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::ActiveEntitlements))
       }
      def active_entitlements; end
      sig {
        params(_active_entitlements: T.nilable(::Stripe::CustomerSessionCreateParams::Components::ActiveEntitlements)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::ActiveEntitlements))
       }
      def active_entitlements=(_active_entitlements); end
      # Configuration for buy button.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::BuyButton)) }
      def buy_button; end
      sig {
        params(_buy_button: T.nilable(::Stripe::CustomerSessionCreateParams::Components::BuyButton)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::BuyButton))
       }
      def buy_button=(_buy_button); end
      # Configuration for customer portal.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerPortal)) }
      def customer_portal; end
      sig {
        params(_customer_portal: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerPortal)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerPortal))
       }
      def customer_portal=(_customer_portal); end
      # Configuration for the customer sheet.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet)) }
      def customer_sheet; end
      sig {
        params(_customer_sheet: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet))
       }
      def customer_sheet=(_customer_sheet); end
      # Configuration for the mobile payment element.
      sig {
        returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement))
       }
      def mobile_payment_element; end
      sig {
        params(_mobile_payment_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement))
       }
      def mobile_payment_element=(_mobile_payment_element); end
      # Configuration for the Payment Element.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement)) }
      def payment_element; end
      sig {
        params(_payment_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement))
       }
      def payment_element=(_payment_element); end
      # Configuration for the pricing table.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PricingTable)) }
      def pricing_table; end
      sig {
        params(_pricing_table: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PricingTable)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::PricingTable))
       }
      def pricing_table=(_pricing_table); end
      # Configuration for the Tax ID Element.
      sig { returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement)) }
      def tax_id_element; end
      sig {
        params(_tax_id_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement)).returns(T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement))
       }
      def tax_id_element=(_tax_id_element); end
      sig {
        params(active_entitlements: T.nilable(::Stripe::CustomerSessionCreateParams::Components::ActiveEntitlements), buy_button: T.nilable(::Stripe::CustomerSessionCreateParams::Components::BuyButton), customer_portal: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerPortal), customer_sheet: T.nilable(::Stripe::CustomerSessionCreateParams::Components::CustomerSheet), mobile_payment_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::MobilePaymentElement), payment_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PaymentElement), pricing_table: T.nilable(::Stripe::CustomerSessionCreateParams::Components::PricingTable), tax_id_element: T.nilable(::Stripe::CustomerSessionCreateParams::Components::TaxIdElement)).void
       }
      def initialize(
        active_entitlements: nil,
        buy_button: nil,
        customer_portal: nil,
        customer_sheet: nil,
        mobile_payment_element: nil,
        payment_element: nil,
        pricing_table: nil,
        tax_id_element: nil
      ); end
    end
    # Configuration for each component. At least 1 component must be enabled.
    sig { returns(::Stripe::CustomerSessionCreateParams::Components) }
    def components; end
    sig {
      params(_components: ::Stripe::CustomerSessionCreateParams::Components).returns(::Stripe::CustomerSessionCreateParams::Components)
     }
    def components=(_components); end
    # The ID of an existing customer for which to create the Customer Session.
    sig { returns(T.nilable(String)) }
    def customer; end
    sig { params(_customer: T.nilable(String)).returns(T.nilable(String)) }
    def customer=(_customer); end
    # The ID of an existing Account for which to create the Customer Session.
    sig { returns(T.nilable(String)) }
    def customer_account; end
    sig { params(_customer_account: T.nilable(String)).returns(T.nilable(String)) }
    def customer_account=(_customer_account); end
    # Specifies which fields in the response should be expanded.
    sig { returns(T.nilable(T::Array[String])) }
    def expand; end
    sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
    def expand=(_expand); end
    sig {
      params(components: ::Stripe::CustomerSessionCreateParams::Components, customer: T.nilable(String), customer_account: T.nilable(String), expand: T.nilable(T::Array[String])).void
     }
    def initialize(components: nil, customer: nil, customer_account: nil, expand: nil); end
  end
end