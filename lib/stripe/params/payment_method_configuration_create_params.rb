# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class PaymentMethodConfigurationCreateParams < ::Stripe::RequestParams
    class AcssDebit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class AeonPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Affirm < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class AfterpayClearpay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Alipay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Alma < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class AmazonPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class ApplePay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class ApplePayLater < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class AuBecsDebit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class AuPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class BacsDebit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Bancontact < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Billie < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Bizum < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Blik < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Boleto < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Card < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Carecredit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class CartesBancaires < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Cashapp < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Crypto < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class CustomerBalance < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Dbarai < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Eps < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Fpx < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class FrMealVoucherConecs < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Getflex < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Giropay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class GooglePay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Gopay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Grabpay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class IdBankTransfer < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Ideal < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Jcb < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class KakaoPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Klarna < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Konbini < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class KrCard < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Link < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class MbWay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Merpay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Mobilepay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Multibanco < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class NaverPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class NzBankAccount < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Oxxo < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class P24 < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class PayByBank < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Payco < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Paynow < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Paypal < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Paypay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Payto < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Pix < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Promptpay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Qris < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class RakutenPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class RevolutPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class SamsungPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Satispay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Scalapay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class SepaDebit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Sequra < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Sezzle < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Shopeepay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Sofort < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Sunbit < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Swish < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class TossPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Twint < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Upi < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class UsBankAccount < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Vipps < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class WechatPay < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end

    class Zip < ::Stripe::RequestParams
      class DisplayPreference < ::Stripe::RequestParams
        # The account's preference for whether or not to display this payment method.
        attr_accessor :preference

        def initialize(preference: nil)
          @preference = preference
        end
      end
      # Whether or not the payment method should be displayed.
      attr_accessor :display_preference

      def initialize(display_preference: nil)
        @display_preference = display_preference
      end
    end
    # Canadian pre-authorized debit payments, check this [page](https://docs.stripe.com/payments/acss-debit) for more details like country availability.
    attr_accessor :acss_debit
    # AEON Pay is a single-use payment method that requires customers to authenticate their payment. Customers pay by being redirected from your website or app, authorizing the payment with AEON Pay, then returning to your website or app. You get immediate notification of whether the payment succeeded or failed.
    attr_accessor :aeon_pay
    # [Affirm](https://www.affirm.com/) gives your customers a way to split purchases over a series of payments. Depending on the purchase, they can pay with four interest-free payments (Split Pay) or pay over a longer term (Installments), which might include interest. Check this [page](https://docs.stripe.com/payments/affirm) for more details like country availability.
    attr_accessor :affirm
    # Afterpay gives your customers a way to pay for purchases in installments, check this [page](https://docs.stripe.com/payments/afterpay-clearpay) for more details like country availability. Afterpay is particularly popular among businesses selling fashion, beauty, and sports products.
    attr_accessor :afterpay_clearpay
    # Alipay is a digital wallet in China that has more than a billion active users worldwide. Alipay users can pay on the web or on a mobile device using login credentials or their Alipay app. Alipay has a low dispute rate and reduces fraud by authenticating payments using the customer's login credentials. Check this [page](https://docs.stripe.com/payments/alipay) for more details.
    attr_accessor :alipay
    # Alma is a Buy Now, Pay Later payment method that offers customers the ability to pay in 2, 3, or 4 installments.
    attr_accessor :alma
    # Amazon Pay is a wallet payment method that lets your customers check out the same way as on Amazon.
    attr_accessor :amazon_pay
    # Stripe users can accept [Apple Pay](https://stripe.com/payments/apple-pay) in iOS applications in iOS 9 and later, and on the web in Safari starting with iOS 10 or macOS Sierra. There are no additional fees to process Apple Pay payments, and the [pricing](https://stripe.com/pricing) is the same as other card transactions. Check this [page](https://docs.stripe.com/apple-pay) for more details.
    attr_accessor :apple_pay
    # Apple Pay Later, a payment method for customers to buy now and pay later, gives your customers a way to split purchases into four installments across six weeks.
    attr_accessor :apple_pay_later
    # Stripe users in Australia can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with an Australian bank account. Check this [page](https://docs.stripe.com/payments/au-becs-debit) for more details.
    attr_accessor :au_becs_debit
    # au PAY is a single-use payment method that requires customers to authenticate their payment. Customers pay by being redirected from your website or app, authorizing the payment with au PAY, then returning to your website or app. You get immediate notification of whether the payment succeeded or failed.
    attr_accessor :au_pay
    # Stripe users in the UK can accept Bacs Direct Debit payments from customers with a UK bank account, check this [page](https://docs.stripe.com/payments/payment-methods/bacs-debit) for more details.
    attr_accessor :bacs_debit
    # Bancontact is the most popular online payment method in Belgium, with over 15 million cards in circulation. [Customers](https://docs.stripe.com/api/customers) use a Bancontact card or mobile app linked to a Belgian bank account to make online payments that are secure, guaranteed, and confirmed immediately. Check this [page](https://docs.stripe.com/payments/bancontact) for more details.
    attr_accessor :bancontact
    # Billie is a [single-use](https://docs.stripe.com/payments/payment-methods#usage) payment method that offers businesses Pay by Invoice where they offer payment terms ranging from 7-120 days. Customers are redirected from your website or app, authorize the payment with Billie, then return to your website or app. You get [immediate notification](/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :billie
    # To enable Bizum, buyers need a Spanish IBAN from a bank connected to Bizum. Within their banking app, they can enable Bizum and link their mobile number to their IBAN.
    attr_accessor :bizum
    # BLIK is a [single use](https://docs.stripe.com/payments/payment-methods#usage) payment method that requires customers to authenticate their payments. When customers want to pay online using BLIK, they request a six-digit code from their banking application and enter it into the payment collection form. Check this [page](https://docs.stripe.com/payments/blik) for more details.
    attr_accessor :blik
    # Boleto is an official (regulated by the Central Bank of Brazil) payment method in Brazil. Check this [page](https://docs.stripe.com/payments/boleto) for more details.
    attr_accessor :boleto
    # Cards are a popular way for consumers and businesses to pay online or in person. Stripe supports global and local card networks.
    attr_accessor :card
    # CareCredit is a health and wellness credit card that customers can use to pay for eligible purchases, including with promotional financing. Customers are redirected from your website or app, authorize the payment with CareCredit, then return to your website or app. You get [immediate notification](https://docs.stripe.com/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :carecredit
    # Cartes Bancaires is France's local card network. More than 95% of these cards are co-branded with either Visa or Mastercard, meaning you can process these cards over either Cartes Bancaires or the Visa or Mastercard networks. Check this [page](https://docs.stripe.com/payments/cartes-bancaires) for more details.
    attr_accessor :cartes_bancaires
    # Cash App is a popular consumer app in the US that allows customers to bank, invest, send, and receive money using their digital wallet. Check this [page](https://docs.stripe.com/payments/cash-app-pay) for more details.
    attr_accessor :cashapp
    # [Stablecoin payments](https://docs.stripe.com/payments/stablecoin-payments) enable customers to pay in stablecoins like USDC from 100s of wallets including Phantom and Metamask.
    attr_accessor :crypto
    # Uses a customer’s [cash balance](https://docs.stripe.com/payments/customer-balance) for the payment. The cash balance can be funded via a bank transfer. Check this [page](https://docs.stripe.com/payments/bank-transfers) for more details.
    attr_accessor :customer_balance
    # d-Barai is a single-use payment method that requires customers to authenticate their payment. Customers pay by being redirected from your website or app, authorizing the payment with d-Barai, then returning to your website or app. You get immediate notification of whether the payment succeeded or failed.
    attr_accessor :dbarai
    # EPS is an Austria-based payment method that allows customers to complete transactions online using their bank credentials. EPS is supported by all Austrian banks and is accepted by over 80% of Austrian online retailers. Check this [page](https://docs.stripe.com/payments/eps) for more details.
    attr_accessor :eps
    # Specifies which fields in the response should be expanded.
    attr_accessor :expand
    # Financial Process Exchange (FPX) is a Malaysia-based payment method that allows customers to complete transactions online using their bank credentials. Bank Negara Malaysia (BNM), the Central Bank of Malaysia, and eleven other major Malaysian financial institutions are members of the PayNet Group, which owns and operates FPX. It is one of the most popular online payment methods in Malaysia, with nearly 90 million transactions in 2018 according to BNM. Check this [page](https://docs.stripe.com/payments/fpx) for more details.
    attr_accessor :fpx
    # Meal vouchers in France, or “titres-restaurant”, is a local benefits program commonly offered by employers for their employees to purchase prepared food and beverages on working days. Check this [page](https://docs.stripe.com/payments/meal-vouchers/fr-meal-vouchers) for more details.
    attr_accessor :fr_meal_voucher_conecs
    # Flex is a buy now, pay later payment method for recurring bills, such as rent, where customers split a bill into smaller payments. Customers are redirected from your website or app, authorize the payment with Flex, then return to your website or app. You get [immediate notification](https://docs.stripe.com/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :getflex
    # giropay is a German payment method based on online banking, introduced in 2006. It allows customers to complete transactions online using their online banking environment, with funds debited from their bank account. Depending on their bank, customers confirm payments on giropay using a second factor of authentication or a PIN. giropay accounts for 10% of online checkouts in Germany. Check this [page](https://docs.stripe.com/payments/giropay) for more details.
    attr_accessor :giropay
    # Google Pay allows customers to make payments in your app or website using any credit or debit card saved to their Google Account, including those from Google Play, YouTube, Chrome, or an Android device. Use the Google Pay API to request any credit or debit card stored in your customer's Google account. Check this [page](https://docs.stripe.com/google-pay) for more details.
    attr_accessor :google_pay
    # GoPay is a [single use](https://docs.stripe.com/payments/payment-methods#usage) digital wallet payment method popular in Indonesia. When paying with GoPay, customers authenticate and approve payments using the Gojek app. Desktop checkout is performed by scanning a QR code. When checking out on mobile, customers are redirected to the Gojek app to confirm payment.
    attr_accessor :gopay
    # GrabPay is a payment method developed by [Grab](https://www.grab.com/sg/consumer/finance/pay/). GrabPay is a digital wallet - customers maintain a balance in their wallets that they pay out with. Check this [page](https://docs.stripe.com/payments/grabpay) for more details.
    attr_accessor :grabpay
    # Stripe users in Indonesia can receive bank transfers from customers in Indonesia. Bank transfers are a popular B2C and B2B payment method in Indonesia.
    attr_accessor :id_bank_transfer
    # iDEAL is a Netherlands-based payment method that allows customers to complete transactions online using their bank credentials. All major Dutch banks are members of Currence, the scheme that operates iDEAL, making it the most popular online payment method in the Netherlands with a share of online transactions close to 55%. Check this [page](https://docs.stripe.com/payments/ideal) for more details.
    attr_accessor :ideal
    # JCB is a credit card company based in Japan. JCB is currently available in Japan to businesses approved by JCB, and available to all businesses in Australia, Canada, Hong Kong, Japan, New Zealand, Singapore, Switzerland, United Kingdom, United States, and all countries in the European Economic Area except Iceland. Check this [page](https://support.stripe.com/questions/accepting-japan-credit-bureau-%28jcb%29-payments) for more details.
    attr_accessor :jcb
    # Kakao Pay is a popular local wallet available in South Korea.
    attr_accessor :kakao_pay
    # Klarna gives customers a range of [payment options](https://docs.stripe.com/payments/klarna#payment-options) during checkout. Available payment options vary depending on the customer's billing address and the transaction amount. These payment options make it convenient for customers to purchase items in all price ranges. Check this [page](https://docs.stripe.com/payments/klarna) for more details.
    attr_accessor :klarna
    # Konbini allows customers in Japan to pay for bills and online purchases at convenience stores with cash. Check this [page](https://docs.stripe.com/payments/konbini) for more details.
    attr_accessor :konbini
    # Korean cards let users pay using locally issued cards from South Korea.
    attr_accessor :kr_card
    # [Link](https://docs.stripe.com/payments/link) is a payment method network. With Link, users save their payment details once, then reuse that information to pay with one click for any business on the network.
    attr_accessor :link
    # MB WAY is the most popular wallet in Portugal. After entering their phone number in your checkout, customers approve the payment directly in their MB WAY app. Check this [page](https://docs.stripe.com/payments/mb-way) for more details.
    attr_accessor :mb_way
    # Merpay is a single-use payment method that requires customers to authenticate their payment. Customers pay by being redirected from your website or app, authorizing the payment with Merpay, then returning to your website or app. You get immediate notification of whether the payment succeeded or failed.
    attr_accessor :merpay
    # MobilePay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage) card wallet payment method used in Denmark and Finland. It allows customers to [authenticate and approve](https://docs.stripe.com/payments/payment-methods#customer-actions) payments using the MobilePay app. Check this [page](https://docs.stripe.com/payments/mobilepay) for more details.
    attr_accessor :mobilepay
    # Stripe users in Europe and the United States can accept Multibanco payments from customers in Portugal using [Sources](https://stripe.com/docs/sources)—a single integration path for creating payments using any supported method.
    attr_accessor :multibanco
    # Configuration name.
    attr_accessor :name
    # Naver Pay is a popular local wallet available in South Korea.
    attr_accessor :naver_pay
    # Stripe users in New Zealand can accept Bulk Electronic Clearing System (BECS) direct debit payments from customers with a New Zeland bank account. Check this [page](https://docs.stripe.com/payments/nz-bank-account) for more details.
    attr_accessor :nz_bank_account
    # OXXO is a Mexican chain of convenience stores with thousands of locations across Latin America and represents nearly 20% of online transactions in Mexico. OXXO allows customers to pay bills and online purchases in-store with cash. Check this [page](https://docs.stripe.com/payments/oxxo) for more details.
    attr_accessor :oxxo
    # Przelewy24 is a Poland-based payment method aggregator that allows customers to complete transactions online using bank transfers and other methods. Bank transfers account for 30% of online payments in Poland and Przelewy24 provides a way for customers to pay with over 165 banks. Check this [page](https://docs.stripe.com/payments/p24) for more details.
    attr_accessor :p24
    # Configuration's parent configuration. Specify to create a child configuration.
    attr_accessor :parent
    # Pay by bank is a redirect payment method backed by bank transfers. A customer is redirected to their bank to authorize a bank transfer for a given amount. This removes a lot of the error risks inherent in waiting for the customer to initiate a transfer themselves, and is less expensive than card payments.
    attr_accessor :pay_by_bank
    # PAYCO is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
    attr_accessor :payco
    # PayNow is a Singapore-based payment method that allows customers to make a payment using their preferred app from participating banks and participating non-bank financial institutions. Check this [page](https://docs.stripe.com/payments/paynow) for more details.
    attr_accessor :paynow
    # PayPal, a digital wallet popular with customers in Europe, allows your customers worldwide to pay using their PayPal account. Check this [page](https://docs.stripe.com/payments/paypal) for more details.
    attr_accessor :paypal
    # Customers can pay with PayPay online or using the PayPay app.
    attr_accessor :paypay
    # PayTo is a [real-time](https://docs.stripe.com/payments/real-time) payment method that enables customers in Australia to pay by providing their bank account details. Customers must accept a mandate authorizing you to debit their account. Check this [page](https://docs.stripe.com/payments/payto) for more details.
    attr_accessor :payto
    # Pix is a payment method popular in Brazil. When paying with Pix, customers authenticate and approve payments by scanning a QR code in their preferred banking app. Check this [page](https://docs.stripe.com/payments/pix) for more details.
    attr_accessor :pix
    # PromptPay is a Thailand-based payment method that allows customers to make a payment using their preferred app from participating banks. Check this [page](https://docs.stripe.com/payments/promptpay) for more details.
    attr_accessor :promptpay
    # QRIS is a [real-time](https://docs.stripe.com/payments/real-time) payment method popular in Indonesia. When paying with QRIS, customers authenticate and approve payments by scanning a QR code in their preferred digital wallet app.
    attr_accessor :qris
    # Rakuten Pay is a single-use payment method that requires customers to authenticate their payment. Customers pay by being redirected from your website or app, authorizing the payment with Rakuten Pay, then returning to your website or app. You get immediate notification of whether the payment succeeded or failed.
    attr_accessor :rakuten_pay
    # Revolut Pay, developed by Revolut, a global finance app, is a digital wallet payment method. Revolut Pay uses the customer’s stored balance or cards to fund the payment, and offers the option for non-Revolut customers to save their details after their first purchase.
    attr_accessor :revolut_pay
    # Samsung Pay is a [single-use](https://docs.stripe.com/payments/payment-methods#usage local wallet available in South Korea.
    attr_accessor :samsung_pay
    # Satispay is a [single-use](/payments/payment-methods#usage) payment method where customers are required to [authenticate](/payments/payment-methods#customer-actions) their payment. Customers pay by being redirected from your website or app, authorizing the payment with Satispay, then returning to your website or app. You get [immediate notification](/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :satispay
    # Scalapay is a [single-use](/payments/payment-methods#usage) payment method that lets customers pay in 3 or 4 installments. Customers are redirected from your website or app, authorize the payment with Scalapay, then return to your website or app. You get [immediate notification](/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :scalapay
    # The [Single Euro Payments Area (SEPA)](https://en.wikipedia.org/wiki/Single_Euro_Payments_Area) is an initiative of the European Union to simplify payments within and across member countries. SEPA established and enforced banking standards to allow for the direct debiting of every EUR-denominated bank account within the SEPA region, check this [page](https://docs.stripe.com/payments/sepa-debit) for more details.
    attr_accessor :sepa_debit
    # SeQura is a [single-use](https://docs.stripe.com/payments/payment-methods#usage) payment method that offers customers payment terms ranging from 7-120 days. Customers are redirected from your website or app, authorize the payment with SeQura, then return to your website or app. You get [immediate notification](https://docs.stripe.com/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :sequra
    # Sezzle is a buy now, pay later payment method where customers split their purchase into installments. Customers are redirected from your website or app, authorize the payment with Sezzle, then return to your website or app. You get [immediate notification](https://docs.stripe.com/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :sezzle
    # The payment method displayed as ShopeePay / SPayLater supports [single use](https://docs.stripe.com/payments/payment-methods#usage) payments through the ShopeePay digital wallet popular in Indonesia. When paying with this payment method, customers authenticate and approve payments using the Shopee app. Desktop checkout is performed by scanning a QR code. When checking out on mobile, customers are redirected to the Shopee app to confirm payment.
    attr_accessor :shopeepay
    # Stripe users in Europe and the United States can use the [Payment Intents API](https://stripe.com/docs/payments/payment-intents)—a single integration path for creating payments using any supported method—to accept [Sofort](https://www.sofort.com/) payments from customers. Check this [page](https://docs.stripe.com/payments/sofort) for more details.
    attr_accessor :sofort
    # Sunbit is a [single-use](https://docs.stripe.com/payments/payment-methods#usage) payment method where customers choose to pay in 3, 6, or 12 installments. Customers are redirected from your website or app, authorize the payment with Sunbit, then return to your website or app. You get [immediate notification](https://docs.stripe.com/payments/payment-methods#payment-notification) of whether the payment succeeded or failed.
    attr_accessor :sunbit
    # Swish is a [real-time](https://docs.stripe.com/payments/real-time) payment method popular in Sweden. It allows customers to [authenticate and approve](https://docs.stripe.com/payments/payment-methods#customer-actions) payments using the Swish mobile app and the Swedish BankID mobile app. Check this [page](https://docs.stripe.com/payments/swish) for more details.
    attr_accessor :swish
    # Customers are redirected to Toss Pay to authenticate their payment, then return to your website or app. You receive immediate notification of whether the payment succeeded or failed. With recurring access, customers can authorize a reusable mandate for future off-session payments.
    attr_accessor :toss_pay
    # Twint is a payment method popular in Switzerland. It allows customers to pay using their mobile phone. Check this [page](https://docs.stripe.com/payments/twint) for more details.
    attr_accessor :twint
    # Unified Payment Interface (UPI) is India's leading payment method with exponential growth since it launched in 2016.
    attr_accessor :upi
    # Stripe users in the United States can accept ACH direct debit payments from customers with a US bank account using the Automated Clearing House (ACH) payments system operated by Nacha. Check this [page](https://docs.stripe.com/payments/ach-direct-debit) for more details.
    attr_accessor :us_bank_account
    # Vipps is a [single-use](https://docs.stripe.com/payments/payment-methods#usage) card wallet payment method used in Norway. It allows customers to [authenticate and approve](https://docs.stripe.com/payments/payment-methods#customer-actions) payments using the Vipps app. Check this [page](https://docs.stripe.com/payments/vipps) for more details.
    attr_accessor :vipps
    # WeChat, owned by Tencent, is China's leading mobile app with over 1 billion monthly active users. Chinese consumers can use WeChat Pay to pay for goods and services inside of businesses' apps and websites. WeChat Pay users buy most frequently in gaming, e-commerce, travel, online education, and food/nutrition. Check this [page](https://docs.stripe.com/payments/wechat-pay) for more details.
    attr_accessor :wechat_pay
    # Zip gives your customers a way to split purchases over a series of payments. Check this [page](https://docs.stripe.com/payments/zip) for more details like country availability.
    attr_accessor :zip

    def initialize(
      acss_debit: nil,
      aeon_pay: nil,
      affirm: nil,
      afterpay_clearpay: nil,
      alipay: nil,
      alma: nil,
      amazon_pay: nil,
      apple_pay: nil,
      apple_pay_later: nil,
      au_becs_debit: nil,
      au_pay: nil,
      bacs_debit: nil,
      bancontact: nil,
      billie: nil,
      bizum: nil,
      blik: nil,
      boleto: nil,
      card: nil,
      carecredit: nil,
      cartes_bancaires: nil,
      cashapp: nil,
      crypto: nil,
      customer_balance: nil,
      dbarai: nil,
      eps: nil,
      expand: nil,
      fpx: nil,
      fr_meal_voucher_conecs: nil,
      getflex: nil,
      giropay: nil,
      google_pay: nil,
      gopay: nil,
      grabpay: nil,
      id_bank_transfer: nil,
      ideal: nil,
      jcb: nil,
      kakao_pay: nil,
      klarna: nil,
      konbini: nil,
      kr_card: nil,
      link: nil,
      mb_way: nil,
      merpay: nil,
      mobilepay: nil,
      multibanco: nil,
      name: nil,
      naver_pay: nil,
      nz_bank_account: nil,
      oxxo: nil,
      p24: nil,
      parent: nil,
      pay_by_bank: nil,
      payco: nil,
      paynow: nil,
      paypal: nil,
      paypay: nil,
      payto: nil,
      pix: nil,
      promptpay: nil,
      qris: nil,
      rakuten_pay: nil,
      revolut_pay: nil,
      samsung_pay: nil,
      satispay: nil,
      scalapay: nil,
      sepa_debit: nil,
      sequra: nil,
      sezzle: nil,
      shopeepay: nil,
      sofort: nil,
      sunbit: nil,
      swish: nil,
      toss_pay: nil,
      twint: nil,
      upi: nil,
      us_bank_account: nil,
      vipps: nil,
      wechat_pay: nil,
      zip: nil
    )
      @acss_debit = acss_debit
      @aeon_pay = aeon_pay
      @affirm = affirm
      @afterpay_clearpay = afterpay_clearpay
      @alipay = alipay
      @alma = alma
      @amazon_pay = amazon_pay
      @apple_pay = apple_pay
      @apple_pay_later = apple_pay_later
      @au_becs_debit = au_becs_debit
      @au_pay = au_pay
      @bacs_debit = bacs_debit
      @bancontact = bancontact
      @billie = billie
      @bizum = bizum
      @blik = blik
      @boleto = boleto
      @card = card
      @carecredit = carecredit
      @cartes_bancaires = cartes_bancaires
      @cashapp = cashapp
      @crypto = crypto
      @customer_balance = customer_balance
      @dbarai = dbarai
      @eps = eps
      @expand = expand
      @fpx = fpx
      @fr_meal_voucher_conecs = fr_meal_voucher_conecs
      @getflex = getflex
      @giropay = giropay
      @google_pay = google_pay
      @gopay = gopay
      @grabpay = grabpay
      @id_bank_transfer = id_bank_transfer
      @ideal = ideal
      @jcb = jcb
      @kakao_pay = kakao_pay
      @klarna = klarna
      @konbini = konbini
      @kr_card = kr_card
      @link = link
      @mb_way = mb_way
      @merpay = merpay
      @mobilepay = mobilepay
      @multibanco = multibanco
      @name = name
      @naver_pay = naver_pay
      @nz_bank_account = nz_bank_account
      @oxxo = oxxo
      @p24 = p24
      @parent = parent
      @pay_by_bank = pay_by_bank
      @payco = payco
      @paynow = paynow
      @paypal = paypal
      @paypay = paypay
      @payto = payto
      @pix = pix
      @promptpay = promptpay
      @qris = qris
      @rakuten_pay = rakuten_pay
      @revolut_pay = revolut_pay
      @samsung_pay = samsung_pay
      @satispay = satispay
      @scalapay = scalapay
      @sepa_debit = sepa_debit
      @sequra = sequra
      @sezzle = sezzle
      @shopeepay = shopeepay
      @sofort = sofort
      @sunbit = sunbit
      @swish = swish
      @toss_pay = toss_pay
      @twint = twint
      @upi = upi
      @us_bank_account = us_bank_account
      @vipps = vipps
      @wechat_pay = wechat_pay
      @zip = zip
    end
  end
end
