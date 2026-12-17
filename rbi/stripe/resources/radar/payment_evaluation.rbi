# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Radar
    # Payment Evaluations represent the risk lifecycle of an externally processed payment. It includes the Radar risk score from Stripe, payment outcome taken by the merchant or processor, and any post transaction events, such as refunds or disputes. See the [Radar API guide](https://docs.stripe.com/radar/multiprocessor) for integration steps.
    class PaymentEvaluation < APIResource
      class AdditionalDetails < ::Stripe::StripeObject
        class NameVerification < ::Stripe::StripeObject
          # The name verification result.
          sig { returns(String) }
          def outcome; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field name_verification
        sig { returns(T.nilable(NameVerification)) }
        def name_verification; end
        def self.inner_class_types
          @inner_class_types = {name_verification: NameVerification}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ClientDeviceMetadataDetails < ::Stripe::StripeObject
        class Data < ::Stripe::StripeObject
          # The IP address of the client device.
          sig { returns(String) }
          def ip; end
          # Pasted fields from the checkout flow.
          sig { returns(T.nilable(T::Array[String])) }
          def pasted_fields; end
          # The referrer of the client device.
          sig { returns(T.nilable(String)) }
          def referrer; end
          # The time on page in milliseconds.
          sig { returns(T.nilable(Integer)) }
          def time_on_page_ms; end
          # The user agent of the client device.
          sig { returns(String) }
          def user_agent; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Direct client device attributes such as IP address and user agent. Use this as an alternative to radar_session when a Radar Session isn't available.
        sig { returns(T.nilable(Data)) }
        def data; end
        # ID for the Radar Session associated with the payment evaluation. A [Radar Session](https://docs.stripe.com/radar/radar-session) is a snapshot of the browser metadata and device details that help Radar make more accurate predictions on your payments.
        sig { returns(T.nilable(String)) }
        def radar_session; end
        def self.inner_class_types
          @inner_class_types = {data: Data}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CustomerDetails < ::Stripe::StripeObject
        # The ID of the customer associated with the payment evaluation.
        sig { returns(T.nilable(String)) }
        def customer; end
        # The ID of the Account representing the customer associated with the payment evaluation.
        sig { returns(T.nilable(String)) }
        def customer_account; end
        # The customer's email address.
        sig { returns(T.nilable(String)) }
        def email; end
        # The customer's full name or business name.
        sig { returns(T.nilable(String)) }
        def name; end
        # The customer's phone number.
        sig { returns(T.nilable(String)) }
        def phone; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Event < ::Stripe::StripeObject
        class DisputeOpened < ::Stripe::StripeObject
          # Amount to dispute for this payment. A positive integer representing how much to charge in [the smallest currency unit](https://docs.stripe.com/currencies#zero-decimal) (for example, 100 cents to charge 1.00 USD or 100 to charge 100 Yen, a zero-decimal currency).
          sig { returns(Integer) }
          def amount; end
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          sig { returns(String) }
          def currency; end
          # Reason given by cardholder for dispute.
          sig { returns(String) }
          def reason; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class EarlyFraudWarningReceived < ::Stripe::StripeObject
          # The type of fraud labeled by the issuer.
          sig { returns(String) }
          def fraud_type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Refunded < ::Stripe::StripeObject
          # Amount refunded for this payment. A positive integer representing how much to charge in [the smallest currency unit](https://docs.stripe.com/currencies#zero-decimal) (for example, 100 cents to charge 1.00 USD or 100 to charge 100 Yen, a zero-decimal currency).
          sig { returns(Integer) }
          def amount; end
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          sig { returns(String) }
          def currency; end
          # Indicates the reason for the refund.
          sig { returns(String) }
          def reason; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class UserInterventionRaised < ::Stripe::StripeObject
          class Custom < ::Stripe::StripeObject
            # Custom type of user intervention raised. The string must use a snake case description for the type of intervention performed.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # User intervention raised custom event details attached to this payment evaluation
          sig { returns(T.nilable(Custom)) }
          def custom; end
          # Unique identifier for the user intervention event.
          sig { returns(String) }
          def key; end
          # Type of user intervention raised.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {custom: Custom}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class UserInterventionResolved < ::Stripe::StripeObject
          # Unique ID of this intervention. Use this to provide the result.
          sig { returns(String) }
          def key; end
          # Result of the intervention if it has been completed.
          sig { returns(T.nilable(String)) }
          def outcome; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Dispute opened event details attached to this payment evaluation.
        sig { returns(T.nilable(DisputeOpened)) }
        def dispute_opened; end
        # Early Fraud Warning Received event details attached to this payment evaluation.
        sig { returns(T.nilable(EarlyFraudWarningReceived)) }
        def early_fraud_warning_received; end
        # Timestamp when the event occurred.
        sig { returns(Integer) }
        def occurred_at; end
        # Refunded Event details attached to this payment evaluation.
        sig { returns(T.nilable(Refunded)) }
        def refunded; end
        # Indicates the type of event attached to the payment evaluation.
        sig { returns(String) }
        def type; end
        # User intervention raised event details attached to this payment evaluation
        sig { returns(T.nilable(UserInterventionRaised)) }
        def user_intervention_raised; end
        # User Intervention Resolved Event details attached to this payment evaluation
        sig { returns(T.nilable(UserInterventionResolved)) }
        def user_intervention_resolved; end
        def self.inner_class_types
          @inner_class_types = {
            dispute_opened: DisputeOpened,
            early_fraud_warning_received: EarlyFraudWarningReceived,
            refunded: Refunded,
            user_intervention_raised: UserInterventionRaised,
            user_intervention_resolved: UserInterventionResolved,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Outcome < ::Stripe::StripeObject
        class MerchantBlocked < ::Stripe::StripeObject
          # The reason the payment was blocked by the merchant.
          sig { returns(String) }
          def reason; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Rejected < ::Stripe::StripeObject
          class Card < ::Stripe::StripeObject
            # Result of the address line 1 check.
            sig { returns(String) }
            def address_line1_check; end
            # Indicates whether the cardholder provided a postal code and if it matched the cardholder’s billing address.
            sig { returns(String) }
            def address_postal_code_check; end
            # Result of the CVC check.
            sig { returns(String) }
            def cvc_check; end
            # Card issuer's reason for the network decline.
            sig { returns(String) }
            def reason; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details of an rejected card outcome attached to this payment evaluation.
          sig { returns(T.nilable(Card)) }
          def card; end
          def self.inner_class_types
            @inner_class_types = {card: Card}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Succeeded < ::Stripe::StripeObject
          class Card < ::Stripe::StripeObject
            # Result of the address line 1 check.
            sig { returns(String) }
            def address_line1_check; end
            # Indicates whether the cardholder provided a postal code and if it matched the cardholder’s billing address.
            sig { returns(String) }
            def address_postal_code_check; end
            # Result of the CVC check.
            sig { returns(String) }
            def cvc_check; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details of an succeeded card outcome attached to this payment evaluation.
          sig { returns(T.nilable(Card)) }
          def card; end
          def self.inner_class_types
            @inner_class_types = {card: Card}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Details of a merchant_blocked outcome attached to this payment evaluation.
        sig { returns(T.nilable(MerchantBlocked)) }
        def merchant_blocked; end
        # The PaymentIntent ID associated with the payment evaluation.
        sig { returns(T.nilable(String)) }
        def payment_intent_id; end
        # Details of an rejected outcome attached to this payment evaluation.
        sig { returns(T.nilable(Rejected)) }
        def rejected; end
        # Details of a succeeded outcome attached to this payment evaluation.
        sig { returns(T.nilable(Succeeded)) }
        def succeeded; end
        # Indicates the outcome of the payment evaluation.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {
            merchant_blocked: MerchantBlocked,
            rejected: Rejected,
            succeeded: Succeeded,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PaymentDetails < ::Stripe::StripeObject
        class MoneyMovementDetails < ::Stripe::StripeObject
          class Card < ::Stripe::StripeObject
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            # Describes the type of payment.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class SepaDebit < ::Stripe::StripeObject
            # Creditor identifier used for the intended debit.
            sig { returns(T.nilable(String)) }
            def creditor_id; end
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            # Describes whether this payment is one-off or recurring.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class UsBankAccount < ::Stripe::StripeObject
            # Describes the presence of the customer during the payment.
            sig { returns(T.nilable(String)) }
            def customer_presence; end
            # Describes the type of US bank account payment.
            sig { returns(T.nilable(String)) }
            def payment_type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Describes card money movement details.
          sig { returns(T.nilable(Card)) }
          def card; end
          # Describes the type of money movement.
          sig { returns(String) }
          def money_movement_type; end
          # Describes SEPA debit money movement details.
          sig { returns(T.nilable(SepaDebit)) }
          def sepa_debit; end
          # Describes US bank account money movement details.
          sig { returns(T.nilable(UsBankAccount)) }
          def us_bank_account; end
          def self.inner_class_types
            @inner_class_types = {card: Card, sepa_debit: SepaDebit, us_bank_account: UsBankAccount}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class PaymentMethodDetails < ::Stripe::StripeObject
          class BillingDetails < ::Stripe::StripeObject
            class Address < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              sig { returns(T.nilable(String)) }
              def city; end
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              sig { returns(T.nilable(String)) }
              def country; end
              # Address line 1, such as the street, PO Box, or company name.
              sig { returns(T.nilable(String)) }
              def line1; end
              # Address line 2, such as the apartment, suite, unit, or building.
              sig { returns(T.nilable(String)) }
              def line2; end
              # ZIP or postal code.
              sig { returns(T.nilable(String)) }
              def postal_code; end
              # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
              sig { returns(T.nilable(String)) }
              def state; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Address data.
            sig { returns(Address) }
            def address; end
            # Email address.
            sig { returns(T.nilable(String)) }
            def email; end
            # Full name.
            sig { returns(T.nilable(String)) }
            def name; end
            # Billing phone number (including extension).
            sig { returns(T.nilable(String)) }
            def phone; end
            def self.inner_class_types
              @inner_class_types = {address: Address}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Card < ::Stripe::StripeObject
            # Two-digit number representing the card's expiration month.
            sig { returns(Integer) }
            def exp_month; end
            # Four-digit number representing the card's expiration year.
            sig { returns(Integer) }
            def exp_year; end
            # First six digits of the card number.
            sig { returns(String) }
            def first6; end
            # Last four digits of the card number.
            sig { returns(String) }
            def last4; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Cashapp < ::Stripe::StripeObject
            # A unique and immutable identifier assigned by Cash App to every buyer.
            sig { returns(String) }
            def buyer_id; end
            # A public identifier for buyers using Cash App.
            sig { returns(T.nilable(String)) }
            def cashtag; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Paypal < ::Stripe::StripeObject
            # Two-letter ISO code representing the buyer's country.
            sig { returns(T.nilable(String)) }
            def country; end
            # PayPal account owner's email.
            sig { returns(String) }
            def payer_email; end
            # PayPal account PayerID. This identifier uniquely identifies the PayPal customer.
            sig { returns(String) }
            def payer_id; end
            # PayPal account owner's full name.
            sig { returns(T.nilable(String)) }
            def payer_name; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Billing information associated with the payment evaluation.
          sig { returns(T.nilable(BillingDetails)) }
          def billing_details; end
          # Card details associated with the payment evaluation.
          sig { returns(T.nilable(Card)) }
          def card; end
          # Cash App Pay details associated with the payment evaluation.
          sig { returns(T.nilable(Cashapp)) }
          def cashapp; end
          # The payment method used in this payment evaluation.
          sig { returns(T.any(String, ::Stripe::PaymentMethod)) }
          def payment_method; end
          # PayPal details associated with the payment evaluation.
          sig { returns(T.nilable(Paypal)) }
          def paypal; end
          # Type of the inline payment method details.
          sig { returns(T.nilable(String)) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              billing_details: BillingDetails,
              card: Card,
              cashapp: Cashapp,
              paypal: Paypal,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class ShippingDetails < ::Stripe::StripeObject
          class Address < ::Stripe::StripeObject
            # City, district, suburb, town, or village.
            sig { returns(T.nilable(String)) }
            def city; end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(T.nilable(String)) }
            def country; end
            # Address line 1, such as the street, PO Box, or company name.
            sig { returns(T.nilable(String)) }
            def line1; end
            # Address line 2, such as the apartment, suite, unit, or building.
            sig { returns(T.nilable(String)) }
            def line2; end
            # ZIP or postal code.
            sig { returns(T.nilable(String)) }
            def postal_code; end
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            sig { returns(T.nilable(String)) }
            def state; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Address data.
          sig { returns(Address) }
          def address; end
          # Shipping name.
          sig { returns(T.nilable(String)) }
          def name; end
          # Shipping phone number.
          sig { returns(T.nilable(String)) }
          def phone; end
          def self.inner_class_types
            @inner_class_types = {address: Address}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Amount intended to be collected by this payment. A positive integer representing how much to charge in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal) (e.g., 100 cents to charge $1.00 or 100 to charge ¥100, a zero-decimal currency). The minimum amount is $0.50 US or [equivalent in charge currency](https://docs.stripe.com/currencies#minimum-and-maximum-charge-amounts). The amount value supports up to eight digits (e.g., a value of 99999999 for a USD charge of $999,999.99).
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # An arbitrary string attached to the object. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        # Details about the payment's customer presence and type.
        sig { returns(T.nilable(MoneyMovementDetails)) }
        def money_movement_details; end
        # Details about the payment method used for the payment.
        sig { returns(T.nilable(PaymentMethodDetails)) }
        def payment_method_details; end
        # Shipping details for the payment evaluation.
        sig { returns(T.nilable(ShippingDetails)) }
        def shipping_details; end
        # Payment statement descriptor.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        def self.inner_class_types
          @inner_class_types = {
            money_movement_details: MoneyMovementDetails,
            payment_method_details: PaymentMethodDetails,
            shipping_details: ShippingDetails,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Rules < ::Stripe::StripeObject
        class Dependencies < ::Stripe::StripeObject
          # Card data to report on the Payment Record.
          sig { returns(T.nilable(T::Array[String])) }
          def card; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Data to report on the Payment Record before the rules in `pending` can be evaluated. Not present when there is nothing to report.
        sig { returns(T.nilable(Dependencies)) }
        def dependencies; end
        # List of Radar rule tokens that matched during evaluation. Expandable to full rule objects.
        sig { returns(T.nilable(T::Array[T.any(String, ::Stripe::Radar::Rule)])) }
        def matched; end
        # List of Radar rule tokens that can't be evaluated until the data in `dependencies` is reported. Expandable to full rule objects.
        sig { returns(T.nilable(T::Array[T.any(String, ::Stripe::Radar::Rule)])) }
        def pending; end
        # The Radar rule token selected as the decisive rule for this evaluation. Expandable to the full rule object.
        sig { returns(T.nilable(T.any(String, ::Stripe::Radar::Rule))) }
        def selected; end
        # Whether rule evaluation is final. If `requires_dependencies`, report the data listed in `dependencies` on the Payment Record, then evaluate the Payment Record again.
        sig { returns(T.nilable(String)) }
        def status; end
        def self.inner_class_types
          @inner_class_types = {dependencies: Dependencies}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Signals < ::Stripe::StripeObject
        class BankInitiatedReturn < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Bot < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CardTesting < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class EarlyFraudWarning < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FraudulentDispute < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FraudulentPayment < ::Stripe::StripeObject
          # The time when this signal was evaluated.
          sig { returns(Integer) }
          def evaluated_at; end
          # Risk level of this signal, based on the score.
          sig { returns(String) }
          def risk_level; end
          # Numeric score for this signal, returned with two decimal places. Possible values for evaluated payments are between 0 and 100, where higher scores indicate a higher likelihood of the signal being true.
          sig { returns(T.nilable(Float)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # A payment evaluation signal with evaluated_at, risk_level, and score fields.
        sig { returns(T.nilable(BankInitiatedReturn)) }
        def bank_initiated_return; end
        # The likelihood that a bot, agent, or automated process is responsible for this `PaymentEvaluation`.
        sig { returns(T.nilable(Bot)) }
        def bot; end
        # The likelihood that this `PaymentEvaluation` is part of a card testing attack.
        sig { returns(T.nilable(CardTesting)) }
        def card_testing; end
        # The likelihood that this `PaymentEvaluation` results in an early fraud warning.
        sig { returns(T.nilable(EarlyFraudWarning)) }
        def early_fraud_warning; end
        # The likelihood that this `PaymentEvaluation` results in a dispute with reason code `fraudulent`.
        sig { returns(T.nilable(FraudulentDispute)) }
        def fraudulent_dispute; end
        # A payment evaluation signal with evaluated_at, risk_level, and score fields.
        sig { returns(FraudulentPayment) }
        def fraudulent_payment; end
        def self.inner_class_types
          @inner_class_types = {
            bank_initiated_return: BankInitiatedReturn,
            bot: Bot,
            card_testing: CardTesting,
            early_fraud_warning: EarlyFraudWarning,
            fraudulent_dispute: FraudulentDispute,
            fraudulent_payment: FraudulentPayment,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field additional_details
      sig { returns(T.nilable(AdditionalDetails)) }
      def additional_details; end
      # Client device metadata attached to this payment evaluation.
      sig { returns(T.nilable(ClientDeviceMetadataDetails)) }
      def client_device_metadata_details; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created_at; end
      # Customer details attached to this payment evaluation.
      sig { returns(T.nilable(CustomerDetails)) }
      def customer_details; end
      # Event information associated with the payment evaluation, such as refunds, dispute, early fraud warnings, or user interventions.
      sig { returns(T.nilable(T::Array[Event])) }
      def events; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def metadata; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # Indicates the final outcome for the payment evaluation.
      sig { returns(T.nilable(Outcome)) }
      def outcome; end
      # Payment details attached to this payment evaluation.
      sig { returns(T.nilable(PaymentDetails)) }
      def payment_details; end
      # Recommended action for this payment based on its evaluated signals and rules.
      sig { returns(String) }
      def recommended_action; end
      # The signals requested for this payment evaluation. Only returned when creating a payment evaluation. Includes the default signal list when `requested_signals` is omitted from the request.
      sig { returns(T.nilable(T::Array[String])) }
      def requested_signals; end
      # Details about Radar Rules associated with the payment evaluation.
      sig { returns(T.nilable(Rules)) }
      def rules; end
      # Collection of signals for this payment evaluation.
      sig { returns(Signals) }
      def signals; end
      # Request a Radar API fraud risk score from Stripe for a payment before sending it for external processor authorization.
      sig {
        params(params: T.any(::Stripe::Radar::PaymentEvaluationCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Radar::PaymentEvaluation)
       }
      def self.create(params = {}, opts = {}); end
    end
  end
end