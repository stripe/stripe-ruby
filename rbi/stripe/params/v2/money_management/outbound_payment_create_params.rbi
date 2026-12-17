# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class OutboundPaymentCreateParams < ::Stripe::RequestParams
        class DeliveryOptions < ::Stripe::RequestParams
          class PaperCheck < ::Stripe::RequestParams
            # The ID of a file to include as an attachment with the paper check.
            sig { returns(T.nilable(String)) }
            def attachment; end
            sig { params(_attachment: T.nilable(String)).returns(T.nilable(String)) }
            def attachment=(_attachment); end
            # Memo printed on the memo field of the check.
            sig { returns(T.nilable(String)) }
            def memo; end
            sig { params(_memo: T.nilable(String)).returns(T.nilable(String)) }
            def memo=(_memo); end
            # Open Enum. Shipping speed of the paper check. Defaults to standard.
            sig { returns(T.nilable(String)) }
            def shipping_speed; end
            sig { params(_shipping_speed: T.nilable(String)).returns(T.nilable(String)) }
            def shipping_speed=(_shipping_speed); end
            # Signature for the paper check.
            sig { returns(String) }
            def signature; end
            sig { params(_signature: String).returns(String) }
            def signature=(_signature); end
            sig {
              params(attachment: T.nilable(String), memo: T.nilable(String), shipping_speed: T.nilable(String), signature: String).void
             }
            def initialize(attachment: nil, memo: nil, shipping_speed: nil, signature: nil); end
          end
          # Open Enum. Method for bank account.
          sig { returns(T.nilable(String)) }
          def bank_account; end
          sig { params(_bank_account: T.nilable(String)).returns(T.nilable(String)) }
          def bank_account=(_bank_account); end
          # Delivery options for paper check.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions::PaperCheck))
           }
          def paper_check; end
          sig {
            params(_paper_check: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions::PaperCheck)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions::PaperCheck))
           }
          def paper_check=(_paper_check); end
          # Open Enum. Speed of the payout.
          sig { returns(T.nilable(String)) }
          def speed; end
          sig { params(_speed: T.nilable(String)).returns(T.nilable(String)) }
          def speed=(_speed); end
          sig {
            params(bank_account: T.nilable(String), paper_check: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions::PaperCheck), speed: T.nilable(String)).void
           }
          def initialize(bank_account: nil, paper_check: nil, speed: nil); end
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
        class RecipientNotification < ::Stripe::RequestParams
          # Closed Enum. Configuration option to enable or disable notifications to recipients.
          # Do not send notifications when `setting` is `none`. Use the account setting when `setting` is `configured` or omitted.
          sig { returns(String) }
          def setting; end
          sig { params(_setting: String).returns(String) }
          def setting=(_setting); end
          sig { params(setting: String).void }
          def initialize(setting: nil); end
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
                  # Open Enum. ACH submission timing.
                  sig { returns(T.nilable(String)) }
                  def submission; end
                  sig { params(_submission: T.nilable(String)).returns(T.nilable(String)) }
                  def submission=(_submission); end
                  # The transaction purpose for this ACH payment.
                  sig { returns(T.nilable(String)) }
                  def transaction_purpose; end
                  sig { params(_transaction_purpose: T.nilable(String)).returns(T.nilable(String)) }
                  def transaction_purpose=(_transaction_purpose); end
                  sig {
                    params(addenda: T.nilable(String), submission: T.nilable(String), transaction_purpose: T.nilable(String)).void
                   }
                  def initialize(addenda: nil, submission: nil, transaction_purpose: nil); end
                end
                # ACH-specific network options.
                sig {
                  returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach))
                 }
                def ach; end
                sig {
                  params(_ach: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach))
                 }
                def ach=(_ach); end
                sig {
                  params(ach: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions::Ach)).void
                 }
                def initialize(ach: nil); end
              end
              # Per-network configuration options.
              sig {
                returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions))
               }
              def preferred_network_options; end
              sig {
                params(_preferred_network_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions))
               }
              def preferred_network_options=(_preferred_network_options); end
              # The preferred networks to use for this OutboundPayment.
              sig { returns(T.nilable(T::Array[String])) }
              def preferred_networks; end
              sig {
                params(_preferred_networks: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String]))
               }
              def preferred_networks=(_preferred_networks); end
              sig {
                params(preferred_network_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount::PreferredNetworkOptions), preferred_networks: T.nilable(T::Array[String])).void
               }
              def initialize(preferred_network_options: nil, preferred_networks: nil); end
            end
            class CheckSend < ::Stripe::RequestParams
              # The ID of a file to include as an attachment with the check.
              sig { returns(T.nilable(String)) }
              def attachment_file; end
              sig { params(_attachment_file: T.nilable(String)).returns(T.nilable(String)) }
              def attachment_file=(_attachment_file); end
              # Memo printed on the memo field of the check.
              sig { returns(T.nilable(String)) }
              def memo; end
              sig { params(_memo: T.nilable(String)).returns(T.nilable(String)) }
              def memo=(_memo); end
              # Open Enum. Shipping speed of the check. Defaults to standard.
              sig { returns(T.nilable(String)) }
              def shipping_speed; end
              sig { params(_shipping_speed: T.nilable(String)).returns(T.nilable(String)) }
              def shipping_speed=(_shipping_speed); end
              # Signature printed on the check.
              sig { returns(String) }
              def signature; end
              sig { params(_signature: String).returns(String) }
              def signature=(_signature); end
              sig {
                params(attachment_file: T.nilable(String), memo: T.nilable(String), shipping_speed: T.nilable(String), signature: String).void
               }
              def initialize(
                attachment_file: nil,
                memo: nil,
                shipping_speed: nil,
                signature: nil
              ); end
            end
            # Options for bank account payout methods.
            sig {
              returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount))
             }
            def bank_account; end
            sig {
              params(_bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount))
             }
            def bank_account=(_bank_account); end
            # Options for check send payout methods.
            sig {
              returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::CheckSend))
             }
            def check_send; end
            sig {
              params(_check_send: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::CheckSend)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::CheckSend))
             }
            def check_send=(_check_send); end
            sig {
              params(bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::BankAccount), check_send: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions::CheckSend)).void
             }
            def initialize(bank_account: nil, check_send: nil); end
          end
          # Describes the currency to send to the recipient.
          # If included, this currency must match a currency supported by the payout method.
          # Can be omitted in the following cases:
          # - payout method only supports one currency
          # - payout method supports multiple currencies and one matches `from.currency`
          # - payout method supports multiple currencies and one matches `amount.currency`
          # When both `from.currency` and `amount.currency` are supported, Stripe selects `from.currency` to minimize currency conversion.
          sig { returns(T.nilable(String)) }
          def currency; end
          sig { params(_currency: T.nilable(String)).returns(T.nilable(String)) }
          def currency=(_currency); end
          # The payout method which the OutboundPayment uses to send payout.
          sig { returns(T.nilable(String)) }
          def payout_method; end
          sig { params(_payout_method: T.nilable(String)).returns(T.nilable(String)) }
          def payout_method=(_payout_method); end
          # Payout method options for the OutboundPayment.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions))
           }
          def payout_method_options; end
          sig {
            params(_payout_method_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions))
           }
          def payout_method_options=(_payout_method_options); end
          # To which account the OutboundPayment is sent.
          sig { returns(String) }
          def recipient; end
          sig { params(_recipient: String).returns(String) }
          def recipient=(_recipient); end
          sig {
            params(currency: T.nilable(String), payout_method: T.nilable(String), payout_method_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To::PayoutMethodOptions), recipient: String).void
           }
          def initialize(
            currency: nil,
            payout_method: nil,
            payout_method_options: nil,
            recipient: nil
          ); end
        end
        # The requested amount and currency for the OutboundPayment.
        sig { returns(::Stripe::V2::Amount) }
        def amount; end
        sig { params(_amount: ::Stripe::V2::Amount).returns(::Stripe::V2::Amount) }
        def amount=(_amount); end
        # Delivery options to be used to send the OutboundPayment.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions))
         }
        def delivery_options; end
        sig {
          params(_delivery_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions))
         }
        def delivery_options=(_delivery_options); end
        # An arbitrary string attached to the OutboundPayment. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
        def description=(_description); end
        # From which FinancialAccount and BalanceType to pull funds from.
        sig { returns(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::From) }
        def from; end
        sig {
          params(_from: ::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::From).returns(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::From)
         }
        def from=(_from); end
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
         }
        def metadata=(_metadata); end
        # The quote for this OutboundPayment. Only required for countries with regulatory mandates to display fee estimates before OutboundPayment creation.
        sig { returns(T.nilable(String)) }
        def outbound_payment_quote; end
        sig { params(_outbound_payment_quote: T.nilable(String)).returns(T.nilable(String)) }
        def outbound_payment_quote=(_outbound_payment_quote); end
        # The purpose of the OutboundPayment.
        sig { returns(T.nilable(String)) }
        def purpose; end
        sig { params(_purpose: T.nilable(String)).returns(T.nilable(String)) }
        def purpose=(_purpose); end
        # Details about the notification settings for the OutboundPayment recipient.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::RecipientNotification))
         }
        def recipient_notification; end
        sig {
          params(_recipient_notification: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::RecipientNotification)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::RecipientNotification))
         }
        def recipient_notification=(_recipient_notification); end
        # The ID of the RecipientVerification for this OutboundPayment. Required where recipient-name verification is mandated before creating an OutboundPayment.
        sig { returns(T.nilable(String)) }
        def recipient_verification; end
        sig { params(_recipient_verification: T.nilable(String)).returns(T.nilable(String)) }
        def recipient_verification=(_recipient_verification); end
        # The description that appears on the receiving end for an OutboundPayment (for example, on a bank statement). Must be between 3 and 22 characters long for most payout methods (500 for FinancialAccount payout methods), and not contain profanity.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        sig { params(_statement_descriptor: T.nilable(String)).returns(T.nilable(String)) }
        def statement_descriptor=(_statement_descriptor); end
        # To which payout method to send the OutboundPayment.
        sig { returns(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To) }
        def to; end
        sig {
          params(_to: ::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To).returns(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To)
         }
        def to=(_to); end
        sig {
          params(amount: ::Stripe::V2::Amount, delivery_options: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::DeliveryOptions), description: T.nilable(String), from: ::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::From, metadata: T.nilable(T::Hash[String, String]), outbound_payment_quote: T.nilable(String), purpose: T.nilable(String), recipient_notification: T.nilable(::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::RecipientNotification), recipient_verification: T.nilable(String), statement_descriptor: T.nilable(String), to: ::Stripe::V2::MoneyManagement::OutboundPaymentCreateParams::To).void
         }
        def initialize(
          amount: nil,
          delivery_options: nil,
          description: nil,
          from: nil,
          metadata: nil,
          outbound_payment_quote: nil,
          purpose: nil,
          recipient_notification: nil,
          recipient_verification: nil,
          statement_descriptor: nil,
          to: nil
        ); end
      end
    end
  end
end