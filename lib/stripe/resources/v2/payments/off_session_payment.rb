# File generated from our OpenAPI spec
# frozen_string_literal: true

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
        OBJECT_NAME = "v2.payments.off_session_payment"
        def self.object_name
          "v2.payments.off_session_payment"
        end

        class AmountDetails < ::Stripe::StripeObject
          class Error < ::Stripe::StripeObject
            # The code of the error that occurred when validating the current amount details.
            attr_reader :code
            # A message providing more details about the error.
            attr_reader :message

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
              attr_reader :total_tax_amount

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The amount an item was discounted for. Positive integer.
            attr_reader :discount_amount
            # Unique identifier of the product. At most 12 characters long.
            attr_reader :product_code
            # Name of the product. At most 100 characters long.
            attr_reader :product_name
            # Number of items of the product. Positive integer.
            attr_reader :quantity
            # Contains information about the tax on the item.
            attr_reader :tax
            # Cost of the product. Non-negative integer.
            attr_reader :unit_cost
            # Unit of measure for the product. At most 12 characters long.
            attr_reader :unit_of_measure

            def self.inner_class_types
              @inner_class_types = { tax: Tax }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Shipping < ::Stripe::StripeObject
            # Portion of the amount that is for shipping.
            attr_reader :amount
            # The postal code that represents the shipping source.
            attr_reader :from_postal_code
            # The postal code that represents the shipping destination.
            attr_reader :to_postal_code

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Tax < ::Stripe::StripeObject
            # Total portion of the amount that is for tax.
            attr_reader :total_tax_amount

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The amount the total transaction was discounted for.
          attr_reader :discount_amount
          # Contains information about the error that occurred when validating the current amount details.
          # This field populates when the amount details has a validation error that wasn't enforced because the [enforce_arithmetic_validation](https://docs.corp.stripe.com/api/payment_intents/create#create_payment_intent-amount_details-enforce_arithmetic_validation) parameter was set to `false`.
          attr_reader :error
          # A list of line items, each containing information about a product in the PaymentIntent. There is a maximum of 100 line items.
          attr_reader :line_items
          # Contains information about the shipping portion of the amount.
          attr_reader :shipping
          # Contains information about the tax portion of the amount.
          attr_reader :tax

          def self.inner_class_types
            @inner_class_types = { error: Error, line_items: LineItem, shipping: Shipping, tax: Tax }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class AutomaticTax < ::Stripe::StripeObject
          class Liability < ::Stripe::StripeObject
            # The type of account liable for tax.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Whether automatic tax calculation is enabled for this OffSessionPayment.
          attr_reader :enabled
          # The account liable for tax. Null when automatic tax is disabled; otherwise,
          # an object with type set to `self`, indicating the account making the API request.
          attr_reader :liability

          def self.inner_class_types
            @inner_class_types = { liability: Liability }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Item < ::Stripe::StripeObject
          class OneTimePrice < ::Stripe::StripeObject
            class Item < ::Stripe::StripeObject
              # An opaque key for this Price entry, unique within the Off-Session Payment.
              attr_reader :key
              # The ID of the resolved one-time Price.
              attr_reader :price
              # Quantity of this price in the item group.
              attr_reader :quantity

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # A description of this item group.
            attr_reader :description
            # The resolved price IDs and quantities in their original order.
            attr_reader :items
            # Additional information about this item group.
            attr_reader :metadata

            def self.inner_class_types
              @inner_class_types = { items: Item }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The persisted one-time prices in this item group.
          attr_reader :one_time_price
          # The type of item. Currently, only `one_time_price` is supported.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { one_time_price: OneTimePrice }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class LatestPaymentAttemptRecordDetails < ::Stripe::StripeObject
          class FailureDetails < ::Stripe::StripeObject
            # Code for the failure.
            attr_reader :code
            # Message describing the failure.
            attr_reader :message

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
              attr_reader :authorization_code
              # Stripe decline code for the latest payment attempt.
              attr_reader :decline_code
              # Advice code returned by the card network.
              attr_reader :network_advice_code
              # Decline code returned by the card network.
              attr_reader :network_decline_code

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details about the card used for the latest payment attempt.
            attr_reader :card

            def self.inner_class_types
              @inner_class_types = { card: Card }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class ProcessorDetails < ::Stripe::StripeObject
            class Stripe < ::Stripe::StripeObject
              # ID of the Charge created for the latest payment attempt.
              attr_reader :charge

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Details about Stripe as the processor.
            attr_reader :stripe

            def self.inner_class_types
              @inner_class_types = { stripe: Stripe }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about the failure for the latest payment attempt.
          attr_reader :failure_details
          # Details about the payment method for the latest payment attempt.
          attr_reader :payment_method_details
          # Details about the processor for the latest payment attempt.
          attr_reader :processor_details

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
          attr_reader :customer_reference
          # A unique value assigned by the business to identify the transaction. Required for L2 and L3 rates.
          # For Cards, this field is truncated to 25 alphanumeric characters, excluding spaces, before being sent to card networks.
          attr_reader :order_reference

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class PaymentsOrchestration < ::Stripe::StripeObject
          # True when you want to enable payments orchestration for this off-session payment. False otherwise.
          attr_reader :enabled

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class PresentmentDetails < ::Stripe::StripeObject
          # Three-letter ISO currency code configured on the associated FuturePaymentContext, in lowercase, for example, cad.
          attr_reader :presentment_currency

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Retries < ::Stripe::StripeObject
          # Number of authorization attempts so far.
          attr_reader :attempts
          # Whether Stripe retries this payment if an attempt fails, following the retry settings in your Dashboard. If `false`, the payment fails after a single unsuccessful attempt.
          attr_reader :enabled
          # The pre-configured retry policy to use for the payment.
          attr_reader :retry_policy

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class TotalDetails < ::Stripe::StripeObject
          # The subtotal of the items, including any inclusive tax and excluding exclusive tax.
          attr_reader :amount_subtotal
          # The calculated tax amount, including zero. Null when automatic tax was disabled.
          attr_reader :amount_tax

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
          attr_reader :amount
          # The account (if any) that the payment is attributed to for tax reporting, and
          # where funds from the payment are transferred to after payment success.
          attr_reader :destination

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Provides industry-specific information about the amount.
        attr_reader :amount_details
        # The total amount to collect, including tax when applicable.
        attr_reader :amount_total
        # The application associated with this OffSessionPayment.
        attr_reader :application
        # The amount of the application fee requested to be applied to the payment.
        attr_reader :application_fee_amount_requested
        # Details about automatic tax calculation.
        attr_reader :automatic_tax
        # Creation time of the OffSessionPayment. Represented as a RFC 3339 date & time UTC
        # value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        attr_reader :created
        # Three-letter ISO currency code, in lowercase.
        attr_reader :currency
        # ID of the Customer to which this OffSessionPayment belongs, if one exists.
        attr_reader :customer
        # ID of the Account representing the customer to which this OffSessionPayment belongs, if one exists.
        attr_reader :customer_account
        # An arbitrary string attached to the object. Often useful for displaying to users.
        attr_reader :description
        # The reason why the OffSessionPayment failed.
        attr_reader :failure_reason
        # ID of the FuturePaymentContext associated with this OffSessionPayment, if one exists.
        attr_reader :future_payment_context
        # Unique identifier for the object.
        attr_reader :id
        # The persisted item groups for this OffSessionPayment, in their original order. Null for raw-amount payments.
        attr_reader :items
        # Payment attempt record for the latest attempt, if one exists.
        attr_reader :latest_payment_attempt_record
        # Details from the latest Payment Attempt Record, if one exists.
        attr_reader :latest_payment_attempt_record_details
        # Has the value true if the object exists in live mode or the value false if the object exists in test mode.
        attr_reader :livemode
        # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can
        # attach to an object. This can be useful for storing additional information about
        # the object in a structured format. Learn more about
        # [storing information in metadata](https://docs.stripe.com/payments/payment-intents#storing-information-in-metadata).
        attr_reader :metadata
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # The account (if any) for which the funds of the OffSessionPayment are intended.
        attr_reader :on_behalf_of
        # Provides industry-specific information about the payment.
        attr_reader :payment_details
        # ID of the payment method used in this OffSessionPayment.
        attr_reader :payment_method
        # Payment record associated with the OffSessionPayment.
        attr_reader :payment_record
        # Details about the payments orchestration configuration.
        attr_reader :payments_orchestration
        # Presentment currency configured on the associated FuturePaymentContext, available regardless of payment progress. Null when the context has no Adaptive Pricing configuration.
        attr_reader :presentment_details
        # Retry configuration and attempts for this OffSessionPayment.
        attr_reader :retries
        # Text that appears on the customer's statement as the statement descriptor for a
        # non-card charge. This value overrides the account's default statement descriptor.
        # For information about requirements, including the 22-character limit, see the
        # [Statement Descriptor docs](https://docs.stripe.com/get-started/account/statement-descriptors).
        attr_reader :statement_descriptor
        # Provides information about a card charge. Concatenated to the account's
        # [statement descriptor prefix](https://docs.stripe.com/get-started/account/statement-descriptors#static)
        # to form the complete statement descriptor that appears on the customer's statement.
        attr_reader :statement_descriptor_suffix
        # Status of this OffSessionPayment, one of `pending_initial_attempt`, `pending_retry`,
        # `processing`, `failed`, `canceled`, `succeeded`, or `paused`.
        attr_reader :status
        # Provides a way to schedule deferred payments for cards and debits, in YYYY-MM-DD format.
        attr_reader :target_date
        # Test clock that can be used to advance the retry attempts in a sandbox.
        attr_reader :test_clock
        # Subtotal and tax for an itemized OffSessionPayment. Null for raw-amount payments.
        attr_reader :total_details
        # The data that automatically creates a Transfer after the payment finalizes. Learn more about the use case for [connected accounts](https://docs.stripe.com/payments/connected-accounts).
        attr_reader :transfer_data

        def self.inner_class_types
          @inner_class_types = {
            amount_details: AmountDetails,
            automatic_tax: AutomaticTax,
            items: Item,
            latest_payment_attempt_record_details: LatestPaymentAttemptRecordDetails,
            payment_details: PaymentDetails,
            payments_orchestration: PaymentsOrchestration,
            presentment_details: PresentmentDetails,
            retries: Retries,
            total_details: TotalDetails,
            transfer_data: TransferData,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
