# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      # A FinancialAccount represents a balance and can be the source or destination of money movement.
      class FinancialAccount < APIResource
        OBJECT_NAME = "v2.money_management.financial_account"
        def self.object_name
          "v2.money_management.financial_account"
        end

        class AccruedFees < ::Stripe::StripeObject
          # The currencies enabled for fee accrual on this FinancialAccount.
          attr_reader :currencies
          # Direction of fee accrual for this FinancialAccount.
          attr_reader :direction

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Balance < ::Stripe::StripeObject
          # Balance available for money movement.
          attr_reader :available
          # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
          attr_reader :inbound_pending
          # Balance of funds being used for pending outbound money movements.
          attr_reader :outbound_pending

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Credit < ::Stripe::StripeObject
          class FundedBy < ::Stripe::StripeObject
            class Platform < ::Stripe::StripeObject
              # The platform FinancialAccount used to fund this credit FinancialAccount.
              attr_reader :financial_account

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details for platform-funded credit FinancialAccounts.
            attr_reader :platform
            # The type of funding source for this credit FinancialAccount.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = { platform: Platform }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about how this credit FinancialAccount is funded.
          attr_reader :funded_by
          # The currencies supported by this credit FinancialAccount.
          attr_reader :supported_currencies

          def self.inner_class_types
            @inner_class_types = { funded_by: FundedBy }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FlowSettings < ::Stripe::StripeObject
          class ReceivedDebits < ::Stripe::StripeObject
            class Ach < ::Stripe::StripeObject
              # Whether ACH received debits are enabled. Defaults to true.
              attr_reader :enabled
              # Whether ACH debits need a matching active SpendingMandate.
              # If `required`, every non-micro deposit ACH debit without an active SpendingMandate is rejected.
              # If `optional`, ACH debits are allowed with or without one. Defaults to `optional`.
              attr_reader :mandate_behavior
              # Account-level per-debit limit. Set to null to clear the limit.
              attr_reader :transaction_limit

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Settings for ACH received debits.
            attr_reader :ach

            def self.inner_class_types
              @inner_class_types = { ach: Ach }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Settings for received debit flows.
          attr_reader :received_debits

          def self.inner_class_types
            @inner_class_types = { received_debits: ReceivedDebits }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class MultiprocessorSettlement < ::Stripe::StripeObject
          # Settlement currencies enabled for this FinancialAccount.
          attr_reader :settlement_currencies

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Other < ::Stripe::StripeObject
          # The FinancialAccount's actual type, represented as a string.
          # Upgrade your API version to see this value in `financial_account.type`.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Payments < ::Stripe::StripeObject
          class BalanceByFundsType < ::Stripe::StripeObject
            class PaymentProcessing < ::Stripe::StripeObject
              # Balance available for money movement.
              attr_reader :available
              # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
              attr_reader :inbound_pending
              # Balance of funds being used for pending outbound money movements.
              attr_reader :outbound_pending

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class StoredValue < ::Stripe::StripeObject
              # Balance available for money movement.
              attr_reader :available
              # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
              attr_reader :inbound_pending
              # Balance of funds being used for pending outbound money movements.
              attr_reader :outbound_pending

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Payment processing funds are those that are received for goods or services and may only be used for payouts to self. These funds may be converted to stored value funds.
            attr_reader :payment_processing
            # Stored value funds may be used for either payouts to self or payments to others.
            attr_reader :stored_value

            def self.inner_class_types
              @inner_class_types = {
                payment_processing: PaymentProcessing,
                stored_value: StoredValue,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class StartingBalance < ::Stripe::StripeObject
            # When the balance was projected.
            attr_reader :at
            # The available balance at the time when the balance was projected.
            attr_reader :available

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The balance of the `payments` FinancialAccount is a mix of payment processing and stored value funds, and this field
          # describes the breakdown between the two. The sum will match the balance of the FinancialAccount.
          attr_reader :balance_by_funds_type
          # The currency that non-settlement currency payments will be converted to.
          attr_reader :default_currency
          # Settlement currencies enabled for this FinancialAccount. Payments in other currencies will be automatically converted to `default_currency`.
          attr_reader :settlement_currencies
          # Describes the available balance when it was projected.
          attr_reader :starting_balance

          def self.inner_class_types
            @inner_class_types = {
              balance_by_funds_type: BalanceByFundsType,
              starting_balance: StartingBalance,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Savings < ::Stripe::StripeObject
          class Interest < ::Stripe::StripeObject
            class Rate < ::Stripe::StripeObject
              # Current variable rate, e.g. "3.00".
              attr_reader :percentage
              # The period over which interest accrues.
              attr_reader :period

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end

              def self.field_encodings
                @field_encodings = { percentage: :decimal_string }
              end
            end
            # The interest rate applied to this savings FinancialAccount.
            attr_reader :rate

            def self.inner_class_types
              @inner_class_types = { rate: Rate }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { rate: { kind: :object, fields: { percentage: :decimal_string } } }
            end
          end
          # The currencies that this savings FinancialAccount can hold.
          attr_reader :holds_currencies
          # Interest details for this savings FinancialAccount. Populated by the server.
          attr_reader :interest

          def self.inner_class_types
            @inner_class_types = { interest: Interest }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              interest: {
                kind: :object,
                fields: { rate: { kind: :object, fields: { percentage: :decimal_string } } },
              },
            }
          end
        end

        class StatusDetails < ::Stripe::StripeObject
          class Closed < ::Stripe::StripeObject
            class ForwardingSettings < ::Stripe::StripeObject
              # ID of the FinancialAccount that supplies funds to cover negative balances
              # during or after this FinancialAccount's closure.
              attr_reader :payment_method
              # ID of the FinancialAccount that receives funds forwarded from this FinancialAccount when it closes.
              attr_reader :payout_method
              # Whether to skip forwarding exportable self-custodied wallet balances. Defaults to false. This does not skip non-exportable or fiat balances, inbound-pending checks, or negative-balance requirements.
              attr_reader :skip_exportable_balances

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # When configured, the forwarding settings for the closed FinancialAccount.
            attr_reader :forwarding_settings
            # Closed Enum. The reason the FinancialAccount was closed.
            attr_reader :reason

            def self.inner_class_types
              @inner_class_types = { forwarding_settings: ForwardingSettings }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about the FinancialAccount's closure. Only populated when `status` is `closed`.
          attr_reader :closed

          def self.inner_class_types
            @inner_class_types = { closed: Closed }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Storage < ::Stripe::StripeObject
          class Crypto < ::Stripe::StripeObject
            # The blockchain network configured for each crypto currency. Keys are lowercase currency codes and must identify crypto currencies also present in `holds_currencies`.
            attr_reader :currency_networks
            # Describes who controls the private keys for the crypto storage.
            attr_reader :custody_model

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class DepositInsuranceEligibility < ::Stripe::StripeObject
            # The bank where funds are stored.
            attr_reader :bank_name
            # Currencies eligible for deposit insurance at this bank under this scheme.
            attr_reader :currencies
            # The deposit insurance scheme.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Crypto-specific storage configuration. Only populated when `storage.crypto` is passed in the `include` parameter and the FinancialAccount stores crypto assets. Fiat currencies remain configured only through `holds_currencies`.
          attr_reader :crypto
          # Array of eligibility objects, segmented by bank name and deposit insurance scheme.
          attr_reader :deposit_insurance_eligibility
          # How funds in this FinancialAccount are held. Defaults to `for_benefit_of` if not specified.
          attr_reader :funds_holding_structure
          # The usage type for funds in this FinancialAccount. Can be used to specify that the funds are for Consumer activity.
          attr_reader :funds_usage_type
          # The currencies that this FinancialAccount can hold.
          attr_reader :holds_currencies

          def self.inner_class_types
            @inner_class_types = {
              crypto: Crypto,
              deposit_insurance_eligibility: DepositInsuranceEligibility,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # If this is a `accrued_fees` FinancialAccount, this hash include details specific to `accrued_fees` FinancialAccount.
        attr_reader :accrued_fees
        # The FinancialAccount's balance, split into `available`, `inbound_pending`, and `outbound_pending` balances.
        # Each balance is a hash keyed by lowercase currency codes, with an amount for each currency.
        attr_reader :balance
        # Open Enum. The country where the LegalEntity associated with the FinancialAccount is based, represented as a two-letter country code.
        attr_reader :country
        # Time at which the object was created. Represented as an RFC 3339 timestamp in UTC with millisecond precision, for example `2022-09-18T13:22:18.123Z`.
        attr_reader :created
        # If this is a `credit` FinancialAccount, this hash includes details specific to `credit` FinancialAccounts.
        attr_reader :credit
        # A descriptive name for the FinancialAccount, up to 50 characters long. This name appears in the Stripe Dashboard and embedded components.
        attr_reader :display_name
        # Settings that control behavior for money movement flows.
        attr_reader :flow_settings
        # Unique identifier for the object.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information
        # about the object in a structured format.
        attr_reader :metadata
        # If this is a `multiprocessor_settlement` FinancialAccount, this hash includes details specific to `multiprocessor_settlement` FinancialAccounts.
        attr_reader :multiprocessor_settlement
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # If the FinancialAccount's `type` is `other`, this hash identifies its actual type.
        # Upgrade your API version to see that type in `type`.
        attr_reader :other
        # If this is a `payments` FinancialAccount, this hash include details specific to `payments` FinancialAccount.
        attr_reader :payments
        # If this is a `savings` FinancialAccount, this hash includes details specific to `savings` FinancialAccounts.
        attr_reader :savings
        # Closed Enum. An enum representing the status of the FinancialAccount. This indicates whether or not the FinancialAccount can be used for any money movement flows.
        attr_reader :status
        # Additional details related to the status of the FinancialAccount.
        attr_reader :status_details
        # If the FinancialAccount's `type` is `storage`, this hash contains details specific to that type.
        attr_reader :storage
        # Closed Enum. The type of the FinancialAccount. Details specific to the type appear in the matching hash.
        # For example, a `storage` FinancialAccount includes a `storage` hash.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = {
            accrued_fees: AccruedFees,
            balance: Balance,
            credit: Credit,
            flow_settings: FlowSettings,
            multiprocessor_settlement: MultiprocessorSettlement,
            other: Other,
            payments: Payments,
            savings: Savings,
            status_details: StatusDetails,
            storage: Storage,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            savings: {
              kind: :object,
              fields: {
                interest: {
                  kind: :object,
                  fields: { rate: { kind: :object, fields: { percentage: :decimal_string } } },
                },
              },
            },
          }
        end
      end
    end
  end
end
