# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Crypto
    class OnrampSessionCheckoutParams < ::Stripe::RequestParams
      class MandateData < ::Stripe::RequestParams
        class CustomerAcceptance < ::Stripe::RequestParams
          class Offline < ::Stripe::RequestParams; end

          class Online < ::Stripe::RequestParams
            # The IP address from which the Mandate was accepted by the customer.
            attr_accessor :ip_address
            # The user agent of the browser from which the Mandate was accepted by the customer.
            attr_accessor :user_agent

            def initialize(ip_address: nil, user_agent: nil)
              @ip_address = ip_address
              @user_agent = user_agent
            end
          end
          # The time at which the customer accepted the Mandate.
          attr_accessor :accepted_at
          # If this is a Mandate accepted offline, this hash contains details about the offline acceptance.
          attr_accessor :offline
          # If this is a Mandate accepted online, this hash contains details about the online acceptance.
          attr_accessor :online
          # The type of customer acceptance information included with the Mandate. One of `online` or `offline`.
          attr_accessor :type

          def initialize(accepted_at: nil, offline: nil, online: nil, type: nil)
            @accepted_at = accepted_at
            @offline = offline
            @online = online
            @type = type
          end
        end
        # This hash contains details about the customer acceptance of the Mandate.
        attr_accessor :customer_acceptance

        def initialize(customer_acceptance: nil)
          @customer_acceptance = customer_acceptance
        end
      end

      class PaymentMethodOptions < ::Stripe::RequestParams
        class Card < ::Stripe::RequestParams
          class NetworkToken < ::Stripe::RequestParams
            # The cryptogram, also known as the "token authentication verification value" (TAVV).
            # This value is base64-encoded and is retrieved from your Token Service
            # Provider. Provide a fresh cryptogram for each new authorization attempt.
            attr_accessor :cryptogram
            # The Electronic Commerce Indicator (ECI) returned by your Token Service
            # Provider along with the cryptogram for Visa network tokens. When used
            # alongside 3-D Secure, provide the ECI returned by your Token Service
            # Provider. Required for Visa network tokens. Omit for Mastercard network tokens.
            attr_accessor :electronic_commerce_indicator

            def initialize(cryptogram: nil, electronic_commerce_indicator: nil)
              @cryptogram = cryptogram
              @electronic_commerce_indicator = electronic_commerce_indicator
            end
          end
          # Network token specific transaction options.
          attr_accessor :network_token

          def initialize(network_token: nil)
            @network_token = network_token
          end
        end
        # Configuration for any card payments attempted during checkout.
        attr_accessor :card

        def initialize(card: nil)
          @card = card
        end
      end
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # This hash contains details about the mandate to create
      attr_accessor :mandate_data
      # Payment method-specific configuration for this checkout.
      attr_accessor :payment_method_options

      def initialize(expand: nil, mandate_data: nil, payment_method_options: nil)
        @expand = expand
        @mandate_data = mandate_data
        @payment_method_options = payment_method_options
      end
    end
  end
end
