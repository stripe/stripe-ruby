# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      # An InboundTransfer object, representing a money movement from a
      # user owned PaymentMethod to a FinancialAccount belonging to the same user.
      class InboundTransfer < APIResource
        class From < ::Stripe::StripeObject
          class PaymentMethod < ::Stripe::StripeObject
            # The Australian bank account credential used for AU BECS Direct Debit.
            sig { returns(T.nilable(String)) }
            def au_becs_debit; end
            # The Bacs Direct Debit PaymentMethod identifier.
            sig { returns(T.nilable(String)) }
            def bacs_debit; end
            # The type of PaymentMethod used to create the InboundTransfer. Clients should tolerate future values.
            sig { returns(String) }
            def type; end
            # The destination US bank account identifier. eg "usba_***".
            sig { returns(T.nilable(String)) }
            def us_bank_account; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The amount in specified currency that was debited from the Payment Method.
          sig { returns(::Stripe::V2::Amount) }
          def debited; end
          # The bank account credential used to fund the InboundTransfer (for example, a US bank account), not a Payments API `pm_` PaymentMethod.
          sig { returns(PaymentMethod) }
          def payment_method; end
          def self.inner_class_types
            @inner_class_types = {payment_method: PaymentMethod}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class NetworkDetails < ::Stripe::StripeObject
          class Ach < ::Stripe::StripeObject
            # Freeform payment-related information from the type-7 ACH addenda record. Echoes the submitted value.
            sig { returns(T.nilable(String)) }
            def addenda; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # ACH-specific network details.
          sig { returns(Ach) }
          def ach; end
          def self.inner_class_types
            @inner_class_types = {ach: Ach}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class To < ::Stripe::StripeObject
          # The amount by which the FinancialAccount balance is credited.
          sig { returns(::Stripe::V2::Amount) }
          def credited; end
          # The FinancialAccount that funds will land in.
          sig { returns(String) }
          def financial_account; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TransferHistory < ::Stripe::StripeObject
          class BankDebitFailed < ::Stripe::StripeObject
            # Open Enum. The return reason for the failed InboundTransfer.
            sig { returns(String) }
            def failure_reason; end
            # The return code reported by the bank, such as `R01`.
            sig { returns(T.nilable(String)) }
            def return_code; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class BankDebitProcessing < ::Stripe::StripeObject
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class BankDebitQueued < ::Stripe::StripeObject
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class BankDebitReturned < ::Stripe::StripeObject
            # The return code reported by the bank, such as `R02`.
            sig { returns(T.nilable(String)) }
            def return_code; end
            # Open Enum. The return reason for the returned InboundTransfer.
            sig { returns(String) }
            def return_reason; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class BankDebitSucceeded < ::Stripe::StripeObject
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The InboundTransfer failed. See `failure_reason` for more details.
          sig { returns(T.nilable(BankDebitFailed)) }
          def bank_debit_failed; end
          # The InboundTransfer was submitted to the scheme for processing. The debit is still in progress and can later succeed or fail.
          sig { returns(T.nilable(BankDebitProcessing)) }
          def bank_debit_processing; end
          # The InboundTransfer was created and is waiting to be submitted to the scheme for processing.
          sig { returns(T.nilable(BankDebitQueued)) }
          def bank_debit_queued; end
          # The InboundTransfer was returned. The original transaction has been reversed.
          sig { returns(T.nilable(BankDebitReturned)) }
          def bank_debit_returned; end
          # The InboundTransfer succeeded. Funds might not yet be available; check the associated Transaction for availability.
          sig { returns(T.nilable(BankDebitSucceeded)) }
          def bank_debit_succeeded; end
          # Creation time of the HistoryEntry in RFC 3339 format and UTC.
          sig { returns(String) }
          def created; end
          # Effective at time of the HistoryEntry in RFC 3339 format and UTC.
          sig { returns(String) }
          def effective_at; end
          # A unique ID for the HistoryEntry.
          sig { returns(String) }
          def id; end
          # Open Enum. The type of the HistoryEntry.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              bank_debit_failed: BankDebitFailed,
              bank_debit_processing: BankDebitProcessing,
              bank_debit_queued: BankDebitQueued,
              bank_debit_returned: BankDebitReturned,
              bank_debit_succeeded: BankDebitSucceeded,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The amount in specified currency that will land in the FinancialAccount balance.
        sig { returns(::Stripe::V2::Amount) }
        def amount; end
        # Creation time of the InboundTransfer. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        sig { returns(String) }
        def created; end
        # A freeform text field provided by user, containing metadata.
        sig { returns(String) }
        def description; end
        # A nested object containing information about the origin of the InboundTransfer.
        sig { returns(From) }
        def from; end
        # Unique identifier for the InboundTransfer.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        # Network-specific details for the InboundTransfer. Present only when supplied at creation.
        sig { returns(T.nilable(NetworkDetails)) }
        def network_details; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The statement descriptor surfaced on the payer's bank statement. Echoes the submitted value.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        # A nested object containing information about the destination of the InboundTransfer.
        sig { returns(To) }
        def to; end
        # A list of history objects, representing changes in the state of the InboundTransfer. The most recent entry's type indicates the current status of the InboundTransfer.
        sig { returns(T::Array[TransferHistory]) }
        def transfer_history; end
      end
    end
  end
end