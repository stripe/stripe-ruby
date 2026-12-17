# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      # Use the PayoutMethods API to list and interact with PayoutMethod objects.
      class PayoutMethod < APIResource
        OBJECT_NAME = "v2.money_management.payout_method"
        def self.object_name
          "v2.money_management.payout_method"
        end

        class AlternativeReference < ::Stripe::StripeObject
          # The ID of the alternative resource being referenced.
          attr_reader :id
          # The type of the alternative reference (e.g., external_account for V1 external accounts).
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ApplePay < ::Stripe::StripeObject
          # The last four digits of the device account number (DPAN).
          attr_reader :dynamic_last4
          # The month the card expires.
          attr_reader :exp_month
          # The year the card expires.
          attr_reader :exp_year
          # Uniquely identifies this particular Apple-Pay-registered DPAN (Device PAN). Refer to
          # https://support.stripe.com/questions/how-do-card-numbers-work-with-apple-pay-and-google-pay-and-what-is-dynamic-last4 for more info on DPANs.
          attr_reader :fingerprint
          # The last 4 digits of the card number.
          attr_reader :last4
          # The list of currencies supported by this card.
          attr_reader :supported_currencies

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class BankAccount < ::Stripe::StripeObject
          # The type of bank account. `futsu` and `toza` are Japan-specific types.
          attr_reader :bank_account_type
          # The name of the bank this bank account is in. This field is populated automatically by Stripe.
          attr_reader :bank_name
          # The branch number of the bank account, if present.
          attr_reader :branch_number
          # The country code of the bank account.
          attr_reader :country
          # List of enabled flows for this bank account (wire or local).
          attr_reader :enabled_delivery_schemes
          # The ID of the Financial Connections Account used to create the bank account.
          attr_reader :financial_connections_account
          # Uniquely identifies this particular bank account. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same bank account, for example.
          attr_reader :fingerprint
          # The last 4 digits of the account number.
          attr_reader :last4
          # The routing number of the bank account, if present.
          attr_reader :routing_number
          # The list of currencies supported by this bank account.
          attr_reader :supported_currencies
          # The swift code of the bank or financial institution.
          attr_reader :swift_code

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Card < ::Stripe::StripeObject
          # The month the card expires.
          attr_reader :exp_month
          # The year the card expires.
          attr_reader :exp_year
          # Uniquely identifies this particular card number. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same card number, for example.
          attr_reader :fingerprint
          # The last 4 digits of the card number.
          attr_reader :last4
          # The list of currencies supported by this bank account.
          attr_reader :supported_currencies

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
            attr_reader :city
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            attr_reader :country
            # Address line 1 (e.g., street, PO Box, or company name).
            attr_reader :line1
            # Address line 2 (e.g., apartment, suite, unit, or building).
            attr_reader :line2
            # ZIP or postal code.
            attr_reader :postal_code
            # State.
            attr_reader :state

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The US mailing address the check is sent to.
          attr_reader :mailing_address
          # The name printed on the check's payee line.
          attr_reader :payee_name

          def self.inner_class_types
            @inner_class_types = { mailing_address: MailingAddress }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class CryptoWallet < ::Stripe::StripeObject
          # Destination wallet address.
          attr_reader :address
          # Optional field, required if network supports memos (only "stellar" currently).
          attr_reader :memo
          # Which rail is being used to make an outbound money movement to this wallet.
          attr_reader :network

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class NetworkBusinessProfileWallet < ::Stripe::StripeObject
          # The Network ID of the Stripe profile.
          attr_reader :network_business_profile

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
          attr_reader :br_code
          # The PIX key for the destination. May be a phone number, email address, CPF, CNPJ, or random key.
          # Exactly one of pix_key or br_code must be set.
          # Annotated as TAX_ID_SECRET because a PIX key can be a CPF or CNPJ (Brazilian tax IDs), which are
          # classified as sensitive under LGPD and consistent with how CPF/CNPJ are annotated elsewhere in the codebase.
          attr_reader :pix_key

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
          attr_reader :payments
          # Transfers status - used when making an OutboundTransfer (sending funds to yourself).
          # If disabled, enable the payout method by creating an OutboundSetupIntent using [`POST /v2/money_management/outbound_setup_intents`](https://docs.stripe.com/api/v2/money-management/outbound-setup-intents/create).
          attr_reader :transfers

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The alternative reference for this payout method, if it's a projected payout method.
        attr_reader :alternative_reference
        # The PayoutMethodApplePay object details.
        attr_reader :apple_pay
        # Whether the payout method was archived. Payout methods can be archived through the /archive API,
        # and they will not be automatically archived by Stripe. Archived payout methods cannot be used
        # for outbound money movement.
        attr_reader :archived
        # A set of available payout speeds for this payout method.
        attr_reader :available_payout_speeds
        # The PayoutMethodBankAccount object details.
        attr_reader :bank_account
        # The PayoutMethodCard object details.
        attr_reader :card
        # The PayoutMethodCheckSend object details.
        attr_reader :check_send
        # Created timestamp.
        attr_reader :created
        # The PayoutMethodCryptoWallet object details.
        attr_reader :crypto_wallet
        # ID of the PayoutMethod object.
        attr_reader :id
        # ID of the underlying active OutboundSetupIntent object, if any.
        attr_reader :latest_outbound_setup_intent
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # The PayoutMethodNetworkBusinessProfileWallet object details.
        attr_reader :network_business_profile_wallet
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # The PayoutMethodPix object details.
        attr_reader :pix
        # Whether the Payout Method is currently unusable for money movement, despite potentially being correctly set up.
        # Please reach out to Stripe Support for more information.
        attr_reader :restricted
        # Open Enum. The type of payout method.
        attr_reader :type
        # Indicates whether the payout method has met the necessary requirements for outbound money movement.
        attr_reader :usage_status

        def self.inner_class_types
          @inner_class_types = {
            alternative_reference: AlternativeReference,
            apple_pay: ApplePay,
            bank_account: BankAccount,
            card: Card,
            check_send: CheckSend,
            crypto_wallet: CryptoWallet,
            network_business_profile_wallet: NetworkBusinessProfileWallet,
            pix: Pix,
            usage_status: UsageStatus,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
