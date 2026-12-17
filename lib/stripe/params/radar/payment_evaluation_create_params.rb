# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Radar
    class PaymentEvaluationCreateParams < ::Stripe::RequestParams
      class ClientDeviceMetadataDetails < ::Stripe::RequestParams
        class Data < ::Stripe::RequestParams
          # The IP address of the client device.
          attr_accessor :ip
          # Pasted fields from the checkout flow.
          attr_accessor :pasted_fields
          # The referrer of the client device.
          attr_accessor :referrer
          # The time on page in milliseconds.
          attr_accessor :time_on_page_ms
          # The user agent of the client device.
          attr_accessor :user_agent

          def initialize(
            ip: nil,
            pasted_fields: nil,
            referrer: nil,
            time_on_page_ms: nil,
            user_agent: nil
          )
            @ip = ip
            @pasted_fields = pasted_fields
            @referrer = referrer
            @time_on_page_ms = time_on_page_ms
            @user_agent = user_agent
          end
        end
        # Direct client device attributes such as IP address and user agent. Use this as an alternative to radar_session when a Radar Session isn't available.
        attr_accessor :data
        # ID for the Radar Session to associate with the payment evaluation. A [Radar Session](https://docs.stripe.com/radar/radar-session) is a snapshot of the browser metadata and device details that help Radar make more accurate predictions on your payments.
        attr_accessor :radar_session

        def initialize(data: nil, radar_session: nil)
          @data = data
          @radar_session = radar_session
        end
      end

      class CustomerDetails < ::Stripe::RequestParams
        # The ID of the customer associated with the payment evaluation.
        attr_accessor :customer
        # The ID of the Account representing the customer associated with the payment evaluation.
        attr_accessor :customer_account
        # The customer's email address.
        attr_accessor :email
        # The customer's full name or business name.
        attr_accessor :name
        # The customer's phone number.
        attr_accessor :phone

        def initialize(customer: nil, customer_account: nil, email: nil, name: nil, phone: nil)
          @customer = customer
          @customer_account = customer_account
          @email = email
          @name = name
          @phone = phone
        end
      end

      class PaymentDetails < ::Stripe::RequestParams
        class MoneyMovementDetails < ::Stripe::RequestParams
          class Card < ::Stripe::RequestParams
            # Describes the presence of the customer during the payment.
            attr_accessor :customer_presence
            # Describes the type of payment.
            attr_accessor :payment_type

            def initialize(customer_presence: nil, payment_type: nil)
              @customer_presence = customer_presence
              @payment_type = payment_type
            end
          end

          class SepaDebit < ::Stripe::RequestParams
            # Supply the SEPA Creditor Identifier configured for the intended debit with your selected processor. Obtain it from your processor's SEPA configuration API or onboarding/support information. Do not supply a statement descriptor, IBAN, processor merchant-account ID, or mandate reference. If the creditor identifier is unknown, omit it.
            attr_accessor :creditor_id
            # Describes the presence of the customer during the payment.
            attr_accessor :customer_presence
            # Describes whether this payment is one-off or recurring.
            attr_accessor :payment_type

            def initialize(creditor_id: nil, customer_presence: nil, payment_type: nil)
              @creditor_id = creditor_id
              @customer_presence = customer_presence
              @payment_type = payment_type
            end
          end

          class UsBankAccount < ::Stripe::RequestParams
            # Describes the presence of the customer during the payment.
            attr_accessor :customer_presence
            # Describes the type of US bank account payment.
            attr_accessor :payment_type

            def initialize(customer_presence: nil, payment_type: nil)
              @customer_presence = customer_presence
              @payment_type = payment_type
            end
          end
          # Describes card money movement details.
          attr_accessor :card
          # Describes the type of money movement.
          attr_accessor :money_movement_type
          # Describes SEPA debit money movement details.
          attr_accessor :sepa_debit
          # Describes US bank account money movement details.
          attr_accessor :us_bank_account

          def initialize(card: nil, money_movement_type: nil, sepa_debit: nil, us_bank_account: nil)
            @card = card
            @money_movement_type = money_movement_type
            @sepa_debit = sepa_debit
            @us_bank_account = us_bank_account
          end
        end

        class PaymentMethodDetails < ::Stripe::RequestParams
          class BillingDetails < ::Stripe::RequestParams
            class Address < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1, such as the street, PO Box, or company name.
              attr_accessor :line1
              # Address line 2, such as the apartment, suite, unit, or building.
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
              attr_accessor :state

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @state = state
              end
            end
            # Billing address.
            attr_accessor :address
            # Email address.
            attr_accessor :email
            # Full name.
            attr_accessor :name
            # Billing phone number (including extension).
            attr_accessor :phone

            def initialize(address: nil, email: nil, name: nil, phone: nil)
              @address = address
              @email = email
              @name = name
              @phone = phone
            end
          end

          class Card < ::Stripe::RequestParams
            # The CVC of the card.
            attr_accessor :cvc
            # Two-digit number representing the card's expiration month.
            attr_accessor :exp_month
            # Four-digit number representing the card's expiration year.
            attr_accessor :exp_year
            # First six digits of the card number.
            attr_accessor :first6
            # Last four digits of the card number.
            attr_accessor :last4
            # The card number, as a string without any separators.
            attr_accessor :number

            def initialize(
              cvc: nil,
              exp_month: nil,
              exp_year: nil,
              first6: nil,
              last4: nil,
              number: nil
            )
              @cvc = cvc
              @exp_month = exp_month
              @exp_year = exp_year
              @first6 = first6
              @last4 = last4
              @number = number
            end
          end

          class Cashapp < ::Stripe::RequestParams
            # A unique and immutable identifier assigned by Cash App to every buyer.
            attr_accessor :buyer_id
            # A public identifier for buyers using Cash App.
            attr_accessor :cashtag

            def initialize(buyer_id: nil, cashtag: nil)
              @buyer_id = buyer_id
              @cashtag = cashtag
            end
          end

          class Paypal < ::Stripe::RequestParams
            # Two-letter ISO code representing the buyer's country.
            attr_accessor :country
            # PayPal account owner's email.
            attr_accessor :payer_email
            # PayPal account PayerID. This identifier uniquely identifies the PayPal customer.
            attr_accessor :payer_id
            # PayPal account owner's full name.
            attr_accessor :payer_name

            def initialize(country: nil, payer_email: nil, payer_id: nil, payer_name: nil)
              @country = country
              @payer_email = payer_email
              @payer_id = payer_id
              @payer_name = payer_name
            end
          end
          # Billing information associated with the payment evaluation.
          attr_accessor :billing_details
          # Masked/raw PAN card details to use as an alternative to a payment_method token.
          attr_accessor :card
          # Inline Cash App Pay details.
          attr_accessor :cashapp
          # ID of the payment method used in this payment evaluation.
          attr_accessor :payment_method
          # Inline PayPal details.
          attr_accessor :paypal
          # Type of the inline payment method details. Required when `payment_method` is omitted.
          attr_accessor :type

          def initialize(
            billing_details: nil,
            card: nil,
            cashapp: nil,
            payment_method: nil,
            paypal: nil,
            type: nil
          )
            @billing_details = billing_details
            @card = card
            @cashapp = cashapp
            @payment_method = payment_method
            @paypal = paypal
            @type = type
          end
        end

        class ShippingDetails < ::Stripe::RequestParams
          class Address < ::Stripe::RequestParams
            # City, district, suburb, town, or village.
            attr_accessor :city
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            attr_accessor :country
            # Address line 1, such as the street, PO Box, or company name.
            attr_accessor :line1
            # Address line 2, such as the apartment, suite, unit, or building.
            attr_accessor :line2
            # ZIP or postal code.
            attr_accessor :postal_code
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            attr_accessor :state

            def initialize(
              city: nil,
              country: nil,
              line1: nil,
              line2: nil,
              postal_code: nil,
              state: nil
            )
              @city = city
              @country = country
              @line1 = line1
              @line2 = line2
              @postal_code = postal_code
              @state = state
            end
          end
          # Shipping address.
          attr_accessor :address
          # Shipping name.
          attr_accessor :name
          # Shipping phone number.
          attr_accessor :phone

          def initialize(address: nil, name: nil, phone: nil)
            @address = address
            @name = name
            @phone = phone
          end
        end
        # The intended amount to collect with this payment. A positive integer representing how much to charge in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal) (for example, 100 cents to charge 1.00 USD or 100 to charge 100 Yen, a zero-decimal currency).
        attr_accessor :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_accessor :currency
        # An arbitrary string attached to the object. Often useful for displaying to users.
        attr_accessor :description
        # Details about the payment's customer presence and type.
        attr_accessor :money_movement_details
        # Details about the payment method to use for the payment.
        attr_accessor :payment_method_details
        # Shipping details for the payment evaluation.
        attr_accessor :shipping_details
        # Payment statement descriptor.
        attr_accessor :statement_descriptor

        def initialize(
          amount: nil,
          currency: nil,
          description: nil,
          money_movement_details: nil,
          payment_method_details: nil,
          shipping_details: nil,
          statement_descriptor: nil
        )
          @amount = amount
          @currency = currency
          @description = description
          @money_movement_details = money_movement_details
          @payment_method_details = payment_method_details
          @shipping_details = shipping_details
          @statement_descriptor = statement_descriptor
        end
      end
      # Details about the Client Device Metadata to associate with the payment evaluation.
      attr_accessor :client_device_metadata_details
      # Details about the customer associated with the payment evaluation.
      attr_accessor :customer_details
      # Specifies which fields in the response should be expanded.
      attr_accessor :expand
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Individual keys can be unset by posting an empty value to them. All keys can be unset by posting an empty value to `metadata`.
      attr_accessor :metadata
      # Details about the payment.
      attr_accessor :payment_details
      # The signals to return in the Payment Evaluation response. Must include `fraudulent_payment`. If omitted, defaults to requesting only `fraudulent_payment`.
      attr_accessor :requested_signals

      def initialize(
        client_device_metadata_details: nil,
        customer_details: nil,
        expand: nil,
        metadata: nil,
        payment_details: nil,
        requested_signals: nil
      )
        @client_device_metadata_details = client_device_metadata_details
        @customer_details = customer_details
        @expand = expand
        @metadata = metadata
        @payment_details = payment_details
        @requested_signals = requested_signals
      end
    end
  end
end
