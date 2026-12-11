# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      class ContractCreateParams < ::Stripe::RequestParams
        class BillingCycleAnchor < ::Stripe::RequestParams
          class Config < ::Stripe::RequestParams
            # The day of the month to bill on, from 1 to 31. In months with fewer days, Stripe bills on the last day of the
            # month. For example, `31` bills on February 28 in a non-leap year.
            sig { returns(Integer) }
            def day_of_month; end
            sig { params(_day_of_month: Integer).returns(Integer) }
            def day_of_month=(_day_of_month); end
            # The hour of the day to bill at, from 0 to 23, in UTC.
            sig { returns(T.nilable(Integer)) }
            def hour; end
            sig { params(_hour: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def hour=(_hour); end
            # The minute of the hour to bill at, from 0 to 59.
            sig { returns(T.nilable(Integer)) }
            def minute; end
            sig { params(_minute: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def minute=(_minute); end
            # The month of the year to bill on, from 1 (January) to 12 (December). Use this for yearly prices.
            sig { returns(T.nilable(Integer)) }
            def month_of_year; end
            sig { params(_month_of_year: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def month_of_year=(_month_of_year); end
            # The second of the minute to bill at, from 0 to 59.
            sig { returns(T.nilable(Integer)) }
            def second; end
            sig { params(_second: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def second=(_second); end
            sig {
              params(day_of_month: Integer, hour: T.nilable(Integer), minute: T.nilable(Integer), month_of_year: T.nilable(Integer), second: T.nilable(Integer)).void
             }
            def initialize(
              day_of_month: nil,
              hour: nil,
              minute: nil,
              month_of_year: nil,
              second: nil
            ); end
          end
          # Calendar values for the anchor, for example `{day_of_month: 1}` to bill on the first day of each month. Required
          # when `type` is `config`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor::Config))
           }
          def config; end
          sig {
            params(_config: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor::Config)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor::Config))
           }
          def config=(_config); end
          # The exact anchor time. It must be within one billing interval of the contract's start. Required when `type` is
          # `timestamp`.
          sig { returns(T.nilable(String)) }
          def timestamp; end
          sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
          def timestamp=(_timestamp); end
          # How you set the anchor: `timestamp` for an exact time, or `config` for calendar values.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          sig {
            params(config: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor::Config), timestamp: T.nilable(String), type: String).void
           }
          def initialize(config: nil, timestamp: nil, type: nil); end
        end
        class BillingSettings < ::Stripe::RequestParams
          class InvoiceTimeUntilDue < ::Stripe::RequestParams
            # The unit of time: `day`, `week`, `month`, or `year`.
            sig { returns(String) }
            def interval; end
            sig { params(_interval: String).returns(String) }
            def interval=(_interval); end
            # The number of units. For example, `30` with an `interval` of `day` is 30 days.
            sig { returns(Integer) }
            def interval_count; end
            sig { params(_interval_count: Integer).returns(Integer) }
            def interval_count=(_interval_count); end
            sig { params(interval: String, interval_count: Integer).void }
            def initialize(interval: nil, interval_count: nil); end
          end
          class Tax < ::Stripe::RequestParams
            # How Stripe calculates tax. Use `automatic` to let Stripe Tax calculate tax based on the customer's information.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig { params(type: String).void }
            def initialize(type: nil); end
          end
          # How Stripe collects payment. With `charge_automatically`, Stripe charges the customer's payment method, so the
          # contract or the customer must have a default payment method. With `send_invoice`, Stripe emails the invoice and the
          # customer pays it by the due date. Defaults to `charge_automatically`.
          sig { returns(T.nilable(String)) }
          def collection_method; end
          sig { params(_collection_method: T.nilable(String)).returns(T.nilable(String)) }
          def collection_method=(_collection_method); end
          # The ID of the payment method to charge for the contract's invoices, for example `pm_123`. It must belong to the
          # contract's customer. If you omit it, Stripe uses the customer's default payment method.
          sig { returns(T.nilable(String)) }
          def default_payment_method; end
          sig { params(_default_payment_method: T.nilable(String)).returns(T.nilable(String)) }
          def default_payment_method=(_default_payment_method); end
          # How long the customer has to pay an invoice before it's past due. For example, `{interval: "day", interval_count:
          # 30}` gives the customer 30 days. You can set this only when `collection_method` is `send_invoice`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::InvoiceTimeUntilDue))
           }
          def invoice_time_until_due; end
          sig {
            params(_invoice_time_until_due: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::InvoiceTimeUntilDue)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::InvoiceTimeUntilDue))
           }
          def invoice_time_until_due=(_invoice_time_until_due); end
          # The ID of a payment method configuration, for example `pmc_123`. It controls which payment methods the customer can
          # use to pay invoices.
          sig { returns(T.nilable(String)) }
          def payment_method_configuration; end
          sig {
            params(_payment_method_configuration: T.nilable(String)).returns(T.nilable(String))
           }
          def payment_method_configuration=(_payment_method_configuration); end
          # How Stripe calculates tax on the contract's invoices. For example, use `{type: "automatic"}` to let Stripe Tax
          # calculate tax. Defaults to `off` when omitted.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::Tax))
           }
          def tax; end
          sig {
            params(_tax: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::Tax)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::Tax))
           }
          def tax=(_tax); end
          sig {
            params(collection_method: T.nilable(String), default_payment_method: T.nilable(String), invoice_time_until_due: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::InvoiceTimeUntilDue), payment_method_configuration: T.nilable(String), tax: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings::Tax)).void
           }
          def initialize(
            collection_method: nil,
            default_payment_method: nil,
            invoice_time_until_due: nil,
            payment_method_configuration: nil,
            tax: nil
          ); end
        end
        class Term < ::Stripe::RequestParams
          class PricingOverride < ::Stripe::RequestParams
            class Criterion < ::Stripe::RequestParams
              class Term < ::Stripe::RequestParams
                # The ID of the term, for example `ctrm_123`. Required when `type` is `id`.
                sig { returns(T.nilable(String)) }
                def id; end
                sig { params(_id: T.nilable(String)).returns(T.nilable(String)) }
                def id=(_id); end
                # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
                sig { returns(T.nilable(String)) }
                def lookup_key; end
                sig { params(_lookup_key: T.nilable(String)).returns(T.nilable(String)) }
                def lookup_key=(_lookup_key); end
                # How you identify the term: `id` or `lookup_key`.
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig {
                  params(id: T.nilable(String), lookup_key: T.nilable(String), type: String).void
                 }
                def initialize(id: nil, lookup_key: nil, type: nil); end
              end
              # The terms that the rule names, by ID or `lookup_key`. For example, `[{type: "lookup_key", lookup_key: "seats"}]`.
              # Each entry must name a `recurring_price` or `scheduled_fee` term. A pricing override can't apply to another pricing
              # override. If you omit it, the rule selects all `recurring_price` and `scheduled_fee` terms.
              sig {
                returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion::Term]))
               }
              def terms; end
              sig {
                params(_terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion::Term])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion::Term]))
               }
              def terms=(_terms); end
              # Whether the rule selects terms (`include`) or removes them from the selection (`exclude`).
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig {
                params(terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion::Term]), type: String).void
               }
              def initialize(terms: nil, type: nil); end
            end
            class EndsAt < ::Stripe::RequestParams
              # The end time. The term stops immediately before this time. Required when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
              # for no end date.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            class Multiply < ::Stripe::RequestParams
              # The number to multiply the original price by, as a decimal string. For example, `"0.85"` gives 15% off, `"1.1"`
              # adds 10%, and `"0"` makes the item free. Must not be negative.
              sig { returns(BigDecimal) }
              def factor; end
              sig { params(_factor: BigDecimal).returns(BigDecimal) }
              def factor=(_factor); end
              sig { params(factor: BigDecimal).void }
              def initialize(factor: nil); end
              def self.field_encodings
                @field_encodings = {factor: :decimal_string}
              end
            end
            class Overwrite < ::Stripe::RequestParams
              class Tier < ::Stripe::RequestParams
                # A fixed amount for the tier in the smallest currency unit, as a decimal string. With `graduated`, Stripe adds the
                # flat amount of each tier that the quantity reaches. With `volume`, Stripe adds only the flat amount of the selected
                # tier. Must not be negative.
                sig { returns(T.nilable(BigDecimal)) }
                def flat_amount_decimal; end
                sig {
                  params(_flat_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def flat_amount_decimal=(_flat_amount_decimal); end
                # The price of each unit in this tier in the smallest currency unit, as a decimal string. Must not be negative.
                sig { returns(T.nilable(BigDecimal)) }
                def unit_amount_decimal; end
                sig {
                  params(_unit_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def unit_amount_decimal=(_unit_amount_decimal); end
                # The largest quantity in this tier, as a positive whole number. The tier includes this quantity. Leave it out on the
                # last tier, which has no upper limit.
                sig { returns(T.nilable(Integer)) }
                def up_to; end
                sig { params(_up_to: T.nilable(Integer)).returns(T.nilable(Integer)) }
                def up_to=(_up_to); end
                sig {
                  params(flat_amount_decimal: T.nilable(BigDecimal), unit_amount_decimal: T.nilable(BigDecimal), up_to: T.nilable(Integer)).void
                 }
                def initialize(flat_amount_decimal: nil, unit_amount_decimal: nil, up_to: nil); end
                def self.field_encodings
                  @field_encodings = {
                    flat_amount_decimal: :decimal_string,
                    unit_amount_decimal: :decimal_string,
                    up_to: :int64_string,
                  }
                end
              end
              # How the new price calculates the amount. With `per_unit`, each unit costs `unit_amount_decimal`. With `tiered`, the
              # price depends on the quantity, as set in `tiers`.
              sig { returns(T.nilable(String)) }
              def billing_scheme; end
              sig { params(_billing_scheme: T.nilable(String)).returns(T.nilable(String)) }
              def billing_scheme=(_billing_scheme); end
              # The price tiers, from the lowest quantity to the highest. Leave out `up_to` on the last tier.
              sig {
                returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite::Tier]))
               }
              def tiers; end
              sig {
                params(_tiers: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite::Tier])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite::Tier]))
               }
              def tiers=(_tiers); end
              # How Stripe uses `tiers`: `graduated` or `volume`. Required when `billing_scheme` is `tiered`. For more information,
              # see [tiered pricing](/docs/subscriptions/pricing-models/tiered-pricing).
              sig { returns(T.nilable(String)) }
              def tiers_mode; end
              sig { params(_tiers_mode: T.nilable(String)).returns(T.nilable(String)) }
              def tiers_mode=(_tiers_mode); end
              # The new price of one unit in the smallest currency unit, as a decimal string. For example, `"1500"` in `usd` is
              # $15.00 per unit. Must not be negative.
              sig { returns(T.nilable(BigDecimal)) }
              def unit_amount_decimal; end
              sig {
                params(_unit_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
               }
              def unit_amount_decimal=(_unit_amount_decimal); end
              sig {
                params(billing_scheme: T.nilable(String), tiers: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite::Tier]), tiers_mode: T.nilable(String), unit_amount_decimal: T.nilable(BigDecimal)).void
               }
              def initialize(
                billing_scheme: nil,
                tiers: nil,
                tiers_mode: nil,
                unit_amount_decimal: nil
              ); end
              def self.field_encodings
                @field_encodings = {
                  tiers: {
                    kind: :array,
                    element: {
                      kind: :object,
                      fields: {
                        flat_amount_decimal: :decimal_string,
                        unit_amount_decimal: :decimal_string,
                        up_to: :int64_string,
                      },
                    },
                  },
                  unit_amount_decimal: :decimal_string,
                }
              end
            end
            class StartsAt < ::Stripe::RequestParams
              # The start time. Required when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            # Rules that choose which terms the override applies to. For example, `[{type: "include", terms: [{type:
            # "lookup_key", lookup_key: "seats"}]}]` applies the override to the term with the lookup key `seats` only. If you
            # omit it, the override applies to all `recurring_price` and `scheduled_fee` terms on the contract. You can't change
            # it after you create the term.
            sig {
              returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion]))
             }
            def criteria; end
            sig {
              params(_criteria: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion]))
             }
            def criteria=(_criteria); end
            # When the override stops changing prices. For example, to give a discount for the first three months, set a
            # timestamp three months after `starts_at`. If you omit it, the override is open-ended.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::EndsAt))
             }
            def ends_at; end
            sig {
              params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::EndsAt))
             }
            def ends_at=(_ends_at); end
            # How much to multiply the price by. Required when `type` is `multiply`. You can't change it after you create the
            # term.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Multiply))
             }
            def multiply; end
            sig {
              params(_multiply: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Multiply)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Multiply))
             }
            def multiply=(_multiply); end
            # The new price. Required when `type` is `overwrite`. You can't change it after you create the term.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite))
             }
            def overwrite; end
            sig {
              params(_overwrite: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite))
             }
            def overwrite=(_overwrite); end
            # Decides which override wins when more than one override applies to the same term at the same time. Lower numbers
            # win, so `1` wins over `50`. Must be from 0 to 100. If you omit it, Stripe treats the override as having the lowest
            # priority: it loses to any override that has a priority. Overrides don't combine: only the winning override changes
            # the price. You can't change it after you create the term.
            sig { returns(T.nilable(Integer)) }
            def priority; end
            sig { params(_priority: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def priority=(_priority); end
            # When the override starts to change prices. Use `now` or `timestamp`.
            sig {
              returns(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::StartsAt)
             }
            def starts_at; end
            sig {
              params(_starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::StartsAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::StartsAt)
             }
            def starts_at=(_starts_at); end
            # How the override changes the price: `multiply` or `overwrite`. You must also send the attribute with the same name.
            # You can't change it after you create the term.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig {
              params(criteria: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Criterion]), ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::EndsAt), multiply: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Multiply), overwrite: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite), priority: T.nilable(Integer), starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride::StartsAt, type: String).void
             }
            def initialize(
              criteria: nil,
              ends_at: nil,
              multiply: nil,
              overwrite: nil,
              priority: nil,
              starts_at: nil,
              type: nil
            ); end
            def self.field_encodings
              @field_encodings = {
                multiply: {kind: :object, fields: {factor: :decimal_string}},
                overwrite: {
                  kind: :object,
                  fields: {
                    tiers: {
                      kind: :array,
                      element: {
                        kind: :object,
                        fields: {
                          flat_amount_decimal: :decimal_string,
                          unit_amount_decimal: :decimal_string,
                          up_to: :int64_string,
                        },
                      },
                    },
                    unit_amount_decimal: :decimal_string,
                  },
                },
              }
            end
          end
          class RecurringPrice < ::Stripe::RequestParams
            class EndsAt < ::Stripe::RequestParams
              # The end time. The term stops immediately before this time. Required when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
              # for no end date.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            class StartsAt < ::Stripe::RequestParams
              # The start time. Required when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            # When the term ends. If you omit it, the term is open-ended and continues until you manually end it or cancel the
            # contract.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::EndsAt))
             }
            def ends_at; end
            sig {
              params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::EndsAt))
             }
            def ends_at=(_ends_at); end
            # The ID of a recurring price, for example `price_123`. The price sets the amount and the billing interval, such as
            # $20 per seat each month. The price must support the contract's currency. You can't change the price after you
            # create the term. To bill a different price, add a new term and end this one.
            sig { returns(String) }
            def price; end
            sig { params(_price: String).returns(String) }
            def price=(_price); end
            # The number of units, for example `"50"` for 50 seats. Defaults to `"1"`.
            sig { returns(T.nilable(BigDecimal)) }
            def quantity; end
            sig { params(_quantity: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
            def quantity=(_quantity); end
            # When the term starts. Use `now` to start at the current time, or `timestamp` to start at a specific time.
            sig {
              returns(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::StartsAt)
             }
            def starts_at; end
            sig {
              params(_starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::StartsAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::StartsAt)
             }
            def starts_at=(_starts_at); end
            sig {
              params(ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::EndsAt), price: String, quantity: T.nilable(BigDecimal), starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice::StartsAt).void
             }
            def initialize(ends_at: nil, price: nil, quantity: nil, starts_at: nil); end
            def self.field_encodings
              @field_encodings = {quantity: :decimal_string}
            end
          end
          class ScheduledFee < ::Stripe::RequestParams
            class BillSchedule < ::Stripe::RequestParams
              class Custom < ::Stripe::RequestParams
                class BillAt < ::Stripe::RequestParams
                  # The timestamp at which the entry should be billed. Required if `type` is `timestamp`.
                  sig { returns(T.nilable(String)) }
                  def timestamp; end
                  sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
                  def timestamp=(_timestamp); end
                  # How to set the bill time. Use `now` to bill at the current time, or `timestamp` to bill at a specific time.
                  sig { returns(String) }
                  def type; end
                  sig { params(_type: String).returns(String) }
                  def type=(_type); end
                  sig { params(timestamp: T.nilable(String), type: String).void }
                  def initialize(timestamp: nil, type: nil); end
                end
                # When Stripe bills this payment. Use type `now` to bill at the current time, or provide a specific timestamp.
                # Stripe sets the time once per request, so a retry with the same idempotency key keeps the same time.
                sig {
                  returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom::BillAt)
                 }
                def bill_at; end
                sig {
                  params(_bill_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom::BillAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom::BillAt)
                 }
                def bill_at=(_bill_at); end
                # The number of units, as a decimal string. Must be greater than zero. Defaults to `"1"`.
                sig { returns(T.nilable(BigDecimal)) }
                def quantity; end
                sig { params(_quantity: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
                def quantity=(_quantity); end
                # The price of one unit in the smallest currency unit, as a decimal string. For example, `"250000"` in `usd` is
                # $2,500.00. Must be greater than zero.
                sig { returns(BigDecimal) }
                def unit_amount_decimal; end
                sig { params(_unit_amount_decimal: BigDecimal).returns(BigDecimal) }
                def unit_amount_decimal=(_unit_amount_decimal); end
                sig {
                  params(bill_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom::BillAt, quantity: T.nilable(BigDecimal), unit_amount_decimal: BigDecimal).void
                 }
                def initialize(bill_at: nil, quantity: nil, unit_amount_decimal: nil); end
                def self.field_encodings
                  @field_encodings = {
                    quantity: :decimal_string,
                    unit_amount_decimal: :decimal_string,
                  }
                end
              end
              # The payments, from 1 to 10. Each payment has an amount and a bill time.
              sig {
                returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom]))
               }
              def custom; end
              sig {
                params(_custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom]))
               }
              def custom=(_custom); end
              # The kind of schedule. Use `custom` and list each payment in `custom`.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig {
                params(custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom]), type: String).void
               }
              def initialize(custom: nil, type: nil); end
              def self.field_encodings
                @field_encodings = {
                  custom: {
                    kind: :array,
                    element: {
                      kind: :object,
                      fields: {quantity: :decimal_string, unit_amount_decimal: :decimal_string},
                    },
                  },
                }
              end
            end
            class ServicePeriod < ::Stripe::RequestParams
              class EndsAt < ::Stripe::RequestParams
                # The start time. Required when `type` is `timestamp`.
                sig { returns(T.nilable(String)) }
                def timestamp; end
                sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
                def timestamp=(_timestamp); end
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig { params(timestamp: T.nilable(String), type: String).void }
                def initialize(timestamp: nil, type: nil); end
              end
              class StartsAt < ::Stripe::RequestParams
                # The start time. Required when `type` is `timestamp`.
                sig { returns(T.nilable(String)) }
                def timestamp; end
                sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
                def timestamp=(_timestamp); end
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig { params(timestamp: T.nilable(String), type: String).void }
                def initialize(timestamp: nil, type: nil); end
              end
              # The exclusive end of the service period. Must be after `starts_at`.
              sig {
                returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::EndsAt)
               }
              def ends_at; end
              sig {
                params(_ends_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::EndsAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::EndsAt)
               }
              def ends_at=(_ends_at); end
              # The inclusive start of the service period.
              sig {
                returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::StartsAt)
               }
              def starts_at; end
              sig {
                params(_starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::StartsAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::StartsAt)
               }
              def starts_at=(_starts_at); end
              sig {
                params(ends_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::EndsAt, starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod::StartsAt).void
               }
              def initialize(ends_at: nil, starts_at: nil); end
            end
            # The payments of the fee, with the amount and bill time of each.
            sig {
              returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule)
             }
            def bill_schedule; end
            sig {
              params(_bill_schedule: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule).returns(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule)
             }
            def bill_schedule=(_bill_schedule); end
            # The ID of the product to bill, for example `prod_123`. You can't change the product after you create the term.
            sig { returns(String) }
            def product; end
            sig { params(_product: String).returns(String) }
            def product=(_product); end
            # The period that the fee pays for, for example the year of onboarding support that a setup fee covers. Stripe shows
            # this period on the invoice and uses it for revenue recognition.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod))
             }
            def service_period; end
            sig {
              params(_service_period: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod))
             }
            def service_period=(_service_period); end
            sig {
              params(bill_schedule: ::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule, product: String, service_period: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee::ServicePeriod)).void
             }
            def initialize(bill_schedule: nil, product: nil, service_period: nil); end
            def self.field_encodings
              @field_encodings = {
                bill_schedule: {
                  kind: :object,
                  fields: {
                    custom: {
                      kind: :array,
                      element: {
                        kind: :object,
                        fields: {quantity: :decimal_string, unit_amount_decimal: :decimal_string},
                      },
                    },
                  },
                },
              }
            end
          end
          class TimeCommitment < ::Stripe::RequestParams
            class EndsAt < ::Stripe::RequestParams
              # The end timestamp. Required only when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # The type of `ends_at`.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            class NoticePeriod < ::Stripe::RequestParams
              # The interval type of notice period commitment.
              sig { returns(String) }
              def interval; end
              sig { params(_interval: String).returns(String) }
              def interval=(_interval); end
              # The number of intervals in the notice period. Defaults to 1 when omitted.
              sig { returns(T.nilable(Integer)) }
              def interval_count; end
              sig { params(_interval_count: T.nilable(Integer)).returns(T.nilable(Integer)) }
              def interval_count=(_interval_count); end
              sig { params(interval: String, interval_count: T.nilable(Integer)).void }
              def initialize(interval: nil, interval_count: nil); end
            end
            class RecurringInterval < ::Stripe::RequestParams
              # The interval type of recurring interval commitment.
              sig { returns(String) }
              def interval; end
              sig { params(_interval: String).returns(String) }
              def interval=(_interval); end
              # The number of intervals in the recurring interval. Defaults to 1 when omitted.
              sig { returns(T.nilable(Integer)) }
              def interval_count; end
              sig { params(_interval_count: T.nilable(Integer)).returns(T.nilable(Integer)) }
              def interval_count=(_interval_count); end
              sig { params(interval: String, interval_count: T.nilable(Integer)).void }
              def initialize(interval: nil, interval_count: nil); end
            end
            class StartsAt < ::Stripe::RequestParams
              # The start timestamp. Required only when `type` is `timestamp`.
              sig { returns(T.nilable(String)) }
              def timestamp; end
              sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
              def timestamp=(_timestamp); end
              # The type of `starts_at`.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig { params(timestamp: T.nilable(String), type: String).void }
              def initialize(timestamp: nil, type: nil); end
            end
            # When the commitment ends. Omission means no end.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::EndsAt))
             }
            def ends_at; end
            sig {
              params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::EndsAt))
             }
            def ends_at=(_ends_at); end
            # Required when `type` is `notice_period`.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::NoticePeriod))
             }
            def notice_period; end
            sig {
              params(_notice_period: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::NoticePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::NoticePeriod))
             }
            def notice_period=(_notice_period); end
            # Required when `type` is `recurring_interval`.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::RecurringInterval))
             }
            def recurring_interval; end
            sig {
              params(_recurring_interval: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::RecurringInterval)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::RecurringInterval))
             }
            def recurring_interval=(_recurring_interval); end
            # When the commitment starts.
            sig {
              returns(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::StartsAt)
             }
            def starts_at; end
            sig {
              params(_starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::StartsAt).returns(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::StartsAt)
             }
            def starts_at=(_starts_at); end
            # The type of cancellation restriction to impose.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig {
              params(ends_at: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::EndsAt), notice_period: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::NoticePeriod), recurring_interval: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::RecurringInterval), starts_at: ::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment::StartsAt, type: String).void
             }
            def initialize(
              ends_at: nil,
              notice_period: nil,
              recurring_interval: nil,
              starts_at: nil,
              type: nil
            ); end
          end
          # Your own unique name for the term, for example `platform_fee`. It must be unique among all terms on the contract.
          # You can use it instead of the term ID to refer to the term in later requests, such as in an `update_term` action or
          # in pricing override `criteria`. You can't change it after you create the term.
          sig { returns(T.nilable(String)) }
          def lookup_key; end
          sig { params(_lookup_key: T.nilable(String)).returns(T.nilable(String)) }
          def lookup_key=(_lookup_key); end
          # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
          sig { returns(T.nilable(T::Hash[String, String])) }
          def metadata; end
          sig {
            params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
           }
          def metadata=(_metadata); end
          # Details of the pricing override. Required when `type` is `pricing_override`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride))
           }
          def pricing_override; end
          sig {
            params(_pricing_override: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride))
           }
          def pricing_override=(_pricing_override); end
          # Details of the recurring price. Required when `type` is `recurring_price`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice))
           }
          def recurring_price; end
          sig {
            params(_recurring_price: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice))
           }
          def recurring_price=(_recurring_price); end
          # Details of the scheduled fee. Required when `type` is `scheduled_fee`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee))
           }
          def scheduled_fee; end
          sig {
            params(_scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee))
           }
          def scheduled_fee=(_scheduled_fee); end
          # Required when `type` is `time_commitment`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment))
           }
          def time_commitment; end
          sig {
            params(_time_commitment: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment))
           }
          def time_commitment=(_time_commitment); end
          # The kind of term. You must also send the attribute with the same name. For example, if `type` is `scheduled_fee`,
          # send `scheduled_fee`. You can't change it after you create the term.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          sig {
            params(lookup_key: T.nilable(String), metadata: T.nilable(T::Hash[String, String]), pricing_override: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::PricingOverride), recurring_price: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::RecurringPrice), scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::ScheduledFee), time_commitment: T.nilable(::Stripe::V2::Billing::ContractCreateParams::Term::TimeCommitment), type: String).void
           }
          def initialize(
            lookup_key: nil,
            metadata: nil,
            pricing_override: nil,
            recurring_price: nil,
            scheduled_fee: nil,
            time_commitment: nil,
            type: nil
          ); end
          def self.field_encodings
            @field_encodings = {
              pricing_override: {
                kind: :object,
                fields: {
                  multiply: {kind: :object, fields: {factor: :decimal_string}},
                  overwrite: {
                    kind: :object,
                    fields: {
                      tiers: {
                        kind: :array,
                        element: {
                          kind: :object,
                          fields: {
                            flat_amount_decimal: :decimal_string,
                            unit_amount_decimal: :decimal_string,
                            up_to: :int64_string,
                          },
                        },
                      },
                      unit_amount_decimal: :decimal_string,
                    },
                  },
                },
              },
              recurring_price: {kind: :object, fields: {quantity: :decimal_string}},
              scheduled_fee: {
                kind: :object,
                fields: {
                  bill_schedule: {
                    kind: :object,
                    fields: {
                      custom: {
                        kind: :array,
                        element: {
                          kind: :object,
                          fields: {quantity: :decimal_string, unit_amount_decimal: :decimal_string},
                        },
                      },
                    },
                  },
                },
              },
            }
          end
        end
        # The reference time that sets the billing times of the contract's recurring prices. For example, use `{type:
        # "config", config: {day_of_month: 1}}` to bill on the first day of each month. If you omit it, each recurring price
        # term bills from its own start time. The anchor applies to all `recurring_price` terms of the contract.
        sig { returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor)) }
        def billing_cycle_anchor; end
        sig {
          params(_billing_cycle_anchor: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor))
         }
        def billing_cycle_anchor=(_billing_cycle_anchor); end
        # Customize how Stripe calculates and collects the contract's invoices. All settings are optional. If you omit
        # `collection_method`, Stripe charges the customer's payment method automatically (`charge_automatically`). Settings
        # that you omit fall back to the defaults of the customer and your account, where they apply. If you omit `tax`,
        # Stripe doesn't calculate tax (`off`).
        sig { returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings)) }
        def billing_settings; end
        sig {
          params(_billing_settings: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings)).returns(T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings))
         }
        def billing_settings=(_billing_settings); end
        # Your own reference number for the contract, for example `C-2026-0001`. It must be unique among your `draft` and
        # `active` contracts. When a contract ends or is canceled, you can use its number again. Maximum length of 200
        # characters.
        sig { returns(String) }
        def contract_number; end
        sig { params(_contract_number: String).returns(String) }
        def contract_number=(_contract_number); end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase, for example
        # `usd`. All prices on the contract must support this currency. You can't change it later.
        sig { returns(String) }
        def currency; end
        sig { params(_currency: String).returns(String) }
        def currency=(_currency); end
        # The contract's customer ID, for example `cus_123`.
        sig { returns(String) }
        def customer; end
        sig { params(_customer: String).returns(String) }
        def customer=(_customer); end
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        sig { returns(T.nilable(T::Array[String])) }
        def include; end
        sig { params(_include: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def include=(_include); end
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, String])).returns(T.nilable(T::Hash[String, String]))
         }
        def metadata=(_metadata); end
        # The terms of the agreement. Each term is one part of the deal. For example, to bill 50 seats at a monthly price for
        # one year with 20% off the first three months, send two terms: a `recurring_price` term with a `quantity` of `"50"`
        # that ends one year after it starts, and a `pricing_override` term of type `multiply` with a `factor` of `"0.8"`
        # that ends three months after it starts. You can add, change, and remove terms later with the Update contract
        # endpoint.
        sig { returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term])) }
        def terms; end
        sig {
          params(_terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term]))
         }
        def terms=(_terms); end
        sig {
          params(billing_cycle_anchor: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingCycleAnchor), billing_settings: T.nilable(::Stripe::V2::Billing::ContractCreateParams::BillingSettings), contract_number: String, currency: String, customer: String, include: T.nilable(T::Array[String]), metadata: T.nilable(T::Hash[String, String]), terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCreateParams::Term])).void
         }
        def initialize(
          billing_cycle_anchor: nil,
          billing_settings: nil,
          contract_number: nil,
          currency: nil,
          customer: nil,
          include: nil,
          metadata: nil,
          terms: nil
        ); end
        def self.field_encodings
          @field_encodings = {
            terms: {
              kind: :array,
              element: {
                kind: :object,
                fields: {
                  pricing_override: {
                    kind: :object,
                    fields: {
                      multiply: {kind: :object, fields: {factor: :decimal_string}},
                      overwrite: {
                        kind: :object,
                        fields: {
                          tiers: {
                            kind: :array,
                            element: {
                              kind: :object,
                              fields: {
                                flat_amount_decimal: :decimal_string,
                                unit_amount_decimal: :decimal_string,
                                up_to: :int64_string,
                              },
                            },
                          },
                          unit_amount_decimal: :decimal_string,
                        },
                      },
                    },
                  },
                  recurring_price: {kind: :object, fields: {quantity: :decimal_string}},
                  scheduled_fee: {
                    kind: :object,
                    fields: {
                      bill_schedule: {
                        kind: :object,
                        fields: {
                          custom: {
                            kind: :array,
                            element: {
                              kind: :object,
                              fields: {
                                quantity: :decimal_string,
                                unit_amount_decimal: :decimal_string,
                              },
                            },
                          },
                        },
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
end