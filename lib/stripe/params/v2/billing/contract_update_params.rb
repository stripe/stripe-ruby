# File generated from our OpenAPI spec
# frozen_string_literal: true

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
                  attr_accessor :id
                  # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
                  attr_accessor :lookup_key
                  # How you identify the term: `id` or `lookup_key`.
                  attr_accessor :type

                  def initialize(id: nil, lookup_key: nil, type: nil)
                    @id = id
                    @lookup_key = lookup_key
                    @type = type
                  end
                end
                # The terms that the rule names, by ID or `lookup_key`. For example, `[{type: "lookup_key", lookup_key: "seats"}]`.
                # Each entry must name a `recurring_price` or `scheduled_fee` term. A pricing override can't apply to another pricing
                # override. If you omit it, the rule selects all `recurring_price` and `scheduled_fee` terms.
                attr_accessor :terms
                # Whether the rule selects terms (`include`) or removes them from the selection (`exclude`).
                attr_accessor :type

                def initialize(terms: nil, type: nil)
                  @terms = terms
                  @type = type
                end
              end

              class EndsAt < ::Stripe::RequestParams
                # The end time. The term stops immediately before this time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
                # for no end date.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class Multiply < ::Stripe::RequestParams
                # The number to multiply the original price by, as a decimal string. For example, `"0.85"` gives 15% off, `"1.1"`
                # adds 10%, and `"0"` makes the item free. Must not be negative.
                attr_accessor :factor

                def initialize(factor: nil)
                  @factor = factor
                end

                def self.field_encodings
                  @field_encodings = { factor: :decimal_string }
                end
              end

              class Overwrite < ::Stripe::RequestParams
                class Tier < ::Stripe::RequestParams
                  # A fixed amount for the tier in the smallest currency unit, as a decimal string. With `graduated`, Stripe adds the
                  # flat amount of each tier that the quantity reaches. With `volume`, Stripe adds only the flat amount of the selected
                  # tier. Must not be negative.
                  attr_accessor :flat_amount_decimal
                  # The price of each unit in this tier in the smallest currency unit, as a decimal string. Must not be negative.
                  attr_accessor :unit_amount_decimal
                  # The largest quantity in this tier, as a positive whole number. The tier includes this quantity. Leave it out on the
                  # last tier, which has no upper limit.
                  attr_accessor :up_to

                  def initialize(flat_amount_decimal: nil, unit_amount_decimal: nil, up_to: nil)
                    @flat_amount_decimal = flat_amount_decimal
                    @unit_amount_decimal = unit_amount_decimal
                    @up_to = up_to
                  end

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
                attr_accessor :billing_scheme
                # The price tiers, from the lowest quantity to the highest. Leave out `up_to` on the last tier.
                attr_accessor :tiers
                # How Stripe uses `tiers`: `graduated` or `volume`. Required when `billing_scheme` is `tiered`. For more information,
                # see [tiered pricing](/docs/subscriptions/pricing-models/tiered-pricing).
                attr_accessor :tiers_mode
                # The new price of one unit in the smallest currency unit, as a decimal string. For example, `"1500"` in `usd` is
                # $15.00 per unit. Must not be negative.
                attr_accessor :unit_amount_decimal

                def initialize(
                  billing_scheme: nil,
                  tiers: nil,
                  tiers_mode: nil,
                  unit_amount_decimal: nil
                )
                  @billing_scheme = billing_scheme
                  @tiers = tiers
                  @tiers_mode = tiers_mode
                  @unit_amount_decimal = unit_amount_decimal
                end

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
                attr_accessor :timestamp
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # Rules that choose which terms the override applies to. For example, `[{type: "include", terms: [{type:
              # "lookup_key", lookup_key: "seats"}]}]` applies the override to the term with the lookup key `seats` only. If you
              # omit it, the override applies to all `recurring_price` and `scheduled_fee` terms on the contract. You can't change
              # it after you create the term.
              attr_accessor :criteria
              # When the override stops changing prices. For example, to give a discount for the first three months, set a
              # timestamp three months after `starts_at`. If you omit it, the override has no end date.
              attr_accessor :ends_at
              # How much to multiply the price by. Required when `type` is `multiply`. You can't change it after you create the
              # term.
              attr_accessor :multiply
              # The new price. Required when `type` is `overwrite`. You can't change it after you create the term.
              attr_accessor :overwrite
              # Decides which override wins when more than one override applies to the same term at the same time. Lower numbers
              # win, so `1` wins over `50`. Must be from 0 to 100. If you omit it, Stripe treats the override as having the lowest
              # priority: it loses to any override that has a priority. Overrides don't combine: only the winning override changes
              # the price. You can't change it after you create the term.
              attr_accessor :priority
              # When the override starts to change prices. Use `now` or `timestamp`.
              attr_accessor :starts_at
              # How the override changes the price: `multiply` or `overwrite`. You must also send the attribute with the same name.
              # You can't change it after you create the term.
              attr_accessor :type

              def initialize(
                criteria: nil,
                ends_at: nil,
                multiply: nil,
                overwrite: nil,
                priority: nil,
                starts_at: nil,
                type: nil
              )
                @criteria = criteria
                @ends_at = ends_at
                @multiply = multiply
                @overwrite = overwrite
                @priority = priority
                @starts_at = starts_at
                @type = type
              end

              def self.field_encodings
                @field_encodings = {
                  multiply: { kind: :object, fields: { factor: :decimal_string } },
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
                attr_accessor :timestamp
                # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
                # for no end date.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class StartsAt < ::Stripe::RequestParams
                # The start time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # When the term ends. If you omit it, the term is open-ended and continues until you manually end it or cancel the
              # contract.
              attr_accessor :ends_at
              # The ID of a recurring price, for example `price_123`. The price sets the amount and the billing interval, such as
              # $20 per seat each month. The price must support the contract's currency. You can't change the price after you
              # create the term. To bill a different price, add a new term and end this one.
              attr_accessor :price
              # The number of units, for example `"50"` for 50 seats. Defaults to `"1"`.
              attr_accessor :quantity
              # When the term starts. Use `now` to start at the current time, or `timestamp` to start at a specific time.
              attr_accessor :starts_at

              def initialize(ends_at: nil, price: nil, quantity: nil, starts_at: nil)
                @ends_at = ends_at
                @price = price
                @quantity = quantity
                @starts_at = starts_at
              end

              def self.field_encodings
                @field_encodings = { quantity: :decimal_string }
              end
            end

            class ScheduledFee < ::Stripe::RequestParams
              class BillSchedule < ::Stripe::RequestParams
                class Custom < ::Stripe::RequestParams
                  class BillAt < ::Stripe::RequestParams
                    # The timestamp at which the entry should be billed. Required if `type` is `timestamp`.
                    attr_accessor :timestamp
                    # How to set the bill time. Use `now` to bill at the current time, or `timestamp` to bill at a specific time.
                    attr_accessor :type

                    def initialize(timestamp: nil, type: nil)
                      @timestamp = timestamp
                      @type = type
                    end
                  end
                  # When Stripe bills this payment. Use type `now` to bill at the current time, or provide a specific timestamp.
                  # Stripe sets the time once per request, so a retry with the same idempotency key keeps the same time.
                  attr_accessor :bill_at
                  # The number of units, as a decimal string. Must be greater than zero. Defaults to `"1"`.
                  attr_accessor :quantity
                  # The price of one unit in the smallest currency unit, as a decimal string. For example, `"250000"` in `usd` is
                  # $2,500.00. Must be greater than zero.
                  attr_accessor :unit_amount_decimal

                  def initialize(bill_at: nil, quantity: nil, unit_amount_decimal: nil)
                    @bill_at = bill_at
                    @quantity = quantity
                    @unit_amount_decimal = unit_amount_decimal
                  end

                  def self.field_encodings
                    @field_encodings = {
                      quantity: :decimal_string,
                      unit_amount_decimal: :decimal_string,
                    }
                  end
                end
                # The payments, from 1 to 10. Each payment has an amount and a bill time.
                attr_accessor :custom
                # The kind of schedule. Use `custom` and list each payment in `custom`.
                attr_accessor :type

                def initialize(custom: nil, type: nil)
                  @custom = custom
                  @type = type
                end

                def self.field_encodings
                  @field_encodings = {
                    custom: {
                      kind: :array,
                      element: {
                        kind: :object,
                        fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
                      },
                    },
                  }
                end
              end

              class ServicePeriod < ::Stripe::RequestParams
                class EndsAt < ::Stripe::RequestParams
                  # The start time. Required when `type` is `timestamp`.
                  attr_accessor :timestamp
                  # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                  attr_accessor :type

                  def initialize(timestamp: nil, type: nil)
                    @timestamp = timestamp
                    @type = type
                  end
                end

                class StartsAt < ::Stripe::RequestParams
                  # The start time. Required when `type` is `timestamp`.
                  attr_accessor :timestamp
                  # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                  attr_accessor :type

                  def initialize(timestamp: nil, type: nil)
                    @timestamp = timestamp
                    @type = type
                  end
                end
                # The exclusive end of the service period. Must be after `starts_at`.
                attr_accessor :ends_at
                # The inclusive start of the service period.
                attr_accessor :starts_at

                def initialize(ends_at: nil, starts_at: nil)
                  @ends_at = ends_at
                  @starts_at = starts_at
                end
              end
              # The payments of the fee, with the amount and bill time of each.
              attr_accessor :bill_schedule
              # The ID of the product to bill, for example `prod_123`. You can't change the product after you create the term.
              attr_accessor :product
              # The period that the fee pays for, for example the year of onboarding support that a setup fee covers. Stripe shows
              # this period on the invoice and uses it for revenue recognition.
              attr_accessor :service_period

              def initialize(bill_schedule: nil, product: nil, service_period: nil)
                @bill_schedule = bill_schedule
                @product = product
                @service_period = service_period
              end

              def self.field_encodings
                @field_encodings = {
                  bill_schedule: {
                    kind: :object,
                    fields: {
                      custom: {
                        kind: :array,
                        element: {
                          kind: :object,
                          fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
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
                attr_accessor :timestamp
                # The type of `ends_at`.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class NoticePeriod < ::Stripe::RequestParams
                # The interval type of notice period commitment.
                attr_accessor :interval
                # The number of intervals in the notice period. Defaults to 1 when omitted.
                attr_accessor :interval_count

                def initialize(interval: nil, interval_count: nil)
                  @interval = interval
                  @interval_count = interval_count
                end
              end

              class RecurringInterval < ::Stripe::RequestParams
                # The interval type of recurring interval commitment.
                attr_accessor :interval
                # The number of intervals in the recurring interval. Defaults to 1 when omitted.
                attr_accessor :interval_count

                def initialize(interval: nil, interval_count: nil)
                  @interval = interval
                  @interval_count = interval_count
                end
              end

              class StartsAt < ::Stripe::RequestParams
                # The start timestamp. Required only when `type` is `timestamp`.
                attr_accessor :timestamp
                # The type of `starts_at`.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # When the commitment ends. Omission means no end.
              attr_accessor :ends_at
              # Required when `type` is `notice_period`.
              attr_accessor :notice_period
              # Required when `type` is `recurring_interval`.
              attr_accessor :recurring_interval
              # When the commitment starts.
              attr_accessor :starts_at
              # The type of cancellation restriction to impose.
              attr_accessor :type

              def initialize(
                ends_at: nil,
                notice_period: nil,
                recurring_interval: nil,
                starts_at: nil,
                type: nil
              )
                @ends_at = ends_at
                @notice_period = notice_period
                @recurring_interval = recurring_interval
                @starts_at = starts_at
                @type = type
              end
            end
            # Your own unique name for the term, for example `platform_fee`. It must be unique among all terms on the contract.
            # You can use it instead of the term ID to refer to the term in later requests, such as in an `update_term` action or
            # in pricing override `criteria`. You can't change it after you create the term.
            attr_accessor :lookup_key
            # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
            attr_accessor :metadata
            # Details of the pricing override. Required when `type` is `pricing_override`.
            attr_accessor :pricing_override
            # Details of the recurring price. Required when `type` is `recurring_price`.
            attr_accessor :recurring_price
            # Details of the scheduled fee. Required when `type` is `scheduled_fee`.
            attr_accessor :scheduled_fee
            # Required when `type` is `time_commitment`.
            attr_accessor :time_commitment
            # The kind of term. You must also send the attribute with the same name. For example, if `type` is `scheduled_fee`,
            # send `scheduled_fee`. You can't change it after you create the term.
            attr_accessor :type

            def initialize(
              lookup_key: nil,
              metadata: nil,
              pricing_override: nil,
              recurring_price: nil,
              scheduled_fee: nil,
              time_commitment: nil,
              type: nil
            )
              @lookup_key = lookup_key
              @metadata = metadata
              @pricing_override = pricing_override
              @recurring_price = recurring_price
              @scheduled_fee = scheduled_fee
              @time_commitment = time_commitment
              @type = type
            end

            def self.field_encodings
              @field_encodings = {
                pricing_override: {
                  kind: :object,
                  fields: {
                    multiply: { kind: :object, fields: { factor: :decimal_string } },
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
                recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
              attr_accessor :id
              # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
              attr_accessor :lookup_key
              # How you identify the term: `id` or `lookup_key`.
              attr_accessor :type

              def initialize(id: nil, lookup_key: nil, type: nil)
                @id = id
                @lookup_key = lookup_key
                @type = type
              end
            end
            # The term to remove, by ID or `lookup_key`. On a `draft` contract, you can remove any `recurring_price`,
            # `pricing_override`, or `scheduled_fee` term. On an `active` contract, you can remove a `recurring_price` or
            # `pricing_override` term only before it starts, and a `scheduled_fee` term only before its first bill time.
            attr_accessor :term

            def initialize(term: nil)
              @term = term
            end
          end

          class UpdateTerm < ::Stripe::RequestParams
            class PricingOverride < ::Stripe::RequestParams
              class EndsAt < ::Stripe::RequestParams
                # The end time. The term stops immediately before this time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
                # for no end date.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class StartsAt < ::Stripe::RequestParams
                # The start time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # A new end time. For example, use `{type: "now"}` to end a pricing override term early, or `{type: "never"}` to
              # remove its end date.
              attr_accessor :ends_at
              # A new start time: `now` or `timestamp`. You can change it only before the override starts.
              attr_accessor :starts_at

              def initialize(ends_at: nil, starts_at: nil)
                @ends_at = ends_at
                @starts_at = starts_at
              end
            end

            class RecurringPrice < ::Stripe::RequestParams
              class EndsAt < ::Stripe::RequestParams
                # The end time. The term stops immediately before this time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the end time. Use `timestamp` to end at a specific time, `now` to end at the current time, or `never`
                # for no end date.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class StartsAt < ::Stripe::RequestParams
                # The start time. Required when `type` is `timestamp`.
                attr_accessor :timestamp
                # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # A new end time. For example, use `{type: "now"}` to end the term at the current time, or `{type: "never"}` to
              # remove its end date.
              attr_accessor :ends_at
              # The new number of units, for example `"60"` for 60 seats. For a term that has started, the new quantity takes
              # effect at the current time, and Stripe prorates the change. For a term that hasn't started, this changes its
              # starting quantity. You can't change the quantity of a term that has ended.
              attr_accessor :quantity
              # A new start time. You can change it only before the term starts.
              attr_accessor :starts_at

              def initialize(ends_at: nil, quantity: nil, starts_at: nil)
                @ends_at = ends_at
                @quantity = quantity
                @starts_at = starts_at
              end

              def self.field_encodings
                @field_encodings = { quantity: :decimal_string }
              end
            end

            class ScheduledFee < ::Stripe::RequestParams
              class BillSchedule < ::Stripe::RequestParams
                class Custom < ::Stripe::RequestParams
                  class BillAt < ::Stripe::RequestParams
                    # The timestamp at which the entry should be billed. Required if `type` is `timestamp`.
                    attr_accessor :timestamp
                    # How to set the bill time. Use `now` to bill at the current time, or `timestamp` to bill at a specific time.
                    attr_accessor :type

                    def initialize(timestamp: nil, type: nil)
                      @timestamp = timestamp
                      @type = type
                    end
                  end
                  # When Stripe bills this payment. Use type `now` to bill at the current time, or provide a specific timestamp.
                  # Stripe sets the time once per request, so a retry with the same idempotency key keeps the same time.
                  attr_accessor :bill_at
                  # The number of units, as a decimal string. Must be greater than zero. Defaults to `"1"`.
                  attr_accessor :quantity
                  # The price of one unit in the smallest currency unit, as a decimal string. For example, `"250000"` in `usd` is
                  # $2,500.00. Must be greater than zero.
                  attr_accessor :unit_amount_decimal

                  def initialize(bill_at: nil, quantity: nil, unit_amount_decimal: nil)
                    @bill_at = bill_at
                    @quantity = quantity
                    @unit_amount_decimal = unit_amount_decimal
                  end

                  def self.field_encodings
                    @field_encodings = {
                      quantity: :decimal_string,
                      unit_amount_decimal: :decimal_string,
                    }
                  end
                end
                # Up to 10 payments that replace all unbilled payments. Payments that Stripe already billed stay unchanged. To cancel
                # all unbilled payments, send an empty list.
                attr_accessor :custom
                # The kind of schedule. Use `custom` and list each payment in `custom`.
                attr_accessor :type

                def initialize(custom: nil, type: nil)
                  @custom = custom
                  @type = type
                end

                def self.field_encodings
                  @field_encodings = {
                    custom: {
                      kind: :array,
                      element: {
                        kind: :object,
                        fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
                      },
                    },
                  }
                end
              end

              class ServicePeriod < ::Stripe::RequestParams
                class EndsAt < ::Stripe::RequestParams
                  # The start time. Required when `type` is `timestamp`.
                  attr_accessor :timestamp
                  # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                  attr_accessor :type

                  def initialize(timestamp: nil, type: nil)
                    @timestamp = timestamp
                    @type = type
                  end
                end

                class StartsAt < ::Stripe::RequestParams
                  # The start time. Required when `type` is `timestamp`.
                  attr_accessor :timestamp
                  # How to set the start time. Use `now` to start at the current time, or `timestamp` to start at a specific time.
                  attr_accessor :type

                  def initialize(timestamp: nil, type: nil)
                    @timestamp = timestamp
                    @type = type
                  end
                end
                # The exclusive end of the service period. Must be after `starts_at`.
                attr_accessor :ends_at
                # The inclusive start of the service period.
                attr_accessor :starts_at

                def initialize(ends_at: nil, starts_at: nil)
                  @ends_at = ends_at
                  @starts_at = starts_at
                end
              end
              # A new list of the payments that Stripe hasn't billed yet. It replaces all unbilled payments. Payments that Stripe
              # already billed can't change.
              attr_accessor :bill_schedule
              # A new service period.
              attr_accessor :service_period

              def initialize(bill_schedule: nil, service_period: nil)
                @bill_schedule = bill_schedule
                @service_period = service_period
              end

              def self.field_encodings
                @field_encodings = {
                  bill_schedule: {
                    kind: :object,
                    fields: {
                      custom: {
                        kind: :array,
                        element: {
                          kind: :object,
                          fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
                        },
                      },
                    },
                  },
                }
              end
            end

            class Term < ::Stripe::RequestParams
              # The ID of the term, for example `ctrm_123`. Required when `type` is `id`.
              attr_accessor :id
              # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
              attr_accessor :lookup_key
              # How you identify the term: `id` or `lookup_key`.
              attr_accessor :type

              def initialize(id: nil, lookup_key: nil, type: nil)
                @id = id
                @lookup_key = lookup_key
                @type = type
              end
            end

            class TimeCommitment < ::Stripe::RequestParams
              class EndsAt < ::Stripe::RequestParams
                # The end timestamp. Required only when `type` is `timestamp`.
                attr_accessor :timestamp
                # The type of `ends_at`.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end

              class NoticePeriod < ::Stripe::RequestParams
                # The interval type of notice period commitment.
                attr_accessor :interval
                # The number of intervals in the notice period. Defaults to 1 when omitted.
                attr_accessor :interval_count

                def initialize(interval: nil, interval_count: nil)
                  @interval = interval
                  @interval_count = interval_count
                end
              end

              class RecurringInterval < ::Stripe::RequestParams
                # The interval type of recurring interval commitment.
                attr_accessor :interval
                # The number of intervals in the recurring interval. Defaults to 1 when omitted.
                attr_accessor :interval_count

                def initialize(interval: nil, interval_count: nil)
                  @interval = interval
                  @interval_count = interval_count
                end
              end

              class StartsAt < ::Stripe::RequestParams
                # The start timestamp. Required only when `type` is `timestamp`.
                attr_accessor :timestamp
                # The type of `starts_at`.
                attr_accessor :type

                def initialize(timestamp: nil, type: nil)
                  @timestamp = timestamp
                  @type = type
                end
              end
              # When the commitment ends. `null` means the commitment has no end.
              attr_accessor :ends_at
              # Update the `notice_period` commitment.
              attr_accessor :notice_period
              # Update the `recurring_interval` commitment.
              attr_accessor :recurring_interval
              # When the commitment starts.
              attr_accessor :starts_at

              def initialize(
                ends_at: nil,
                notice_period: nil,
                recurring_interval: nil,
                starts_at: nil
              )
                @ends_at = ends_at
                @notice_period = notice_period
                @recurring_interval = recurring_interval
                @starts_at = starts_at
              end
            end
            # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object. To remove a key, set its value to `null`. Omitted keys stay unchanged.
            attr_accessor :metadata
            # Changes to a `pricing_override` term. You can change only its dates. To change the price, criteria, or priority
            # of an override that hasn't started, remove it and add a new one. For an override that has started, set its
            # `ends_at` to `{type: "now"}` and add a new override.
            attr_accessor :pricing_override
            # Changes to a `recurring_price` term.
            attr_accessor :recurring_price
            # Changes to a `scheduled_fee` term.
            attr_accessor :scheduled_fee
            # The term to update, by ID or `lookup_key`.
            attr_accessor :term
            # Must match the existing term's type. The time commitment type is immutable.
            attr_accessor :time_commitment

            def initialize(
              metadata: nil,
              pricing_override: nil,
              recurring_price: nil,
              scheduled_fee: nil,
              term: nil,
              time_commitment: nil
            )
              @metadata = metadata
              @pricing_override = pricing_override
              @recurring_price = recurring_price
              @scheduled_fee = scheduled_fee
              @term = term
              @time_commitment = time_commitment
            end

            def self.field_encodings
              @field_encodings = {
                recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
          attr_accessor :add_term
          # A term to remove. On a `draft` contract, you can remove any `recurring_price`, `pricing_override`, or
          # `scheduled_fee` term. On an `active` contract, you can remove a `recurring_price` or `pricing_override` term only
          # before it starts, and a `scheduled_fee` term only before its first bill time.
          attr_accessor :remove_term
          # The kind of change: `add_term`, `update_term`, or `remove_term`. You must also send the attribute with the same
          # name.
          attr_accessor :type
          # Changes to an existing term.
          attr_accessor :update_term

          def initialize(add_term: nil, remove_term: nil, type: nil, update_term: nil)
            @add_term = add_term
            @remove_term = remove_term
            @type = type
            @update_term = update_term
          end

          def self.field_encodings
            @field_encodings = {
              add_term: {
                kind: :object,
                fields: {
                  pricing_override: {
                    kind: :object,
                    fields: {
                      multiply: { kind: :object, fields: { factor: :decimal_string } },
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
                  recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
                  recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
            attr_accessor :interval
            # The number of units. For example, `30` with an `interval` of `day` is 30 days.
            attr_accessor :interval_count

            def initialize(interval: nil, interval_count: nil)
              @interval = interval
              @interval_count = interval_count
            end
          end

          class Tax < ::Stripe::RequestParams
            # How Stripe calculates tax. Use `automatic` to let Stripe Tax calculate tax based on the customer's information.
            attr_accessor :type

            def initialize(type: nil)
              @type = type
            end
          end
          # How Stripe collects payment. With `charge_automatically`, Stripe charges the customer's payment method. With
          # `send_invoice`, Stripe emails the invoice and the customer pays it by the due date.
          attr_accessor :collection_method
          # The ID of the payment method to charge for the contract's invoices, for example `pm_123`. To fall back to the
          # customer's default payment method, set this to `null` or an empty string. Omitted values stay unchanged.
          attr_accessor :default_payment_method
          # How long the customer has to pay an invoice before it's past due. For example, `{interval: "day", interval_count:
          # 30}` gives the customer 30 days. You can set this only when `collection_method` is `send_invoice`.
          attr_accessor :invoice_time_until_due
          # The ID of a payment method configuration, for example `pmc_123`. It controls which payment methods the customer can
          # use to pay invoices. To fall back to the customer's setting or your account's default, set this to `null` or an
          # empty string.
          attr_accessor :payment_method_configuration
          # How Stripe calculates tax on the contract's invoices. For example, use `{type: "automatic"}` to let Stripe Tax
          # calculate tax.
          attr_accessor :tax

          def initialize(
            collection_method: nil,
            default_payment_method: nil,
            invoice_time_until_due: nil,
            payment_method_configuration: nil,
            tax: nil
          )
            @collection_method = collection_method
            @default_payment_method = default_payment_method
            @invoice_time_until_due = invoice_time_until_due
            @payment_method_configuration = payment_method_configuration
            @tax = tax
          end
        end

        class Cancellation < ::Stripe::RequestParams
          class EffectiveAt < ::Stripe::RequestParams
            # The cancellation update to apply.
            attr_accessor :type

            def initialize(type: nil)
              @type = type
            end
          end
          # Set `type` to `none` to remove a pending cancellation. Omission leaves it unchanged.
          attr_accessor :effective_at

          def initialize(effective_at: nil)
            @effective_at = effective_at
          end
        end
        # Changes to the contract's terms. Stripe applies all actions together: if one action fails, Stripe applies none of
        # them. For example, to add 10 seats and end a pricing override term early in one request, send two `update_term`
        # actions: one that sets the seat term's `recurring_price.quantity` to the new total, and one that sets the pricing
        # override term's `pricing_override.ends_at` to `{type: "now"}`.
        attr_accessor :actions
        # Changes to how Stripe calculates and collects the contract's invoices. Omitted settings stay unchanged.
        attr_accessor :billing_settings
        # Update scheduled cancellation. Applies before term actions.
        attr_accessor :cancellation
        # Your own reference number for the contract, for example `C-2026-0001`. You can change it only while the contract is
        # a `draft`. It must be unique among your `draft` and `active` contracts. Maximum length of 200 characters.
        attr_accessor :contract_number
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        attr_accessor :include
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object. To remove a key, set its value to `null`. Omitted keys stay unchanged.
        attr_accessor :metadata

        def initialize(
          actions: nil,
          billing_settings: nil,
          cancellation: nil,
          contract_number: nil,
          include: nil,
          metadata: nil
        )
          @actions = actions
          @billing_settings = billing_settings
          @cancellation = cancellation
          @contract_number = contract_number
          @include = include
          @metadata = metadata
        end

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
                          multiply: { kind: :object, fields: { factor: :decimal_string } },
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
                      recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
                      recurring_price: { kind: :object, fields: { quantity: :decimal_string } },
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
