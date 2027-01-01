# File generated from our OpenAPI spec
# frozen_string_literal: true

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
        OBJECT_NAME = "v2.billing.contract_term"
        def self.object_name
          "v2.billing.contract_term"
        end

        class PricingOverride < ::Stripe::StripeObject
          class Criterion < ::Stripe::StripeObject
            # The IDs of the `recurring_price` and `scheduled_fee` terms that the rule names.
            attr_reader :terms
            # Whether the rule selects terms (`include`) or removes them from the selection (`exclude`).
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class EndsAt < ::Stripe::StripeObject
            # The exclusive end time.
            attr_reader :timestamp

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
            attr_reader :factor

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { factor: :decimal_string }
            end
          end

          class Overwrite < ::Stripe::StripeObject
            class Tier < ::Stripe::StripeObject
              # A fixed amount for the tier in the smallest currency unit, as a decimal string. With `graduated`, Stripe adds the
              # flat amount of each tier that the quantity reaches. With `volume`, Stripe adds only the flat amount of the selected
              # tier.
              attr_reader :flat_amount_decimal
              # The price of each unit in this tier in the smallest currency unit, as a decimal string.
              attr_reader :unit_amount_decimal
              # The largest quantity in this tier. The tier includes this quantity. Empty for the last tier, which has no upper
              # limit.
              attr_reader :up_to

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
            attr_reader :billing_scheme
            # The price tiers, from the lowest quantity to the highest.
            attr_reader :tiers
            # How Stripe uses `tiers`: `graduated` or `volume`. For more information, see [tiered
            # pricing](/docs/subscriptions/pricing-models/tiered-pricing).
            attr_reader :tiers_mode
            # The new price of one unit in the smallest currency unit, as a decimal string. For example, `"1500"` in `usd` is
            # $15.00 per unit.
            attr_reader :unit_amount_decimal

            def self.inner_class_types
              @inner_class_types = { tiers: Tier }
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
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Rules that choose which terms the override applies to. If this is empty, the override applies to all
          # `recurring_price` and `scheduled_fee` terms on the contract.
          attr_reader :criteria
          # When the override stops changing prices. Empty if the override is open-ended.
          attr_reader :ends_at
          # How much to multiply the price by. Present when `type` is `multiply`.
          attr_reader :multiply
          # The new price. Present when `type` is `overwrite`.
          attr_reader :overwrite
          # Decides which override wins when more than one override applies to the same term at the same time. Lower numbers
          # win. An override without a priority loses to any override that has one. If two overrides have the same priority, or
          # neither has one, an `overwrite` override wins over a `multiply` override. If they're also the same type, the
          # override that comes first in the contract's list of terms wins. Overrides don't combine: only the winning override
          # changes the price.
          attr_reader :priority
          # When the override starts to change prices.
          attr_reader :starts_at
          # How the override changes the price. With `multiply`, Stripe multiplies the original price by a factor, for example
          # `0.8` for 20% off. With `overwrite`, Stripe replaces the original price with a new price.
          attr_reader :type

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

        class RecurringPrice < ::Stripe::StripeObject
          class EndsAt < ::Stripe::StripeObject
            # The exclusive end time.
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class StartsAt < ::Stripe::StripeObject
            # The start time. The period includes this exact time.
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The exclusive end of the term. Empty if the term is open-ended.
          attr_reader :ends_at
          # The ID of the recurring price to bill, for example `price_123`. The price sets the amount and the billing interval,
          # such as $20 per seat each month.
          attr_reader :price
          # The current number of units, as a decimal string. For example, `"50"` for 50 seats. To see how the quantity changed
          # over time, use the List contract term quantity changes endpoint.
          attr_reader :quantity
          # When the term starts.
          attr_reader :starts_at

          def self.inner_class_types
            @inner_class_types = { ends_at: EndsAt, starts_at: StartsAt }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { quantity: :decimal_string }
          end
        end

        class ScheduledFee < ::Stripe::StripeObject
          class BillSchedule < ::Stripe::StripeObject
            class Custom < ::Stripe::StripeObject
              class BillAt < ::Stripe::StripeObject
                # The time at which Stripe bills the amount.
                attr_reader :timestamp

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # When Stripe bills this payment.
              attr_reader :bill_at
              # The number of units, as a decimal string. For example, a `unit_amount_decimal` of `"10000"` and a `quantity` of
              # `"3"` bills $300.00 in `usd`.
              attr_reader :quantity
              # The price of one unit in the smallest currency unit, as a decimal string. For example, `"250000"` in `usd` is
              # $2,500.00.
              attr_reader :unit_amount_decimal

              def self.inner_class_types
                @inner_class_types = { bill_at: BillAt }
              end

              def self.field_remappings
                @field_remappings = {}
              end

              def self.field_encodings
                @field_encodings = { quantity: :decimal_string, unit_amount_decimal: :decimal_string }
              end
            end
            # The payments, with the amount and bill time of each. Payments that Stripe already billed stay in the list.
            attr_reader :custom
            # The kind of schedule. With `custom`, each payment is listed in `custom`.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = { custom: Custom }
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
                    fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
                  },
                },
              }
            end
          end

          class ServicePeriod < ::Stripe::StripeObject
            class EndsAt < ::Stripe::StripeObject
              # The exclusive end time.
              attr_reader :timestamp

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class StartsAt < ::Stripe::StripeObject
              # The start time. The period includes this exact time.
              attr_reader :timestamp

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The exclusive end of the service period.
            attr_reader :ends_at
            # The inclusive start of the service period.
            attr_reader :starts_at

            def self.inner_class_types
              @inner_class_types = { ends_at: EndsAt, starts_at: StartsAt }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The payments of the fee, with the amount and bill time of each. Payments that Stripe already billed stay in the
          # list.
          attr_reader :bill_schedule
          # The ID of the product that the fee bills, for example `prod_123`.
          attr_reader :product
          # The period that the fee pays for, for example the year of onboarding support that a setup fee covers. Stripe shows
          # this period on the invoice and uses it for revenue recognition.
          attr_reader :service_period

          def self.inner_class_types
            @inner_class_types = { bill_schedule: BillSchedule, service_period: ServicePeriod }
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
                      fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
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
            attr_reader :timestamp

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class NoticePeriod < ::Stripe::StripeObject
            # The interval type of notice period commitment.
            attr_reader :interval
            # The number of intervals in the notice period.
            attr_reader :interval_count

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class RecurringInterval < ::Stripe::StripeObject
            # The interval type of recurring interval commitment.
            attr_reader :interval
            # The number of intervals in the recurring interval.
            attr_reader :interval_count

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class StartsAt < ::Stripe::StripeObject
            # The start timestamp.
            attr_reader :timestamp
            # The type of `starts_at`.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # When the commitment ends. `null` means the commitment has no end.
          attr_reader :ends_at
          # Present when `type` is `notice_period`.
          attr_reader :notice_period
          # Present when `type` is `recurring_interval`.
          attr_reader :recurring_interval
          # When the commitment starts.
          attr_reader :starts_at
          # The type of cancellation restriction imposed by this commitment.
          attr_reader :type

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
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # Your own unique name for the term, for example `platform_fee`. You can use it instead of the term ID to refer to
        # the term in requests. It's unique among all terms on the contract.
        attr_reader :lookup_key
        # Set of [key-value pairs](/docs/api/metadata) that you can attach to an object.
        attr_reader :metadata
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Details of the pricing override. Present when `type` is `pricing_override`.
        attr_reader :pricing_override
        # Details of the recurring price. Present when `type` is `recurring_price`.
        attr_reader :recurring_price
        # Details of the scheduled fee. Present when `type` is `scheduled_fee`.
        attr_reader :scheduled_fee
        # Present when `type` is `time_commitment`.
        attr_reader :time_commitment
        # The kind of term. The attribute with the same name as the type holds the term's details. For example, if `type` is
        # `recurring_price`, then `recurring_price` holds the details of the term.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = {
            pricing_override: PricingOverride,
            recurring_price: RecurringPrice,
            scheduled_fee: ScheduledFee,
            time_commitment: TimeCommitment,
          }
        end

        def self.field_remappings
          @field_remappings = {}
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
                        fields: { quantity: :decimal_string, unit_amount_decimal: :decimal_string },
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
