# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      class ContractUpdateParams < ::Stripe::RequestParams
        class Action < ::Stripe::RequestParams
          class AddTerm < ::Stripe::RequestParams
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
                  returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion::Term]))
                 }
                def terms; end
                sig {
                  params(_terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion::Term])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion::Term]))
                 }
                def terms=(_terms); end
                # Whether the rule selects terms (`include`) or removes them from the selection (`exclude`).
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig {
                  params(terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion::Term]), type: String).void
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
                  def initialize(
                    flat_amount_decimal: nil,
                    unit_amount_decimal: nil,
                    up_to: nil
                  ); end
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
                  returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite::Tier]))
                 }
                def tiers; end
                sig {
                  params(_tiers: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite::Tier])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite::Tier]))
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
                  params(billing_scheme: T.nilable(String), tiers: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite::Tier]), tiers_mode: T.nilable(String), unit_amount_decimal: T.nilable(BigDecimal)).void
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
                returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion]))
               }
              def criteria; end
              sig {
                params(_criteria: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion]))
               }
              def criteria=(_criteria); end
              # When the override stops changing prices. For example, to give a discount for the first three months, set a
              # timestamp three months after `starts_at`. If you omit it, the override has no end date.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::EndsAt))
               }
              def ends_at=(_ends_at); end
              # How much to multiply the price by. Required when `type` is `multiply`. You can't change it after you create the
              # term.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Multiply))
               }
              def multiply; end
              sig {
                params(_multiply: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Multiply)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Multiply))
               }
              def multiply=(_multiply); end
              # The new price. Required when `type` is `overwrite`. You can't change it after you create the term.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite))
               }
              def overwrite; end
              sig {
                params(_overwrite: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite))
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
                returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::StartsAt)
               }
              def starts_at; end
              sig {
                params(_starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::StartsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::StartsAt)
               }
              def starts_at=(_starts_at); end
              # How the override changes the price: `multiply` or `overwrite`. You must also send the attribute with the same name.
              # You can't change it after you create the term.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig {
                params(criteria: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Criterion]), ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::EndsAt), multiply: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Multiply), overwrite: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite), priority: T.nilable(Integer), starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::StartsAt, type: String).void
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
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::EndsAt))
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
                returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::StartsAt)
               }
              def starts_at; end
              sig {
                params(_starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::StartsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::StartsAt)
               }
              def starts_at=(_starts_at); end
              sig {
                params(ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::EndsAt), price: String, quantity: T.nilable(BigDecimal), starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice::StartsAt).void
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
                    returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom::BillAt)
                   }
                  def bill_at; end
                  sig {
                    params(_bill_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom::BillAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom::BillAt)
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
                    params(bill_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom::BillAt, quantity: T.nilable(BigDecimal), unit_amount_decimal: BigDecimal).void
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
                  returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom]))
                 }
                def custom; end
                sig {
                  params(_custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom]))
                 }
                def custom=(_custom); end
                # The kind of schedule. Use `custom` and list each payment in `custom`.
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig {
                  params(custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom]), type: String).void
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
                  returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::EndsAt)
                 }
                def ends_at; end
                sig {
                  params(_ends_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::EndsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::EndsAt)
                 }
                def ends_at=(_ends_at); end
                # The inclusive start of the service period.
                sig {
                  returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::StartsAt)
                 }
                def starts_at; end
                sig {
                  params(_starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::StartsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::StartsAt)
                 }
                def starts_at=(_starts_at); end
                sig {
                  params(ends_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::EndsAt, starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod::StartsAt).void
                 }
                def initialize(ends_at: nil, starts_at: nil); end
              end
              # The payments of the fee, with the amount and bill time of each.
              sig {
                returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule)
               }
              def bill_schedule; end
              sig {
                params(_bill_schedule: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule)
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
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod))
               }
              def service_period; end
              sig {
                params(_service_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod))
               }
              def service_period=(_service_period); end
              sig {
                params(bill_schedule: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule, product: String, service_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::ServicePeriod)).void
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
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::EndsAt))
               }
              def ends_at=(_ends_at); end
              # Required when `type` is `notice_period`.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::NoticePeriod))
               }
              def notice_period; end
              sig {
                params(_notice_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::NoticePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::NoticePeriod))
               }
              def notice_period=(_notice_period); end
              # Required when `type` is `recurring_interval`.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::RecurringInterval))
               }
              def recurring_interval; end
              sig {
                params(_recurring_interval: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::RecurringInterval)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::RecurringInterval))
               }
              def recurring_interval=(_recurring_interval); end
              # When the commitment starts.
              sig {
                returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::StartsAt)
               }
              def starts_at; end
              sig {
                params(_starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::StartsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::StartsAt)
               }
              def starts_at=(_starts_at); end
              # The type of cancellation restriction to impose.
              sig { returns(String) }
              def type; end
              sig { params(_type: String).returns(String) }
              def type=(_type); end
              sig {
                params(ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::EndsAt), notice_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::NoticePeriod), recurring_interval: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::RecurringInterval), starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment::StartsAt, type: String).void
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
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride))
             }
            def pricing_override; end
            sig {
              params(_pricing_override: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride))
             }
            def pricing_override=(_pricing_override); end
            # Details of the recurring price. Required when `type` is `recurring_price`.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice))
             }
            def recurring_price; end
            sig {
              params(_recurring_price: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice))
             }
            def recurring_price=(_recurring_price); end
            # Details of the scheduled fee. Required when `type` is `scheduled_fee`.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee))
             }
            def scheduled_fee; end
            sig {
              params(_scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee))
             }
            def scheduled_fee=(_scheduled_fee); end
            # Required when `type` is `time_commitment`.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment))
             }
            def time_commitment; end
            sig {
              params(_time_commitment: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment))
             }
            def time_commitment=(_time_commitment); end
            # The kind of term. You must also send the attribute with the same name. For example, if `type` is `scheduled_fee`,
            # send `scheduled_fee`. You can't change it after you create the term.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig {
              params(lookup_key: T.nilable(String), metadata: T.nilable(T::Hash[String, String]), pricing_override: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride), recurring_price: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::RecurringPrice), scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee), time_commitment: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm::TimeCommitment), type: String).void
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
              }
            end
          end
          class RemoveTerm < ::Stripe::RequestParams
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
            # The term to remove, by ID or `lookup_key`. On a `draft` contract, you can remove any `recurring_price`,
            # `pricing_override`, or `scheduled_fee` term. On an `active` contract, you can remove a `recurring_price` or
            # `pricing_override` term only before it starts, and a `scheduled_fee` term only before its first bill time.
            sig { returns(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm::Term) }
            def term; end
            sig {
              params(_term: ::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm::Term).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm::Term)
             }
            def term=(_term); end
            sig {
              params(term: ::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm::Term).void
             }
            def initialize(term: nil); end
          end
          class UpdateTerm < ::Stripe::RequestParams
            class PricingOverride < ::Stripe::RequestParams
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
              # A new end time. For example, use `{type: "now"}` to end a pricing override term early, or `{type: "never"}` to
              # remove its end date.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::EndsAt))
               }
              def ends_at=(_ends_at); end
              # A new start time: `now` or `timestamp`. You can change it only before the override starts.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::StartsAt))
               }
              def starts_at; end
              sig {
                params(_starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::StartsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::StartsAt))
               }
              def starts_at=(_starts_at); end
              sig {
                params(ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::EndsAt), starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride::StartsAt)).void
               }
              def initialize(ends_at: nil, starts_at: nil); end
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
              # A new end time. For example, use `{type: "now"}` to end the term at the current time, or `{type: "never"}` to
              # remove its end date.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::EndsAt))
               }
              def ends_at=(_ends_at); end
              # The new number of units, for example `"60"` for 60 seats. For a term that has started, the new quantity takes
              # effect at the current time, and Stripe prorates the change. For a term that hasn't started, this changes its
              # starting quantity. You can't change the quantity of a term that has ended.
              sig { returns(T.nilable(BigDecimal)) }
              def quantity; end
              sig { params(_quantity: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
              def quantity=(_quantity); end
              # A new start time. You can change it only before the term starts.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::StartsAt))
               }
              def starts_at; end
              sig {
                params(_starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::StartsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::StartsAt))
               }
              def starts_at=(_starts_at); end
              sig {
                params(ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::EndsAt), quantity: T.nilable(BigDecimal), starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice::StartsAt)).void
               }
              def initialize(ends_at: nil, quantity: nil, starts_at: nil); end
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
                    returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom::BillAt)
                   }
                  def bill_at; end
                  sig {
                    params(_bill_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom::BillAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom::BillAt)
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
                    params(bill_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom::BillAt, quantity: T.nilable(BigDecimal), unit_amount_decimal: BigDecimal).void
                   }
                  def initialize(bill_at: nil, quantity: nil, unit_amount_decimal: nil); end
                  def self.field_encodings
                    @field_encodings = {
                      quantity: :decimal_string,
                      unit_amount_decimal: :decimal_string,
                    }
                  end
                end
                # Up to 10 payments that replace all unbilled payments. Payments that Stripe already billed stay unchanged. To cancel
                # all unbilled payments, send an empty list.
                sig {
                  returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom]))
                 }
                def custom; end
                sig {
                  params(_custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom]))
                 }
                def custom=(_custom); end
                # The kind of schedule. Use `custom` and list each payment in `custom`.
                sig { returns(String) }
                def type; end
                sig { params(_type: String).returns(String) }
                def type=(_type); end
                sig {
                  params(custom: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom]), type: String).void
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
                  returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::EndsAt)
                 }
                def ends_at; end
                sig {
                  params(_ends_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::EndsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::EndsAt)
                 }
                def ends_at=(_ends_at); end
                # The inclusive start of the service period.
                sig {
                  returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::StartsAt)
                 }
                def starts_at; end
                sig {
                  params(_starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::StartsAt).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::StartsAt)
                 }
                def starts_at=(_starts_at); end
                sig {
                  params(ends_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::EndsAt, starts_at: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod::StartsAt).void
                 }
                def initialize(ends_at: nil, starts_at: nil); end
              end
              # A new list of the payments that Stripe hasn't billed yet. It replaces all unbilled payments. Payments that Stripe
              # already billed can't change.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule))
               }
              def bill_schedule; end
              sig {
                params(_bill_schedule: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule))
               }
              def bill_schedule=(_bill_schedule); end
              # A new service period.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod))
               }
              def service_period; end
              sig {
                params(_service_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod))
               }
              def service_period=(_service_period); end
              sig {
                params(bill_schedule: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule), service_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::ServicePeriod)).void
               }
              def initialize(bill_schedule: nil, service_period: nil); end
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
              # When the commitment ends. `null` means the commitment has no end.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::EndsAt))
               }
              def ends_at; end
              sig {
                params(_ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::EndsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::EndsAt))
               }
              def ends_at=(_ends_at); end
              # Update the `notice_period` commitment.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::NoticePeriod))
               }
              def notice_period; end
              sig {
                params(_notice_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::NoticePeriod)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::NoticePeriod))
               }
              def notice_period=(_notice_period); end
              # Update the `recurring_interval` commitment.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::RecurringInterval))
               }
              def recurring_interval; end
              sig {
                params(_recurring_interval: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::RecurringInterval)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::RecurringInterval))
               }
              def recurring_interval=(_recurring_interval); end
              # When the commitment starts.
              sig {
                returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::StartsAt))
               }
              def starts_at; end
              sig {
                params(_starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::StartsAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::StartsAt))
               }
              def starts_at=(_starts_at); end
              sig {
                params(ends_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::EndsAt), notice_period: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::NoticePeriod), recurring_interval: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::RecurringInterval), starts_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment::StartsAt)).void
               }
              def initialize(
                ends_at: nil,
                notice_period: nil,
                recurring_interval: nil,
                starts_at: nil
              ); end
            end
            # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object. To remove a key, set its value to `null`. Omitted keys stay unchanged.
            sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
            def metadata; end
            sig {
              params(_metadata: T.nilable(T::Hash[String, T.nilable(String)])).returns(T.nilable(T::Hash[String, T.nilable(String)]))
             }
            def metadata=(_metadata); end
            # Changes to a `pricing_override` term. You can change only its dates. To change the price, criteria, or priority
            # of an override that hasn't started, remove it and add a new one. For an override that has started, set its
            # `ends_at` to `{type: "now"}` and add a new override.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride))
             }
            def pricing_override; end
            sig {
              params(_pricing_override: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride))
             }
            def pricing_override=(_pricing_override); end
            # Changes to a `recurring_price` term.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice))
             }
            def recurring_price; end
            sig {
              params(_recurring_price: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice))
             }
            def recurring_price=(_recurring_price); end
            # Changes to a `scheduled_fee` term.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee))
             }
            def scheduled_fee; end
            sig {
              params(_scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee))
             }
            def scheduled_fee=(_scheduled_fee); end
            # The term to update, by ID or `lookup_key`.
            sig { returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::Term) }
            def term; end
            sig {
              params(_term: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::Term).returns(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::Term)
             }
            def term=(_term); end
            # Must match the existing term's type. The time commitment type is immutable.
            sig {
              returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment))
             }
            def time_commitment; end
            sig {
              params(_time_commitment: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment))
             }
            def time_commitment=(_time_commitment); end
            sig {
              params(metadata: T.nilable(T::Hash[String, T.nilable(String)]), pricing_override: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::PricingOverride), recurring_price: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::RecurringPrice), scheduled_fee: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee), term: ::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::Term, time_commitment: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm::TimeCommitment)).void
             }
            def initialize(
              metadata: nil,
              pricing_override: nil,
              recurring_price: nil,
              scheduled_fee: nil,
              term: nil,
              time_commitment: nil
            ); end
            def self.field_encodings
              @field_encodings = {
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
              }
            end
          end
          # A new term to add.
          sig { returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm)) }
          def add_term; end
          sig {
            params(_add_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm))
           }
          def add_term=(_add_term); end
          # A term to remove. On a `draft` contract, you can remove any `recurring_price`, `pricing_override`, or
          # `scheduled_fee` term. On an `active` contract, you can remove a `recurring_price` or `pricing_override` term only
          # before it starts, and a `scheduled_fee` term only before its first bill time.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm))
           }
          def remove_term; end
          sig {
            params(_remove_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm))
           }
          def remove_term=(_remove_term); end
          # The kind of change: `add_term`, `update_term`, or `remove_term`. You must also send the attribute with the same
          # name.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          # Changes to an existing term.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm))
           }
          def update_term; end
          sig {
            params(_update_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm))
           }
          def update_term=(_update_term); end
          sig {
            params(add_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::AddTerm), remove_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::RemoveTerm), type: String, update_term: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Action::UpdateTerm)).void
           }
          def initialize(add_term: nil, remove_term: nil, type: nil, update_term: nil); end
          def self.field_encodings
            @field_encodings = {
              add_term: {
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
              update_term: {
                kind: :object,
                fields: {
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
            }
          end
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
          # How Stripe collects payment. With `charge_automatically`, Stripe charges the customer's payment method. With
          # `send_invoice`, Stripe emails the invoice and the customer pays it by the due date.
          sig { returns(T.nilable(String)) }
          def collection_method; end
          sig { params(_collection_method: T.nilable(String)).returns(T.nilable(String)) }
          def collection_method=(_collection_method); end
          # The ID of the payment method to charge for the contract's invoices, for example `pm_123`. To fall back to the
          # customer's default payment method, set this to `null` or an empty string. Omitted values stay unchanged.
          sig { returns(T.nilable(String)) }
          def default_payment_method; end
          sig { params(_default_payment_method: T.nilable(String)).returns(T.nilable(String)) }
          def default_payment_method=(_default_payment_method); end
          # How long the customer has to pay an invoice before it's past due. For example, `{interval: "day", interval_count:
          # 30}` gives the customer 30 days. You can set this only when `collection_method` is `send_invoice`.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::InvoiceTimeUntilDue))
           }
          def invoice_time_until_due; end
          sig {
            params(_invoice_time_until_due: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::InvoiceTimeUntilDue)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::InvoiceTimeUntilDue))
           }
          def invoice_time_until_due=(_invoice_time_until_due); end
          # The ID of a payment method configuration, for example `pmc_123`. It controls which payment methods the customer can
          # use to pay invoices. To fall back to the customer's setting or your account's default, set this to `null` or an
          # empty string.
          sig { returns(T.nilable(String)) }
          def payment_method_configuration; end
          sig {
            params(_payment_method_configuration: T.nilable(String)).returns(T.nilable(String))
           }
          def payment_method_configuration=(_payment_method_configuration); end
          # How Stripe calculates tax on the contract's invoices. For example, use `{type: "automatic"}` to let Stripe Tax
          # calculate tax.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::Tax))
           }
          def tax; end
          sig {
            params(_tax: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::Tax)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::Tax))
           }
          def tax=(_tax); end
          sig {
            params(collection_method: T.nilable(String), default_payment_method: T.nilable(String), invoice_time_until_due: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::InvoiceTimeUntilDue), payment_method_configuration: T.nilable(String), tax: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings::Tax)).void
           }
          def initialize(
            collection_method: nil,
            default_payment_method: nil,
            invoice_time_until_due: nil,
            payment_method_configuration: nil,
            tax: nil
          ); end
        end
        class Cancellation < ::Stripe::RequestParams
          class EffectiveAt < ::Stripe::RequestParams
            # The cancellation update to apply.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig { params(type: String).void }
            def initialize(type: nil); end
          end
          # Set `type` to `none` to remove a pending cancellation. Omission leaves it unchanged.
          sig {
            returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation::EffectiveAt))
           }
          def effective_at; end
          sig {
            params(_effective_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation::EffectiveAt)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation::EffectiveAt))
           }
          def effective_at=(_effective_at); end
          sig {
            params(effective_at: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation::EffectiveAt)).void
           }
          def initialize(effective_at: nil); end
        end
        # Changes to the contract's terms. Stripe applies all actions together: if one action fails, Stripe applies none of
        # them. For example, to add 10 seats and end a pricing override term early in one request, send two `update_term`
        # actions: one that sets the seat term's `recurring_price.quantity` to the new total, and one that sets the pricing
        # override term's `pricing_override.ends_at` to `{type: "now"}`.
        sig { returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action])) }
        def actions; end
        sig {
          params(_actions: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action]))
         }
        def actions=(_actions); end
        # Changes to how Stripe calculates and collects the contract's invoices. Omitted settings stay unchanged.
        sig { returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings)) }
        def billing_settings; end
        sig {
          params(_billing_settings: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings))
         }
        def billing_settings=(_billing_settings); end
        # Update scheduled cancellation. Applies before term actions.
        sig { returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation)) }
        def cancellation; end
        sig {
          params(_cancellation: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation)).returns(T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation))
         }
        def cancellation=(_cancellation); end
        # Your own reference number for the contract, for example `C-2026-0001`. You can change it only while the contract is
        # a `draft`. It must be unique among your `draft` and `active` contracts. Maximum length of 200 characters.
        sig { returns(T.nilable(String)) }
        def contract_number; end
        sig { params(_contract_number: T.nilable(String)).returns(T.nilable(String)) }
        def contract_number=(_contract_number); end
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        sig { returns(T.nilable(T::Array[String])) }
        def include; end
        sig { params(_include: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def include=(_include); end
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object. To remove a key, set its value to `null`. Omitted keys stay unchanged.
        sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, T.nilable(String)])).returns(T.nilable(T::Hash[String, T.nilable(String)]))
         }
        def metadata=(_metadata); end
        sig {
          params(actions: T.nilable(T::Array[::Stripe::V2::Billing::ContractUpdateParams::Action]), billing_settings: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::BillingSettings), cancellation: T.nilable(::Stripe::V2::Billing::ContractUpdateParams::Cancellation), contract_number: T.nilable(String), include: T.nilable(T::Array[String]), metadata: T.nilable(T::Hash[String, T.nilable(String)])).void
         }
        def initialize(
          actions: nil,
          billing_settings: nil,
          cancellation: nil,
          contract_number: nil,
          include: nil,
          metadata: nil
        ); end
        def self.field_encodings
          @field_encodings = {
            actions: {
              kind: :array,
              element: {
                kind: :object,
                fields: {
                  add_term: {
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
                  update_term: {
                    kind: :object,
                    fields: {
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
              },
            },
          }
        end
      end
    end
  end
end