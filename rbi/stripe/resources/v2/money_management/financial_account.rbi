# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      # A FinancialAccount represents a balance and can be the source or destination of money movement.
      class FinancialAccount < APIResource
        class AccruedFees < ::Stripe::StripeObject
          # The currencies enabled for fee accrual on this FinancialAccount.
          sig { returns(T::Array[String]) }
          def currencies; end
          # Direction of fee accrual for this FinancialAccount.
          sig { returns(String) }
          def direction; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Balance < ::Stripe::StripeObject
          # Balance available for money movement.
          sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
          def available; end
          # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
          sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
          def inbound_pending; end
          # Balance of funds being used for pending outbound money movements.
          sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
          def outbound_pending; end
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
              sig { returns(String) }
              def financial_account; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details for platform-funded credit FinancialAccounts.
            sig { returns(Platform) }
            def platform; end
            # The type of funding source for this credit FinancialAccount.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {platform: Platform}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about how this credit FinancialAccount is funded.
          sig { returns(T.nilable(FundedBy)) }
          def funded_by; end
          # The currencies supported by this credit FinancialAccount.
          sig { returns(T::Array[String]) }
          def supported_currencies; end
          def self.inner_class_types
            @inner_class_types = {funded_by: FundedBy}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FlowSettings < ::Stripe::StripeObject
          class ReceivedDebits < ::Stripe::StripeObject
            class Ach < ::Stripe::StripeObject
              # Whether ACH received debits are enabled. Defaults to true.
              sig { returns(T::Boolean) }
              def enabled; end
              # Whether ACH debits need a matching active SpendingMandate.
              # If `required`, every non-micro deposit ACH debit without an active SpendingMandate is rejected.
              # If `optional`, ACH debits are allowed with or without one. Defaults to `optional`.
              sig { returns(String) }
              def mandate_behavior; end
              # Account-level per-debit limit. Set to null to clear the limit.
              sig { returns(T.nilable(::Stripe::V2::Amount)) }
              def transaction_limit; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Settings for ACH received debits.
            sig { returns(T.nilable(Ach)) }
            def ach; end
            def self.inner_class_types
              @inner_class_types = {ach: Ach}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Settings for received debit flows.
          sig { returns(T.nilable(ReceivedDebits)) }
          def received_debits; end
          def self.inner_class_types
            @inner_class_types = {received_debits: ReceivedDebits}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class MultiprocessorSettlement < ::Stripe::StripeObject
          # Settlement currencies enabled for this FinancialAccount.
          sig { returns(T::Array[String]) }
          def settlement_currencies; end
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
          sig { returns(String) }
          def type; end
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
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def available; end
              # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def inbound_pending; end
              # Balance of funds being used for pending outbound money movements.
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def outbound_pending; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class StoredValue < ::Stripe::StripeObject
              # Balance available for money movement.
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def available; end
              # Balance of inbound funds that aren't yet available for money movement and will later move to the `available` balance.
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def inbound_pending; end
              # Balance of funds being used for pending outbound money movements.
              sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
              def outbound_pending; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Payment processing funds are those that are received for goods or services and may only be used for payouts to self. These funds may be converted to stored value funds.
            sig { returns(PaymentProcessing) }
            def payment_processing; end
            # Stored value funds may be used for either payouts to self or payments to others.
            sig { returns(StoredValue) }
            def stored_value; end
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
            sig { returns(String) }
            def at; end
            # The available balance at the time when the balance was projected.
            sig { returns(T::Hash[String, ::Stripe::V2::Amount]) }
            def available; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The balance of the `payments` FinancialAccount is a mix of payment processing and stored value funds, and this field
          # describes the breakdown between the two. The sum will match the balance of the FinancialAccount.
          sig { returns(T.nilable(BalanceByFundsType)) }
          def balance_by_funds_type; end
          # The currency that non-settlement currency payments will be converted to.
          sig { returns(String) }
          def default_currency; end
          # Settlement currencies enabled for this FinancialAccount. Payments in other currencies will be automatically converted to `default_currency`.
          sig { returns(T::Array[String]) }
          def settlement_currencies; end
          # Describes the available balance when it was projected.
          sig { returns(T.nilable(StartingBalance)) }
          def starting_balance; end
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
              sig { returns(BigDecimal) }
              def percentage; end
              # The period over which interest accrues.
              sig { returns(String) }
              def period; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {percentage: :decimal_string}
              end
            end
            # The interest rate applied to this savings FinancialAccount.
            sig { returns(Rate) }
            def rate; end
            def self.inner_class_types
              @inner_class_types = {rate: Rate}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {rate: {kind: :object, fields: {percentage: :decimal_string}}}
            end
          end
          # The currencies that this savings FinancialAccount can hold.
          sig { returns(T::Array[String]) }
          def holds_currencies; end
          # Interest details for this savings FinancialAccount. Populated by the server.
          sig { returns(T.nilable(Interest)) }
          def interest; end
          def self.inner_class_types
            @inner_class_types = {interest: Interest}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              interest: {
                kind: :object,
                fields: {rate: {kind: :object, fields: {percentage: :decimal_string}}},
              },
            }
          end
        end
        class StatusDetails < ::Stripe::StripeObject
          class Closed < ::Stripe::StripeObject
            class ForwardingSettings < ::Stripe::StripeObject
              # ID of the FinancialAccount that supplies funds to cover negative balances
              # during or after this FinancialAccount's closure.
              sig { returns(T.nilable(String)) }
              def payment_method; end
              # ID of the FinancialAccount that receives funds forwarded from this FinancialAccount when it closes.
              sig { returns(T.nilable(String)) }
              def payout_method; end
              # Whether to skip forwarding exportable self-custodied wallet balances. Defaults to false. This does not skip non-exportable or fiat balances, inbound-pending checks, or negative-balance requirements.
              sig { returns(T.nilable(T::Boolean)) }
              def skip_exportable_balances; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # When configured, the forwarding settings for the closed FinancialAccount.
            sig { returns(T.nilable(ForwardingSettings)) }
            def forwarding_settings; end
            # Closed Enum. The reason the FinancialAccount was closed.
            sig { returns(String) }
            def reason; end
            def self.inner_class_types
              @inner_class_types = {forwarding_settings: ForwardingSettings}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about the FinancialAccount's closure. Only populated when `status` is `closed`.
          sig { returns(T.nilable(Closed)) }
          def closed; end
          def self.inner_class_types
            @inner_class_types = {closed: Closed}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Storage < ::Stripe::StripeObject
          class Crypto < ::Stripe::StripeObject
            # The blockchain network configured for each crypto currency. Keys are lowercase currency codes and must identify crypto currencies also present in `holds_currencies`.
            sig { returns(T::Hash[String, String]) }
            def currency_networks; end
            # Describes who controls the private keys for the crypto storage.
            sig { returns(String) }
            def custody_model; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class DepositInsuranceEligibility < ::Stripe::StripeObject
            # The bank where funds are stored.
            sig { returns(String) }
            def bank_name; end
            # Currencies eligible for deposit insurance at this bank under this scheme.
            sig { returns(T::Array[String]) }
            def currencies; end
            # The deposit insurance scheme.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Crypto-specific storage configuration. Only populated when `storage.crypto` is passed in the `include` parameter and the FinancialAccount stores crypto assets. Fiat currencies remain configured only through `holds_currencies`.
          sig { returns(T.nilable(Crypto)) }
          def crypto; end
          # Array of eligibility objects, segmented by bank name and deposit insurance scheme.
          sig { returns(T.nilable(T::Array[DepositInsuranceEligibility])) }
          def deposit_insurance_eligibility; end
          # How funds in this FinancialAccount are held. Defaults to `for_benefit_of` if not specified.
          sig { returns(T.nilable(String)) }
          def funds_holding_structure; end
          # The usage type for funds in this FinancialAccount. Can be used to specify that the funds are for Consumer activity.
          sig { returns(T.nilable(String)) }
          def funds_usage_type; end
          # The currencies that this FinancialAccount can hold.
          sig { returns(T::Array[String]) }
          def holds_currencies; end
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
        sig { returns(T.nilable(AccruedFees)) }
        def accrued_fees; end
        # The FinancialAccount's balance, split into `available`, `inbound_pending`, and `outbound_pending` balances.
        # Each balance is a hash keyed by lowercase currency codes, with an amount for each currency.
        sig { returns(Balance) }
        def balance; end
        # Open Enum. The country where the LegalEntity associated with the FinancialAccount is based, represented as a two-letter country code.
        sig { returns(String) }
        def country; end
        # Time at which the object was created. Represented as an RFC 3339 timestamp in UTC with millisecond precision, for example `2022-09-18T13:22:18.123Z`.
        sig { returns(String) }
        def created; end
        # If this is a `credit` FinancialAccount, this hash includes details specific to `credit` FinancialAccounts.
        sig { returns(T.nilable(Credit)) }
        def credit; end
        # A descriptive name for the FinancialAccount, up to 50 characters long. This name appears in the Stripe Dashboard and embedded components.
        sig { returns(T.nilable(String)) }
        def display_name; end
        # Settings that control behavior for money movement flows.
        sig { returns(T.nilable(FlowSettings)) }
        def flow_settings; end
        # Unique identifier for the object.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information
        # about the object in a structured format.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        # If this is a `multiprocessor_settlement` FinancialAccount, this hash includes details specific to `multiprocessor_settlement` FinancialAccounts.
        sig { returns(T.nilable(MultiprocessorSettlement)) }
        def multiprocessor_settlement; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # If the FinancialAccount's `type` is `other`, this hash identifies its actual type.
        # Upgrade your API version to see that type in `type`.
        sig { returns(T.nilable(Other)) }
        def other; end
        # If this is a `payments` FinancialAccount, this hash include details specific to `payments` FinancialAccount.
        sig { returns(T.nilable(Payments)) }
        def payments; end
        # If this is a `savings` FinancialAccount, this hash includes details specific to `savings` FinancialAccounts.
        sig { returns(T.nilable(Savings)) }
        def savings; end
        # Closed Enum. An enum representing the status of the FinancialAccount. This indicates whether or not the FinancialAccount can be used for any money movement flows.
        sig { returns(String) }
        def status; end
        # Additional details related to the status of the FinancialAccount.
        sig { returns(T.nilable(StatusDetails)) }
        def status_details; end
        # If the FinancialAccount's `type` is `storage`, this hash contains details specific to that type.
        sig { returns(T.nilable(Storage)) }
        def storage; end
        # Closed Enum. The type of the FinancialAccount. Details specific to the type appear in the matching hash.
        # For example, a `storage` FinancialAccount includes a `storage` hash.
        sig { returns(String) }
        def type; end
      end
    end
  end
end