# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # A Mandate is a record of the permission that your customer gives you to debit their payment method.
  class Mandate < APIResource
    extend Stripe::APIOperations::List

    OBJECT_NAME = "mandate"
    def self.object_name
      "mandate"
    end

    class CustomerAcceptance < ::Stripe::StripeObject
      class Offline < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Online < ::Stripe::StripeObject
        # The customer accepts the mandate from this IP address.
        attr_reader :ip_address
        # The customer accepts the mandate using the user agent of the browser.
        attr_reader :user_agent

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # The time that the customer accepts the mandate.
      attr_reader :accepted_at
      # Attribute for field offline
      attr_reader :offline
      # Attribute for field online
      attr_reader :online
      # The mandate includes the type of customer acceptance information, such as: `online` or `offline`.
      attr_reader :type

      def self.inner_class_types
        @inner_class_types = { offline: Offline, online: Online }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class MultiUse < ::Stripe::StripeObject
      # The amount of the payment on a multi use mandate.
      attr_reader :amount
      # The currency of the payment on a multi use mandate.
      attr_reader :currency

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class PaymentMethodDetails < ::Stripe::StripeObject
      class AcssDebit < ::Stripe::StripeObject
        # List of Stripe products where this mandate can be selected automatically.
        attr_reader :default_for
        # Description of the interval. Only required if the 'payment_schedule' parameter is 'interval' or 'combined'.
        attr_reader :interval_description
        # Payment schedule for the mandate.
        attr_reader :payment_schedule
        # Transaction type of the mandate.
        attr_reader :transaction_type

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class AeonPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class AmazonPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class AuBecsDebit < ::Stripe::StripeObject
        # The URL of the mandate. This URL generally contains sensitive information about the customer and should be shared with them exclusively.
        attr_reader :url

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class AuPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class BacsDebit < ::Stripe::StripeObject
        # The display name for the account on this mandate.
        attr_reader :display_name
        # The status of the mandate on the Bacs network. Can be one of `pending`, `revoked`, `refused`, or `accepted`.
        attr_reader :network_status
        # The unique reference identifying the mandate on the Bacs network.
        attr_reader :reference
        # When the mandate is revoked on the Bacs network this field displays the reason for the revocation.
        attr_reader :revocation_reason
        # The service user number for the account on this mandate.
        attr_reader :service_user_number
        # The URL that will contain the mandate that the customer has signed.
        attr_reader :url

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Blik < ::Stripe::StripeObject
        # Date at which the mandate expires.
        attr_reader :expires_at
        # Type of the mandate.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Card < ::Stripe::StripeObject
        class India < ::Stripe::StripeObject
          # The registered amount in the smallest currency unit. For a maximum amount mandate, this is the authorized ceiling.
          attr_reader :amount
          # Whether the registered amount is fixed or a maximum.
          attr_reader :amount_type
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          attr_reader :currency
          # The stored mandate description, before SIHub registration removes non-alphanumeric characters.
          attr_reader :description
          # The registered end date, represented as midnight in India Standard Time, if specified.
          attr_reader :end_date
          # The reason why the mandate has an `inactive` status. This field is only populated if the mandate is inactive.
          attr_reader :inactive_reason
          # The registered payment interval. This can differ from the interval originally requested.
          attr_reader :interval
          # The number of intervals between registered payments. Null for sporadic mandates.
          attr_reader :interval_count
          # The reference registered for this mandate.
          attr_reader :reference
          # The registered start date, represented as midnight in India Standard Time.
          attr_reader :start_date

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field india
        attr_reader :india

        def self.inner_class_types
          @inner_class_types = { india: India }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Cashapp < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Dbarai < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class KakaoPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Klarna < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class KrCard < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Link < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Merpay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class NaverPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class NzBankAccount < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Paypal < ::Stripe::StripeObject
        # The PayPal Billing Agreement ID (BAID). This is an ID generated by PayPal which represents the mandate between the merchant and the customer.
        attr_reader :billing_agreement_id
        # Uniquely identifies this particular PayPal account. You can use this attribute to check whether two PayPal accounts are the same.
        attr_reader :fingerprint
        # PayPal account PayerID. This identifier uniquely identifies the PayPal customer.
        attr_reader :payer_id
        # Owner's verified email. Values are verified or provided by PayPal directly
        # (if supported) at the time of authorization or settlement. They cannot be set or mutated.
        attr_reader :verified_email

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Payto < ::Stripe::StripeObject
        # Amount that will be collected. It is required when `amount_type` is `fixed`.
        attr_reader :amount
        # The type of amount that will be collected. The amount charged must be exact or up to the value of `amount` param for `fixed` or `maximum` type respectively. Defaults to `maximum`.
        attr_reader :amount_type
        # Date, in YYYY-MM-DD format, after which payments will not be collected. Defaults to no end date.
        attr_reader :end_date
        # The periodicity at which payments will be collected. Defaults to `adhoc`.
        attr_reader :payment_schedule
        # The number of payments that will be made during a payment period. Defaults to 1 except for when `payment_schedule` is `adhoc`. In that case, it defaults to no limit.
        attr_reader :payments_per_period
        # The purpose for which payments are made. Has a default value based on your merchant category code.
        attr_reader :purpose
        # Date, in YYYY-MM-DD format, from which payments will be collected. Defaults to confirmation time.
        attr_reader :start_date

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Pix < ::Stripe::StripeObject
        # Determines if the amount includes the IOF tax.
        attr_reader :amount_includes_iof
        # Type of amount.
        attr_reader :amount_type
        # Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
        attr_reader :end_date
        # Schedule at which the future payments will be charged.
        attr_reader :payment_schedule
        # Subscription name displayed to buyers in their bank app.
        attr_reader :reference
        # Start date of the mandate, in `YYYY-MM-DD`.
        attr_reader :start_date

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class RakutenPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class RevolutPay < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class SepaDebit < ::Stripe::StripeObject
        # The unique reference of the mandate.
        attr_reader :reference
        # The URL of the mandate. This URL generally contains sensitive information about the customer and should be shared with them exclusively.
        attr_reader :url

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Swish < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class TossPay < ::Stripe::StripeObject
        # The buyer identifier provided by NICE for this Toss Pay account, when available.
        attr_reader :buyer_id

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Twint < ::Stripe::StripeObject
        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Upi < ::Stripe::StripeObject
        # Amount to be charged for future payments.
        attr_reader :amount
        # One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.
        attr_reader :amount_type
        # A description of the mandate or subscription that is meant to be displayed to the customer.
        attr_reader :description
        # End date of the mandate or subscription.
        attr_reader :end_date

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class UsBankAccount < ::Stripe::StripeObject
        # Mandate collection method
        attr_reader :collection_method

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Vipps < ::Stripe::StripeObject
        # HTTPS URL where the customer can manage the agreement.
        attr_reader :management_url
        # Product name displayed when the customer approved the agreement.
        attr_reader :product_name

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field acss_debit
      attr_reader :acss_debit
      # Attribute for field aeon_pay
      attr_reader :aeon_pay
      # Attribute for field amazon_pay
      attr_reader :amazon_pay
      # Attribute for field au_becs_debit
      attr_reader :au_becs_debit
      # Attribute for field au_pay
      attr_reader :au_pay
      # Attribute for field bacs_debit
      attr_reader :bacs_debit
      # Attribute for field blik
      attr_reader :blik
      # Attribute for field card
      attr_reader :card
      # Attribute for field cashapp
      attr_reader :cashapp
      # Attribute for field dbarai
      attr_reader :dbarai
      # Attribute for field kakao_pay
      attr_reader :kakao_pay
      # Attribute for field klarna
      attr_reader :klarna
      # Attribute for field kr_card
      attr_reader :kr_card
      # Attribute for field link
      attr_reader :link
      # Attribute for field merpay
      attr_reader :merpay
      # Attribute for field naver_pay
      attr_reader :naver_pay
      # Attribute for field nz_bank_account
      attr_reader :nz_bank_account
      # Attribute for field paypal
      attr_reader :paypal
      # Attribute for field payto
      attr_reader :payto
      # Attribute for field pix
      attr_reader :pix
      # Attribute for field rakuten_pay
      attr_reader :rakuten_pay
      # Attribute for field revolut_pay
      attr_reader :revolut_pay
      # Attribute for field sepa_debit
      attr_reader :sepa_debit
      # Attribute for field swish
      attr_reader :swish
      # Attribute for field toss_pay
      attr_reader :toss_pay
      # Attribute for field twint
      attr_reader :twint
      # This mandate corresponds with a specific payment method type. The `payment_method_details` includes an additional hash with the same name and contains mandate information that's specific to that payment method.
      attr_reader :type
      # Attribute for field upi
      attr_reader :upi
      # Attribute for field us_bank_account
      attr_reader :us_bank_account
      # Attribute for field vipps
      attr_reader :vipps

      def self.inner_class_types
        @inner_class_types = {
          acss_debit: AcssDebit,
          aeon_pay: AeonPay,
          amazon_pay: AmazonPay,
          au_becs_debit: AuBecsDebit,
          au_pay: AuPay,
          bacs_debit: BacsDebit,
          blik: Blik,
          card: Card,
          cashapp: Cashapp,
          dbarai: Dbarai,
          kakao_pay: KakaoPay,
          klarna: Klarna,
          kr_card: KrCard,
          link: Link,
          merpay: Merpay,
          naver_pay: NaverPay,
          nz_bank_account: NzBankAccount,
          paypal: Paypal,
          payto: Payto,
          pix: Pix,
          rakuten_pay: RakutenPay,
          revolut_pay: RevolutPay,
          sepa_debit: SepaDebit,
          swish: Swish,
          toss_pay: TossPay,
          twint: Twint,
          upi: Upi,
          us_bank_account: UsBankAccount,
          vipps: Vipps,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class SingleUse < ::Stripe::StripeObject
      # The amount of the payment on a single use mandate.
      attr_reader :amount
      # The currency of the payment on a single use mandate.
      attr_reader :currency

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Attribute for field customer_acceptance
    attr_reader :customer_acceptance
    # Unique identifier for the object.
    attr_reader :id
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    attr_reader :livemode
    # Attribute for field multi_use
    attr_reader :multi_use
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # The account (if any) that the mandate is intended for.
    attr_reader :on_behalf_of
    # ID of the payment method associated with this mandate.
    attr_reader :payment_method
    # Attribute for field payment_method_details
    attr_reader :payment_method_details
    # Attribute for field single_use
    attr_reader :single_use
    # The mandate status indicates whether or not you can use it to initiate a payment.
    attr_reader :status
    # The type of the mandate.
    attr_reader :type

    # Retrieves a list of Mandates for a given PaymentMethod.
    def self.list(params = {}, opts = {})
      request_stripe_object(method: :get, path: "/v1/mandates", params: params, opts: opts)
    end

    def self.inner_class_types
      @inner_class_types = {
        customer_acceptance: CustomerAcceptance,
        multi_use: MultiUse,
        payment_method_details: PaymentMethodDetails,
        single_use: SingleUse,
      }
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
