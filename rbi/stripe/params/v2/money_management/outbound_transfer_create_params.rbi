# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class OutboundTransferCreateParams < ::Stripe::RequestParams
        class DeliveryOptions < ::Stripe::RequestParams
          # Open Enum. Method for bank account.
          sig { returns(T.nilable(String)) }
          def bank_account; end
          sig { params(_bank_account: T.nilable(String)).returns(T.nilable(String)) }
          def bank_account=(_bank_account); end
          sig { params(bank_account: T.nilable(String)).void }
          def initialize(bank_account: nil); end
        end
        class From < ::Stripe::RequestParams
          # Describes the FinancialAmount's currency drawn from.
          sig { returns(String) }
          def currency; end
          sig { params(_currency: String).returns(String) }
          def currency=(_currency); end
          # The FinancialAccount that funds were pulled from.
          sig { returns(String) }
          def financial_account; end
          sig { params(_financial_account: String).returns(String) }
          def financial_account=(_financial_account); end
          sig { params(currency: String, financial_account: String).void }
          def initialize(currency: nil, financial_account: nil); end
        end
        class To < ::Stripe::RequestParams
          class PayoutMethodOptions < ::Stripe::RequestParams
            class BankAccount < ::Stripe::RequestParams
              class PreferredNetworkOptions < ::Stripe::RequestParams
                class Ach < ::Stripe::RequestParams
                  # Freeform ACH addenda (max 80 characters) included in the NACHA submission.
                  sig { returns(T.nilable(String)) }
                  def addenda; end
                  sig { params(_addenda: T.nilable(String)).returns(T.nilable(String)) }
                  def addenda=(_addenda); end
                  sig { params(addenda: T.nilable(String)).void }
                  def initialize(addenda: nil); end
                end
                # ACH-specific network options.
                sig {
                  returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach))
                 }
                def ach; end
                sig {
                  params(_ach: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach))
                 }
                def ach=(_ach); end
                sig {
                  params(ach: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach)).void
                 }
                def initialize(ach: nil); end
              end
              # Per-network configuration options.
              sig {
                returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions))
               }
              def preferred_network_options; end
              sig {
                params(_preferred_network_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions))
               }
              def preferred_network_options=(_preferred_network_options); end
              # The preferred networks to use for this OutboundTransfer.
              sig { returns(T::Array[String]) }
              def preferred_networks; end
              sig { params(_preferred_networks: T::Array[String]).returns(T::Array[String]) }
              def preferred_networks=(_preferred_networks); end
              sig {
                params(preferred_network_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions), preferred_networks: T::Array[String]).void
               }
              def initialize(preferred_network_options: nil, preferred_networks: nil); end
            end
            # Options for bank account payout methods.
            sig {
              returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount))
             }
            def bank_account; end
            sig {
              params(_bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount))
             }
            def bank_account=(_bank_account); end
            sig {
              params(bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions::BankAccount)).void
             }
            def initialize(bank_account: nil); end
          end
          # Describes the currency to send to the recipient.
          # If included, this currency must match a currency supported by the payout method.
          # Can be omitted in the following cases:
          # - payout method only supports one currency
          # - payout method supports multiple currencies and one of the currencies matches the FA currency
          # - payout method supports multiple currencies and one of the currencies matches the presentment currency
          # Note - when both FA currency and presentment currency are supported, we pick the FA currency to minimize FX.
          sig { returns(T.nilable(String)) }
          def currency; end
          sig { params(_currency: T.nilable(String)).returns(T.nilable(String)) }
          def currency=(_currency); end
          # The payout method which the OutboundTransfer uses to send payout.
          sig { returns(String) }
          def payout_method; end
          sig { params(_payout_method: String).returns(String) }
          def payout_method=(_payout_method); end
          # Payout method options for the OutboundTransfer.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions))
           }
          def payout_method_options; end
          sig {
            params(_payout_method_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions))
           }
          def payout_method_options=(_payout_method_options); end
          sig {
            params(currency: T.nilable(String), payout_method: String, payout_method_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To::PayoutMethodOptions)).void
           }
          def initialize(currency: nil, payout_method: nil, payout_method_options: nil); end
        end
        # The "presentment amount" for the OutboundTransfer.
        sig { returns(::Stripe::V2::Amount) }
        def amount; end
        sig { params(_amount: ::Stripe::V2::Amount).returns(::Stripe::V2::Amount) }
        def amount=(_amount); end
        # Delivery options to be used to send the OutboundTransfer.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::DeliveryOptions))
         }
        def delivery_options; end
        sig {
          params(_delivery_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::DeliveryOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::DeliveryOptions))
         }
        def delivery_options=(_delivery_options); end
        # An arbitrary string attached to the OutboundTransfer. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
        def description=(_description); end
        # The FinancialAccount to pull funds from.
        sig { returns(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::From) }
        def from; end
        sig {
          params(_from: ::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::From).returns(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::From)
         }
        def from=(_from); end
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
         }
        def metadata=(_metadata); end
        # The recipient verification id for this OutboundTransfer. Only required for countries with regulatory mandates to verify recipient names before OutboundTransfer creation.
        sig { returns(T.nilable(String)) }
        def recipient_verification; end
        sig { params(_recipient_verification: T.nilable(String)).returns(T.nilable(String)) }
        def recipient_verification=(_recipient_verification); end
        # The description that appears on the receiving end for an OutboundTransfer (for example, on a bank statement). Must be between 3 and 22 characters long for most payout methods (500 for FinancialAccount payout methods), and not contain profanity.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        sig { params(_statement_descriptor: T.nilable(String)).returns(T.nilable(String)) }
        def statement_descriptor=(_statement_descriptor); end
        # To which payout method to send the OutboundTransfer.
        sig { returns(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To) }
        def to; end
        sig {
          params(_to: ::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To).returns(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To)
         }
        def to=(_to); end
        sig {
          params(amount: ::Stripe::V2::Amount, delivery_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::DeliveryOptions), description: T.nilable(String), from: ::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::From, metadata: T.nilable(T::Hash[String, String]), recipient_verification: T.nilable(String), statement_descriptor: T.nilable(String), to: ::Stripe::V2::MoneyManagement::OutboundTransferCreateParams::To).void
         }
        def initialize(
          amount: nil,
          delivery_options: nil,
          description: nil,
          from: nil,
          metadata: nil,
          recipient_verification: nil,
          statement_descriptor: nil,
          to: nil
        ); end
      end
    end
  end
end