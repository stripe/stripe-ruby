# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateParams < ::Stripe::RequestParams
        class FromResource < ::Stripe::RequestParams
          # The identifier of the source resource.
          sig { returns(String) }
          def id; end
          sig { params(_id: String).returns(String) }
          def id=(_id); end
          # The type of the source resource.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          sig { params(id: String, type: String).void }
          def initialize(id: nil, type: nil); end
        end
        class PayoutMethodData < ::Stripe::RequestParams
          class ApplePay < ::Stripe::RequestParams
            # The paymentData property of the Apple-provided PKPaymentToken (or ApplePayPaymentToken, for Apple Pay on the Web) as a UTF-8 encoded serialization of a JSON dictionary.
            sig { returns(T.nilable(String)) }
            def pk_token; end
            sig { params(_pk_token: T.nilable(String)).returns(T.nilable(String)) }
            def pk_token=(_pk_token); end
            # The paymentMethod.displayName property of the Apple-provided PKPaymentToken (or ApplePayPaymentToken, for Apple Pay on the Web), e.g. "Visa 1234".
            sig { returns(String) }
            def pk_token_display_name; end
            sig { params(_pk_token_display_name: String).returns(String) }
            def pk_token_display_name=(_pk_token_display_name); end
            sig { params(pk_token: T.nilable(String), pk_token_display_name: String).void }
            def initialize(pk_token: nil, pk_token_display_name: nil); end
          end
          class BankAccount < ::Stripe::RequestParams
            # The account number or IBAN of the bank account.
            sig { returns(String) }
            def account_number; end
            sig { params(_account_number: String).returns(String) }
            def account_number=(_account_number); end
            # Closed Enum. The type of the bank account. `futsu` and `toza` are Japan-specific types.
            sig { returns(T.nilable(String)) }
            def bank_account_type; end
            sig { params(_bank_account_type: T.nilable(String)).returns(T.nilable(String)) }
            def bank_account_type=(_bank_account_type); end
            # The branch number of the bank account, if present.
            sig { returns(T.nilable(String)) }
            def branch_number; end
            sig { params(_branch_number: T.nilable(String)).returns(T.nilable(String)) }
            def branch_number=(_branch_number); end
            # The country code of the bank account.
            sig { returns(String) }
            def country; end
            sig { params(_country: String).returns(String) }
            def country=(_country); end
            # The currency of the bank account.
            sig { returns(String) }
            def currency; end
            sig { params(_currency: String).returns(String) }
            def currency=(_currency); end
            # The routing number of the bank account, if present.
            sig { returns(T.nilable(String)) }
            def routing_number; end
            sig { params(_routing_number: T.nilable(String)).returns(T.nilable(String)) }
            def routing_number=(_routing_number); end
            # The swift code of the bank account, if present.
            sig { returns(T.nilable(String)) }
            def swift_code; end
            sig { params(_swift_code: T.nilable(String)).returns(T.nilable(String)) }
            def swift_code=(_swift_code); end
            sig {
              params(account_number: String, bank_account_type: T.nilable(String), branch_number: T.nilable(String), country: String, currency: String, routing_number: T.nilable(String), swift_code: T.nilable(String)).void
             }
            def initialize(
              account_number: nil,
              bank_account_type: nil,
              branch_number: nil,
              country: nil,
              currency: nil,
              routing_number: nil,
              swift_code: nil
            ); end
          end
          class Card < ::Stripe::RequestParams
            # The currency of the card.
            sig { returns(String) }
            def currency; end
            sig { params(_currency: String).returns(String) }
            def currency=(_currency); end
            # The expiration month of the card.
            sig { returns(String) }
            def exp_month; end
            sig { params(_exp_month: String).returns(String) }
            def exp_month=(_exp_month); end
            # The expiration year of the card.
            sig { returns(String) }
            def exp_year; end
            sig { params(_exp_year: String).returns(String) }
            def exp_year=(_exp_year); end
            # The card number.
            sig { returns(String) }
            def number; end
            sig { params(_number: String).returns(String) }
            def number=(_number); end
            sig {
              params(currency: String, exp_month: String, exp_year: String, number: String).void
             }
            def initialize(currency: nil, exp_month: nil, exp_year: nil, number: nil); end
          end
          class CheckSend < ::Stripe::RequestParams
            class MailingAddress < ::Stripe::RequestParams
              # City.
              sig { returns(String) }
              def city; end
              sig { params(_city: String).returns(String) }
              def city=(_city); end
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              sig { returns(String) }
              def country; end
              sig { params(_country: String).returns(String) }
              def country=(_country); end
              # Address line 1 (e.g., street, PO Box, or company name).
              sig { returns(String) }
              def line1; end
              sig { params(_line1: String).returns(String) }
              def line1=(_line1); end
              # Address line 2 (e.g., apartment, suite, unit, or building).
              sig { returns(T.nilable(String)) }
              def line2; end
              sig { params(_line2: T.nilable(String)).returns(T.nilable(String)) }
              def line2=(_line2); end
              # ZIP or postal code.
              sig { returns(String) }
              def postal_code; end
              sig { params(_postal_code: String).returns(String) }
              def postal_code=(_postal_code); end
              # State.
              sig { returns(String) }
              def state; end
              sig { params(_state: String).returns(String) }
              def state=(_state); end
              sig {
                params(city: String, country: String, line1: String, line2: T.nilable(String), postal_code: String, state: String).void
               }
              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil
              ); end
            end
            # The US mailing address the check is sent to.
            sig {
              returns(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend::MailingAddress)
             }
            def mailing_address; end
            sig {
              params(_mailing_address: ::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend::MailingAddress).returns(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend::MailingAddress)
             }
            def mailing_address=(_mailing_address); end
            # The name printed on the check's payee line.
            sig { returns(String) }
            def payee_name; end
            sig { params(_payee_name: String).returns(String) }
            def payee_name=(_payee_name); end
            sig {
              params(mailing_address: ::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend::MailingAddress, payee_name: String).void
             }
            def initialize(mailing_address: nil, payee_name: nil); end
          end
          class CryptoWallet < ::Stripe::RequestParams
            # Crypto wallet address.
            sig { returns(String) }
            def address; end
            sig { params(_address: String).returns(String) }
            def address=(_address); end
            # Optional field, required if network supports memos (only "stellar" currently).
            sig { returns(T.nilable(String)) }
            def memo; end
            sig { params(_memo: T.nilable(String)).returns(T.nilable(String)) }
            def memo=(_memo); end
            # Which rail we should use to make an Outbound money movement to this wallet.
            sig { returns(String) }
            def network; end
            sig { params(_network: String).returns(String) }
            def network=(_network); end
            sig { params(address: String, memo: T.nilable(String), network: String).void }
            def initialize(address: nil, memo: nil, network: nil); end
          end
          class Pix < ::Stripe::RequestParams
            # A static PIX QR code payload generated by the destination bank.
            # Exactly one of pix_key or br_code must be set.
            sig { returns(T.nilable(String)) }
            def br_code; end
            sig { params(_br_code: T.nilable(String)).returns(T.nilable(String)) }
            def br_code=(_br_code); end
            # The PIX key for the destination. May be a phone number, email address, CPF, CNPJ, or random key.
            # Exactly one of pix_key or br_code must be set.
            sig { returns(T.nilable(String)) }
            def pix_key; end
            sig { params(_pix_key: T.nilable(String)).returns(T.nilable(String)) }
            def pix_key=(_pix_key); end
            sig { params(br_code: T.nilable(String), pix_key: T.nilable(String)).void }
            def initialize(br_code: nil, pix_key: nil); end
          end
          # The type specific details of the Apple Pay payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::ApplePay))
           }
          def apple_pay; end
          sig {
            params(_apple_pay: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::ApplePay)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::ApplePay))
           }
          def apple_pay=(_apple_pay); end
          # The type specific details of the bank account payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::BankAccount))
           }
          def bank_account; end
          sig {
            params(_bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::BankAccount)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::BankAccount))
           }
          def bank_account=(_bank_account); end
          # The type specific details of the card payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Card))
           }
          def card; end
          sig {
            params(_card: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Card)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Card))
           }
          def card=(_card); end
          # The type specific details of the check send payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend))
           }
          def check_send; end
          sig {
            params(_check_send: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend))
           }
          def check_send=(_check_send); end
          # The type specific details of the crypto wallet payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CryptoWallet))
           }
          def crypto_wallet; end
          sig {
            params(_crypto_wallet: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CryptoWallet)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CryptoWallet))
           }
          def crypto_wallet=(_crypto_wallet); end
          # The type specific details of the PIX payout method.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Pix))
           }
          def pix; end
          sig {
            params(_pix: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Pix)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Pix))
           }
          def pix=(_pix); end
          # Open Enum. The type of payout method to be created.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          sig {
            params(apple_pay: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::ApplePay), bank_account: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::BankAccount), card: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Card), check_send: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CheckSend), crypto_wallet: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::CryptoWallet), pix: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData::Pix), type: String).void
           }
          def initialize(
            apple_pay: nil,
            bank_account: nil,
            card: nil,
            check_send: nil,
            crypto_wallet: nil,
            pix: nil,
            type: nil
          ); end
        end
        # An existing resource to use as the source for setting up outbound credentials.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::FromResource))
         }
        def from_resource; end
        sig {
          params(_from_resource: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::FromResource)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::FromResource))
         }
        def from_resource=(_from_resource); end
        # If provided, the existing payout method resource to link to this setup intent.
        # Any payout_method_data provided is used to update information on this linked payout method resource.
        sig { returns(T.nilable(String)) }
        def payout_method; end
        sig { params(_payout_method: T.nilable(String)).returns(T.nilable(String)) }
        def payout_method=(_payout_method); end
        # If no payout_method provided, used to create the underlying credential that is set up for outbound money movement.
        # If a payout_method provided, used to update data on the credential linked to this setup intent.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData))
         }
        def payout_method_data; end
        sig {
          params(_payout_method_data: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData)).returns(T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData))
         }
        def payout_method_data=(_payout_method_data); end
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        sig { returns(T.nilable(String)) }
        def usage_intent; end
        sig { params(_usage_intent: T.nilable(String)).returns(T.nilable(String)) }
        def usage_intent=(_usage_intent); end
        sig {
          params(from_resource: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::FromResource), payout_method: T.nilable(String), payout_method_data: T.nilable(::Stripe::V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodData), usage_intent: T.nilable(String)).void
         }
        def initialize(
          from_resource: nil,
          payout_method: nil,
          payout_method_data: nil,
          usage_intent: nil
        ); end
      end
    end
  end
end