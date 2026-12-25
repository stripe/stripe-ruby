# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Radar
    class PaymentEvaluationCreateParams < ::Stripe::RequestParams
      class ClientDeviceMetadataDetails < ::Stripe::RequestParams
        class Data < ::Stripe::RequestParams
          # The IP address of the client device.
          sig { returns(String) }
          def ip; end
          sig { params(_ip: String).returns(String) }
          def ip=(_ip); end
          # Pasted fields from the checkout flow.
          sig { returns(T.nilable(T::Array[String])) }
          def pasted_fields; end
          sig {
            params(_pasted_fields: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
           }
          def pasted_fields=(_pasted_fields); end
          # The referrer of the client device.
          sig { returns(T.nilable(String)) }
          def referrer; end
          sig { params(_referrer: T.nilable(String)).returns(T.nilable(String)) }
          def referrer=(_referrer); end
          # The time on page in milliseconds.
          sig { returns(T.nilable(Integer)) }
          def time_on_page_ms; end
          sig { params(_time_on_page_ms: T.nilable(Integer)).returns(T.nilable(Integer)) }
          def time_on_page_ms=(_time_on_page_ms); end
          # The user agent of the client device.
          sig { returns(String) }
          def user_agent; end
          sig { params(_user_agent: String).returns(String) }
          def user_agent=(_user_agent); end
          sig {
            params(ip: String, pasted_fields: T.nilable(T::Array[String]), referrer: T.nilable(String), time_on_page_ms: T.nilable(Integer), user_agent: String).void
           }
          def initialize(
            ip: nil,
            pasted_fields: nil,
            referrer: nil,
            time_on_page_ms: nil,
            user_agent: nil
          ); end
        end
        # Direct client device attributes such as IP address and user agent. Use this as an alternative to radar_session when a Radar Session isn't available.
        sig {
          returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails::Data))
         }
        def data; end
        sig {
          params(_data: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails::Data)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails::Data))
         }
        def data=(_data); end
        # ID for the Radar Session to associate with the payment evaluation. A [Radar Session](https://docs.stripe.com/radar/radar-session) is a snapshot of the browser metadata and device details that help Radar make more accurate predictions on your payments.
        sig { returns(T.nilable(String)) }
        def radar_session; end
        sig { params(_radar_session: T.nilable(String)).returns(T.nilable(String)) }
        def radar_session=(_radar_session); end
        sig {
          params(data: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails::Data), radar_session: T.nilable(String)).void
         }
        def initialize(data: nil, radar_session: nil); end
      end
      class CustomerDetails < ::Stripe::RequestParams
        # The ID of the customer associated with the payment evaluation.
        sig { returns(T.nilable(String)) }
        def customer; end
        sig { params(_customer: T.nilable(String)).returns(T.nilable(String)) }
        def customer=(_customer); end
        # The ID of the Account representing the customer associated with the payment evaluation.
        sig { returns(T.nilable(String)) }
        def customer_account; end
        sig { params(_customer_account: T.nilable(String)).returns(T.nilable(String)) }
        def customer_account=(_customer_account); end
        # The customer's email address.
        sig { returns(T.nilable(String)) }
        def email; end
        sig { params(_email: T.nilable(String)).returns(T.nilable(String)) }
        def email=(_email); end
        # The customer's full name or business name.
        sig { returns(T.nilable(String)) }
        def name; end
        sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
        def name=(_name); end
        # The customer's phone number.
        sig { returns(T.nilable(String)) }
        def phone; end
        sig { params(_phone: T.nilable(String)).returns(T.nilable(String)) }
        def phone=(_phone); end
        sig {
          params(customer: T.nilable(String), customer_account: T.nilable(String), email: T.nilable(String), name: T.nilable(String), phone: T.nilable(String)).void
         }
        def initialize(customer: nil, customer_account: nil, email: nil, name: nil, phone: nil); end
      end
      class PaymentDetails < ::Stripe::RequestParams
        class MoneyMovementDetails < ::Stripe::RequestParams
          class Card < ::Stripe::RequestParams
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            sig { params(_customer_presence: T.nilable(String)).returns(T.nilable(String)) }
            def customer_presence=(_customer_presence); end
            # Describes the type of payment.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            sig { params(_payment_type: T.nilable(String)).returns(T.nilable(String)) }
            def payment_type=(_payment_type); end
            sig {
              params(customer_presence: T.nilable(String), payment_type: T.nilable(String)).void
             }
            def initialize(customer_presence: nil, payment_type: nil); end
          end
          class SepaDebit < ::Stripe::RequestParams
            # Supply the SEPA Creditor Identifier configured for the intended debit with your selected processor. Obtain it from your processor's SEPA configuration API or onboarding/support information. Do not supply a statement descriptor, IBAN, processor merchant-account ID, or mandate reference. If the creditor identifier is unknown, omit it.
            sig { returns(T.nilable(String)) }
            def creditor_id; end
            sig { params(_creditor_id: T.nilable(String)).returns(T.nilable(String)) }
            def creditor_id=(_creditor_id); end
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            sig { params(_customer_presence: T.nilable(String)).returns(T.nilable(String)) }
            def customer_presence=(_customer_presence); end
            # Describes whether this payment is one-off or recurring.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            sig { params(_payment_type: T.nilable(String)).returns(T.nilable(String)) }
            def payment_type=(_payment_type); end
            sig {
              params(creditor_id: T.nilable(String), customer_presence: T.nilable(String), payment_type: T.nilable(String)).void
             }
            def initialize(creditor_id: nil, customer_presence: nil, payment_type: nil); end
          end
          class UsBankAccount < ::Stripe::RequestParams
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            sig { params(_customer_presence: T.nilable(String)).returns(T.nilable(String)) }
            def customer_presence=(_customer_presence); end
            # Describes the type of US bank account payment.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            sig { params(_payment_type: T.nilable(String)).returns(T.nilable(String)) }
            def payment_type=(_payment_type); end
            sig {
              params(customer_presence: T.nilable(String), payment_type: T.nilable(String)).void
             }
            def initialize(customer_presence: nil, payment_type: nil); end
          end
          # Describes card money movement details.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::Card))
           }
          def card; end
          sig {
            params(_card: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::Card)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::Card))
           }
          def card=(_card); end
          # Describes the type of money movement.
          sig { returns(String) }
          def money_movement_type; end
          sig { params(_money_movement_type: String).returns(String) }
          def money_movement_type=(_money_movement_type); end
          # Describes SEPA debit money movement details.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::SepaDebit))
           }
          def sepa_debit; end
          sig {
            params(_sepa_debit: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::SepaDebit)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::SepaDebit))
           }
          def sepa_debit=(_sepa_debit); end
          # Describes US bank account money movement details.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::UsBankAccount))
           }
          def us_bank_account; end
          sig {
            params(_us_bank_account: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::UsBankAccount)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::UsBankAccount))
           }
          def us_bank_account=(_us_bank_account); end
          sig {
            params(card: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::Card), money_movement_type: String, sepa_debit: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::SepaDebit), us_bank_account: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails::UsBankAccount)).void
           }
          def initialize(
            card: nil,
            money_movement_type: nil,
            sepa_debit: nil,
            us_bank_account: nil
          ); end
        end
        class PaymentMethodDetails < ::Stripe::RequestParams
          class BillingDetails < ::Stripe::RequestParams
            class Address < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              sig { returns(T.nilable(String)) }
              def city; end
              sig { params(_city: T.nilable(String)).returns(T.nilable(String)) }
              def city=(_city); end
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              sig { returns(T.nilable(String)) }
              def country; end
              sig { params(_country: T.nilable(String)).returns(T.nilable(String)) }
              def country=(_country); end
              # Address line 1, such as the street, PO Box, or company name.
              sig { returns(T.nilable(String)) }
              def line1; end
              sig { params(_line1: T.nilable(String)).returns(T.nilable(String)) }
              def line1=(_line1); end
              # Address line 2, such as the apartment, suite, unit, or building.
              sig { returns(T.nilable(String)) }
              def line2; end
              sig { params(_line2: T.nilable(String)).returns(T.nilable(String)) }
              def line2=(_line2); end
              # ZIP or postal code.
              sig { returns(T.nilable(String)) }
              def postal_code; end
              sig { params(_postal_code: T.nilable(String)).returns(T.nilable(String)) }
              def postal_code=(_postal_code); end
              # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
              sig { returns(T.nilable(String)) }
              def state; end
              sig { params(_state: T.nilable(String)).returns(T.nilable(String)) }
              def state=(_state); end
              sig {
                params(city: T.nilable(String), country: T.nilable(String), line1: T.nilable(String), line2: T.nilable(String), postal_code: T.nilable(String), state: T.nilable(String)).void
               }
              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil
              ); end
            end
            # Billing address.
            sig {
              returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails::Address))
             }
            def address; end
            sig {
              params(_address: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails::Address)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails::Address))
             }
            def address=(_address); end
            # Email address.
            sig { returns(T.nilable(String)) }
            def email; end
            sig { params(_email: T.nilable(String)).returns(T.nilable(String)) }
            def email=(_email); end
            # Full name.
            sig { returns(T.nilable(String)) }
            def name; end
            sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
            def name=(_name); end
            # Billing phone number (including extension).
            sig { returns(T.nilable(String)) }
            def phone; end
            sig { params(_phone: T.nilable(String)).returns(T.nilable(String)) }
            def phone=(_phone); end
            sig {
              params(address: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails::Address), email: T.nilable(String), name: T.nilable(String), phone: T.nilable(String)).void
             }
            def initialize(address: nil, email: nil, name: nil, phone: nil); end
          end
          class Card < ::Stripe::RequestParams
            # The CVC of the card.
            sig { returns(T.nilable(String)) }
            def cvc; end
            sig { params(_cvc: T.nilable(String)).returns(T.nilable(String)) }
            def cvc=(_cvc); end
            # Two-digit number representing the card's expiration month.
            sig { returns(Integer) }
            def exp_month; end
            sig { params(_exp_month: Integer).returns(Integer) }
            def exp_month=(_exp_month); end
            # Four-digit number representing the card's expiration year.
            sig { returns(Integer) }
            def exp_year; end
            sig { params(_exp_year: Integer).returns(Integer) }
            def exp_year=(_exp_year); end
            # First six digits of the card number.
            sig { returns(T.nilable(String)) }
            def first6; end
            sig { params(_first6: T.nilable(String)).returns(T.nilable(String)) }
            def first6=(_first6); end
            # Last four digits of the card number.
            sig { returns(T.nilable(String)) }
            def last4; end
            sig { params(_last4: T.nilable(String)).returns(T.nilable(String)) }
            def last4=(_last4); end
            # The card number, as a string without any separators.
            sig { returns(T.nilable(String)) }
            def number; end
            sig { params(_number: T.nilable(String)).returns(T.nilable(String)) }
            def number=(_number); end
            sig {
              params(cvc: T.nilable(String), exp_month: Integer, exp_year: Integer, first6: T.nilable(String), last4: T.nilable(String), number: T.nilable(String)).void
             }
            def initialize(
              cvc: nil,
              exp_month: nil,
              exp_year: nil,
              first6: nil,
              last4: nil,
              number: nil
            ); end
          end
          class Cashapp < ::Stripe::RequestParams
            # A unique and immutable identifier assigned by Cash App to every buyer.
            sig { returns(String) }
            def buyer_id; end
            sig { params(_buyer_id: String).returns(String) }
            def buyer_id=(_buyer_id); end
            # A public identifier for buyers using Cash App.
            sig { returns(T.nilable(String)) }
            def cashtag; end
            sig { params(_cashtag: T.nilable(String)).returns(T.nilable(String)) }
            def cashtag=(_cashtag); end
            sig { params(buyer_id: String, cashtag: T.nilable(String)).void }
            def initialize(buyer_id: nil, cashtag: nil); end
          end
          class Paypal < ::Stripe::RequestParams
            # Two-letter ISO code representing the buyer's country.
            sig { returns(T.nilable(String)) }
            def country; end
            sig { params(_country: T.nilable(String)).returns(T.nilable(String)) }
            def country=(_country); end
            # PayPal account owner's email.
            sig { returns(String) }
            def payer_email; end
            sig { params(_payer_email: String).returns(String) }
            def payer_email=(_payer_email); end
            # PayPal account PayerID. This identifier uniquely identifies the PayPal customer.
            sig { returns(String) }
            def payer_id; end
            sig { params(_payer_id: String).returns(String) }
            def payer_id=(_payer_id); end
            # PayPal account owner's full name.
            sig { returns(T.nilable(String)) }
            def payer_name; end
            sig { params(_payer_name: T.nilable(String)).returns(T.nilable(String)) }
            def payer_name=(_payer_name); end
            sig {
              params(country: T.nilable(String), payer_email: String, payer_id: String, payer_name: T.nilable(String)).void
             }
            def initialize(country: nil, payer_email: nil, payer_id: nil, payer_name: nil); end
          end
          # Billing information associated with the payment evaluation.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails))
           }
          def billing_details; end
          sig {
            params(_billing_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails))
           }
          def billing_details=(_billing_details); end
          # Masked/raw PAN card details to use as an alternative to a payment_method token.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Card))
           }
          def card; end
          sig {
            params(_card: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Card)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Card))
           }
          def card=(_card); end
          # Inline Cash App Pay details.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Cashapp))
           }
          def cashapp; end
          sig {
            params(_cashapp: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Cashapp)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Cashapp))
           }
          def cashapp=(_cashapp); end
          # ID of the payment method used in this payment evaluation.
          sig { returns(T.nilable(String)) }
          def payment_method; end
          sig { params(_payment_method: T.nilable(String)).returns(T.nilable(String)) }
          def payment_method=(_payment_method); end
          # Inline PayPal details.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Paypal))
           }
          def paypal; end
          sig {
            params(_paypal: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Paypal)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Paypal))
           }
          def paypal=(_paypal); end
          # Type of the inline payment method details. Required when `payment_method` is omitted.
          sig { returns(T.nilable(String)) }
          def type; end
          sig { params(_type: T.nilable(String)).returns(T.nilable(String)) }
          def type=(_type); end
          sig {
            params(billing_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::BillingDetails), card: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Card), cashapp: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Cashapp), payment_method: T.nilable(String), paypal: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails::Paypal), type: T.nilable(String)).void
           }
          def initialize(
            billing_details: nil,
            card: nil,
            cashapp: nil,
            payment_method: nil,
            paypal: nil,
            type: nil
          ); end
        end
        class ShippingDetails < ::Stripe::RequestParams
          class Address < ::Stripe::RequestParams
            # City, district, suburb, town, or village.
            sig { returns(T.nilable(String)) }
            def city; end
            sig { params(_city: T.nilable(String)).returns(T.nilable(String)) }
            def city=(_city); end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(T.nilable(String)) }
            def country; end
            sig { params(_country: T.nilable(String)).returns(T.nilable(String)) }
            def country=(_country); end
            # Address line 1, such as the street, PO Box, or company name.
            sig { returns(T.nilable(String)) }
            def line1; end
            sig { params(_line1: T.nilable(String)).returns(T.nilable(String)) }
            def line1=(_line1); end
            # Address line 2, such as the apartment, suite, unit, or building.
            sig { returns(T.nilable(String)) }
            def line2; end
            sig { params(_line2: T.nilable(String)).returns(T.nilable(String)) }
            def line2=(_line2); end
            # ZIP or postal code.
            sig { returns(T.nilable(String)) }
            def postal_code; end
            sig { params(_postal_code: T.nilable(String)).returns(T.nilable(String)) }
            def postal_code=(_postal_code); end
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            sig { returns(T.nilable(String)) }
            def state; end
            sig { params(_state: T.nilable(String)).returns(T.nilable(String)) }
            def state=(_state); end
            sig {
              params(city: T.nilable(String), country: T.nilable(String), line1: T.nilable(String), line2: T.nilable(String), postal_code: T.nilable(String), state: T.nilable(String)).void
             }
            def initialize(
              city: nil,
              country: nil,
              line1: nil,
              line2: nil,
              postal_code: nil,
              state: nil
            ); end
          end
          # Shipping address.
          sig {
            returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails::Address))
           }
          def address; end
          sig {
            params(_address: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails::Address)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails::Address))
           }
          def address=(_address); end
          # Shipping name.
          sig { returns(T.nilable(String)) }
          def name; end
          sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
          def name=(_name); end
          # Shipping phone number.
          sig { returns(T.nilable(String)) }
          def phone; end
          sig { params(_phone: T.nilable(String)).returns(T.nilable(String)) }
          def phone=(_phone); end
          sig {
            params(address: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails::Address), name: T.nilable(String), phone: T.nilable(String)).void
           }
          def initialize(address: nil, name: nil, phone: nil); end
        end
        # The intended amount to collect with this payment. A positive integer representing how much to charge in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal) (for example, 100 cents to charge 1.00 USD or 100 to charge 100 Yen, a zero-decimal currency).
        sig { returns(Integer) }
        def amount; end
        sig { params(_amount: Integer).returns(Integer) }
        def amount=(_amount); end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        sig { params(_currency: String).returns(String) }
        def currency=(_currency); end
        # An arbitrary string attached to the object. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
        def description=(_description); end
        # Details about the payment's customer presence and type.
        sig {
          returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails))
         }
        def money_movement_details; end
        sig {
          params(_money_movement_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails))
         }
        def money_movement_details=(_money_movement_details); end
        # Details about the payment method to use for the payment.
        sig {
          returns(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails)
         }
        def payment_method_details; end
        sig {
          params(_payment_method_details: ::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails).returns(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails)
         }
        def payment_method_details=(_payment_method_details); end
        # Shipping details for the payment evaluation.
        sig {
          returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails))
         }
        def shipping_details; end
        sig {
          params(_shipping_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails))
         }
        def shipping_details=(_shipping_details); end
        # Payment statement descriptor.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        sig { params(_statement_descriptor: T.nilable(String)).returns(T.nilable(String)) }
        def statement_descriptor=(_statement_descriptor); end
        sig {
          params(amount: Integer, currency: String, description: T.nilable(String), money_movement_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::MoneyMovementDetails), payment_method_details: ::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::PaymentMethodDetails, shipping_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails::ShippingDetails), statement_descriptor: T.nilable(String)).void
         }
        def initialize(
          amount: nil,
          currency: nil,
          description: nil,
          money_movement_details: nil,
          payment_method_details: nil,
          shipping_details: nil,
          statement_descriptor: nil
        ); end
      end
      # Details about the Client Device Metadata to associate with the payment evaluation.
      sig {
        returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails))
       }
      def client_device_metadata_details; end
      sig {
        params(_client_device_metadata_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails)).returns(T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails))
       }
      def client_device_metadata_details=(_client_device_metadata_details); end
      # Details about the customer associated with the payment evaluation.
      sig { returns(::Stripe::Radar::PaymentEvaluationCreateParams::CustomerDetails) }
      def customer_details; end
      sig {
        params(_customer_details: ::Stripe::Radar::PaymentEvaluationCreateParams::CustomerDetails).returns(::Stripe::Radar::PaymentEvaluationCreateParams::CustomerDetails)
       }
      def customer_details=(_customer_details); end
      # Specifies which fields in the response should be expanded.
      sig { returns(T.nilable(T::Array[String])) }
      def expand; end
      sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
      def expand=(_expand); end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Individual keys can be unset by posting an empty value to them. All keys can be unset by posting an empty value to `metadata`.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def metadata; end
      sig {
        params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
       }
      def metadata=(_metadata); end
      # Details about the payment.
      sig { returns(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails) }
      def payment_details; end
      sig {
        params(_payment_details: ::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails).returns(::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails)
       }
      def payment_details=(_payment_details); end
      # The signals to return in the Payment Evaluation response. Must include `fraudulent_payment`. If omitted, defaults to requesting only `fraudulent_payment`.
      sig { returns(T.nilable(T::Array[String])) }
      def requested_signals; end
      sig {
        params(_requested_signals: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
       }
      def requested_signals=(_requested_signals); end
      sig {
        params(client_device_metadata_details: T.nilable(::Stripe::Radar::PaymentEvaluationCreateParams::ClientDeviceMetadataDetails), customer_details: ::Stripe::Radar::PaymentEvaluationCreateParams::CustomerDetails, expand: T.nilable(T::Array[String]), metadata: T.nilable(T::Hash[String, String]), payment_details: ::Stripe::Radar::PaymentEvaluationCreateParams::PaymentDetails, requested_signals: T.nilable(T::Array[String])).void
       }
      def initialize(
        client_device_metadata_details: nil,
        customer_details: nil,
        expand: nil,
        metadata: nil,
        payment_details: nil,
        requested_signals: nil
      ); end
    end
  end
end