# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Terminal
    class ReaderConfirmPaymentIntentParams < ::Stripe::RequestParams
      class ConfirmConfig < ::Stripe::RequestParams
        class Surcharge < ::Stripe::RequestParams
          class Consent < ::Stripe::RequestParams
            # Whether to collect consent for surcharging.
            attr_accessor :collection
            # The notice to display to the customer when collecting consent for surcharging.
            attr_accessor :notice
            # The simulated consent result. Only available for simulated readers in a sandbox with consent collection enabled.
            attr_accessor :simulated_result

            def initialize(collection: nil, notice: nil, simulated_result: nil)
              @collection = collection
              @notice = notice
              @simulated_result = simulated_result
            end
          end
          # The surcharge amount to apply to the transaction in cents.
          attr_accessor :amount
          # The consent information for the surcharge.
          attr_accessor :consent

          def initialize(amount: nil, consent: nil)
            @amount = amount
            @consent = consent
          end
        end
        # Surcharge amount to use when confirming the PaymentIntent. Use `confirm_config[surcharge][amount]` instead.
        attr_accessor :amount_surcharge
        # The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app or site. If you'd prefer to redirect to a mobile application, you can alternatively supply an application URI scheme.
        attr_accessor :return_url
        # Configure surcharge related parameters for the transaction.
        attr_accessor :surcharge

        def initialize(amount_surcharge: nil, return_url: nil, surcharge: nil)
          @amount_surcharge = amount_surcharge
          @return_url = return_url
          @surcharge = surcharge
        end
      end
      # Configuration overrides for this confirmation, such as surcharge settings and return URL.
      attr_accessor :confirm_config
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # The ID of the PaymentIntent to confirm.
      attr_accessor :payment_intent

      def initialize(confirm_config: nil, expand: nil, payment_intent: nil)
        @confirm_config = confirm_config
        @expand = expand
        @payment_intent = payment_intent
      end
    end
  end
end
