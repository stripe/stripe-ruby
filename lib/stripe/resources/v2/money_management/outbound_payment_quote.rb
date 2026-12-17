# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      # OutboundPaymentQuote represents a quote that provides fee and amount estimates for OutboundPayment.
      class OutboundPaymentQuote < APIResource
        OBJECT_NAME = "v2.money_management.outbound_payment_quote"
        def self.object_name
          "v2.money_management.outbound_payment_quote"
        end

        class DeliveryOptions < ::Stripe::StripeObject
          # Open Enum. Method for bank account.
          attr_reader :bank_account
          # Open Enum. Speed of the payout.
          attr_reader :speed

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
                attr_reader :submission

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # ACH-specific network fee options.
              attr_reader :ach

              def self.inner_class_types
                @inner_class_types = { ach: Ach }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The network associated with the fee.
            attr_reader :network
            # Per-network options that affect the fee.
            attr_reader :network_options

            def self.inner_class_types
              @inner_class_types = { network_options: NetworkOptions }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class TaxAmount < ::Stripe::StripeObject
            # Currency code.
            attr_reader :currency
            # Tax amount value represented as a decimal string in major units.
            attr_reader :value_decimal

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The fee amount for corresponding fee type.
          attr_reader :amount
          # Details about the network and options associated with this fee. Present when type is network_fee.
          attr_reader :network_fee_details
          # Tax charged for this fee, if applicable. Value expressed as a decimal string in major units.
          attr_reader :tax_amount
          # The fee type.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { network_fee_details: NetworkFeeDetails, tax_amount: TaxAmount }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class From < ::Stripe::StripeObject
          # The monetary amount debited from the sender, only set on responses.
          attr_reader :debited
          # The FinancialAccount that funds were pulled from.
          attr_reader :financial_account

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
            attr_reader :exchange_rate

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The duration the exchange rate lock remains valid from creation time. Allowed value is five_minutes or none.
          attr_reader :lock_duration
          # Time at which the rate lock will expire, measured in seconds since the Unix epoch. Null when rate locking is not supported.
          attr_reader :lock_expires_at
          # Lock status of the quote. Transitions from active to expired once past the lock_expires_at timestamp. Value can be active, expired or none.
          attr_reader :lock_status
          # Key pair: from currency Value: exchange rate going from_currency -> to_currency.
          attr_reader :rates
          # The currency that the transaction is exchanging to.
          attr_reader :to_currency

          def self.inner_class_types
            @inner_class_types = { rates: Rates }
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
                  attr_reader :addenda
                  # Open Enum. ACH submission timing.
                  attr_reader :submission
                  # The transaction purpose for this ACH payment.
                  attr_reader :transaction_purpose

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # ACH-specific network options.
                attr_reader :ach

                def self.inner_class_types
                  @inner_class_types = { ach: Ach }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Per-network configuration options.
              attr_reader :preferred_network_options
              # The preferred networks to use for this OutboundPayment.
              attr_reader :preferred_networks

              def self.inner_class_types
                @inner_class_types = { preferred_network_options: PreferredNetworkOptions }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Options for bank account payout methods.
            attr_reader :bank_account

            def self.inner_class_types
              @inner_class_types = { bank_account: BankAccount }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The monetary amount being credited to the payout method.
          attr_reader :credited
          # The payout method which the OutboundPayment uses to send payout.
          attr_reader :payout_method
          # Payout method options for the OutboundPaymentQuote.
          attr_reader :payout_method_options
          # To which account the OutboundPayment is sent.
          attr_reader :recipient

          def self.inner_class_types
            @inner_class_types = { payout_method_options: PayoutMethodOptions }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The "presentment amount" for the OutboundPaymentQuote.
        attr_reader :amount
        # Time at which the OutboundPaymentQuote was created.
        # Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        attr_reader :created
        # Delivery options to be used to send the OutboundPayment.
        attr_reader :delivery_options
        # The estimated fees for the OutboundPaymentQuote.
        attr_reader :estimated_fees
        # Details about the sender of an OutboundPaymentQuote.
        attr_reader :from
        # The underlying FXQuote details for the OutboundPaymentQuote.
        attr_reader :fx_quote
        # Unique identifier for the OutboundPaymentQuote.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Details about the recipient of an OutboundPaymentQuote.
        attr_reader :to

        def self.inner_class_types
          @inner_class_types = {
            delivery_options: DeliveryOptions,
            estimated_fees: EstimatedFee,
            from: From,
            fx_quote: FxQuote,
            to: To,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
