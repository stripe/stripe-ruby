# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      # A term is one part of a contract's agreement. Each term has a `type`, and the attribute with the same name holds its
      # details. For example, a term with `type: "recurring_price"` has its details in `recurring_price`. A `recurring_price`
      # term bills a recurring price on a regular interval, such as 50 seats at $20 per seat each month. A `scheduled_fee`
      # term bills a product for amounts at times that you choose, such as a $5,000 setup fee. A `pricing_override` term
      # changes the price of other terms for a period of time, such as 20% off for the first three months. Terms keep a
      # display order, and new terms show first. Give a term a `lookup_key` so that you can refer to it by your own name
      # instead of its ID.
      class ContractTerm < APIResource
        class PricingOverride < ::Stripe::StripeObject
          class Criterion < ::Stripe::StripeObject
            # The IDs of the `recurring_price` and `scheduled_fee` terms that the rule names.
            sig { returns(T.nilable(T::Array[String])) }
            def terms; end
            # Whether the rule selects terms (`include`) or removes them from the selection (`exclude`).
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class EndsAt < ::Stripe::StripeObject
            # The exclusive end time.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Multiply < ::Stripe::StripeObject
            # The number to multiply the original price by, as a decimal string. For example, `"0.85"` gives 15% off, and `"1.1"`
            # adds 10%.
            sig { returns(BigDecimal) }
            def factor; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {factor: :decimal_string}
            end
          end
          class Overwrite < ::Stripe::StripeObject
            class Tier < ::Stripe::StripeObject
              # A fixed amount for the tier in the smallest currency unit, as a decimal string. With `graduated`, Stripe adds the
              # flat amount of each tier that the quantity reaches. With `volume`, Stripe adds only the flat amount of the selected
              # tier.
              sig { returns(T.nilable(BigDecimal)) }
              def flat_amount_decimal; end
              # The price of each unit in this tier in the smallest currency unit, as a decimal string.
              sig { returns(T.nilable(BigDecimal)) }
              def unit_amount_decimal; end
              # The largest quantity in this tier. The tier includes this quantity. Empty for the last tier, which has no upper
              # limit.
              sig { returns(T.nilable(Integer)) }
              def up_to; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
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
            sig { returns(T.nilable(String)) }
            def billing_scheme; end
            # The price tiers, from the lowest quantity to the highest.
            sig { returns(T.nilable(T::Array[Tier])) }
            def tiers; end
            # How Stripe uses `tiers`: `graduated` or `volume`. For more information, see [tiered
            # pricing](/docs/subscriptions/pricing-models/tiered-pricing).
            sig { returns(T.nilable(String)) }
            def tiers_mode; end
            # The new price of one unit in the smallest currency unit, as a decimal string. For example, `"1500"` in `usd` is
            # $15.00 per unit.
            sig { returns(T.nilable(BigDecimal)) }
            def unit_amount_decimal; end
            def self.inner_class_types
              @inner_class_types = {tiers: Tier}
            end
            def self.field_remappings
              @field_remappings = {}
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
          class StartsAt < ::Stripe::StripeObject
            # The start time. The period includes this exact time.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Rules that choose which terms the override applies to. If this is empty, the override applies to all
          # `recurring_price` and `scheduled_fee` terms on the contract.
          sig { returns(T::Array[Criterion]) }
          def criteria; end
          # When the override stops changing prices. Empty if the override is open-ended.
          sig { returns(T.nilable(EndsAt)) }
          def ends_at; end
          # How much to multiply the price by. Present when `type` is `multiply`.
          sig { returns(T.nilable(Multiply)) }
          def multiply; end
          # The new price. Present when `type` is `overwrite`.
          sig { returns(T.nilable(Overwrite)) }
          def overwrite; end
          # Decides which override wins when more than one override applies to the same term at the same time. Lower numbers
          # win. An override without a priority loses to any override that has one. If two overrides have the same priority, or
          # neither has one, an `overwrite` override wins over a `multiply` override. If they're also the same type, the
          # override that comes first in the contract's list of terms wins. Overrides don't combine: only the winning override
          # changes the price.
          sig { returns(T.nilable(Integer)) }
          def priority; end
          # When the override starts to change prices.
          sig { returns(StartsAt) }
          def starts_at; end
          # How the override changes the price. With `multiply`, Stripe multiplies the original price by a factor, for example
          # `0.8` for 20% off. With `overwrite`, Stripe replaces the original price with a new price.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              criteria: Criterion,
              ends_at: EndsAt,
              multiply: Multiply,
              overwrite: Overwrite,
              starts_at: StartsAt,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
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
        class RecurringPrice < ::Stripe::StripeObject
          class EndsAt < ::Stripe::StripeObject
            # The exclusive end time.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class StartsAt < ::Stripe::StripeObject
            # The start time. The period includes this exact time.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The exclusive end of the term. Empty if the term is open-ended.
          sig { returns(T.nilable(EndsAt)) }
          def ends_at; end
          # The ID of the recurring price to bill, for example `price_123`. The price sets the amount and the billing interval,
          # such as $20 per seat each month.
          sig { returns(String) }
          def price; end
          # The current number of units, as a decimal string. For example, `"50"` for 50 seats. To see how the quantity changed
          # over time, use the List contract term quantity changes endpoint.
          sig { returns(T.nilable(BigDecimal)) }
          def quantity; end
          # When the term starts.
          sig { returns(StartsAt) }
          def starts_at; end
          def self.inner_class_types
            @inner_class_types = {ends_at: EndsAt, starts_at: StartsAt}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {quantity: :decimal_string}
          end
        end
        class ScheduledFee < ::Stripe::StripeObject
          class BillSchedule < ::Stripe::StripeObject
            class Custom < ::Stripe::StripeObject
              class BillAt < ::Stripe::StripeObject
                # The time at which Stripe bills the amount.
                sig { returns(String) }
                def timestamp; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # When Stripe bills this payment.
              sig { returns(BillAt) }
              def bill_at; end
              # The number of units, as a decimal string. For example, a `unit_amount_decimal` of `"10000"` and a `quantity` of
              # `"3"` bills $300.00 in `usd`.
              sig { returns(BigDecimal) }
              def quantity; end
              # The price of one unit in the smallest currency unit, as a decimal string. For example, `"250000"` in `usd` is
              # $2,500.00.
              sig { returns(BigDecimal) }
              def unit_amount_decimal; end
              def self.inner_class_types
                @inner_class_types = {bill_at: BillAt}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {quantity: :decimal_string, unit_amount_decimal: :decimal_string}
              end
            end
            # The payments, with the amount and bill time of each. Payments that Stripe already billed stay in the list.
            sig { returns(T::Array[Custom]) }
            def custom; end
            # The kind of schedule. With `custom`, each payment is listed in `custom`.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {custom: Custom}
            end
            def self.field_remappings
              @field_remappings = {}
            end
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
          class ServicePeriod < ::Stripe::StripeObject
            class EndsAt < ::Stripe::StripeObject
              # The exclusive end time.
              sig { returns(String) }
              def timestamp; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class StartsAt < ::Stripe::StripeObject
              # The start time. The period includes this exact time.
              sig { returns(String) }
              def timestamp; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The exclusive end of the service period.
            sig { returns(EndsAt) }
            def ends_at; end
            # The inclusive start of the service period.
            sig { returns(StartsAt) }
            def starts_at; end
            def self.inner_class_types
              @inner_class_types = {ends_at: EndsAt, starts_at: StartsAt}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The payments of the fee, with the amount and bill time of each. Payments that Stripe already billed stay in the
          # list.
          sig { returns(BillSchedule) }
          def bill_schedule; end
          # The ID of the product that the fee bills, for example `prod_123`.
          sig { returns(String) }
          def product; end
          # The period that the fee pays for, for example the year of onboarding support that a setup fee covers. Stripe shows
          # this period on the invoice and uses it for revenue recognition.
          sig { returns(T.nilable(ServicePeriod)) }
          def service_period; end
          def self.inner_class_types
            @inner_class_types = {bill_schedule: BillSchedule, service_period: ServicePeriod}
          end
          def self.field_remappings
            @field_remappings = {}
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
                      fields: {quantity: :decimal_string, unit_amount_decimal: :decimal_string},
                    },
                  },
                },
              },
            }
          end
        end
        class TimeCommitment < ::Stripe::StripeObject
          class EndsAt < ::Stripe::StripeObject
            # The exclusive end time.
            sig { returns(String) }
            def timestamp; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class NoticePeriod < ::Stripe::StripeObject
            # The interval type of notice period commitment.
            sig { returns(String) }
            def interval; end
            # The number of intervals in the notice period.
            sig { returns(Integer) }
            def interval_count; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class RecurringInterval < ::Stripe::StripeObject
            # The interval type of recurring interval commitment.
            sig { returns(String) }
            def interval; end
            # The number of intervals in the recurring interval.
            sig { returns(Integer) }
            def interval_count; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class StartsAt < ::Stripe::StripeObject
            # The start timestamp.
            sig { returns(T.nilable(String)) }
            def timestamp; end
            # The type of `starts_at`.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # When the commitment ends. `null` means the commitment has no end.
          sig { returns(T.nilable(EndsAt)) }
          def ends_at; end
          # Present when `type` is `notice_period`.
          sig { returns(T.nilable(NoticePeriod)) }
          def notice_period; end
          # Present when `type` is `recurring_interval`.
          sig { returns(T.nilable(RecurringInterval)) }
          def recurring_interval; end
          # When the commitment starts.
          sig { returns(StartsAt) }
          def starts_at; end
          # The type of cancellation restriction imposed by this commitment.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              ends_at: EndsAt,
              notice_period: NoticePeriod,
              recurring_interval: RecurringInterval,
              starts_at: StartsAt,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Unique identifier for the term, for example `ctrm_123`. The ID stays the same when you update the term.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Your own unique name for the term, for example `platform_fee`. You can use it instead of the term ID to refer to
        # the term in requests. It's unique among all terms on the contract.
        sig { returns(T.nilable(String)) }
        def lookup_key; end
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Details of the pricing override. Present when `type` is `pricing_override`.
        sig { returns(T.nilable(PricingOverride)) }
        def pricing_override; end
        # Details of the recurring price. Present when `type` is `recurring_price`.
        sig { returns(T.nilable(RecurringPrice)) }
        def recurring_price; end
        # Details of the scheduled fee. Present when `type` is `scheduled_fee`.
        sig { returns(T.nilable(ScheduledFee)) }
        def scheduled_fee; end
        # Present when `type` is `time_commitment`.
        sig { returns(T.nilable(TimeCommitment)) }
        def time_commitment; end
        # The kind of term. The attribute with the same name as the type holds the term's details. For example, if `type` is
        # `recurring_price`, then `recurring_price` holds the details of the term.
        sig { returns(String) }
        def type; end
      end
    end
  end
end