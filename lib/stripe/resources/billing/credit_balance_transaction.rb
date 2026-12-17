# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Billing
    # A credit balance transaction is a resource representing a transaction (either a credit or a debit) against an existing credit grant.
    class CreditBalanceTransaction < APIResource
      extend Stripe::APIOperations::List

      OBJECT_NAME = "billing.credit_balance_transaction"
      def self.object_name
        "billing.credit_balance_transaction"
      end

      class Credit < ::Stripe::StripeObject
        class Amount < ::Stripe::StripeObject
          class CustomPricingUnit < ::Stripe::StripeObject
            class CustomPricingUnitDetails < ::Stripe::StripeObject
              # Time at which the object was created. Measured in seconds since the Unix epoch.
              attr_reader :created
              # The name of the custom pricing unit.
              attr_reader :display_name
              # Unique identifier for the object.
              attr_reader :id
              # A lookup key for the custom pricing unit.
              attr_reader :lookup_key
              # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
              attr_reader :metadata
              # The status of the custom pricing unit.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The custom pricing unit object.
            attr_reader :custom_pricing_unit_details
            # Unique identifier for the object.
            attr_reader :id
            # A positive integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = { custom_pricing_unit_details: CustomPricingUnitDetails }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { value: :decimal_string }
            end
          end

          class Monetary < ::Stripe::StripeObject
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
            attr_reader :currency
            # A non-negative integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The custom pricing unit amount.
          attr_reader :custom_pricing_unit
          # The monetary amount.
          attr_reader :monetary
          # The type of this amount. We currently only support `monetary` billing credits.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { custom_pricing_unit: CustomPricingUnit, monetary: Monetary }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              custom_pricing_unit: {
                kind: :nullable,
                inner: { kind: :object, fields: { value: :decimal_string } },
              },
            }
          end
        end

        class CreditsApplicationInvoiceVoided < ::Stripe::StripeObject
          # The invoice to which the reinstated billing credits were originally applied.
          attr_reader :invoice
          # The invoice line item to which the reinstated billing credits were originally applied.
          attr_reader :invoice_line_item

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field amount
        attr_reader :amount
        # Details of the invoice to which the reinstated credits were originally applied. Only present if `type` is `credits_application_invoice_voided`.
        attr_reader :credits_application_invoice_voided
        # The type of credit transaction.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = {
            amount: Amount,
            credits_application_invoice_voided: CreditsApplicationInvoiceVoided,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            amount: {
              kind: :object,
              fields: {
                custom_pricing_unit: {
                  kind: :nullable,
                  inner: { kind: :object, fields: { value: :decimal_string } },
                },
              },
            },
          }
        end
      end

      class Debit < ::Stripe::StripeObject
        class Amount < ::Stripe::StripeObject
          class CustomPricingUnit < ::Stripe::StripeObject
            class CustomPricingUnitDetails < ::Stripe::StripeObject
              # Time at which the object was created. Measured in seconds since the Unix epoch.
              attr_reader :created
              # The name of the custom pricing unit.
              attr_reader :display_name
              # Unique identifier for the object.
              attr_reader :id
              # A lookup key for the custom pricing unit.
              attr_reader :lookup_key
              # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
              attr_reader :metadata
              # The status of the custom pricing unit.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The custom pricing unit object.
            attr_reader :custom_pricing_unit_details
            # Unique identifier for the object.
            attr_reader :id
            # A positive integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = { custom_pricing_unit_details: CustomPricingUnitDetails }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { value: :decimal_string }
            end
          end

          class Monetary < ::Stripe::StripeObject
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
            attr_reader :currency
            # A non-negative integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The custom pricing unit amount.
          attr_reader :custom_pricing_unit
          # The monetary amount.
          attr_reader :monetary
          # The type of this amount. We currently only support `monetary` billing credits.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { custom_pricing_unit: CustomPricingUnit, monetary: Monetary }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              custom_pricing_unit: {
                kind: :nullable,
                inner: { kind: :object, fields: { value: :decimal_string } },
              },
            }
          end
        end

        class CreditsApplied < ::Stripe::StripeObject
          # The invoice to which the billing credits were applied.
          attr_reader :invoice
          # The invoice line item to which the billing credits were applied.
          attr_reader :invoice_line_item

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field amount
        attr_reader :amount
        # Details of how the billing credits were applied to an invoice. Only present if `type` is `credits_applied`.
        attr_reader :credits_applied
        # The type of debit transaction.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = { amount: Amount, credits_applied: CreditsApplied }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            amount: {
              kind: :object,
              fields: {
                custom_pricing_unit: {
                  kind: :nullable,
                  inner: { kind: :object, fields: { value: :decimal_string } },
                },
              },
            },
          }
        end
      end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Credit details for this credit balance transaction. Only present if type is `credit`.
      attr_reader :credit
      # The credit grant associated with this credit balance transaction.
      attr_reader :credit_grant
      # Debit details for this credit balance transaction. Only present if type is `debit`.
      attr_reader :debit
      # The effective time of this credit balance transaction.
      attr_reader :effective_at
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # ID of the test clock this credit balance transaction belongs to.
      attr_reader :test_clock
      # The type of credit balance transaction (credit or debit).
      attr_reader :type

      # Retrieve a list of credit balance transactions.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/billing/credit_balance_transactions",
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = { credit: Credit, debit: Debit }
      end

      def self.field_remappings
        @field_remappings = {}
      end

      def self.field_encodings
        @field_encodings = {
          credit: {
            kind: :nullable,
            inner: {
              kind: :object,
              fields: {
                amount: {
                  kind: :object,
                  fields: {
                    custom_pricing_unit: {
                      kind: :nullable,
                      inner: { kind: :object, fields: { value: :decimal_string } },
                    },
                  },
                },
              },
            },
          },
          debit: {
            kind: :nullable,
            inner: {
              kind: :object,
              fields: {
                amount: {
                  kind: :object,
                  fields: {
                    custom_pricing_unit: {
                      kind: :nullable,
                      inner: { kind: :object, fields: { value: :decimal_string } },
                    },
                  },
                },
              },
            },
          },
        }
      end
    end
  end
end
