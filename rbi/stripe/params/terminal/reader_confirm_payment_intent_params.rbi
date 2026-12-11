# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Terminal
    class ReaderConfirmPaymentIntentParams < ::Stripe::RequestParams
      class ConfirmConfig < ::Stripe::RequestParams
        class Surcharge < ::Stripe::RequestParams
          class Consent < ::Stripe::RequestParams
            # Whether to collect consent for surcharging.
            sig { returns(String) }
            def collection; end
            sig { params(_collection: String).returns(String) }
            def collection=(_collection); end
            # The notice to display to the customer when collecting consent for surcharging.
            sig { returns(T.nilable(String)) }
            def notice; end
            sig { params(_notice: T.nilable(String)).returns(T.nilable(String)) }
            def notice=(_notice); end
            # The simulated consent result. Only available for simulated readers in a sandbox with consent collection enabled.
            sig { returns(T.nilable(String)) }
            def simulated_result; end
            sig { params(_simulated_result: T.nilable(String)).returns(T.nilable(String)) }
            def simulated_result=(_simulated_result); end
            sig {
              params(collection: String, notice: T.nilable(String), simulated_result: T.nilable(String)).void
             }
            def initialize(collection: nil, notice: nil, simulated_result: nil); end
          end
          # The surcharge amount to apply to the transaction in cents.
          sig { returns(Integer) }
          def amount; end
          sig { params(_amount: Integer).returns(Integer) }
          def amount=(_amount); end
          # The consent information for the surcharge.
          sig {
            returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge::Consent))
           }
          def consent; end
          sig {
            params(_consent: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge::Consent)).returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge::Consent))
           }
          def consent=(_consent); end
          sig {
            params(amount: Integer, consent: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge::Consent)).void
           }
          def initialize(amount: nil, consent: nil); end
        end
        # Surcharge amount to use when confirming the PaymentIntent. Use `confirm_config[surcharge][amount]` instead.
        sig { returns(T.nilable(Integer)) }
        def amount_surcharge; end
        sig { params(_amount_surcharge: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def amount_surcharge=(_amount_surcharge); end
        # The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app or site. If you'd prefer to redirect to a mobile application, you can alternatively supply an application URI scheme.
        sig { returns(T.nilable(String)) }
        def return_url; end
        sig { params(_return_url: T.nilable(String)).returns(T.nilable(String)) }
        def return_url=(_return_url); end
        # Configure surcharge related parameters for the transaction.
        sig {
          returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge))
         }
        def surcharge; end
        sig {
          params(_surcharge: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge)).returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge))
         }
        def surcharge=(_surcharge); end
        sig {
          params(amount_surcharge: T.nilable(Integer), return_url: T.nilable(String), surcharge: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig::Surcharge)).void
         }
        def initialize(amount_surcharge: nil, return_url: nil, surcharge: nil); end
      end
      # Configuration overrides for this confirmation, such as surcharge settings and return URL.
      sig {
        returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig))
       }
      def confirm_config; end
      sig {
        params(_confirm_config: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig)).returns(T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig))
       }
      def confirm_config=(_confirm_config); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # The ID of the PaymentIntent to confirm.
      sig { returns(String) }
      def payment_intent; end
      sig { params(_payment_intent: String).returns(String) }
      def payment_intent=(_payment_intent); end
      sig {
        params(confirm_config: T.nilable(::Stripe::Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig), expand: T.nilable(T::Array[String]), payment_intent: String).void
       }
      def initialize(confirm_config: nil, expand: nil, payment_intent: nil); end
    end
  end
end