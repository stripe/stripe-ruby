# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      # Use the PayoutMethods API to list and interact with PayoutMethod objects.
      class PayoutMethod < APIResource
        class AlternativeReference < ::Stripe::StripeObject
          # The ID of the alternative resource being referenced.
          sig { returns(String) }
          def id; end
          # The type of the alternative reference (e.g., external_account for V1 external accounts).
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class ApplePay < ::Stripe::StripeObject
          # The last four digits of the device account number (DPAN).
          sig { returns(String) }
          def dynamic_last4; end
          # The month the card expires.
          sig { returns(String) }
          def exp_month; end
          # The year the card expires.
          sig { returns(String) }
          def exp_year; end
          # Uniquely identifies this particular Apple-Pay-registered DPAN (Device PAN). Refer to
          # https://support.stripe.com/questions/how-do-card-numbers-work-with-apple-pay-and-google-pay-and-what-is-dynamic-last4 for more info on DPANs.
          sig { returns(String) }
          def fingerprint; end
          # The last 4 digits of the card number.
          sig { returns(String) }
          def last4; end
          # The list of currencies supported by this card.
          sig { returns(T::Array[String]) }
          def supported_currencies; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class BankAccount < ::Stripe::StripeObject
          # The type of bank account. `futsu` and `toza` are Japan-specific types.
          sig { returns(String) }
          def bank_account_type; end
          # The name of the bank this bank account is in. This field is populated automatically by Stripe.
          sig { returns(String) }
          def bank_name; end
          # The branch number of the bank account, if present.
          sig { returns(T.nilable(String)) }
          def branch_number; end
          # The country code of the bank account.
          sig { returns(String) }
          def country; end
          # List of enabled flows for this bank account (wire or local).
          sig { returns(T::Array[String]) }
          def enabled_delivery_schemes; end
          # The ID of the Financial Connections Account used to create the bank account.
          sig { returns(T.nilable(String)) }
          def financial_connections_account; end
          # Uniquely identifies this particular bank account. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same bank account, for example.
          sig { returns(T.nilable(String)) }
          def fingerprint; end
          # The last 4 digits of the account number.
          sig { returns(String) }
          def last4; end
          # The routing number of the bank account, if present.
          sig { returns(T.nilable(String)) }
          def routing_number; end
          # The list of currencies supported by this bank account.
          sig { returns(T::Array[String]) }
          def supported_currencies; end
          # The swift code of the bank or financial institution.
          sig { returns(T.nilable(String)) }
          def swift_code; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Card < ::Stripe::StripeObject
          # The month the card expires.
          sig { returns(String) }
          def exp_month; end
          # The year the card expires.
          sig { returns(String) }
          def exp_year; end
          # Uniquely identifies this particular card number. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same card number, for example.
          sig { returns(String) }
          def fingerprint; end
          # The last 4 digits of the card number.
          sig { returns(String) }
          def last4; end
          # The list of currencies supported by this bank account.
          sig { returns(T::Array[String]) }
          def supported_currencies; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CheckSend < ::Stripe::StripeObject
          class MailingAddress < ::Stripe::StripeObject
            # City.
            sig { returns(String) }
            def city; end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(String) }
            def country; end
            # Address line 1 (e.g., street, PO Box, or company name).
            sig { returns(String) }
            def line1; end
            # Address line 2 (e.g., apartment, suite, unit, or building).
            sig { returns(T.nilable(String)) }
            def line2; end
            # ZIP or postal code.
            sig { returns(String) }
            def postal_code; end
            # State.
            sig { returns(String) }
            def state; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The US mailing address the check is sent to.
          sig { returns(MailingAddress) }
          def mailing_address; end
          # The name printed on the check's payee line.
          sig { returns(String) }
          def payee_name; end
          def self.inner_class_types
            @inner_class_types = {mailing_address: MailingAddress}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CryptoWallet < ::Stripe::StripeObject
          # Destination wallet address.
          sig { returns(String) }
          def address; end
          # Optional field, required if network supports memos (only "stellar" currently).
          sig { returns(T.nilable(String)) }
          def memo; end
          # Which rail is being used to make an outbound money movement to this wallet.
          sig { returns(String) }
          def network; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class NetworkBusinessProfileWallet < ::Stripe::StripeObject
          # The Network ID of the Stripe profile.
          sig { returns(String) }
          def network_business_profile; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Pix < ::Stripe::StripeObject
          # A static PIX QR code payload generated by the destination bank.
          # Exactly one of pix_key or br_code must be set.
          sig { returns(T.nilable(String)) }
          def br_code; end
          # The PIX key for the destination. May be a phone number, email address, CPF, CNPJ, or random key.
          # Exactly one of pix_key or br_code must be set.
          # Annotated as TAX_ID_SECRET because a PIX key can be a CPF or CNPJ (Brazilian tax IDs), which are
          # classified as sensitive under LGPD and consistent with how CPF/CNPJ are annotated elsewhere in the codebase.
          sig { returns(T.nilable(String)) }
          def pix_key; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class UsageStatus < ::Stripe::StripeObject
          # Payments status - used when sending OutboundPayments (sending funds to recipients).
          # If disabled, enable the payout method by creating an OutboundSetupIntent using [`POST /v2/money_management/outbound_setup_intents`](https://docs.stripe.com/api/v2/money-management/outbound-setup-intents/create).
          sig { returns(String) }
          def payments; end
          # Transfers status - used when making an OutboundTransfer (sending funds to yourself).
          # If disabled, enable the payout method by creating an OutboundSetupIntent using [`POST /v2/money_management/outbound_setup_intents`](https://docs.stripe.com/api/v2/money-management/outbound-setup-intents/create).
          sig { returns(String) }
          def transfers; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The alternative reference for this payout method, if it's a projected payout method.
        sig { returns(T.nilable(AlternativeReference)) }
        def alternative_reference; end
        # The PayoutMethodApplePay object details.
        sig { returns(T.nilable(ApplePay)) }
        def apple_pay; end
        # Whether the payout method was archived. Payout methods can be archived through the /archive API,
        # and they will not be automatically archived by Stripe. Archived payout methods cannot be used
        # for outbound money movement.
        sig { returns(T::Boolean) }
        def archived; end
        # A set of available payout speeds for this payout method.
        sig { returns(T::Array[String]) }
        def available_payout_speeds; end
        # The PayoutMethodBankAccount object details.
        sig { returns(T.nilable(BankAccount)) }
        def bank_account; end
        # The PayoutMethodCard object details.
        sig { returns(T.nilable(Card)) }
        def card; end
        # The PayoutMethodCheckSend object details.
        sig { returns(T.nilable(CheckSend)) }
        def check_send; end
        # Created timestamp.
        sig { returns(String) }
        def created; end
        # The PayoutMethodCryptoWallet object details.
        sig { returns(T.nilable(CryptoWallet)) }
        def crypto_wallet; end
        # ID of the PayoutMethod object.
        sig { returns(String) }
        def id; end
        # ID of the underlying active OutboundSetupIntent object, if any.
        sig { returns(T.nilable(String)) }
        def latest_outbound_setup_intent; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # The PayoutMethodNetworkBusinessProfileWallet object details.
        sig { returns(T.nilable(NetworkBusinessProfileWallet)) }
        def network_business_profile_wallet; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The PayoutMethodPix object details.
        sig { returns(T.nilable(Pix)) }
        def pix; end
        # Whether the Payout Method is currently unusable for money movement, despite potentially being correctly set up.
        # Please reach out to Stripe Support for more information.
        sig { returns(T::Boolean) }
        def restricted; end
        # Open Enum. The type of payout method.
        sig { returns(String) }
        def type; end
        # Indicates whether the payout method has met the necessary requirements for outbound money movement.
        sig { returns(UsageStatus) }
        def usage_status; end
      end
    end
  end
end