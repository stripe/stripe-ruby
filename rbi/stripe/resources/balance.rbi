# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # This is an object representing your Stripe balance. You can retrieve it to see
  # the balance currently on your Stripe account.
  #
  # The top-level `available` and `pending` comprise your "payments balance."
  #
  # Related guide: [Balances and settlement time](https://docs.stripe.com/payments/balances), [Understanding Connect account balances](https://docs.stripe.com/connect/account-balances)
  class Balance < SingletonAPIResource
    class Available < ::Stripe::StripeObject
      class ForCurrencyConversion < ::Stripe::StripeObject
        # Balance amount eligible for conversion.
        sig { returns(Integer) }
        def amount; end
        # Supported destination currencies.
        sig { returns(T::Array[String]) }
        def to_currencies; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        sig { returns(T.nilable(Integer)) }
        def bank_account; end
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        sig { returns(T.nilable(Integer)) }
        def card; end
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        sig { returns(T.nilable(Integer)) }
        def fpx; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      sig { returns(Integer) }
      def amount; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # Funds eligible for [currency conversion](https://docs.stripe.com/api/v2/money-management/currency-conversions?api-version=preview).
      sig { returns(T.nilable(ForCurrencyConversion)) }
      def for_currency_conversion; end
      # Attribute for field source_types
      sig { returns(T.nilable(SourceTypes)) }
      def source_types; end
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
        sig { returns(T.nilable(Integer)) }
        def bank_account; end
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        sig { returns(T.nilable(Integer)) }
        def card; end
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        sig { returns(T.nilable(Integer)) }
        def fpx; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      sig { returns(Integer) }
      def amount; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # Attribute for field source_types
      sig { returns(T.nilable(SourceTypes)) }
      def source_types; end
      def self.inner_class_types
        @inner_class_types = {source_types: SourceTypes}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class InstantAvailable < ::Stripe::StripeObject
      class NetAvailable < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Net balance amount, subtracting fees from platform-set pricing.
        sig { returns(Integer) }
        def amount; end
        # ID of the external account for this net balance (not expandable).
        sig { returns(String) }
        def destination; end
        # ID of the v2 Payout Method for this net balance (not expandable).
        sig { returns(T.nilable(String)) }
        def payout_method; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        sig { returns(T.nilable(Integer)) }
        def bank_account; end
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        sig { returns(T.nilable(Integer)) }
        def card; end
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        sig { returns(T.nilable(Integer)) }
        def fpx; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      sig { returns(Integer) }
      def amount; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # Breakdown of balance by destination.
      sig { returns(T.nilable(T::Array[NetAvailable])) }
      def net_available; end
      # Attribute for field source_types
      sig { returns(T.nilable(SourceTypes)) }
      def source_types; end
      def self.inner_class_types
        @inner_class_types = {net_available: NetAvailable, source_types: SourceTypes}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Issuing < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      sig { returns(T::Array[Available]) }
      def available; end
      def self.inner_class_types
        @inner_class_types = {available: Available}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Pending < ::Stripe::StripeObject
      class SourceTypes < ::Stripe::StripeObject
        # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
        sig { returns(T.nilable(Integer)) }
        def bank_account; end
        # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
        sig { returns(T.nilable(Integer)) }
        def card; end
        # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
        sig { returns(T.nilable(Integer)) }
        def fpx; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Balance amount.
      sig { returns(Integer) }
      def amount; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # Attribute for field source_types
      sig { returns(T.nilable(SourceTypes)) }
      def source_types; end
      def self.inner_class_types
        @inner_class_types = {source_types: SourceTypes}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class RefundAndDisputePrefunding < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      sig { returns(T::Array[Available]) }
      def available; end
      # Funds that are pending
      sig { returns(T::Array[Pending]) }
      def pending; end
      def self.inner_class_types
        @inner_class_types = {available: Available, pending: Pending}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class RiskReserved < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      sig { returns(T::Array[Available]) }
      def available; end
      # Funds that are pending
      sig { returns(T::Array[Pending]) }
      def pending; end
      def self.inner_class_types
        @inner_class_types = {available: Available, pending: Pending}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class SettlementReserved < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      sig { returns(T::Array[Available]) }
      def available; end
      # Funds that are pending
      sig { returns(T::Array[Pending]) }
      def pending; end
      def self.inner_class_types
        @inner_class_types = {available: Available, pending: Pending}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class TransitBalancesTotal < ::Stripe::StripeObject
      class Available < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Pending < ::Stripe::StripeObject
        class SourceTypes < ::Stripe::StripeObject
          # Amount coming from [legacy US ACH payments](https://docs.stripe.com/ach-deprecated).
          sig { returns(T.nilable(Integer)) }
          def bank_account; end
          # Amount coming from most payment methods, including cards as well as [non-legacy bank debits](https://docs.stripe.com/payments/bank-debits).
          sig { returns(T.nilable(Integer)) }
          def card; end
          # Amount coming from [FPX](https://docs.stripe.com/payments/fpx), a Malaysian payment method.
          sig { returns(T.nilable(Integer)) }
          def fpx; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Balance amount.
        sig { returns(Integer) }
        def amount; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Attribute for field source_types
        sig { returns(T.nilable(SourceTypes)) }
        def source_types; end
        def self.inner_class_types
          @inner_class_types = {source_types: SourceTypes}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Funds that are available for use.
      sig { returns(T::Array[Available]) }
      def available; end
      # Funds that are pending
      sig { returns(T::Array[Pending]) }
      def pending; end
      def self.inner_class_types
        @inner_class_types = {available: Available, pending: Pending}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Available funds that you can transfer or pay out automatically by Stripe or explicitly through the [Transfers API](https://docs.stripe.com/api#transfers) or [Payouts API](https://docs.stripe.com/api#payouts). You can find the available balance for each currency and payment type in the `source_types` property.
    sig { returns(T::Array[Available]) }
    def available; end
    # Funds held due to negative balances on connected accounts where [account.controller.requirement_collection](/api/accounts/object#account_object-controller-requirement_collection) is `application`, which includes Custom accounts. You can find the connect reserve balance for each currency and payment type in the `source_types` property.
    sig { returns(T.nilable(T::Array[ConnectReserved])) }
    def connect_reserved; end
    # Funds that you can pay out using Instant Payouts.
    sig { returns(T.nilable(T::Array[InstantAvailable])) }
    def instant_available; end
    # Attribute for field issuing
    sig { returns(T.nilable(Issuing)) }
    def issuing; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Funds that aren't available in the balance yet. You can find the pending balance for each currency and each payment type in the `source_types` property.
    sig { returns(T::Array[Pending]) }
    def pending; end
    # Attribute for field refund_and_dispute_prefunding
    sig { returns(T.nilable(RefundAndDisputePrefunding)) }
    def refund_and_dispute_prefunding; end
    # Attribute for field risk_reserved
    sig { returns(T.nilable(RiskReserved)) }
    def risk_reserved; end
    # Attribute for field settlement_reserved
    sig { returns(T.nilable(SettlementReserved)) }
    def settlement_reserved; end
    # Attribute for field transit_balances_total
    sig { returns(T.nilable(TransitBalancesTotal)) }
    def transit_balances_total; end
  end
end