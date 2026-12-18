# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      # A contract is a sales agreement between you and a customer. It records what the customer buys, the price they agreed
      # to pay, and how long the agreement lasts.
      # You describe the agreement with terms. Each term is one part of the deal. For example, a recurring price term can
      # bill 50 seats at $20 per seat each month, a scheduled fee term can bill a $5,000 setup fee in two payments, and a
      # pricing override term can give 20% off the seats for the first three months.
      # A contract starts in `draft` status, where you can review and change it without billing the customer. When you
      # activate it, the status changes to `active` and billing starts. The contract becomes `ended` when nothing is left to
      # bill, or `canceled` if you cancel it first.
      class Contract < APIResource
        class BillingCycleAnchor < ::Stripe::StripeObject
          # The anchor time. Recurring prices bill at this time of day, on the same day of each interval. For example, a monthly
          # price with an anchor on the 15th bills on the 15th of each month.
          sig { returns(String) }
          def timestamp; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class BillingSettings < ::Stripe::StripeObject
          class InvoiceTimeUntilDue < ::Stripe::StripeObject
            # The unit of time: `day`, `week`, `month`, or `year`.
            sig { returns(String) }
            def interval; end
            # The number of units. For example, `30` with an `interval` of `day` is 30 days.
            sig { returns(Integer) }
            def interval_count; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Tax < ::Stripe::StripeObject
            # How Stripe calculates tax. With `automatic`, Stripe Tax calculates tax automatically based on the customer's
            # information.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # How Stripe collects payment. With `charge_automatically`, Stripe charges the customer's payment method. With
          # `send_invoice`, Stripe emails the invoice and the customer pays it by the due date.
          sig { returns(String) }
          def collection_method; end
          # The ID of the payment method that Stripe charges for the contract's invoices, for example `pm_123`. This is the
          # contract's own payment method, or the customer's default payment method if the contract doesn't set one. Empty if
          # neither is set.
          sig { returns(T.nilable(String)) }
          def default_payment_method; end
          # How long the customer has to pay an invoice before it's past due. For example, `{interval: "day", interval_count:
          # 30}` gives the customer 30 days. Applies when `collection_method` is `send_invoice`.
          sig { returns(T.nilable(InvoiceTimeUntilDue)) }
          def invoice_time_until_due; end
          # The ID of the payment method configuration that controls which payment methods the customer can use to pay
          # invoices, for example `pmc_123`. This is the contract's own configuration, or the one that the contract inherits
          # from the customer or your account.
          sig { returns(T.nilable(String)) }
          def payment_method_configuration; end
          # How Stripe calculates tax on the contract's invoices.
          sig { returns(T.nilable(Tax)) }
          def tax; end
          def self.inner_class_types
            @inner_class_types = {invoice_time_until_due: InvoiceTimeUntilDue, tax: Tax}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Cancellation < ::Stripe::StripeObject
          class EffectiveAt < ::Stripe::StripeObject
            # The effective timestamp.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class RequestedAt < ::Stripe::StripeObject
            # The requested timestamp.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Cancellation comment supplied by the user.
          sig { returns(T.nilable(String)) }
          def comment; end
          # When cancellation takes effect.
          sig { returns(T.nilable(EffectiveAt)) }
          def effective_at; end
          # Feedback supplied by the user.
          sig { returns(T.nilable(String)) }
          def feedback; end
          # Why the contract was canceled or scheduled for cancellation.
          sig { returns(T.nilable(String)) }
          def reason; end
          # When cancellation was requested.
          sig { returns(T.nilable(RequestedAt)) }
          def requested_at; end
          def self.inner_class_types
            @inner_class_types = {effective_at: EffectiveAt, requested_at: RequestedAt}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CollectionStatusTransitions < ::Stripe::StripeObject
          # Time at which `collection_status` last changed to `blocked`, meaning that Stripe couldn't finalize an invoice, so
          # payment collection required a manual action.
          sig { returns(T.nilable(String)) }
          def blocked_at; end
          # Time at which `collection_status` last changed to `current`, meaning that the customer paid all invoices that were
          # due.
          sig { returns(T.nilable(String)) }
          def current_at; end
          # Time at which `collection_status` last changed to `past_due`, meaning that an invoice remained unpaid after a
          # failed payment attempt or after its due date.
          sig { returns(T.nilable(String)) }
          def past_due_at; end
          # Time at which `collection_status` last changed to `unpaid`, meaning that all attempts to collect an invoice failed.
          sig { returns(T.nilable(String)) }
          def unpaid_at; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class StatusTransitions < ::Stripe::StripeObject
          # Time at which the contract was activated and started billing. Empty while the contract is a `draft`.
          sig { returns(T.nilable(String)) }
          def activated_at; end
          # Time at which the contract was canceled. Empty if the contract isn't canceled.
          sig { returns(T.nilable(String)) }
          def canceled_at; end
          # Time at which the contract ended because nothing was left to bill. Empty if the contract hasn't ended.
          sig { returns(T.nilable(String)) }
          def ended_at; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The reference time that sets the billing times of the contract's recurring prices. For example, a monthly price with
        # an anchor on the 15th bills on the 15th of each month. If this is empty, each recurring price term anchors to its
        # own start time.
        sig { returns(T.nilable(BillingCycleAnchor)) }
        def billing_cycle_anchor; end
        # How Stripe creates and collects the contract's invoices, such as the payment method and the tax settings.
        sig { returns(T.nilable(BillingSettings)) }
        def billing_settings; end
        # Details around the contract's cancellation, if applicable.
        sig { returns(Cancellation) }
        def cancellation; end
        # Whether the customer is up to date with payments for the contract's invoices.
        sig { returns(String) }
        def collection_status; end
        # The times at which `collection_status` last changed to each value.
        sig { returns(CollectionStatusTransitions) }
        def collection_status_transitions; end
        # Your own reference number for the contract, for example `C-2026-0001`. It's unique among your `draft` and `active`
        # contracts.
        sig { returns(String) }
        def contract_number; end
        # Time at which the contract was created.
        sig { returns(String) }
        def created; end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase, for example
        # `usd`. All prices and amounts on the contract use this currency.
        sig { returns(String) }
        def currency; end
        # The ID of the contract's customer, for example `cus_123`.
        sig { returns(String) }
        def customer; end
        # Unique identifier for the contract, for example `cntrct_123`.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The lifecycle status of the contract: `draft`, `active`, `ended`, or `canceled`. Stripe bills the customer only
        # while the contract is `active`.
        sig { returns(String) }
        def status; end
        # The times at which the contract changed status, for example when it was activated.
        sig { returns(T.nilable(StatusTransitions)) }
        def status_transitions; end
        # The terms of the contract. Each term is one part of the agreement, such as a recurring price or a pricing override.
        # Present only when you include `terms` in the `include` parameter. If the contract has more terms than the response
        # contains, use the List contract terms endpoint to get all terms.
        sig { returns(T.nilable(::Stripe::V2::ListObject)) }
        def terms; end
        # The test clock this contract's customer is attached to, if any.
        sig { returns(T.nilable(String)) }
        def test_clock; end
      end
    end
  end
end