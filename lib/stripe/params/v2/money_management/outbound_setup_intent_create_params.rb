# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      class OutboundSetupIntentCreateParams < ::Stripe::RequestParams
        class FromResource < ::Stripe::RequestParams
          # The identifier of the source resource.
          attr_accessor :id
          # The type of the source resource.
          attr_accessor :type

          def initialize(id: nil, type: nil)
            @id = id
            @type = type
          end
        end

        class PayoutMethodData < ::Stripe::RequestParams
          class ApplePay < ::Stripe::RequestParams
            # The paymentData property of the Apple-provided PKPaymentToken (or ApplePayPaymentToken, for Apple Pay on the Web) as a UTF-8 encoded serialization of a JSON dictionary.
            attr_accessor :pk_token
            # The paymentMethod.displayName property of the Apple-provided PKPaymentToken (or ApplePayPaymentToken, for Apple Pay on the Web), e.g. "Visa 1234".
            attr_accessor :pk_token_display_name

            def initialize(pk_token: nil, pk_token_display_name: nil)
              @pk_token = pk_token
              @pk_token_display_name = pk_token_display_name
            end
          end

          class BankAccount < ::Stripe::RequestParams
            # The account number or IBAN of the bank account.
            attr_accessor :account_number
            # Closed Enum. The type of the bank account. `futsu` and `toza` are Japan-specific types.
            attr_accessor :bank_account_type
            # The branch number of the bank account, if present.
            attr_accessor :branch_number
            # The country code of the bank account.
            attr_accessor :country
            # The currency of the bank account.
            attr_accessor :currency
            # The routing number of the bank account, if present.
            attr_accessor :routing_number
            # The swift code of the bank account, if present.
            attr_accessor :swift_code

            def initialize(
              account_number: nil,
              bank_account_type: nil,
              branch_number: nil,
              country: nil,
              currency: nil,
              routing_number: nil,
              swift_code: nil
            )
              @account_number = account_number
              @bank_account_type = bank_account_type
              @branch_number = branch_number
              @country = country
              @currency = currency
              @routing_number = routing_number
              @swift_code = swift_code
            end
          end

          class Card < ::Stripe::RequestParams
            # The currency of the card.
            attr_accessor :currency
            # The expiration month of the card.
            attr_accessor :exp_month
            # The expiration year of the card.
            attr_accessor :exp_year
            # The card number.
            attr_accessor :number

            def initialize(currency: nil, exp_month: nil, exp_year: nil, number: nil)
              @currency = currency
              @exp_month = exp_month
              @exp_year = exp_year
              @number = number
            end
          end

          class CheckSend < ::Stripe::RequestParams
            class MailingAddress < ::Stripe::RequestParams
              # City.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_accessor :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # State.
              attr_accessor :state

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @state = state
              end
            end
            # The US mailing address the check is sent to.
            attr_accessor :mailing_address
            # The name printed on the check's payee line.
            attr_accessor :payee_name

            def initialize(mailing_address: nil, payee_name: nil)
              @mailing_address = mailing_address
              @payee_name = payee_name
            end
          end

          class CryptoWallet < ::Stripe::RequestParams
            # Crypto wallet address.
            attr_accessor :address
            # Optional field, required if network supports memos (only "stellar" currently).
            attr_accessor :memo
            # Which rail we should use to make an Outbound money movement to this wallet.
            attr_accessor :network

            def initialize(address: nil, memo: nil, network: nil)
              @address = address
              @memo = memo
              @network = network
            end
          end

          class Pix < ::Stripe::RequestParams
            # A static PIX QR code payload generated by the destination bank.
            # Exactly one of pix_key or br_code must be set.
            attr_accessor :br_code
            # The PIX key for the destination. May be a phone number, email address, CPF, CNPJ, or random key.
            # Exactly one of pix_key or br_code must be set.
            attr_accessor :pix_key

            def initialize(br_code: nil, pix_key: nil)
              @br_code = br_code
              @pix_key = pix_key
            end
          end
          # The type specific details of the Apple Pay payout method.
          attr_accessor :apple_pay
          # The type specific details of the bank account payout method.
          attr_accessor :bank_account
          # The type specific details of the card payout method.
          attr_accessor :card
          # The type specific details of the check send payout method.
          attr_accessor :check_send
          # The type specific details of the crypto wallet payout method.
          attr_accessor :crypto_wallet
          # The type specific details of the PIX payout method.
          attr_accessor :pix
          # Open Enum. The type of payout method to be created.
          attr_accessor :type

          def initialize(
            apple_pay: nil,
            bank_account: nil,
            card: nil,
            check_send: nil,
            crypto_wallet: nil,
            pix: nil,
            type: nil
          )
            @apple_pay = apple_pay
            @bank_account = bank_account
            @card = card
            @check_send = check_send
            @crypto_wallet = crypto_wallet
            @pix = pix
            @type = type
          end
        end
        # An existing resource to use as the source for setting up outbound credentials.
        attr_accessor :from_resource
        # If provided, the existing payout method resource to link to this setup intent.
        # Any payout_method_data provided is used to update information on this linked payout method resource.
        attr_accessor :payout_method
        # If no payout_method provided, used to create the underlying credential that is set up for outbound money movement.
        # If a payout_method provided, used to update data on the credential linked to this setup intent.
        attr_accessor :payout_method_data
        # Specify which type of outbound money movement this credential should be set up for (payment | transfer).
        # If not provided, defaults to payment.
        attr_accessor :usage_intent

        def initialize(
          from_resource: nil,
          payout_method: nil,
          payout_method_data: nil,
          usage_intent: nil
        )
          @from_resource = from_resource
          @payout_method = payout_method
          @payout_method_data = payout_method_data
          @usage_intent = usage_intent
        end
      end
    end
  end
end
