# File generated from our OpenAPI spec
# frozen_string_literal: true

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
        OBJECT_NAME = "v2.billing.contract"
        def self.object_name
          "v2.billing.contract"
        end

        class BillingCycleAnchor < ::Stripe::StripeObject
          # The anchor time. Recurring prices bill at this time of day, on the same day of each interval. For example, a monthly
          # price with an anchor on the 15th bills on the 15th of each month.
          attr_reader :timestamp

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
            attr_reader :interval
            # The number of units. For example, `30` with an `interval` of `day` is 30 days.
            attr_reader :interval_count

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
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # How Stripe collects payment. With `charge_automatically`, Stripe charges the customer's payment method. With
          # `send_invoice`, Stripe emails the invoice and the customer pays it by the due date.
          attr_reader :collection_method
          # The ID of the payment method that Stripe charges for the contract's invoices, for example `pm_123`. This is the
          # contract's own payment method, or the customer's default payment method if the contract doesn't set one. Empty if
          # neither is set.
          attr_reader :default_payment_method
          # How long the customer has to pay an invoice before it's past due. For example, `{interval: "day", interval_count:
          # 30}` gives the customer 30 days. Applies when `collection_method` is `send_invoice`.
          attr_reader :invoice_time_until_due
          # The ID of the payment method configuration that controls which payment methods the customer can use to pay
          # invoices, for example `pmc_123`. This is the contract's own configuration, or the one that the contract inherits
          # from the customer or your account.
          attr_reader :payment_method_configuration
          # How Stripe calculates tax on the contract's invoices.
          attr_reader :tax

          def self.inner_class_types
            @inner_class_types = { invoice_time_until_due: InvoiceTimeUntilDue, tax: Tax }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Cancellation < ::Stripe::StripeObject
          class EffectiveAt < ::Stripe::StripeObject
            # The effective timestamp.
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class RequestedAt < ::Stripe::StripeObject
            # The requested timestamp.
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Cancellation comment supplied by the user.
          attr_reader :comment
          # When cancellation takes effect.
          attr_reader :effective_at
          # Feedback supplied by the user.
          attr_reader :feedback
          # Why the contract was canceled or scheduled for cancellation.
          attr_reader :reason
          # When cancellation was requested.
          attr_reader :requested_at

          def self.inner_class_types
            @inner_class_types = { effective_at: EffectiveAt, requested_at: RequestedAt }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class CollectionStatusTransitions < ::Stripe::StripeObject
          # Time at which `collection_status` last changed to `blocked`, meaning that Stripe couldn't finalize an invoice, so
          # payment collection required a manual action.
          attr_reader :blocked_at
          # Time at which `collection_status` last changed to `current`, meaning that the customer paid all invoices that were
          # due.
          attr_reader :current_at
          # Time at which `collection_status` last changed to `past_due`, meaning that an invoice remained unpaid after a
          # failed payment attempt or after its due date.
          attr_reader :past_due_at
          # Time at which `collection_status` last changed to `unpaid`, meaning that all attempts to collect an invoice failed.
          attr_reader :unpaid_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class StatusTransitions < ::Stripe::StripeObject
          # Time at which the contract was activated and started billing. Empty while the contract is a `draft`.
          attr_reader :activated_at
          # Time at which the contract was canceled. Empty if the contract isn't canceled.
          attr_reader :canceled_at
          # Time at which the contract ended because nothing was left to bill. Empty if the contract hasn't ended.
          attr_reader :ended_at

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
        attr_reader :billing_cycle_anchor
        # How Stripe creates and collects the contract's invoices, such as the payment method and the tax settings.
        attr_reader :billing_settings
        # Details around the contract's cancellation, if applicable.
        attr_reader :cancellation
        # Whether the customer is up to date with payments for the contract's invoices.
        attr_reader :collection_status
        # The times at which `collection_status` last changed to each value.
        attr_reader :collection_status_transitions
        # Your own reference number for the contract, for example `C-2026-0001`. It's unique among your `draft` and `active`
        # contracts.
        attr_reader :contract_number
        # Time at which the contract was created.
        attr_reader :created
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase, for example
        # `usd`. All prices and amounts on the contract use this currency.
        attr_reader :currency
        # The ID of the contract's customer, for example `cus_123`.
        attr_reader :customer
        # Unique identifier for the contract, for example `cntrct_123`.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
        attr_reader :metadata
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # The lifecycle status of the contract: `draft`, `active`, `ended`, or `canceled`. Stripe bills the customer only
        # while the contract is `active`.
        attr_reader :status
        # The times at which the contract changed status, for example when it was activated.
        attr_reader :status_transitions
        # The terms of the contract. Each term is one part of the agreement, such as a recurring price or a pricing override.
        # Present only when you include `terms` in the `include` parameter. If the contract has more terms than the response
        # contains, use the List contract terms endpoint to get all terms.
        attr_reader :terms
        # The test clock this contract's customer is attached to, if any.
        attr_reader :test_clock

        def self.inner_class_types
          @inner_class_types = {
            billing_cycle_anchor: BillingCycleAnchor,
            billing_settings: BillingSettings,
            cancellation: Cancellation,
            collection_status_transitions: CollectionStatusTransitions,
            status_transitions: StatusTransitions,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
