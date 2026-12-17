# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      # OutboundPaymentQuote represents a quote that provides fee and amount estimates for OutboundPayment.
      class OutboundPaymentQuote < APIResource
        class DeliveryOptions < ::Stripe::StripeObject
          # Open Enum. Method for bank account.
          sig { returns(T.nilable(String)) }
          def bank_account; end
          # Open Enum. Speed of the payout.
          sig { returns(T.nilable(String)) }
          def speed; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class EstimatedFee < ::Stripe::StripeObject
          class NetworkFeeDetails < ::Stripe::StripeObject
            class NetworkOptions < ::Stripe::StripeObject
              class Ach < ::Stripe::StripeObject
                # Open Enum. ACH submission timing.
                sig { returns(T.nilable(String)) }
                def submission; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # ACH-specific network fee options.
              sig { returns(T.nilable(Ach)) }
              def ach; end
              def self.inner_class_types
                @inner_class_types = {ach: Ach}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The network associated with the fee.
            sig { returns(String) }
            def network; end
            # Per-network options that affect the fee.
            sig { returns(NetworkOptions) }
            def network_options; end
            def self.inner_class_types
              @inner_class_types = {network_options: NetworkOptions}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class TaxAmount < ::Stripe::StripeObject
            # Currency code.
            sig { returns(String) }
            def currency; end
            # Tax amount value represented as a decimal string in major units.
            sig { returns(String) }
            def value_decimal; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The fee amount for corresponding fee type.
          sig { returns(::Stripe::V2::Amount) }
          def amount; end
          # Details about the network and options associated with this fee. Present when type is network_fee.
          sig { returns(T.nilable(NetworkFeeDetails)) }
          def network_fee_details; end
          # Tax charged for this fee, if applicable. Value expressed as a decimal string in major units.
          sig { returns(T.nilable(TaxAmount)) }
          def tax_amount; end
          # The fee type.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {network_fee_details: NetworkFeeDetails, tax_amount: TaxAmount}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class From < ::Stripe::StripeObject
          # The monetary amount debited from the sender, only set on responses.
          sig { returns(::Stripe::V2::Amount) }
          def debited; end
          # The FinancialAccount that funds were pulled from.
          sig { returns(String) }
          def financial_account; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FxQuote < ::Stripe::StripeObject
          class Rates < ::Stripe::StripeObject
            # The exchange rate going from_currency -> to_currency.
            sig { returns(String) }
            def exchange_rate; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The duration the exchange rate lock remains valid from creation time. Allowed value is five_minutes or none.
          sig { returns(String) }
          def lock_duration; end
          # Time at which the rate lock will expire, measured in seconds since the Unix epoch. Null when rate locking is not supported.
          sig { returns(T.nilable(String)) }
          def lock_expires_at; end
          # Lock status of the quote. Transitions from active to expired once past the lock_expires_at timestamp. Value can be active, expired or none.
          sig { returns(String) }
          def lock_status; end
          # Key pair: from currency Value: exchange rate going from_currency -> to_currency.
          sig { returns(T::Hash[String, Rates]) }
          def rates; end
          # The currency that the transaction is exchanging to.
          sig { returns(String) }
          def to_currency; end
          def self.inner_class_types
            @inner_class_types = {rates: Rates}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class To < ::Stripe::StripeObject
          class PayoutMethodOptions < ::Stripe::StripeObject
            class BankAccount < ::Stripe::StripeObject
              class PreferredNetworkOptions < ::Stripe::StripeObject
                class Ach < ::Stripe::StripeObject
                  # Freeform ACH addenda (max 80 characters) included in the NACHA submission.
                  sig { returns(T.nilable(String)) }
                  def addenda; end
                  # Open Enum. ACH submission timing.
                  sig { returns(T.nilable(String)) }
                  def submission; end
                  # The transaction purpose for this ACH payment.
                  sig { returns(T.nilable(String)) }
                  def transaction_purpose; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # ACH-specific network options.
                sig { returns(T.nilable(Ach)) }
                def ach; end
                def self.inner_class_types
                  @inner_class_types = {ach: Ach}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Per-network configuration options.
              sig { returns(T.nilable(PreferredNetworkOptions)) }
              def preferred_network_options; end
              # The preferred networks to use for this OutboundPayment.
              sig { returns(T.nilable(T::Array[String])) }
              def preferred_networks; end
              def self.inner_class_types
                @inner_class_types = {preferred_network_options: PreferredNetworkOptions}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Options for bank account payout methods.
            sig { returns(T.nilable(BankAccount)) }
            def bank_account; end
            def self.inner_class_types
              @inner_class_types = {bank_account: BankAccount}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The monetary amount being credited to the payout method.
          sig { returns(::Stripe::V2::Amount) }
          def credited; end
          # The payout method which the OutboundPayment uses to send payout.
          sig { returns(String) }
          def payout_method; end
          # Payout method options for the OutboundPaymentQuote.
          sig { returns(T.nilable(PayoutMethodOptions)) }
          def payout_method_options; end
          # To which account the OutboundPayment is sent.
          sig { returns(String) }
          def recipient; end
          def self.inner_class_types
            @inner_class_types = {payout_method_options: PayoutMethodOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The "presentment amount" for the OutboundPaymentQuote.
        sig { returns(::Stripe::V2::Amount) }
        def amount; end
        # Time at which the OutboundPaymentQuote was created.
        # Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        sig { returns(String) }
        def created; end
        # Delivery options to be used to send the OutboundPayment.
        sig { returns(T.nilable(DeliveryOptions)) }
        def delivery_options; end
        # The estimated fees for the OutboundPaymentQuote.
        sig { returns(T::Array[EstimatedFee]) }
        def estimated_fees; end
        # Details about the sender of an OutboundPaymentQuote.
        sig { returns(From) }
        def from; end
        # The underlying FXQuote details for the OutboundPaymentQuote.
        sig { returns(FxQuote) }
        def fx_quote; end
        # Unique identifier for the OutboundPaymentQuote.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Details about the recipient of an OutboundPaymentQuote.
        sig { returns(To) }
        def to; end
      end
    end
  end
end