# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # This is an object representing your Stripe balance. You can retrieve it to see
  # the balance currently on your Stripe account.
  #
  # The top-level `available` and `pending` comprise your "payments balance."
  #
  # Related guide: [Balances and settlement time](https://docs.stripe.com/payments/balances), [Understanding Connect account balances](https://docs.stripe.com/connect/account-balances)
  class Balance < SingletonAPIResource
    OBJECT_NAME = "balance"
    def self.object_name
      "balance"
    end

    class Available < ::Stripe::StripeObject
      class ForCurrencyConversion < ::Stripe::StripeObject
        # Balance amount eligible for conversion.
        attr_reader :amount
        # Supported destination currencies.
        attr_reader :to_currencies

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        attr_reader :bank_account
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        attr_reader :card
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        attr_reader :fpx

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      attr_reader :amount
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # Funds eligible for [currency conversion](https://docs.stripe.com/api/v2/money-management/currency-conversions?api-version=preview).
      attr_reader :for_currency_conversion
      # Attribute for field source_types
      attr_reader :source_types

      def self.inner_class_types
        @inner_class_types = {
          for_currency_conversion: ForCurrencyConversion,
          source_types: SourceTypes,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class ConnectReserved < ::Stripe::StripeObject
      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        attr_reader :bank_account
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        attr_reader :card
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        attr_reader :fpx

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      attr_reader :amount
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # Attribute for field source_types
      attr_reader :source_types

      def self.inner_class_types
        @inner_class_types = { source_types: SourceTypes }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class InstantAvailable < ::Stripe::StripeObject
      class NetAvailable < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Net balance amount, subtracting fees from platform-set pricing.
        attr_reader :amount
        # ID of the external account for this net balance (not expandable).
        attr_reader :destination
        # ID of the v2 Payout Method for this net balance (not expandable).
        attr_reader :payout_method
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        attr_reader :bank_account
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        attr_reader :card
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        attr_reader :fpx

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      attr_reader :amount
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # Breakdown of balance by destination.
      attr_reader :net_available
      # Attribute for field source_types
      attr_reader :source_types

      def self.inner_class_types
        @inner_class_types = { net_available: NetAvailable, source_types: SourceTypes }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class Issuing < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      attr_reader :available

      def self.inner_class_types
        @inner_class_types = { available: Available }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class Pending < ::Stripe::StripeObject
      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        attr_reader :bank_account
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        attr_reader :card
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        attr_reader :fpx

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      attr_reader :amount
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # Attribute for field source_types
      attr_reader :source_types

      def self.inner_class_types
        @inner_class_types = { source_types: SourceTypes }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class RefundAndDisputePrefunding < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      attr_reader :available
      # Funds that are pending
      attr_reader :pending

      def self.inner_class_types
        @inner_class_types = { available: Available, pending: Pending }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class RiskReserved < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      attr_reader :available
      # Funds that are pending
      attr_reader :pending

      def self.inner_class_types
        @inner_class_types = { available: Available, pending: Pending }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class SettlementReserved < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      attr_reader :available
      # Funds that are pending
      attr_reader :pending

      def self.inner_class_types
        @inner_class_types = { available: Available, pending: Pending }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class TransitBalancesTotal < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          attr_reader :bank_account
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          attr_reader :card
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          attr_reader :fpx

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        attr_reader :amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Attribute for field source_types
        attr_reader :source_types

        def self.inner_class_types
          @inner_class_types = { source_types: SourceTypes }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      attr_reader :available
      # Funds that are pending
      attr_reader :pending

      def self.inner_class_types
        @inner_class_types = { available: Available, pending: Pending }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Available funds that you can transfer or pay out automatically by Stripe or explicitly through the [Transfers API](https://docs.stripe.com/api#transfers) or [Payouts API](https://docs.stripe.com/api#payouts). You can find the available balance for each currency and payment type in the `source_types` property.
    attr_reader :available
    # Funds held due to negative balances on connected accounts where [account.controller.requirement_collection](/api/accounts/object#account_object-controller-requirement_collection) is `application`, which includes Custom accounts. You can find the connect reserve balance for each currency and payment type in the `source_types` property.
    attr_reader :connect_reserved
    # Funds that you can pay out using Instant Payouts.
    attr_reader :instant_available
    # Attribute for field issuing
    attr_reader :issuing
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    attr_reader :livemode
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # Funds that aren't available in the balance yet. You can find the pending balance for each currency and each payment type in the `source_types` property.
    attr_reader :pending
    # Attribute for field refund_and_dispute_prefunding
    attr_reader :refund_and_dispute_prefunding
    # Attribute for field risk_reserved
    attr_reader :risk_reserved
    # Attribute for field settlement_reserved
    attr_reader :settlement_reserved
    # Attribute for field transit_balances_total
    attr_reader :transit_balances_total

    def self.inner_class_types
      @inner_class_types = {
        available: Available,
        connect_reserved: ConnectReserved,
        instant_available: InstantAvailable,
        issuing: Issuing,
        pending: Pending,
        refund_and_dispute_prefunding: RefundAndDisputePrefunding,
        risk_reserved: RiskReserved,
        settlement_reserved: SettlementReserved,
        transit_balances_total: TransitBalancesTotal,
      }
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
