# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # Invoice Items represent the component lines of an [invoice](https://docs.stripe.com/api/invoices). When you create an invoice item with an `invoice` field, it is attached to the specified invoice and included as [an invoice line item](https://docs.stripe.com/api/invoices/line_item) within [invoice.lines](https://docs.stripe.com/api/invoices/object#invoice_object-lines).
  #
  # Invoice Items can be created before you are ready to actually send the invoice. This can be particularly useful when combined
  # with a [subscription](https://docs.stripe.com/api/subscriptions). Sometimes you want to add a charge or credit to a customer, but actually charge
  # or credit the customer's card only at the end of a regular billing cycle. This is useful for combining several charges
  # (to minimize per-transaction fees), or for having Stripe tabulate your usage-based billing totals.
  #
  # Related guides: [Integrate with the Invoicing API](https://docs.stripe.com/invoicing/integration), [Subscription Invoices](https://docs.stripe.com/billing/invoices/subscription#adding-upcoming-invoice-items).
  class InvoiceItem < APIResource
    class InvoicingRule < ::Stripe::StripeObject
      # The type of invoicing rule.
      sig { returns(String) }
      def type; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class ManagedPayments < ::Stripe::StripeObject
      # Set to `true` to enable [Managed Payments](https://docs.stripe.com/payments/managed-payments), Stripe's merchant of record solution, for this session.
      sig { returns(T::Boolean) }
      def enabled; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Parent < ::Stripe::StripeObject
      class ContractDetails < ::Stripe::StripeObject
        class Term < ::Stripe::StripeObject
          # Whether the term supplies the source price or an applied override.
          sig { returns(String) }
          def role; end
          # The contract term applied to this item.
          sig { returns(String) }
          def term; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The contract that generated this invoice item
        sig { returns(String) }
        def contract; end
        # The saved source term followed by applied override terms, or null when references were not recorded.
        sig { returns(T.nilable(T::Array[Term])) }
        def terms; end
        def self.inner_class_types
          @inner_class_types = {terms: Term}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PricingPlanSubscriptionDetails < ::Stripe::StripeObject
        # The pricing plan subscription that manages this charge
        sig { returns(String) }
        def pricing_plan_subscription; end
        # The pricing plan version at the time this charge was generated
        sig { returns(String) }
        def pricing_plan_version; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class RateCardSubscriptionDetails < ::Stripe::StripeObject
        # The rate card subscription that generated this invoice item
        sig { returns(String) }
        def rate_card_subscription; end
        # The rate card version that generated this invoice item
        sig { returns(String) }
        def rate_card_version; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ScheduleDetails < ::Stripe::StripeObject
        # The subscription schedule that generated this invoice item
        sig { returns(String) }
        def schedule; end
        # The subscription associated with this schedule
        sig { returns(T.nilable(String)) }
        def subscription; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SubscriptionDetails < ::Stripe::StripeObject
        # The subscription that generated this invoice item
        sig { returns(String) }
        def subscription; end
        # The subscription item that generated this invoice item
        sig { returns(T.nilable(String)) }
        def subscription_item; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Details about the contract that generated this invoice item
      sig { returns(T.nilable(ContractDetails)) }
      def contract_details; end
      # Details about the pricing plan subscription that generated this invoice item
      sig { returns(T.nilable(PricingPlanSubscriptionDetails)) }
      def pricing_plan_subscription_details; end
      # Details about the rate card subscription that generated this invoice item
      sig { returns(T.nilable(RateCardSubscriptionDetails)) }
      def rate_card_subscription_details; end
      # Details about the subscription schedule that generated this invoice item
      sig { returns(T.nilable(ScheduleDetails)) }
      def schedule_details; end
      # Details about the subscription that generated this invoice item
      sig { returns(T.nilable(SubscriptionDetails)) }
      def subscription_details; end
      # The type of parent that generated this invoice item
      sig { returns(String) }
      def type; end
      def self.inner_class_types
        @inner_class_types = {
          contract_details: ContractDetails,
          pricing_plan_subscription_details: PricingPlanSubscriptionDetails,
          rate_card_subscription_details: RateCardSubscriptionDetails,
          schedule_details: ScheduleDetails,
          subscription_details: SubscriptionDetails,
        }
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Period < ::Stripe::StripeObject
      # The end of the period, which must be greater than or equal to the start. This value is inclusive.
      sig { returns(Integer) }
      def end; end
      # The start of the period. This value is inclusive.
      sig { returns(Integer) }
      def start; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Pricing < ::Stripe::StripeObject
      class LicenseFeeDetails < ::Stripe::StripeObject
        # The ID of the license fee this item is associated with
        sig { returns(String) }
        def license_fee; end
        # The version of the license fee this item is associated with
        sig { returns(String) }
        def license_fee_version; end
        # The ID of the licensed item this item is associated with
        sig { returns(String) }
        def licensed_item; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PriceDetails < ::Stripe::StripeObject
        # The ID of the price this item is associated with.
        sig { returns(T.any(String, ::Stripe::Price)) }
        def price; end
        # The ID of the product this item is associated with.
        sig { returns(String) }
        def product; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class RateCardCustomPricingUnitOverageRateDetails < ::Stripe::StripeObject
        # The ID of the custom pricing unit this item is associated with
        sig { returns(String) }
        def custom_pricing_unit; end
        # The ID of the custom pricing unit overage rate this item is associated with
        sig { returns(String) }
        def custom_pricing_unit_overage_rate; end
        # The ID of the one-time item this custom pricing unit overage rate is associated with
        sig { returns(String) }
        def one_time_item; end
        # The ID of the rate card this item is associated with
        sig { returns(String) }
        def rate_card; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class RateCardRateDetails < ::Stripe::StripeObject
        # The ID of billable item this item is associated with
        sig { returns(String) }
        def metered_item; end
        # The ID of the rate card this item is associated with
        sig { returns(String) }
        def rate_card; end
        # The ID of the rate card rate this item is associated with
        sig { returns(String) }
        def rate_card_rate; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field license_fee_details
      sig { returns(T.nilable(LicenseFeeDetails)) }
      def license_fee_details; end
      # Attribute for field price_details
      sig { returns(T.nilable(PriceDetails)) }
      def price_details; end
      # Attribute for field rate_card_custom_pricing_unit_overage_rate_details
      sig { returns(T.nilable(RateCardCustomPricingUnitOverageRateDetails)) }
      def rate_card_custom_pricing_unit_overage_rate_details; end
      # Attribute for field rate_card_rate_details
      sig { returns(T.nilable(RateCardRateDetails)) }
      def rate_card_rate_details; end
      # The type of the pricing details.
      sig { returns(String) }
      def type; end
      # The unit amount (in the `currency` specified) of the item which contains a decimal value with at most 12 decimal places.
      sig { returns(T.nilable(BigDecimal)) }
      def unit_amount_decimal; end
      def self.inner_class_types
        @inner_class_types = {
          license_fee_details: LicenseFeeDetails,
          price_details: PriceDetails,
          rate_card_custom_pricing_unit_overage_rate_details: RateCardCustomPricingUnitOverageRateDetails,
          rate_card_rate_details: RateCardRateDetails,
        }
      end
      def self.field_remappings
        @field_remappings = {}
      end
      def self.field_encodings
        @field_encodings = {unit_amount_decimal: {kind: :nullable, inner: :decimal_string}}
      end
    end
    class ProrationDetails < ::Stripe::StripeObject
      class CreditedItems < ::Stripe::StripeObject
        class InvoiceLineItemDetails < ::Stripe::StripeObject
          # The invoice id for the debited line item(s).
          sig { returns(String) }
          def invoice; end
          # IDs of the debited invoice line item(s) on the invoice that correspond to the credit proration.
          sig { returns(T::Array[String]) }
          def invoice_line_items; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # When `type` is `invoice_item`, the invoice item id for the debited invoice item corresponding to this credit proration.
        sig { returns(T.nilable(String)) }
        def invoice_item; end
        # Attribute for field invoice_line_item_details
        sig { returns(T.nilable(InvoiceLineItemDetails)) }
        def invoice_line_item_details; end
        # Whether the credit references a pending invoice item or one or more invoice line items on an invoice.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {invoice_line_item_details: InvoiceLineItemDetails}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class DiscountAmount < ::Stripe::StripeObject
        # The amount, in cents (or local equivalent), of the discount.
        sig { returns(Integer) }
        def amount; end
        # The discount that was applied to get this discount amount.
        sig { returns(T.any(String, ::Stripe::Discount)) }
        def discount; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # For a credit proration, links to the debit that the credit applies to. The reference is to an invoice item if the debit was pending when the credit was created, and to invoice line items if the debit was already invoiced.
      sig { returns(T.nilable(CreditedItems)) }
      def credited_items; end
      # Discount amounts applied when the proration was created. This field is only populated for prorations created from subscriptions with `billing_mode=flexible`.
      sig { returns(T::Array[DiscountAmount]) }
      def discount_amounts; end
      def self.inner_class_types
        @inner_class_types = {credited_items: CreditedItems, discount_amounts: DiscountAmount}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Amount (in the `currency` specified) of the invoice item. This should always be equal to `unit_amount * quantity`.
    sig { returns(Integer) }
    def amount; end
    # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
    sig { returns(String) }
    def currency; end
    # The ID of the customer to bill for this invoice item.
    sig { returns(T.any(String, ::Stripe::Customer)) }
    def customer; end
    # The ID of the account to bill for this invoice item.
    sig { returns(T.nilable(String)) }
    def customer_account; end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def date; end
    # Always true for a deleted object
    sig { returns(T.nilable(T::Boolean)) }
    def deleted; end
    # An arbitrary string attached to the object. Often useful for displaying to users.
    sig { returns(T.nilable(String)) }
    def description; end
    # If true, discounts will apply to this invoice item. Always false for prorations.
    sig { returns(T::Boolean) }
    def discountable; end
    # The discounts which apply to the invoice item. Item discounts are applied before invoice discounts. Use `expand[]=discounts` to expand each discount.
    sig { returns(T.nilable(T::Array[T.any(String, ::Stripe::Discount)])) }
    def discounts; end
    # Array of field names that can't be modified. Attempting to update a frozen field returns an error.
    sig { returns(T.nilable(T::Array[String])) }
    def frozen_fields; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # The ID of the invoice this invoice item belongs to.
    sig { returns(T.nilable(T.any(String, ::Stripe::Invoice))) }
    def invoice; end
    # The rules that control when this invoice item is eligible for invoicing. All rules must be satisfied for the item to be invoiced.
    sig { returns(T.nilable(T::Array[InvoicingRule])) }
    def invoicing_rules; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # Attribute for field managed_payments
    sig { returns(T.nilable(ManagedPayments)) }
    def managed_payments; end
    # The margins which apply to the invoice item. When set, the `default_margins` on the invoice do not apply to this invoice item.
    sig { returns(T.nilable(T::Array[T.any(String, ::Stripe::Margin)])) }
    def margins; end
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
    sig { returns(T.nilable(T::Hash[String, String])) }
    def metadata; end
    # The amount after discounts, but before credits and taxes. This field is `null` for `discountable=true` items.
    sig { returns(T.nilable(Integer)) }
    def net_amount; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # The parent that generated this invoice item.
    sig { returns(T.nilable(Parent)) }
    def parent; end
    # Attribute for field period
    sig { returns(Period) }
    def period; end
    # The pricing information of the invoice item.
    sig { returns(T.nilable(Pricing)) }
    def pricing; end
    # Whether the invoice item was created automatically as a proration adjustment when the customer switched plans.
    sig { returns(T::Boolean) }
    def proration; end
    # Attribute for field proration_details
    sig { returns(T.nilable(ProrationDetails)) }
    def proration_details; end
    # Quantity of units for the invoice item in integer format, with any decimal precision truncated. For the item's full-precision decimal quantity, use `quantity_decimal`. This field will be deprecated in favor of `quantity_decimal` in a future version. If the invoice item is a proration, the quantity of the subscription that the proration was computed for.
    sig { returns(Integer) }
    def quantity; end
    # Non-negative decimal with at most 12 decimal places. The quantity of units for the invoice item.
    sig { returns(BigDecimal) }
    def quantity_decimal; end
    # The tax rates which apply to the invoice item. When set, the `default_tax_rates` on the invoice do not apply to this invoice item.
    sig { returns(T.nilable(T::Array[::Stripe::TaxRate])) }
    def tax_rates; end
    # ID of the test clock this invoice item belongs to.
    sig { returns(T.nilable(T.any(String, ::Stripe::TestHelpers::TestClock))) }
    def test_clock; end
    # Creates an item to be added to a draft invoice (up to 250 items per invoice). If no invoice is specified, the item will be on the next invoice created for the customer specified.
    sig {
      params(params: T.any(::Stripe::InvoiceItemCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceItem)
     }
    def self.create(params = {}, opts = {}); end

    # Deletes an invoice item, removing it from an invoice. Deleting invoice items is only possible when they're not attached to invoices, or if it's attached to a draft invoice.
    sig {
      params(invoiceitem: String, params: T.any(::Stripe::InvoiceItemDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceItem)
     }
    def self.delete(invoiceitem, params = {}, opts = {}); end

    # Deletes an invoice item, removing it from an invoice. Deleting invoice items is only possible when they're not attached to invoices, or if it's attached to a draft invoice.
    sig {
      params(params: T.any(::Stripe::InvoiceItemDeleteParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceItem)
     }
    def delete(params = {}, opts = {}); end

    # Returns a list of your invoice items. Invoice items are returned sorted by creation date, with the most recently created invoice items appearing first.
    sig {
      params(params: T.any(::Stripe::InvoiceItemListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
     }
    def self.list(params = {}, opts = {}); end

    # Updates the amount or description of an invoice item on an upcoming invoice. Updating an invoice item is only possible before the invoice it's attached to is closed.
    sig {
      params(invoiceitem: String, params: T.any(::Stripe::InvoiceItemUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceItem)
     }
    def self.update(invoiceitem, params = {}, opts = {}); end
  end
end