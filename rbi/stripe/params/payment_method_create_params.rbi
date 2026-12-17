# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  class PaymentMethodCreateParams < ::Stripe::RequestParams
    class AcssDebit < ::Stripe::RequestParams
      # Customer's bank account number.
      sig { returns(String) }
      def account_number; end
      sig { params(_account_number: String).returns(String) }
      def account_number=(_account_number); end
      # Institution number of the customer's bank.
      sig { returns(String) }
      def institution_number; end
      sig { params(_institution_number: String).returns(String) }
      def institution_number=(_institution_number); end
      # Transit number of the customer's bank.
      sig { returns(String) }
      def transit_number; end
      sig { params(_transit_number: String).returns(String) }
      def transit_number=(_transit_number); end
      sig {
        params(account_number: String, institution_number: String, transit_number: String).void
       }
      def initialize(account_number: nil, institution_number: nil, transit_number: nil); end
    end
    class AeonPay < ::Stripe::RequestParams; end
    class Affirm < ::Stripe::RequestParams; end
    class AfterpayClearpay < ::Stripe::RequestParams; end
    class Alipay < ::Stripe::RequestParams; end
    class Alma < ::Stripe::RequestParams; end
    class AmazonPay < ::Stripe::RequestParams; end
    class AuBecsDebit < ::Stripe::RequestParams
      # The account number for the bank account.
      sig { returns(String) }
      def account_number; end
      sig { params(_account_number: String).returns(String) }
      def account_number=(_account_number); end
      # Bank-State-Branch number of the bank account.
      sig { returns(String) }
      def bsb_number; end
      sig { params(_bsb_number: String).returns(String) }
      def bsb_number=(_bsb_number); end
      sig { params(account_number: String, bsb_number: String).void }
      def initialize(account_number: nil, bsb_number: nil); end
    end
    class AuPay < ::Stripe::RequestParams; end
    class BacsDebit < ::Stripe::RequestParams
      # Account number of the bank account that the funds will be debited from.
      sig { returns(T.nilable(String)) }
      def account_number; end
      sig { params(_account_number: T.nilable(String)).returns(T.nilable(String)) }
      def account_number=(_account_number); end
      # Sort code of the bank account. (e.g., `10-20-30`)
      sig { returns(T.nilable(String)) }
      def sort_code; end
      sig { params(_sort_code: T.nilable(String)).returns(T.nilable(String)) }
      def sort_code=(_sort_code); end
      sig { params(account_number: T.nilable(String), sort_code: T.nilable(String)).void }
      def initialize(account_number: nil, sort_code: nil); end
    end
    class Bancontact < ::Stripe::RequestParams; end
    class Billie < ::Stripe::RequestParams; end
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
        returns(T.nilable(T.any(String, ::Stripe::PaymentMethodCreateParams::BillingDetails::Address)))
       }
      def address; end
      sig {
        params(_address: T.nilable(T.any(String, ::Stripe::PaymentMethodCreateParams::BillingDetails::Address))).returns(T.nilable(T.any(String, ::Stripe::PaymentMethodCreateParams::BillingDetails::Address)))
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
      # Taxpayer identification number. Used only for transactions between LATAM buyers and non-LATAM sellers.
      sig { returns(T.nilable(String)) }
      def tax_id; end
      sig { params(_tax_id: T.nilable(String)).returns(T.nilable(String)) }
      def tax_id=(_tax_id); end
      sig {
        params(address: T.nilable(T.any(String, ::Stripe::PaymentMethodCreateParams::BillingDetails::Address)), email: T.nilable(String), name: T.nilable(String), phone: T.nilable(String), tax_id: T.nilable(String)).void
       }
      def initialize(address: nil, email: nil, name: nil, phone: nil, tax_id: nil); end
    end
    class Bizum < ::Stripe::RequestParams; end
    class Blik < ::Stripe::RequestParams; end
    class Boleto < ::Stripe::RequestParams
      # The tax ID of the customer (CPF for individual consumers or CNPJ for businesses consumers)
      sig { returns(String) }
      def tax_id; end
      sig { params(_tax_id: String).returns(String) }
      def tax_id=(_tax_id); end
      sig { params(tax_id: String).void }
      def initialize(tax_id: nil); end
    end
    class Card < ::Stripe::RequestParams
      class NetworkToken < ::Stripe::RequestParams
        # Two-digit number representing the card's expiration month.
        sig { returns(T.nilable(Integer)) }
        def exp_month; end
        sig { params(_exp_month: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def exp_month=(_exp_month); end
        # Four-digit number representing the card's expiration year.
        sig { returns(T.nilable(Integer)) }
        def exp_year; end
        sig { params(_exp_year: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def exp_year=(_exp_year); end
        # The card number, as a string without any separators.
        sig { returns(T.nilable(String)) }
        def number; end
        sig { params(_number: T.nilable(String)).returns(T.nilable(String)) }
        def number=(_number); end
        # Payment Account Reference
        sig { returns(T.nilable(String)) }
        def payment_account_reference; end
        sig { params(_payment_account_reference: T.nilable(String)).returns(T.nilable(String)) }
        def payment_account_reference=(_payment_account_reference); end
        sig {
          params(exp_month: T.nilable(Integer), exp_year: T.nilable(Integer), number: T.nilable(String), payment_account_reference: T.nilable(String)).void
         }
        def initialize(
          exp_month: nil,
          exp_year: nil,
          number: nil,
          payment_account_reference: nil
        ); end
      end
      class Networks < ::Stripe::RequestParams
        # The customer's preferred card network for co-branded cards. Supports `cartes_bancaires`, `mastercard`, or `visa`. Selection of a network that does not apply to the card will be stored as `invalid_preference` on the card.
        sig { returns(T.nilable(String)) }
        def preferred; end
        sig { params(_preferred: T.nilable(String)).returns(T.nilable(String)) }
        def preferred=(_preferred); end
        sig { params(preferred: T.nilable(String)).void }
        def initialize(preferred: nil); end
      end
      # The card's CVC. It is highly recommended to always include this value.
      sig { returns(T.nilable(String)) }
      def cvc; end
      sig { params(_cvc: T.nilable(String)).returns(T.nilable(String)) }
      def cvc=(_cvc); end
      # Two-digit number representing the card's expiration month.
      sig { returns(T.nilable(Integer)) }
      def exp_month; end
      sig { params(_exp_month: T.nilable(Integer)).returns(T.nilable(Integer)) }
      def exp_month=(_exp_month); end
      # Four-digit number representing the card's expiration year.
      sig { returns(T.nilable(Integer)) }
      def exp_year; end
      sig { params(_exp_year: T.nilable(Integer)).returns(T.nilable(Integer)) }
      def exp_year=(_exp_year); end
      # The last 4 digits of the underlying card. Required if `number` is not provided, since Stripe can't derive the last 4 digits from a network token alone.
      sig { returns(T.nilable(String)) }
      def last4; end
      sig { params(_last4: T.nilable(String)).returns(T.nilable(String)) }
      def last4=(_last4); end
      # Credentials for an externally managed network token. If provided without `number`, this card is network token-only. If provided alongside `number`, Stripe can use the underlying card number, including as a fallback.
      sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card::NetworkToken)) }
      def network_token; end
      sig {
        params(_network_token: T.nilable(::Stripe::PaymentMethodCreateParams::Card::NetworkToken)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card::NetworkToken))
       }
      def network_token=(_network_token); end
      # Contains information about card networks used to process the payment.
      sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card::Networks)) }
      def networks; end
      sig {
        params(_networks: T.nilable(::Stripe::PaymentMethodCreateParams::Card::Networks)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card::Networks))
       }
      def networks=(_networks); end
      # The card number, as a string without any separators.
      sig { returns(T.nilable(String)) }
      def number; end
      sig { params(_number: T.nilable(String)).returns(T.nilable(String)) }
      def number=(_number); end
      # For backwards compatibility, you can alternatively provide a Stripe token (e.g., for Apple Pay, Amex Express Checkout, or legacy Checkout) into the card hash with format card: {token: "tok_visa"}.
      sig { returns(T.nilable(String)) }
      def token; end
      sig { params(_token: T.nilable(String)).returns(T.nilable(String)) }
      def token=(_token); end
      sig {
        params(cvc: T.nilable(String), exp_month: T.nilable(Integer), exp_year: T.nilable(Integer), last4: T.nilable(String), network_token: T.nilable(::Stripe::PaymentMethodCreateParams::Card::NetworkToken), networks: T.nilable(::Stripe::PaymentMethodCreateParams::Card::Networks), number: T.nilable(String), token: T.nilable(String)).void
       }
      def initialize(
        cvc: nil,
        exp_month: nil,
        exp_year: nil,
        last4: nil,
        network_token: nil,
        networks: nil,
        number: nil,
        token: nil
      ); end
    end
    class Carecredit < ::Stripe::RequestParams; end
    class Cashapp < ::Stripe::RequestParams; end
    class Crypto < ::Stripe::RequestParams; end
    class Custom < ::Stripe::RequestParams
      # ID of the Dashboard-only CustomPaymentMethodType. This field is used by Stripe products' internal code to support CPMs.
      sig { returns(String) }
      def type; end
      sig { params(_type: String).returns(String) }
      def type=(_type); end
      sig { params(type: String).void }
      def initialize(type: nil); end
    end
    class CustomerBalance < ::Stripe::RequestParams; end
    class Dbarai < ::Stripe::RequestParams; end
    class Eps < ::Stripe::RequestParams
      # The customer's bank.
      sig { returns(T.nilable(String)) }
      def bank; end
      sig { params(_bank: T.nilable(String)).returns(T.nilable(String)) }
      def bank=(_bank); end
      sig { params(bank: T.nilable(String)).void }
      def initialize(bank: nil); end
    end
    class Fpx < ::Stripe::RequestParams
      # Account holder type for FPX transaction
      sig { returns(T.nilable(String)) }
      def account_holder_type; end
      sig { params(_account_holder_type: T.nilable(String)).returns(T.nilable(String)) }
      def account_holder_type=(_account_holder_type); end
      # The customer's bank.
      sig { returns(String) }
      def bank; end
      sig { params(_bank: String).returns(String) }
      def bank=(_bank); end
      sig { params(account_holder_type: T.nilable(String), bank: String).void }
      def initialize(account_holder_type: nil, bank: nil); end
    end
    class Getflex < ::Stripe::RequestParams; end
    class GiftCard < ::Stripe::RequestParams
      # The gift card ID to redeem
      sig { returns(String) }
      def gift_card; end
      sig { params(_gift_card: String).returns(String) }
      def gift_card=(_gift_card); end
      sig { params(gift_card: String).void }
      def initialize(gift_card: nil); end
    end
    class Giropay < ::Stripe::RequestParams; end
    class Gopay < ::Stripe::RequestParams; end
    class Grabpay < ::Stripe::RequestParams; end
    class IdBankTransfer < ::Stripe::RequestParams
      # Bank where the account is held.
      sig { returns(T.nilable(String)) }
      def bank; end
      sig { params(_bank: T.nilable(String)).returns(T.nilable(String)) }
      def bank=(_bank); end
      sig { params(bank: T.nilable(String)).void }
      def initialize(bank: nil); end
    end
    class Ideal < ::Stripe::RequestParams
      # The customer's bank. Only use this parameter for existing customers. Don't use it for new customers.
      sig { returns(T.nilable(String)) }
      def bank; end
      sig { params(_bank: T.nilable(String)).returns(T.nilable(String)) }
      def bank=(_bank); end
      sig { params(bank: T.nilable(String)).void }
      def initialize(bank: nil); end
    end
    class InteracPresent < ::Stripe::RequestParams; end
    class KakaoPay < ::Stripe::RequestParams; end
    class Klarna < ::Stripe::RequestParams
      class Dob < ::Stripe::RequestParams
        # The day of birth, between 1 and 31.
        sig { returns(Integer) }
        def day; end
        sig { params(_day: Integer).returns(Integer) }
        def day=(_day); end
        # The month of birth, between 1 and 12.
        sig { returns(Integer) }
        def month; end
        sig { params(_month: Integer).returns(Integer) }
        def month=(_month); end
        # The four-digit year of birth.
        sig { returns(Integer) }
        def year; end
        sig { params(_year: Integer).returns(Integer) }
        def year=(_year); end
        sig { params(day: Integer, month: Integer, year: Integer).void }
        def initialize(day: nil, month: nil, year: nil); end
      end
      # Customer's date of birth
      sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Klarna::Dob)) }
      def dob; end
      sig {
        params(_dob: T.nilable(::Stripe::PaymentMethodCreateParams::Klarna::Dob)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Klarna::Dob))
       }
      def dob=(_dob); end
      sig { params(dob: T.nilable(::Stripe::PaymentMethodCreateParams::Klarna::Dob)).void }
      def initialize(dob: nil); end
    end
    class Konbini < ::Stripe::RequestParams; end
    class KrCard < ::Stripe::RequestParams; end
    class Link < ::Stripe::RequestParams; end
    class MbWay < ::Stripe::RequestParams; end
    class Merpay < ::Stripe::RequestParams; end
    class Mobilepay < ::Stripe::RequestParams; end
    class Multibanco < ::Stripe::RequestParams; end
    class NaverPay < ::Stripe::RequestParams
      # Whether to use Naver Pay points or a card to fund this transaction. If not provided, this defaults to `card`.
      sig { returns(T.nilable(String)) }
      def funding; end
      sig { params(_funding: T.nilable(String)).returns(T.nilable(String)) }
      def funding=(_funding); end
      sig { params(funding: T.nilable(String)).void }
      def initialize(funding: nil); end
    end
    class NzBankAccount < ::Stripe::RequestParams
      # The name on the bank account. Only required if the account holder name is different from the name of the authorized signatory collected in the PaymentMethod’s billing details.
      sig { returns(T.nilable(String)) }
      def account_holder_name; end
      sig { params(_account_holder_name: T.nilable(String)).returns(T.nilable(String)) }
      def account_holder_name=(_account_holder_name); end
      # The account number for the bank account.
      sig { returns(String) }
      def account_number; end
      sig { params(_account_number: String).returns(String) }
      def account_number=(_account_number); end
      # The numeric code for the bank account's bank.
      sig { returns(String) }
      def bank_code; end
      sig { params(_bank_code: String).returns(String) }
      def bank_code=(_bank_code); end
      # The numeric code for the bank account's bank branch.
      sig { returns(String) }
      def branch_code; end
      sig { params(_branch_code: String).returns(String) }
      def branch_code=(_branch_code); end
      # Attribute for param field reference
      sig { returns(T.nilable(String)) }
      def reference; end
      sig { params(_reference: T.nilable(String)).returns(T.nilable(String)) }
      def reference=(_reference); end
      # The suffix of the bank account number.
      sig { returns(String) }
      def suffix; end
      sig { params(_suffix: String).returns(String) }
      def suffix=(_suffix); end
      sig {
        params(account_holder_name: T.nilable(String), account_number: String, bank_code: String, branch_code: String, reference: T.nilable(String), suffix: String).void
       }
      def initialize(
        account_holder_name: nil,
        account_number: nil,
        bank_code: nil,
        branch_code: nil,
        reference: nil,
        suffix: nil
      ); end
    end
    class Oxxo < ::Stripe::RequestParams; end
    class P24 < ::Stripe::RequestParams
      # The customer's bank.
      sig { returns(T.nilable(String)) }
      def bank; end
      sig { params(_bank: T.nilable(String)).returns(T.nilable(String)) }
      def bank=(_bank); end
      sig { params(bank: T.nilable(String)).void }
      def initialize(bank: nil); end
    end
    class PayByBank < ::Stripe::RequestParams; end
    class Payco < ::Stripe::RequestParams; end
    class Paynow < ::Stripe::RequestParams; end
    class Paypal < ::Stripe::RequestParams; end
    class Paypay < ::Stripe::RequestParams; end
    class Payto < ::Stripe::RequestParams
      # The account number for the bank account.
      sig { returns(T.nilable(String)) }
      def account_number; end
      sig { params(_account_number: T.nilable(String)).returns(T.nilable(String)) }
      def account_number=(_account_number); end
      # Bank-State-Branch number of the bank account.
      sig { returns(T.nilable(String)) }
      def bsb_number; end
      sig { params(_bsb_number: T.nilable(String)).returns(T.nilable(String)) }
      def bsb_number=(_bsb_number); end
      # The PayID alias for the bank account.
      sig { returns(T.nilable(String)) }
      def pay_id; end
      sig { params(_pay_id: T.nilable(String)).returns(T.nilable(String)) }
      def pay_id=(_pay_id); end
      sig {
        params(account_number: T.nilable(String), bsb_number: T.nilable(String), pay_id: T.nilable(String)).void
       }
      def initialize(account_number: nil, bsb_number: nil, pay_id: nil); end
    end
    class Pix < ::Stripe::RequestParams; end
    class Promptpay < ::Stripe::RequestParams; end
    class Qris < ::Stripe::RequestParams; end
    class RadarOptions < ::Stripe::RequestParams
      # A [Radar Session](https://docs.stripe.com/radar/radar-session) is a snapshot of the browser metadata and device details that help Radar make more accurate predictions on your payments.
      sig { returns(T.nilable(String)) }
      def session; end
      sig { params(_session: T.nilable(String)).returns(T.nilable(String)) }
      def session=(_session); end
      sig { params(session: T.nilable(String)).void }
      def initialize(session: nil); end
    end
    class RakutenPay < ::Stripe::RequestParams; end
    class Rechnung < ::Stripe::RequestParams
      class Dob < ::Stripe::RequestParams
        # The day of birth, between 1 and 31.
        sig { returns(Integer) }
        def day; end
        sig { params(_day: Integer).returns(Integer) }
        def day=(_day); end
        # The month of birth, between 1 and 12.
        sig { returns(Integer) }
        def month; end
        sig { params(_month: Integer).returns(Integer) }
        def month=(_month); end
        # The four-digit year of birth.
        sig { returns(Integer) }
        def year; end
        sig { params(_year: Integer).returns(Integer) }
        def year=(_year); end
        sig { params(day: Integer, month: Integer, year: Integer).void }
        def initialize(day: nil, month: nil, year: nil); end
      end
      # Customer's date of birth
      sig { returns(::Stripe::PaymentMethodCreateParams::Rechnung::Dob) }
      def dob; end
      sig {
        params(_dob: ::Stripe::PaymentMethodCreateParams::Rechnung::Dob).returns(::Stripe::PaymentMethodCreateParams::Rechnung::Dob)
       }
      def dob=(_dob); end
      sig { params(dob: ::Stripe::PaymentMethodCreateParams::Rechnung::Dob).void }
      def initialize(dob: nil); end
    end
    class RevolutPay < ::Stripe::RequestParams; end
    class SamsungPay < ::Stripe::RequestParams; end
    class Satispay < ::Stripe::RequestParams; end
    class Scalapay < ::Stripe::RequestParams; end
    class SepaDebit < ::Stripe::RequestParams
      # IBAN of the bank account.
      sig { returns(String) }
      def iban; end
      sig { params(_iban: String).returns(String) }
      def iban=(_iban); end
      sig { params(iban: String).void }
      def initialize(iban: nil); end
    end
    class Sequra < ::Stripe::RequestParams; end
    class Sezzle < ::Stripe::RequestParams; end
    class Shopeepay < ::Stripe::RequestParams; end
    class Sofort < ::Stripe::RequestParams
      # Two-letter ISO code representing the country the bank account is located in.
      sig { returns(String) }
      def country; end
      sig { params(_country: String).returns(String) }
      def country=(_country); end
      sig { params(country: String).void }
      def initialize(country: nil); end
    end
    class StripeBalance < ::Stripe::RequestParams
      # The connected account ID whose Stripe balance to use as the source of payment
      sig { returns(T.nilable(String)) }
      def account; end
      sig { params(_account: T.nilable(String)).returns(T.nilable(String)) }
      def account=(_account); end
      sig { params(account: T.nilable(String)).void }
      def initialize(account: nil); end
    end
    class Sunbit < ::Stripe::RequestParams; end
    class Swish < ::Stripe::RequestParams; end
    class Tamara < ::Stripe::RequestParams; end
    class TossPay < ::Stripe::RequestParams; end
    class Twint < ::Stripe::RequestParams; end
    class Upi < ::Stripe::RequestParams
      class MandateOptions < ::Stripe::RequestParams
        # Amount to be charged for future payments.
        sig { returns(T.nilable(Integer)) }
        def amount; end
        sig { params(_amount: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def amount=(_amount); end
        # One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.
        sig { returns(T.nilable(String)) }
        def amount_type; end
        sig { params(_amount_type: T.nilable(String)).returns(T.nilable(String)) }
        def amount_type=(_amount_type); end
        # A description of the mandate or subscription that is meant to be displayed to the customer.
        sig { returns(T.nilable(String)) }
        def description; end
        sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
        def description=(_description); end
        # End date of the mandate or subscription.
        sig { returns(T.nilable(Integer)) }
        def end_date; end
        sig { params(_end_date: T.nilable(Integer)).returns(T.nilable(Integer)) }
        def end_date=(_end_date); end
        sig {
          params(amount: T.nilable(Integer), amount_type: T.nilable(String), description: T.nilable(String), end_date: T.nilable(Integer)).void
         }
        def initialize(amount: nil, amount_type: nil, description: nil, end_date: nil); end
      end
      # Configuration options for setting up an eMandate
      sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Upi::MandateOptions)) }
      def mandate_options; end
      sig {
        params(_mandate_options: T.nilable(::Stripe::PaymentMethodCreateParams::Upi::MandateOptions)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Upi::MandateOptions))
       }
      def mandate_options=(_mandate_options); end
      sig {
        params(mandate_options: T.nilable(::Stripe::PaymentMethodCreateParams::Upi::MandateOptions)).void
       }
      def initialize(mandate_options: nil); end
    end
    class UsBankAccount < ::Stripe::RequestParams
      class ExternalToken < ::Stripe::RequestParams
        # The Plaid processor token to use for this bank account.
        sig { returns(T.nilable(String)) }
        def plaid_processor_token; end
        sig { params(_plaid_processor_token: T.nilable(String)).returns(T.nilable(String)) }
        def plaid_processor_token=(_plaid_processor_token); end
        # The type of external token.
        sig { returns(String) }
        def type; end
        sig { params(_type: String).returns(String) }
        def type=(_type); end
        sig { params(plaid_processor_token: T.nilable(String), type: String).void }
        def initialize(plaid_processor_token: nil, type: nil); end
      end
      # Account holder type: individual or company.
      sig { returns(T.nilable(String)) }
      def account_holder_type; end
      sig { params(_account_holder_type: T.nilable(String)).returns(T.nilable(String)) }
      def account_holder_type=(_account_holder_type); end
      # Account number of the bank account.
      sig { returns(T.nilable(String)) }
      def account_number; end
      sig { params(_account_number: T.nilable(String)).returns(T.nilable(String)) }
      def account_number=(_account_number); end
      # Account type: checkings or savings. Defaults to checking if omitted.
      sig { returns(T.nilable(String)) }
      def account_type; end
      sig { params(_account_type: T.nilable(String)).returns(T.nilable(String)) }
      def account_type=(_account_type); end
      # An external token used to create a payment method.
      sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount::ExternalToken)) }
      def external_token; end
      sig {
        params(_external_token: T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount::ExternalToken)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount::ExternalToken))
       }
      def external_token=(_external_token); end
      # The ID of a Financial Connections Account to use as a payment method.
      sig { returns(T.nilable(String)) }
      def financial_connections_account; end
      sig { params(_financial_connections_account: T.nilable(String)).returns(T.nilable(String)) }
      def financial_connections_account=(_financial_connections_account); end
      # Routing number of the bank account.
      sig { returns(T.nilable(String)) }
      def routing_number; end
      sig { params(_routing_number: T.nilable(String)).returns(T.nilable(String)) }
      def routing_number=(_routing_number); end
      # The ID of a bank account [Token](/api/tokens/object) to use as a payment method.
      sig { returns(T.nilable(String)) }
      def token; end
      sig { params(_token: T.nilable(String)).returns(T.nilable(String)) }
      def token=(_token); end
      sig {
        params(account_holder_type: T.nilable(String), account_number: T.nilable(String), account_type: T.nilable(String), external_token: T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount::ExternalToken), financial_connections_account: T.nilable(String), routing_number: T.nilable(String), token: T.nilable(String)).void
       }
      def initialize(
        account_holder_type: nil,
        account_number: nil,
        account_type: nil,
        external_token: nil,
        financial_connections_account: nil,
        routing_number: nil,
        token: nil
      ); end
    end
    class Vipps < ::Stripe::RequestParams; end
    class WechatPay < ::Stripe::RequestParams; end
    class Zip < ::Stripe::RequestParams; end
    # If this is an `acss_debit` PaymentMethod, this hash contains details about the ACSS Debit payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AcssDebit)) }
    def acss_debit; end
    sig {
      params(_acss_debit: T.nilable(::Stripe::PaymentMethodCreateParams::AcssDebit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AcssDebit))
     }
    def acss_debit=(_acss_debit); end
    # If this is a `aeon_pay` PaymentMethod, this hash contains details about the AEON Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AeonPay)) }
    def aeon_pay; end
    sig {
      params(_aeon_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AeonPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AeonPay))
     }
    def aeon_pay=(_aeon_pay); end
    # If this is an `affirm` PaymentMethod, this hash contains details about the Affirm payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Affirm)) }
    def affirm; end
    sig {
      params(_affirm: T.nilable(::Stripe::PaymentMethodCreateParams::Affirm)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Affirm))
     }
    def affirm=(_affirm); end
    # If this is an `AfterpayClearpay` PaymentMethod, this hash contains details about the AfterpayClearpay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AfterpayClearpay)) }
    def afterpay_clearpay; end
    sig {
      params(_afterpay_clearpay: T.nilable(::Stripe::PaymentMethodCreateParams::AfterpayClearpay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AfterpayClearpay))
     }
    def afterpay_clearpay=(_afterpay_clearpay); end
    # If this is an `Alipay` PaymentMethod, this hash contains details about the Alipay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Alipay)) }
    def alipay; end
    sig {
      params(_alipay: T.nilable(::Stripe::PaymentMethodCreateParams::Alipay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Alipay))
     }
    def alipay=(_alipay); end
    # This field indicates whether this payment method can be shown again to its customer in a checkout flow. Stripe products such as Checkout and Elements use this field to determine whether a payment method can be shown as a saved payment method in a checkout flow. The field defaults to `unspecified`.
    sig { returns(T.nilable(String)) }
    def allow_redisplay; end
    sig { params(_allow_redisplay: T.nilable(String)).returns(T.nilable(String)) }
    def allow_redisplay=(_allow_redisplay); end
    # If this is an Alma PaymentMethod, this hash contains details about the Alma payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Alma)) }
    def alma; end
    sig {
      params(_alma: T.nilable(::Stripe::PaymentMethodCreateParams::Alma)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Alma))
     }
    def alma=(_alma); end
    # If this is an AmazonPay PaymentMethod, this hash contains details about the AmazonPay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AmazonPay)) }
    def amazon_pay; end
    sig {
      params(_amazon_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AmazonPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AmazonPay))
     }
    def amazon_pay=(_amazon_pay); end
    # If this is an `au_becs_debit` PaymentMethod, this hash contains details about the bank account.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AuBecsDebit)) }
    def au_becs_debit; end
    sig {
      params(_au_becs_debit: T.nilable(::Stripe::PaymentMethodCreateParams::AuBecsDebit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AuBecsDebit))
     }
    def au_becs_debit=(_au_becs_debit); end
    # If this is a `au_pay` PaymentMethod, this hash contains details about the au PAY payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::AuPay)) }
    def au_pay; end
    sig {
      params(_au_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AuPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::AuPay))
     }
    def au_pay=(_au_pay); end
    # If this is a `bacs_debit` PaymentMethod, this hash contains details about the Bacs Direct Debit bank account.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::BacsDebit)) }
    def bacs_debit; end
    sig {
      params(_bacs_debit: T.nilable(::Stripe::PaymentMethodCreateParams::BacsDebit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::BacsDebit))
     }
    def bacs_debit=(_bacs_debit); end
    # If this is a `bancontact` PaymentMethod, this hash contains details about the Bancontact payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Bancontact)) }
    def bancontact; end
    sig {
      params(_bancontact: T.nilable(::Stripe::PaymentMethodCreateParams::Bancontact)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Bancontact))
     }
    def bancontact=(_bancontact); end
    # If this is a `billie` PaymentMethod, this hash contains details about the Billie payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Billie)) }
    def billie; end
    sig {
      params(_billie: T.nilable(::Stripe::PaymentMethodCreateParams::Billie)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Billie))
     }
    def billie=(_billie); end
    # Billing information associated with the PaymentMethod that may be used or required by particular types of payment methods.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::BillingDetails)) }
    def billing_details; end
    sig {
      params(_billing_details: T.nilable(::Stripe::PaymentMethodCreateParams::BillingDetails)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::BillingDetails))
     }
    def billing_details=(_billing_details); end
    # If this is a `bizum` PaymentMethod, this hash contains details about the Bizum payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Bizum)) }
    def bizum; end
    sig {
      params(_bizum: T.nilable(::Stripe::PaymentMethodCreateParams::Bizum)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Bizum))
     }
    def bizum=(_bizum); end
    # If this is a `blik` PaymentMethod, this hash contains details about the BLIK payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Blik)) }
    def blik; end
    sig {
      params(_blik: T.nilable(::Stripe::PaymentMethodCreateParams::Blik)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Blik))
     }
    def blik=(_blik); end
    # If this is a `boleto` PaymentMethod, this hash contains details about the Boleto payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Boleto)) }
    def boleto; end
    sig {
      params(_boleto: T.nilable(::Stripe::PaymentMethodCreateParams::Boleto)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Boleto))
     }
    def boleto=(_boleto); end
    # If this is a `card` PaymentMethod, this hash contains the user's card details. For backwards compatibility, you can alternatively provide a Stripe token (e.g., for Apple Pay, Amex Express Checkout, or legacy Checkout) into the card hash with format `card: {token: "tok_visa"}`. When providing a card number, you must meet the requirements for [PCI compliance](https://stripe.com/docs/security#validating-pci-compliance). We strongly recommend using Stripe.js instead of interacting with this API directly.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card)) }
    def card; end
    sig {
      params(_card: T.nilable(::Stripe::PaymentMethodCreateParams::Card)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Card))
     }
    def card=(_card); end
    # If this is a `carecredit` PaymentMethod, this hash contains details about the CareCredit payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Carecredit)) }
    def carecredit; end
    sig {
      params(_carecredit: T.nilable(::Stripe::PaymentMethodCreateParams::Carecredit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Carecredit))
     }
    def carecredit=(_carecredit); end
    # If this is a `cashapp` PaymentMethod, this hash contains details about the Cash App Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Cashapp)) }
    def cashapp; end
    sig {
      params(_cashapp: T.nilable(::Stripe::PaymentMethodCreateParams::Cashapp)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Cashapp))
     }
    def cashapp=(_cashapp); end
    # If this is a Crypto PaymentMethod, this hash contains details about the Crypto payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Crypto)) }
    def crypto; end
    sig {
      params(_crypto: T.nilable(::Stripe::PaymentMethodCreateParams::Crypto)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Crypto))
     }
    def crypto=(_crypto); end
    # If this is a `custom` PaymentMethod, this hash contains details about the Custom payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Custom)) }
    def custom; end
    sig {
      params(_custom: T.nilable(::Stripe::PaymentMethodCreateParams::Custom)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Custom))
     }
    def custom=(_custom); end
    # The `Customer` to whom the original PaymentMethod is attached.
    sig { returns(T.nilable(String)) }
    def customer; end
    sig { params(_customer: T.nilable(String)).returns(T.nilable(String)) }
    def customer=(_customer); end
    # If this is a `customer_balance` PaymentMethod, this hash contains details about the CustomerBalance payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::CustomerBalance)) }
    def customer_balance; end
    sig {
      params(_customer_balance: T.nilable(::Stripe::PaymentMethodCreateParams::CustomerBalance)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::CustomerBalance))
     }
    def customer_balance=(_customer_balance); end
    # If this is a `dbarai` PaymentMethod, this hash contains details about the d-Barai payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Dbarai)) }
    def dbarai; end
    sig {
      params(_dbarai: T.nilable(::Stripe::PaymentMethodCreateParams::Dbarai)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Dbarai))
     }
    def dbarai=(_dbarai); end
    # If this is an `eps` PaymentMethod, this hash contains details about the EPS payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Eps)) }
    def eps; end
    sig {
      params(_eps: T.nilable(::Stripe::PaymentMethodCreateParams::Eps)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Eps))
     }
    def eps=(_eps); end
    # Specifies which fields in the response should be expanded.
    sig { returns(T.nilable(T::Array[String])) }
    def expand; end
    sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
    def expand=(_expand); end
    # If this is an `fpx` PaymentMethod, this hash contains details about the FPX payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Fpx)) }
    def fpx; end
    sig {
      params(_fpx: T.nilable(::Stripe::PaymentMethodCreateParams::Fpx)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Fpx))
     }
    def fpx=(_fpx); end
    # If this is a `getflex` PaymentMethod, this hash contains details about the GetFlex payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Getflex)) }
    def getflex; end
    sig {
      params(_getflex: T.nilable(::Stripe::PaymentMethodCreateParams::Getflex)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Getflex))
     }
    def getflex=(_getflex); end
    # If this is a `gift_card` PaymentMethod, this hash contains details about the gift card payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::GiftCard)) }
    def gift_card; end
    sig {
      params(_gift_card: T.nilable(::Stripe::PaymentMethodCreateParams::GiftCard)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::GiftCard))
     }
    def gift_card=(_gift_card); end
    # If this is a `giropay` PaymentMethod, this hash contains details about the Giropay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Giropay)) }
    def giropay; end
    sig {
      params(_giropay: T.nilable(::Stripe::PaymentMethodCreateParams::Giropay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Giropay))
     }
    def giropay=(_giropay); end
    # If this is a Gopay PaymentMethod, this hash contains details about the Gopay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Gopay)) }
    def gopay; end
    sig {
      params(_gopay: T.nilable(::Stripe::PaymentMethodCreateParams::Gopay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Gopay))
     }
    def gopay=(_gopay); end
    # If this is a `grabpay` PaymentMethod, this hash contains details about the GrabPay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Grabpay)) }
    def grabpay; end
    sig {
      params(_grabpay: T.nilable(::Stripe::PaymentMethodCreateParams::Grabpay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Grabpay))
     }
    def grabpay=(_grabpay); end
    # If this is an `IdBankTransfer` PaymentMethod, this hash contains details about the IdBankTransfer payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::IdBankTransfer)) }
    def id_bank_transfer; end
    sig {
      params(_id_bank_transfer: T.nilable(::Stripe::PaymentMethodCreateParams::IdBankTransfer)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::IdBankTransfer))
     }
    def id_bank_transfer=(_id_bank_transfer); end
    # If this is an `ideal` PaymentMethod, this hash contains details about the iDEAL payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Ideal)) }
    def ideal; end
    sig {
      params(_ideal: T.nilable(::Stripe::PaymentMethodCreateParams::Ideal)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Ideal))
     }
    def ideal=(_ideal); end
    # If this is an `interac_present` PaymentMethod, this hash contains details about the Interac Present payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::InteracPresent)) }
    def interac_present; end
    sig {
      params(_interac_present: T.nilable(::Stripe::PaymentMethodCreateParams::InteracPresent)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::InteracPresent))
     }
    def interac_present=(_interac_present); end
    # If this is a `kakao_pay` PaymentMethod, this hash contains details about the Kakao Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::KakaoPay)) }
    def kakao_pay; end
    sig {
      params(_kakao_pay: T.nilable(::Stripe::PaymentMethodCreateParams::KakaoPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::KakaoPay))
     }
    def kakao_pay=(_kakao_pay); end
    # If this is a `klarna` PaymentMethod, this hash contains details about the Klarna payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Klarna)) }
    def klarna; end
    sig {
      params(_klarna: T.nilable(::Stripe::PaymentMethodCreateParams::Klarna)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Klarna))
     }
    def klarna=(_klarna); end
    # If this is a `konbini` PaymentMethod, this hash contains details about the Konbini payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Konbini)) }
    def konbini; end
    sig {
      params(_konbini: T.nilable(::Stripe::PaymentMethodCreateParams::Konbini)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Konbini))
     }
    def konbini=(_konbini); end
    # If this is a `kr_card` PaymentMethod, this hash contains details about the Korean Card payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::KrCard)) }
    def kr_card; end
    sig {
      params(_kr_card: T.nilable(::Stripe::PaymentMethodCreateParams::KrCard)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::KrCard))
     }
    def kr_card=(_kr_card); end
    # If this is an `Link` PaymentMethod, this hash contains details about the Link payment method (Link is also known as Onelink in the UK).
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Link)) }
    def link; end
    sig {
      params(_link: T.nilable(::Stripe::PaymentMethodCreateParams::Link)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Link))
     }
    def link=(_link); end
    # If this is a MB WAY PaymentMethod, this hash contains details about the MB WAY payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::MbWay)) }
    def mb_way; end
    sig {
      params(_mb_way: T.nilable(::Stripe::PaymentMethodCreateParams::MbWay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::MbWay))
     }
    def mb_way=(_mb_way); end
    # If this is a `merpay` PaymentMethod, this hash contains details about the Merpay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Merpay)) }
    def merpay; end
    sig {
      params(_merpay: T.nilable(::Stripe::PaymentMethodCreateParams::Merpay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Merpay))
     }
    def merpay=(_merpay); end
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Individual keys can be unset by posting an empty value to them. All keys can be unset by posting an empty value to `metadata`.
    sig { returns(T.nilable(T::Hash[String, String])) }
    def metadata; end
    sig {
      params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
     }
    def metadata=(_metadata); end
    # If this is a `mobilepay` PaymentMethod, this hash contains details about the MobilePay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Mobilepay)) }
    def mobilepay; end
    sig {
      params(_mobilepay: T.nilable(::Stripe::PaymentMethodCreateParams::Mobilepay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Mobilepay))
     }
    def mobilepay=(_mobilepay); end
    # If this is a `multibanco` PaymentMethod, this hash contains details about the Multibanco payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Multibanco)) }
    def multibanco; end
    sig {
      params(_multibanco: T.nilable(::Stripe::PaymentMethodCreateParams::Multibanco)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Multibanco))
     }
    def multibanco=(_multibanco); end
    # If this is a `naver_pay` PaymentMethod, this hash contains details about the Naver Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::NaverPay)) }
    def naver_pay; end
    sig {
      params(_naver_pay: T.nilable(::Stripe::PaymentMethodCreateParams::NaverPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::NaverPay))
     }
    def naver_pay=(_naver_pay); end
    # If this is an nz_bank_account PaymentMethod, this hash contains details about the nz_bank_account payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::NzBankAccount)) }
    def nz_bank_account; end
    sig {
      params(_nz_bank_account: T.nilable(::Stripe::PaymentMethodCreateParams::NzBankAccount)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::NzBankAccount))
     }
    def nz_bank_account=(_nz_bank_account); end
    # If this is an `oxxo` PaymentMethod, this hash contains details about the OXXO payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Oxxo)) }
    def oxxo; end
    sig {
      params(_oxxo: T.nilable(::Stripe::PaymentMethodCreateParams::Oxxo)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Oxxo))
     }
    def oxxo=(_oxxo); end
    # If this is a `p24` PaymentMethod, this hash contains details about the P24 payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::P24)) }
    def p24; end
    sig {
      params(_p24: T.nilable(::Stripe::PaymentMethodCreateParams::P24)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::P24))
     }
    def p24=(_p24); end
    # If this is a `pay_by_bank` PaymentMethod, this hash contains details about the PayByBank payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::PayByBank)) }
    def pay_by_bank; end
    sig {
      params(_pay_by_bank: T.nilable(::Stripe::PaymentMethodCreateParams::PayByBank)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::PayByBank))
     }
    def pay_by_bank=(_pay_by_bank); end
    # If this is a `payco` PaymentMethod, this hash contains details about the PAYCO payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Payco)) }
    def payco; end
    sig {
      params(_payco: T.nilable(::Stripe::PaymentMethodCreateParams::Payco)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Payco))
     }
    def payco=(_payco); end
    # The PaymentMethod to share.
    sig { returns(T.nilable(String)) }
    def payment_method; end
    sig { params(_payment_method: T.nilable(String)).returns(T.nilable(String)) }
    def payment_method=(_payment_method); end
    # If this is a `paynow` PaymentMethod, this hash contains details about the PayNow payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paynow)) }
    def paynow; end
    sig {
      params(_paynow: T.nilable(::Stripe::PaymentMethodCreateParams::Paynow)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paynow))
     }
    def paynow=(_paynow); end
    # If this is a `paypal` PaymentMethod, this hash contains details about the PayPal payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paypal)) }
    def paypal; end
    sig {
      params(_paypal: T.nilable(::Stripe::PaymentMethodCreateParams::Paypal)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paypal))
     }
    def paypal=(_paypal); end
    # If this is a `paypay` PaymentMethod, this hash contains details about the PayPay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paypay)) }
    def paypay; end
    sig {
      params(_paypay: T.nilable(::Stripe::PaymentMethodCreateParams::Paypay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Paypay))
     }
    def paypay=(_paypay); end
    # If this is a `payto` PaymentMethod, this hash contains details about the PayTo payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Payto)) }
    def payto; end
    sig {
      params(_payto: T.nilable(::Stripe::PaymentMethodCreateParams::Payto)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Payto))
     }
    def payto=(_payto); end
    # If this is a `pix` PaymentMethod, this hash contains details about the Pix payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Pix)) }
    def pix; end
    sig {
      params(_pix: T.nilable(::Stripe::PaymentMethodCreateParams::Pix)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Pix))
     }
    def pix=(_pix); end
    # If this is a `promptpay` PaymentMethod, this hash contains details about the PromptPay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Promptpay)) }
    def promptpay; end
    sig {
      params(_promptpay: T.nilable(::Stripe::PaymentMethodCreateParams::Promptpay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Promptpay))
     }
    def promptpay=(_promptpay); end
    # If this is a `qris` PaymentMethod, this hash contains details about the QRIS payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Qris)) }
    def qris; end
    sig {
      params(_qris: T.nilable(::Stripe::PaymentMethodCreateParams::Qris)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Qris))
     }
    def qris=(_qris); end
    # Options to configure Radar. See [Radar Session](https://docs.stripe.com/radar/radar-session) for more information.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::RadarOptions)) }
    def radar_options; end
    sig {
      params(_radar_options: T.nilable(::Stripe::PaymentMethodCreateParams::RadarOptions)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::RadarOptions))
     }
    def radar_options=(_radar_options); end
    # If this is a `rakuten_pay` PaymentMethod, this hash contains details about the Rakuten Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::RakutenPay)) }
    def rakuten_pay; end
    sig {
      params(_rakuten_pay: T.nilable(::Stripe::PaymentMethodCreateParams::RakutenPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::RakutenPay))
     }
    def rakuten_pay=(_rakuten_pay); end
    # If this is a `rechnung` PaymentMethod, this hash contains details about the Rechnung payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Rechnung)) }
    def rechnung; end
    sig {
      params(_rechnung: T.nilable(::Stripe::PaymentMethodCreateParams::Rechnung)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Rechnung))
     }
    def rechnung=(_rechnung); end
    # If this is a `revolut_pay` PaymentMethod, this hash contains details about the Revolut Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::RevolutPay)) }
    def revolut_pay; end
    sig {
      params(_revolut_pay: T.nilable(::Stripe::PaymentMethodCreateParams::RevolutPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::RevolutPay))
     }
    def revolut_pay=(_revolut_pay); end
    # If this is a `samsung_pay` PaymentMethod, this hash contains details about the SamsungPay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::SamsungPay)) }
    def samsung_pay; end
    sig {
      params(_samsung_pay: T.nilable(::Stripe::PaymentMethodCreateParams::SamsungPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::SamsungPay))
     }
    def samsung_pay=(_samsung_pay); end
    # If this is a `satispay` PaymentMethod, this hash contains details about the Satispay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Satispay)) }
    def satispay; end
    sig {
      params(_satispay: T.nilable(::Stripe::PaymentMethodCreateParams::Satispay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Satispay))
     }
    def satispay=(_satispay); end
    # If this is a Scalapay PaymentMethod, this hash contains details about the Scalapay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Scalapay)) }
    def scalapay; end
    sig {
      params(_scalapay: T.nilable(::Stripe::PaymentMethodCreateParams::Scalapay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Scalapay))
     }
    def scalapay=(_scalapay); end
    # If this is a `sepa_debit` PaymentMethod, this hash contains details about the SEPA debit bank account.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::SepaDebit)) }
    def sepa_debit; end
    sig {
      params(_sepa_debit: T.nilable(::Stripe::PaymentMethodCreateParams::SepaDebit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::SepaDebit))
     }
    def sepa_debit=(_sepa_debit); end
    # If this is a SeQura PaymentMethod, this hash contains details about the SeQura payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sequra)) }
    def sequra; end
    sig {
      params(_sequra: T.nilable(::Stripe::PaymentMethodCreateParams::Sequra)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sequra))
     }
    def sequra=(_sequra); end
    # If this is a `sezzle` PaymentMethod, this hash contains details about the Sezzle payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sezzle)) }
    def sezzle; end
    sig {
      params(_sezzle: T.nilable(::Stripe::PaymentMethodCreateParams::Sezzle)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sezzle))
     }
    def sezzle=(_sezzle); end
    # If this is a Shopeepay PaymentMethod, this hash contains details about the Shopeepay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Shopeepay)) }
    def shopeepay; end
    sig {
      params(_shopeepay: T.nilable(::Stripe::PaymentMethodCreateParams::Shopeepay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Shopeepay))
     }
    def shopeepay=(_shopeepay); end
    # If this is a `sofort` PaymentMethod, this hash contains details about the SOFORT payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sofort)) }
    def sofort; end
    sig {
      params(_sofort: T.nilable(::Stripe::PaymentMethodCreateParams::Sofort)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sofort))
     }
    def sofort=(_sofort); end
    # This hash contains details about the Stripe balance payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::StripeBalance)) }
    def stripe_balance; end
    sig {
      params(_stripe_balance: T.nilable(::Stripe::PaymentMethodCreateParams::StripeBalance)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::StripeBalance))
     }
    def stripe_balance=(_stripe_balance); end
    # If this is a `sunbit` PaymentMethod, this hash contains details about the Sunbit payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sunbit)) }
    def sunbit; end
    sig {
      params(_sunbit: T.nilable(::Stripe::PaymentMethodCreateParams::Sunbit)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Sunbit))
     }
    def sunbit=(_sunbit); end
    # If this is a `swish` PaymentMethod, this hash contains details about the Swish payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Swish)) }
    def swish; end
    sig {
      params(_swish: T.nilable(::Stripe::PaymentMethodCreateParams::Swish)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Swish))
     }
    def swish=(_swish); end
    # If this is a `tamara` PaymentMethod, this hash contains details about the Tamara payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Tamara)) }
    def tamara; end
    sig {
      params(_tamara: T.nilable(::Stripe::PaymentMethodCreateParams::Tamara)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Tamara))
     }
    def tamara=(_tamara); end
    # If this is a `toss_pay` PaymentMethod, this hash contains details about the Toss Pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::TossPay)) }
    def toss_pay; end
    sig {
      params(_toss_pay: T.nilable(::Stripe::PaymentMethodCreateParams::TossPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::TossPay))
     }
    def toss_pay=(_toss_pay); end
    # If this is a TWINT PaymentMethod, this hash contains details about the TWINT payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Twint)) }
    def twint; end
    sig {
      params(_twint: T.nilable(::Stripe::PaymentMethodCreateParams::Twint)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Twint))
     }
    def twint=(_twint); end
    # The type of the PaymentMethod. An additional hash is included on the PaymentMethod with a name matching this value. It contains additional information specific to the PaymentMethod type.
    sig { returns(T.nilable(String)) }
    def type; end
    sig { params(_type: T.nilable(String)).returns(T.nilable(String)) }
    def type=(_type); end
    # If this is a `upi` PaymentMethod, this hash contains details about the UPI payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Upi)) }
    def upi; end
    sig {
      params(_upi: T.nilable(::Stripe::PaymentMethodCreateParams::Upi)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Upi))
     }
    def upi=(_upi); end
    # If this is an `us_bank_account` PaymentMethod, this hash contains details about the US bank account payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount)) }
    def us_bank_account; end
    sig {
      params(_us_bank_account: T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount))
     }
    def us_bank_account=(_us_bank_account); end
    # If this is a `vipps` PaymentMethod, this hash contains details about the Vipps payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Vipps)) }
    def vipps; end
    sig {
      params(_vipps: T.nilable(::Stripe::PaymentMethodCreateParams::Vipps)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Vipps))
     }
    def vipps=(_vipps); end
    # If this is an `wechat_pay` PaymentMethod, this hash contains details about the wechat_pay payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::WechatPay)) }
    def wechat_pay; end
    sig {
      params(_wechat_pay: T.nilable(::Stripe::PaymentMethodCreateParams::WechatPay)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::WechatPay))
     }
    def wechat_pay=(_wechat_pay); end
    # If this is a `zip` PaymentMethod, this hash contains details about the Zip payment method.
    sig { returns(T.nilable(::Stripe::PaymentMethodCreateParams::Zip)) }
    def zip; end
    sig {
      params(_zip: T.nilable(::Stripe::PaymentMethodCreateParams::Zip)).returns(T.nilable(::Stripe::PaymentMethodCreateParams::Zip))
     }
    def zip=(_zip); end
    sig {
      params(acss_debit: T.nilable(::Stripe::PaymentMethodCreateParams::AcssDebit), aeon_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AeonPay), affirm: T.nilable(::Stripe::PaymentMethodCreateParams::Affirm), afterpay_clearpay: T.nilable(::Stripe::PaymentMethodCreateParams::AfterpayClearpay), alipay: T.nilable(::Stripe::PaymentMethodCreateParams::Alipay), allow_redisplay: T.nilable(String), alma: T.nilable(::Stripe::PaymentMethodCreateParams::Alma), amazon_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AmazonPay), au_becs_debit: T.nilable(::Stripe::PaymentMethodCreateParams::AuBecsDebit), au_pay: T.nilable(::Stripe::PaymentMethodCreateParams::AuPay), bacs_debit: T.nilable(::Stripe::PaymentMethodCreateParams::BacsDebit), bancontact: T.nilable(::Stripe::PaymentMethodCreateParams::Bancontact), billie: T.nilable(::Stripe::PaymentMethodCreateParams::Billie), billing_details: T.nilable(::Stripe::PaymentMethodCreateParams::BillingDetails), bizum: T.nilable(::Stripe::PaymentMethodCreateParams::Bizum), blik: T.nilable(::Stripe::PaymentMethodCreateParams::Blik), boleto: T.nilable(::Stripe::PaymentMethodCreateParams::Boleto), card: T.nilable(::Stripe::PaymentMethodCreateParams::Card), carecredit: T.nilable(::Stripe::PaymentMethodCreateParams::Carecredit), cashapp: T.nilable(::Stripe::PaymentMethodCreateParams::Cashapp), crypto: T.nilable(::Stripe::PaymentMethodCreateParams::Crypto), custom: T.nilable(::Stripe::PaymentMethodCreateParams::Custom), customer: T.nilable(String), customer_balance: T.nilable(::Stripe::PaymentMethodCreateParams::CustomerBalance), dbarai: T.nilable(::Stripe::PaymentMethodCreateParams::Dbarai), eps: T.nilable(::Stripe::PaymentMethodCreateParams::Eps), expand: T.nilable(T::Array[String]), fpx: T.nilable(::Stripe::PaymentMethodCreateParams::Fpx), getflex: T.nilable(::Stripe::PaymentMethodCreateParams::Getflex), gift_card: T.nilable(::Stripe::PaymentMethodCreateParams::GiftCard), giropay: T.nilable(::Stripe::PaymentMethodCreateParams::Giropay), gopay: T.nilable(::Stripe::PaymentMethodCreateParams::Gopay), grabpay: T.nilable(::Stripe::PaymentMethodCreateParams::Grabpay), id_bank_transfer: T.nilable(::Stripe::PaymentMethodCreateParams::IdBankTransfer), ideal: T.nilable(::Stripe::PaymentMethodCreateParams::Ideal), interac_present: T.nilable(::Stripe::PaymentMethodCreateParams::InteracPresent), kakao_pay: T.nilable(::Stripe::PaymentMethodCreateParams::KakaoPay), klarna: T.nilable(::Stripe::PaymentMethodCreateParams::Klarna), konbini: T.nilable(::Stripe::PaymentMethodCreateParams::Konbini), kr_card: T.nilable(::Stripe::PaymentMethodCreateParams::KrCard), link: T.nilable(::Stripe::PaymentMethodCreateParams::Link), mb_way: T.nilable(::Stripe::PaymentMethodCreateParams::MbWay), merpay: T.nilable(::Stripe::PaymentMethodCreateParams::Merpay), metadata: T.nilable(T::Hash[String, String]), mobilepay: T.nilable(::Stripe::PaymentMethodCreateParams::Mobilepay), multibanco: T.nilable(::Stripe::PaymentMethodCreateParams::Multibanco), naver_pay: T.nilable(::Stripe::PaymentMethodCreateParams::NaverPay), nz_bank_account: T.nilable(::Stripe::PaymentMethodCreateParams::NzBankAccount), oxxo: T.nilable(::Stripe::PaymentMethodCreateParams::Oxxo), p24: T.nilable(::Stripe::PaymentMethodCreateParams::P24), pay_by_bank: T.nilable(::Stripe::PaymentMethodCreateParams::PayByBank), payco: T.nilable(::Stripe::PaymentMethodCreateParams::Payco), payment_method: T.nilable(String), paynow: T.nilable(::Stripe::PaymentMethodCreateParams::Paynow), paypal: T.nilable(::Stripe::PaymentMethodCreateParams::Paypal), paypay: T.nilable(::Stripe::PaymentMethodCreateParams::Paypay), payto: T.nilable(::Stripe::PaymentMethodCreateParams::Payto), pix: T.nilable(::Stripe::PaymentMethodCreateParams::Pix), promptpay: T.nilable(::Stripe::PaymentMethodCreateParams::Promptpay), qris: T.nilable(::Stripe::PaymentMethodCreateParams::Qris), radar_options: T.nilable(::Stripe::PaymentMethodCreateParams::RadarOptions), rakuten_pay: T.nilable(::Stripe::PaymentMethodCreateParams::RakutenPay), rechnung: T.nilable(::Stripe::PaymentMethodCreateParams::Rechnung), revolut_pay: T.nilable(::Stripe::PaymentMethodCreateParams::RevolutPay), samsung_pay: T.nilable(::Stripe::PaymentMethodCreateParams::SamsungPay), satispay: T.nilable(::Stripe::PaymentMethodCreateParams::Satispay), scalapay: T.nilable(::Stripe::PaymentMethodCreateParams::Scalapay), sepa_debit: T.nilable(::Stripe::PaymentMethodCreateParams::SepaDebit), sequra: T.nilable(::Stripe::PaymentMethodCreateParams::Sequra), sezzle: T.nilable(::Stripe::PaymentMethodCreateParams::Sezzle), shopeepay: T.nilable(::Stripe::PaymentMethodCreateParams::Shopeepay), sofort: T.nilable(::Stripe::PaymentMethodCreateParams::Sofort), stripe_balance: T.nilable(::Stripe::PaymentMethodCreateParams::StripeBalance), sunbit: T.nilable(::Stripe::PaymentMethodCreateParams::Sunbit), swish: T.nilable(::Stripe::PaymentMethodCreateParams::Swish), tamara: T.nilable(::Stripe::PaymentMethodCreateParams::Tamara), toss_pay: T.nilable(::Stripe::PaymentMethodCreateParams::TossPay), twint: T.nilable(::Stripe::PaymentMethodCreateParams::Twint), type: T.nilable(String), upi: T.nilable(::Stripe::PaymentMethodCreateParams::Upi), us_bank_account: T.nilable(::Stripe::PaymentMethodCreateParams::UsBankAccount), vipps: T.nilable(::Stripe::PaymentMethodCreateParams::Vipps), wechat_pay: T.nilable(::Stripe::PaymentMethodCreateParams::WechatPay), zip: T.nilable(::Stripe::PaymentMethodCreateParams::Zip)).void
     }
    def initialize(
      acss_debit: nil,
      aeon_pay: nil,
      affirm: nil,
      afterpay_clearpay: nil,
      alipay: nil,
      allow_redisplay: nil,
      alma: nil,
      amazon_pay: nil,
      au_becs_debit: nil,
      au_pay: nil,
      bacs_debit: nil,
      bancontact: nil,
      billie: nil,
      billing_details: nil,
      bizum: nil,
      blik: nil,
      boleto: nil,
      card: nil,
      carecredit: nil,
      cashapp: nil,
      crypto: nil,
      custom: nil,
      customer: nil,
      customer_balance: nil,
      dbarai: nil,
      eps: nil,
      expand: nil,
      fpx: nil,
      getflex: nil,
      gift_card: nil,
      giropay: nil,
      gopay: nil,
      grabpay: nil,
      id_bank_transfer: nil,
      ideal: nil,
      interac_present: nil,
      kakao_pay: nil,
      klarna: nil,
      konbini: nil,
      kr_card: nil,
      link: nil,
      mb_way: nil,
      merpay: nil,
      metadata: nil,
      mobilepay: nil,
      multibanco: nil,
      naver_pay: nil,
      nz_bank_account: nil,
      oxxo: nil,
      p24: nil,
      pay_by_bank: nil,
      payco: nil,
      payment_method: nil,
      paynow: nil,
      paypal: nil,
      paypay: nil,
      payto: nil,
      pix: nil,
      promptpay: nil,
      qris: nil,
      radar_options: nil,
      rakuten_pay: nil,
      rechnung: nil,
      revolut_pay: nil,
      samsung_pay: nil,
      satispay: nil,
      scalapay: nil,
      sepa_debit: nil,
      sequra: nil,
      sezzle: nil,
      shopeepay: nil,
      sofort: nil,
      stripe_balance: nil,
      sunbit: nil,
      swish: nil,
      tamara: nil,
      toss_pay: nil,
      twint: nil,
      type: nil,
      upi: nil,
      us_bank_account: nil,
      vipps: nil,
      wechat_pay: nil,
      zip: nil
    ); end
  end
end