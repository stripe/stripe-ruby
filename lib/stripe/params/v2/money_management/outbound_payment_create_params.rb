# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      class OutboundPaymentCreateParams < ::Stripe::RequestParams
        class DeliveryOptions < ::Stripe::RequestParams
          class PaperCheck < ::Stripe::RequestParams
            # The ID of a file to include as an attachment with the paper check.
            attr_accessor :attachment
            # Memo printed on the memo field of the check.
            attr_accessor :memo
            # Open Enum. Shipping speed of the paper check. Defaults to standard.
            attr_accessor :shipping_speed
            # Signature for the paper check.
            attr_accessor :signature

            def initialize(attachment: nil, memo: nil, shipping_speed: nil, signature: nil)
              @attachment = attachment
              @memo = memo
              @shipping_speed = shipping_speed
              @signature = signature
            end
          end
          # Open Enum. Method for bank account.
          attr_accessor :bank_account
          # Delivery options for paper check.
          attr_accessor :paper_check
          # Open Enum. Speed of the payout.
          attr_accessor :speed

          def initialize(bank_account: nil, paper_check: nil, speed: nil)
            @bank_account = bank_account
            @paper_check = paper_check
            @speed = speed
          end
        end

        class From < ::Stripe::RequestParams
          # Describes the FinancialAmount's currency drawn from.
          attr_accessor :currency
          # The FinancialAccount that funds were pulled from.
          attr_accessor :financial_account

          def initialize(currency: nil, financial_account: nil)
            @currency = currency
            @financial_account = financial_account
          end
        end

        class RecipientNotification < ::Stripe::RequestParams
          # Closed Enum. Configuration option to enable or disable notifications to recipients.
          # Do not send notifications when `setting` is `none`. Use the account setting when `setting` is `configured` or omitted.
          attr_accessor :setting

          def initialize(setting: nil)
            @setting = setting
          end
        end

        class To < ::Stripe::RequestParams
          class PayoutMethodOptions < ::Stripe::RequestParams
            class BankAccount < ::Stripe::RequestParams
              class PreferredNetworkOptions < ::Stripe::RequestParams
                class Ach < ::Stripe::RequestParams
                  # Freeform ACH addenda (max 80 characters) included in the NACHA submission.
                  attr_accessor :addenda
                  # Open Enum. ACH submission timing.
                  attr_accessor :submission
                  # The transaction purpose for this ACH payment.
                  attr_accessor :transaction_purpose

                  def initialize(addenda: nil, submission: nil, transaction_purpose: nil)
                    @addenda = addenda
                    @submission = submission
                    @transaction_purpose = transaction_purpose
                  end
                end
                # ACH-specific network options.
                attr_accessor :ach

                def initialize(ach: nil)
                  @ach = ach
                end
              end
              # Per-network configuration options.
              attr_accessor :preferred_network_options
              # The preferred networks to use for this OutboundPayment.
              attr_accessor :preferred_networks

              def initialize(preferred_network_options: nil, preferred_networks: nil)
                @preferred_network_options = preferred_network_options
                @preferred_networks = preferred_networks
              end
            end

            class CheckSend < ::Stripe::RequestParams
              # The ID of a file to include as an attachment with the check.
              attr_accessor :attachment_file
              # Memo printed on the memo field of the check.
              attr_accessor :memo
              # Open Enum. Shipping speed of the check. Defaults to standard.
              attr_accessor :shipping_speed
              # Signature printed on the check.
              attr_accessor :signature

              def initialize(attachment_file: nil, memo: nil, shipping_speed: nil, signature: nil)
                @attachment_file = attachment_file
                @memo = memo
                @shipping_speed = shipping_speed
                @signature = signature
              end
            end
            # Options for bank account payout methods.
            attr_accessor :bank_account
            # Options for check send payout methods.
            attr_accessor :check_send

            def initialize(bank_account: nil, check_send: nil)
              @bank_account = bank_account
              @check_send = check_send
            end
          end
          # Describes the currency to send to the recipient.
          # If included, this currency must match a currency supported by the payout method.
          # Can be omitted in the following cases:
          # - payout method only supports one currency
          # - payout method supports multiple currencies and one matches `from.currency`
          # - payout method supports multiple currencies and one matches `amount.currency`
          # When both `from.currency` and `amount.currency` are supported, Stripe selects `from.currency` to minimize currency conversion.
          attr_accessor :currency
          # The payout method which the OutboundPayment uses to send payout.
          attr_accessor :payout_method
          # Payout method options for the OutboundPayment.
          attr_accessor :payout_method_options
          # To which account the OutboundPayment is sent.
          attr_accessor :recipient

          def initialize(
            currency: nil,
            payout_method: nil,
            payout_method_options: nil,
            recipient: nil
          )
            @currency = currency
            @payout_method = payout_method
            @payout_method_options = payout_method_options
            @recipient = recipient
          end
        end
        # The requested amount and currency for the OutboundPayment.
        attr_accessor :amount
        # Delivery options to be used to send the OutboundPayment.
        attr_accessor :delivery_options
        # An arbitrary string attached to the OutboundPayment. Often useful for displaying to users.
        attr_accessor :description
        # From which FinancialAccount and BalanceType to pull funds from.
        attr_accessor :from
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        attr_accessor :metadata
        # The quote for this OutboundPayment. Only required for countries with regulatory mandates to display fee estimates before OutboundPayment creation.
        attr_accessor :outbound_payment_quote
        # The purpose of the OutboundPayment.
        attr_accessor :purpose
        # Details about the notification settings for the OutboundPayment recipient.
        attr_accessor :recipient_notification
        # The ID of the RecipientVerification for this OutboundPayment. Required where recipient-name verification is mandated before creating an OutboundPayment.
        attr_accessor :recipient_verification
        # The description that appears on the receiving end for an OutboundPayment (for example, on a bank statement). Must be between 3 and 22 characters long for most payout methods (500 for FinancialAccount payout methods), and not contain profanity.
        attr_accessor :statement_descriptor
        # To which payout method to send the OutboundPayment.
        attr_accessor :to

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
        )
          @amount = amount
          @delivery_options = delivery_options
          @description = description
          @from = from
          @metadata = metadata
          @outbound_payment_quote = outbound_payment_quote
          @purpose = purpose
          @recipient_notification = recipient_notification
          @recipient_verification = recipient_verification
          @statement_descriptor = statement_descriptor
          @to = to
        end
      end
    end
  end
end
