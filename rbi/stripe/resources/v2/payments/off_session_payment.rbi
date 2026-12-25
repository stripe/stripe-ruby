# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Payments
      # An OffSessionPayment allows you to create your own payment flow for recurring and unscheduled payments. In a single API request, you can
      # initiate a payment and leverage Stripe's AI-powered [Smart Retries](https://docs.stripe.com/payments/off-session-payments/smart-retries)
      # to choose the best times to retry failures to increase the chance of a successful payment.
      # To properly interface with OffSessionPayments, we recommend setting up an event destination to listen to webhook notifications, as the
      # OffSessionPayment will transition through its lifecycle asynchronously.
      # Related guide: [Off-Session Payments API](https://docs.stripe.com/payments/off-session-payments).
      class OffSessionPayment < APIResource
        class AmountDetails < ::Stripe::StripeObject
          class Error < ::Stripe::StripeObject
            # The code of the error that occurred when validating the current amount details.
            sig { returns(T.nilable(String)) }
            def code; end
            # A message providing more details about the error.
            sig { returns(T.nilable(String)) }
            def message; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class LineItem < ::Stripe::StripeObject
            class Tax < ::Stripe::StripeObject
              # Total portion of the amount that is for tax.
              sig { returns(T.nilable(Integer)) }
              def total_tax_amount; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The amount an item was discounted for. Positive integer.
            sig { returns(T.nilable(Integer)) }
            def discount_amount; end
            # Unique identifier of the product. At most 12 characters long.
            sig { returns(T.nilable(String)) }
            def product_code; end
            # Name of the product. At most 100 characters long.
            sig { returns(String) }
            def product_name; end
            # Number of items of the product. Positive integer.
            sig { returns(Integer) }
            def quantity; end
            # Contains information about the tax on the item.
            sig { returns(T.nilable(Tax)) }
            def tax; end
            # Cost of the product. Non-negative integer.
            sig { returns(Integer) }
            def unit_cost; end
            # Unit of measure for the product. At most 12 characters long.
            sig { returns(T.nilable(String)) }
            def unit_of_measure; end
            def self.inner_class_types
              @inner_class_types = {tax: Tax}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Shipping < ::Stripe::StripeObject
            # Portion of the amount that is for shipping.
            sig { returns(T.nilable(Integer)) }
            def amount; end
            # The postal code that represents the shipping source.
            sig { returns(T.nilable(String)) }
            def from_postal_code; end
            # The postal code that represents the shipping destination.
            sig { returns(T.nilable(String)) }
            def to_postal_code; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Tax < ::Stripe::StripeObject
            # Total portion of the amount that is for tax.
            sig { returns(T.nilable(Integer)) }
            def total_tax_amount; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The amount the total transaction was discounted for.
          sig { returns(T.nilable(Integer)) }
          def discount_amount; end
          # Contains information about the error that occurred when validating the current amount details.
          # This field populates when the amount details has a validation error that wasn't enforced because the [enforce_arithmetic_validation](https://docs.corp.stripe.com/api/payment_intents/create#create_payment_intent-amount_details-enforce_arithmetic_validation) parameter was set to `false`.
          sig { returns(T.nilable(Error)) }
          def error; end
          # A list of line items, each containing information about a product in the PaymentIntent. There is a maximum of 100 line items.
          sig { returns(T::Array[LineItem]) }
          def line_items; end
          # Contains information about the shipping portion of the amount.
          sig { returns(T.nilable(Shipping)) }
          def shipping; end
          # Contains information about the tax portion of the amount.
          sig { returns(T.nilable(Tax)) }
          def tax; end
          def self.inner_class_types
            @inner_class_types = {error: Error, line_items: LineItem, shipping: Shipping, tax: Tax}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class AutomaticTax < ::Stripe::StripeObject
          class Liability < ::Stripe::StripeObject
            # The type of account liable for tax.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Whether automatic tax calculation is enabled for this OffSessionPayment.
          sig { returns(T::Boolean) }
          def enabled; end
          # The account liable for tax. Null when automatic tax is disabled; otherwise,
          # an object with type set to `self`, indicating the account making the API request.
          sig { returns(T.nilable(Liability)) }
          def liability; end
          def self.inner_class_types
            @inner_class_types = {liability: Liability}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Item < ::Stripe::StripeObject
          class OneTimePrice < ::Stripe::StripeObject
            class Item < ::Stripe::StripeObject
              # An opaque key for this Price entry, unique within the Off-Session Payment.
              sig { returns(String) }
              def key; end
              # The ID of the resolved one-time Price.
              sig { returns(String) }
              def price; end
              # Quantity of this price in the item group.
              sig { returns(Integer) }
              def quantity; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # A description of this item group.
            sig { returns(T.nilable(String)) }
            def description; end
            # The resolved price IDs and quantities in their original order.
            sig { returns(T::Array[Item]) }
            def items; end
            # Additional information about this item group.
            sig { returns(T.nilable(T::Hash[String, String])) }
            def metadata; end
            def self.inner_class_types
              @inner_class_types = {items: Item}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The persisted one-time prices in this item group.
          sig { returns(OneTimePrice) }
          def one_time_price; end
          # The type of item. Currently, only `one_time_price` is supported.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {one_time_price: OneTimePrice}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class LatestPaymentAttemptRecordDetails < ::Stripe::StripeObject
          class FailureDetails < ::Stripe::StripeObject
            # Code for the failure.
            sig { returns(T.nilable(String)) }
            def code; end
            # Message describing the failure.
            sig { returns(T.nilable(String)) }
            def message; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class PaymentMethodDetails < ::Stripe::StripeObject
            class Card < ::Stripe::StripeObject
              # Authorization code returned by the card network.
              sig { returns(T.nilable(String)) }
              def authorization_code; end
              # Stripe decline code for the latest payment attempt.
              sig { returns(T.nilable(String)) }
              def decline_code; end
              # Advice code returned by the card network.
              sig { returns(T.nilable(String)) }
              def network_advice_code; end
              # Decline code returned by the card network.
              sig { returns(T.nilable(String)) }
              def network_decline_code; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details about the card used for the latest payment attempt.
            sig { returns(T.nilable(Card)) }
            def card; end
            def self.inner_class_types
              @inner_class_types = {card: Card}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class ProcessorDetails < ::Stripe::StripeObject
            class Stripe < ::Stripe::StripeObject
              # ID of the Charge created for the latest payment attempt.
              sig { returns(T.nilable(String)) }
              def charge; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details about Stripe as the processor.
            sig { returns(T.nilable(Stripe)) }
            def stripe; end
            def self.inner_class_types
              @inner_class_types = {stripe: Stripe}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about the failure for the latest payment attempt.
          sig { returns(T.nilable(FailureDetails)) }
          def failure_details; end
          # Details about the payment method for the latest payment attempt.
          sig { returns(T.nilable(PaymentMethodDetails)) }
          def payment_method_details; end
          # Details about the processor for the latest payment attempt.
          sig { returns(T.nilable(ProcessorDetails)) }
          def processor_details; end
          def self.inner_class_types
            @inner_class_types = {
              failure_details: FailureDetails,
              payment_method_details: PaymentMethodDetails,
              processor_details: ProcessorDetails,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class PaymentDetails < ::Stripe::StripeObject
          # A unique value to identify the customer. This field is applicable only for card payments. For card payments, this field is truncated to 25 alphanumeric characters, excluding spaces, before being sent to card networks.
          sig { returns(T.nilable(String)) }
          def customer_reference; end
          # A unique value assigned by the business to identify the transaction. Required for L2 and L3 rates.
          # For Cards, this field is truncated to 25 alphanumeric characters, excluding spaces, before being sent to card networks.
          sig { returns(T.nilable(String)) }
          def order_reference; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class PaymentsOrchestration < ::Stripe::StripeObject
          # True when you want to enable payments orchestration for this off-session payment. False otherwise.
          sig { returns(T::Boolean) }
          def enabled; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class PresentmentDetails < ::Stripe::StripeObject
          # Three-letter ISO currency code configured on the associated FuturePaymentContext, in lowercase, for example, cad.
          sig { returns(String) }
          def presentment_currency; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Retries < ::Stripe::StripeObject
          # Number of authorization attempts so far.
          sig { returns(Integer) }
          def attempts; end
          # Whether Stripe retries this payment if an attempt fails, following the retry settings in your Dashboard. If `false`, the payment fails after a single unsuccessful attempt.
          sig { returns(T::Boolean) }
          def enabled; end
          # The pre-configured retry policy to use for the payment.
          sig { returns(T.nilable(String)) }
          def retry_policy; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TotalDetails < ::Stripe::StripeObject
          # The subtotal of the items, including any inclusive tax and excluding exclusive tax.
          sig { returns(::Stripe::V2::Amount) }
          def amount_subtotal; end
          # The calculated tax amount, including zero. Null when automatic tax was disabled.
          sig { returns(T.nilable(::Stripe::V2::Amount)) }
          def amount_tax; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TransferData < ::Stripe::StripeObject
          # The amount transferred to the destination account. This transfer will occur
          # automatically after the payment succeeds. If no amount is specified, by default
          # the entire payment amount is transferred to the destination account. The amount
          # must be less than or equal to the
          # [amount_requested](https://docs.stripe.com/api/v2/off-session-payments/object?api-version=2025-05-28.preview#v2_off_session_payment_object-amount_requested),
          # and must be a positive integer representing how much to transfer in the smallest
          # currency unit (e.g., 100 cents to charge $1.00).
          sig { returns(T.nilable(Integer)) }
          def amount; end
          # The account (if any) that the payment is attributed to for tax reporting, and
          # where funds from the payment are transferred to after payment success.
          sig { returns(String) }
          def destination; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Provides industry-specific information about the amount.
        sig { returns(T.nilable(AmountDetails)) }
        def amount_details; end
        # The total amount to collect, including tax when applicable.
        sig { returns(::Stripe::V2::Amount) }
        def amount_total; end
        # The application associated with this OffSessionPayment.
        sig { returns(T.nilable(String)) }
        def application; end
        # The amount of the application fee requested to be applied to the payment.
        sig { returns(T.nilable(::Stripe::V2::Amount)) }
        def application_fee_amount_requested; end
        # Details about automatic tax calculation.
        sig { returns(T.nilable(AutomaticTax)) }
        def automatic_tax; end
        # Creation time of the OffSessionPayment. Represented as a RFC 3339 date & time UTC
        # value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        sig { returns(String) }
        def created; end
        # Three-letter ISO currency code, in lowercase.
        sig { returns(String) }
        def currency; end
        # ID of the Customer to which this OffSessionPayment belongs, if one exists.
        sig { returns(T.nilable(String)) }
        def customer; end
        # ID of the Account representing the customer to which this OffSessionPayment belongs, if one exists.
        sig { returns(T.nilable(String)) }
        def customer_account; end
        # An arbitrary string attached to the object. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        # The reason why the OffSessionPayment failed.
        sig { returns(T.nilable(String)) }
        def failure_reason; end
        # ID of the FuturePaymentContext associated with this OffSessionPayment, if one exists.
        sig { returns(T.nilable(String)) }
        def future_payment_context; end
        # Unique identifier for the object.
        sig { returns(String) }
        def id; end
        # The persisted item groups for this OffSessionPayment, in their original order. Null for raw-amount payments.
        sig { returns(T.nilable(T::Array[Item])) }
        def items; end
        # Payment attempt record for the latest attempt, if one exists.
        sig { returns(T.nilable(String)) }
        def latest_payment_attempt_record; end
        # Details from the latest Payment Attempt Record, if one exists.
        sig { returns(T.nilable(LatestPaymentAttemptRecordDetails)) }
        def latest_payment_attempt_record_details; end
        # Has the value true if the object exists in live mode or the value false if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can
        # attach to an object. This can be useful for storing additional information about
        # the object in a structured format. Learn more about
        # [storing information in metadata](https://docs.stripe.com/payments/payment-intents#storing-information-in-metadata).
        sig { returns(T::Hash[String, String]) }
        def metadata; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The account (if any) for which the funds of the OffSessionPayment are intended.
        sig { returns(T.nilable(String)) }
        def on_behalf_of; end
        # Provides industry-specific information about the payment.
        sig { returns(T.nilable(PaymentDetails)) }
        def payment_details; end
        # ID of the payment method used in this OffSessionPayment.
        sig { returns(String) }
        def payment_method; end
        # Payment record associated with the OffSessionPayment.
        sig { returns(T.nilable(String)) }
        def payment_record; end
        # Details about the payments orchestration configuration.
        sig { returns(PaymentsOrchestration) }
        def payments_orchestration; end
        # Presentment currency configured on the associated FuturePaymentContext, available regardless of payment progress. Null when the context has no Adaptive Pricing configuration.
        sig { returns(T.nilable(PresentmentDetails)) }
        def presentment_details; end
        # Retry configuration and attempts for this OffSessionPayment.
        sig { returns(Retries) }
        def retries; end
        # Text that appears on the customer's statement as the statement descriptor for a
        # non-card charge. This value overrides the account's default statement descriptor.
        # For information about requirements, including the 22-character limit, see the
        # [Statement Descriptor docs](https://docs.stripe.com/get-started/account/statement-descriptors).
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        # Provides information about a card charge. Concatenated to the account's
        # [statement descriptor prefix](https://docs.stripe.com/get-started/account/statement-descriptors#static)
        # to form the complete statement descriptor that appears on the customer's statement.
        sig { returns(T.nilable(String)) }
        def statement_descriptor_suffix; end
        # Status of this OffSessionPayment, one of `pending_initial_attempt`, `pending_retry`,
        # `processing`, `failed`, `canceled`, `succeeded`, or `paused`.
        sig { returns(String) }
        def status; end
        # Provides a way to schedule deferred payments for cards and debits, in YYYY-MM-DD format.
        sig { returns(T.nilable(String)) }
        def target_date; end
        # Test clock that can be used to advance the retry attempts in a sandbox.
        sig { returns(T.nilable(String)) }
        def test_clock; end
        # Subtotal and tax for an itemized OffSessionPayment. Null for raw-amount payments.
        sig { returns(T.nilable(TotalDetails)) }
        def total_details; end
        # The data that automatically creates a Transfer after the payment finalizes. Learn more about the use case for [connected accounts](https://docs.stripe.com/payments/connected-accounts).
        sig { returns(T.nilable(TransferData)) }
        def transfer_data; end
      end
    end
  end
end