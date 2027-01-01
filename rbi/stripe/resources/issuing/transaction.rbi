# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Issuing
    # Any use of an [issued card](https://docs.stripe.com/issuing) that results in funds entering or leaving
    # your Stripe account, such as a completed purchase or refund, is represented by an Issuing
    # `Transaction` object.
    #
    # Related guide: [Issued card transactions](https://docs.stripe.com/issuing/purchases/transactions)
    class Transaction < APIResource
      class AmountDetails < ::Stripe::StripeObject
        # The fee charged by the ATM for the cash withdrawal.
        sig { returns(T.nilable(Integer)) }
        def atm_fee; end
        # The amount of cash requested by the cardholder.
        sig { returns(T.nilable(Integer)) }
        def cashback_amount; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class AtmData < ::Stripe::StripeObject
        # The ATM location as provided by the card network, such as a street address or branch descriptor. Not a validated postal address.
        sig { returns(T.nilable(String)) }
        def location_descriptor; end
        # The ATM institution or operator name, label, or identifier as provided by the card network. Not guaranteed to be human-readable.
        sig { returns(T.nilable(String)) }
        def name_descriptor; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CryptoTransaction < ::Stripe::StripeObject
        class CryptoTransactionConfirmed < ::Stripe::StripeObject
          class Fee < ::Stripe::StripeObject
            # The fee amount.
            sig { returns(String) }
            def amount; end
            # The fee currency.
            sig { returns(String) }
            def currency; end
            # The fee type.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the confirmed transaction.
          sig { returns(String) }
          def amount; end
          # The upcharged MCC amount, if one was applied.
          sig { returns(T.nilable(String)) }
          def amount_mcc_upcharged; end
          # The blockchain network for the confirmed transaction.
          sig { returns(String) }
          def chain; end
          # When the transaction was confirmed onchain.
          sig { returns(Integer) }
          def confirmed_at; end
          # The currency of the crypto transaction amount.
          sig { returns(String) }
          def currency; end
          # Fees associated with the transaction.
          sig { returns(T::Array[Fee]) }
          def fees; end
          # The source wallet address for the transaction.
          sig { returns(String) }
          def from_address; end
          # Memo metadata attached to the transaction, if present.
          sig { returns(T.nilable(String)) }
          def memo; end
          # The destination wallet address for the transaction.
          sig { returns(String) }
          def to_address; end
          # The blockchain transaction hash.
          sig { returns(String) }
          def transaction_hash; end
          def self.inner_class_types
            @inner_class_types = {fees: Fee}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CryptoTransactionFailed < ::Stripe::StripeObject
          class Fee < ::Stripe::StripeObject
            # The fee amount.
            sig { returns(String) }
            def amount; end
            # The fee currency.
            sig { returns(String) }
            def currency; end
            # The fee type.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the failed transaction.
          sig { returns(String) }
          def amount; end
          # The upcharged MCC amount, if one was applied.
          sig { returns(T.nilable(String)) }
          def amount_mcc_upcharged; end
          # The blockchain network for the failed transaction.
          sig { returns(String) }
          def chain; end
          # The currency of the crypto transaction amount.
          sig { returns(String) }
          def currency; end
          # When the transaction failed.
          sig { returns(Integer) }
          def failed_at; end
          # The reason the transaction failed.
          sig { returns(String) }
          def failure_reason; end
          # Fees associated with the transaction.
          sig { returns(T::Array[Fee]) }
          def fees; end
          # The source wallet address for the attempted transaction.
          sig { returns(String) }
          def from_address; end
          # Memo metadata attached to the transaction, if present.
          sig { returns(T.nilable(String)) }
          def memo; end
          # The destination wallet address for the attempted transaction when one exists.
          sig { returns(T.nilable(String)) }
          def to_address; end
          # The blockchain transaction hash when one exists.
          sig { returns(T.nilable(String)) }
          def transaction_hash; end
          def self.inner_class_types
            @inner_class_types = {fees: Fee}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The confirmed crypto transaction details when `type` is `crypto_transaction_confirmed`; otherwise null.
        sig { returns(T.nilable(CryptoTransactionConfirmed)) }
        def crypto_transaction_confirmed; end
        # The failed crypto transaction details when `type` is `crypto_transaction_failed`; otherwise null.
        sig { returns(T.nilable(CryptoTransactionFailed)) }
        def crypto_transaction_failed; end
        # The crypto transaction variant for this array entry.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {
            crypto_transaction_confirmed: CryptoTransactionConfirmed,
            crypto_transaction_failed: CryptoTransactionFailed,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class FlexibleCredential < ::Stripe::StripeObject
        # The funding source of the secondary credential.
        sig { returns(T.nilable(String)) }
        def funding; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class MerchantData < ::Stripe::StripeObject
        # A categorization of the seller's type of business. See our [merchant categories guide](https://docs.stripe.com/issuing/merchant-categories) for a list of possible values.
        sig { returns(String) }
        def category; end
        # The merchant category code for the seller’s business
        sig { returns(String) }
        def category_code; end
        # City where the seller is located
        sig { returns(T.nilable(String)) }
        def city; end
        # Country where the seller is located
        sig { returns(T.nilable(String)) }
        def country; end
        # Name of the seller
        sig { returns(T.nilable(String)) }
        def name; end
        # Identifier assigned to the seller by the card network. Different card networks may assign different network_id fields to the same merchant.
        sig { returns(String) }
        def network_id; end
        # The identifier of the payment facilitator (PayFac) that processed this authorization, as assigned by the card network. Null when the transaction was not processed through a PayFac.
        sig { returns(T.nilable(String)) }
        def payment_facilitator_id; end
        # Postal code where the seller is located
        sig { returns(T.nilable(String)) }
        def postal_code; end
        # State where the seller is located
        sig { returns(T.nilable(String)) }
        def state; end
        # The identifier of the sub-merchant involved in this authorization, as assigned by the payment facilitator. Null when the transaction was not processed through a PayFac or when no sub-merchant ID was provided.
        sig { returns(T.nilable(String)) }
        def sub_merchant_id; end
        # The seller's tax identification number. Currently populated for French merchants only.
        sig { returns(T.nilable(String)) }
        def tax_id; end
        # An ID assigned by the seller to the location of the sale.
        sig { returns(T.nilable(String)) }
        def terminal_id; end
        # URL provided by the merchant on a 3DS request
        sig { returns(T.nilable(String)) }
        def url; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class NetworkData < ::Stripe::StripeObject
        class TraceId < ::Stripe::StripeObject
          # The unique reference number within the specified financial network on the specified network date.
          sig { returns(T.nilable(String)) }
          def banknet_reference_number; end
          # The identifier of the program or service.
          sig { returns(T.nilable(String)) }
          def financial_network_code; end
          # The card network's record date for this transaction.
          sig { returns(T.nilable(String)) }
          def network_date; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The network-provided acquirer reference number for this transaction, if available. Use this value for downstream operational workflows such as filing disputes with the card network.
        sig { returns(T.nilable(String)) }
        def acquirer_reference_number; end
        # The two-letter country code of the acquirer ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
        sig { returns(T.nilable(String)) }
        def acquiring_institution_country; end
        # Identifier assigned to the acquirer by the card network. Sometimes this value is not provided by the network; in this case, the value will be null.
        sig { returns(T.nilable(String)) }
        def acquiring_institution_id; end
        # A code created by Stripe which is shared with the merchant to validate the authorization. This field will be populated if the authorization message was approved. The code typically starts with the letter "S", followed by a six-digit number. For example, "S498162". Please note that the code is not guaranteed to be unique across authorizations.
        sig { returns(T.nilable(String)) }
        def authorization_code; end
        # The date the transaction was processed by the card network. This can be different from the date the seller recorded the transaction depending on when the acquirer submits the transaction to the network.
        sig { returns(T.nilable(String)) }
        def processing_date; end
        # Identifier assigned by the acquirer to track all messages related to this transaction.
        sig { returns(T.nilable(String)) }
        def retrieval_reference_number; end
        # The card network over which Stripe received the transaction. This field may differ from the associated card’s primary network.
        sig { returns(T.nilable(String)) }
        def routed_network; end
        # Mastercard identifier assigned by the card network for the transaction.
        sig { returns(T.nilable(TraceId)) }
        def trace_id; end
        # Unique identifier for the authorization assigned by the card network used to match subsequent messages, disputes, and transactions.
        sig { returns(T.nilable(String)) }
        def transaction_id; end
        def self.inner_class_types
          @inner_class_types = {trace_id: TraceId}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PurchaseDetails < ::Stripe::StripeObject
        class Fleet < ::Stripe::StripeObject
          class CardholderPromptData < ::Stripe::StripeObject
            # Driver ID.
            sig { returns(T.nilable(String)) }
            def driver_id; end
            # Odometer reading.
            sig { returns(T.nilable(Integer)) }
            def odometer; end
            # An alphanumeric ID. This field is used when a vehicle ID, driver ID, or generic ID is entered by the cardholder, but the merchant or card network did not specify the prompt type.
            sig { returns(T.nilable(String)) }
            def unspecified_id; end
            # User ID.
            sig { returns(T.nilable(String)) }
            def user_id; end
            # Vehicle number.
            sig { returns(T.nilable(String)) }
            def vehicle_number; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class ReportedBreakdown < ::Stripe::StripeObject
            class Fuel < ::Stripe::StripeObject
              # Gross fuel amount that should equal Fuel Volume multiplied by Fuel Unit Cost, inclusive of taxes.
              sig { returns(T.nilable(BigDecimal)) }
              def gross_amount_decimal; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}}
              end
            end
            class NonFuel < ::Stripe::StripeObject
              # Gross non-fuel amount that should equal the sum of the line items, inclusive of taxes.
              sig { returns(T.nilable(BigDecimal)) }
              def gross_amount_decimal; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}}
              end
            end
            class Tax < ::Stripe::StripeObject
              # Amount of state or provincial Sales Tax included in the transaction amount. Null if not reported by merchant or not subject to tax.
              sig { returns(T.nilable(BigDecimal)) }
              def local_amount_decimal; end
              # Amount of national Sales Tax or VAT included in the transaction amount. Null if not reported by merchant or not subject to tax.
              sig { returns(T.nilable(BigDecimal)) }
              def national_amount_decimal; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {
                  local_amount_decimal: {kind: :nullable, inner: :decimal_string},
                  national_amount_decimal: {kind: :nullable, inner: :decimal_string},
                }
              end
            end
            # Breakdown of fuel portion of the purchase.
            sig { returns(T.nilable(Fuel)) }
            def fuel; end
            # Breakdown of non-fuel portion of the purchase.
            sig { returns(T.nilable(NonFuel)) }
            def non_fuel; end
            # Information about tax included in this transaction.
            sig { returns(T.nilable(Tax)) }
            def tax; end
            def self.inner_class_types
              @inner_class_types = {fuel: Fuel, non_fuel: NonFuel, tax: Tax}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {
                fuel: {
                  kind: :nullable,
                  inner: {
                    kind: :object,
                    fields: {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}},
                  },
                },
                non_fuel: {
                  kind: :nullable,
                  inner: {
                    kind: :object,
                    fields: {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}},
                  },
                },
                tax: {
                  kind: :nullable,
                  inner: {
                    kind: :object,
                    fields: {
                      local_amount_decimal: {kind: :nullable, inner: :decimal_string},
                      national_amount_decimal: {kind: :nullable, inner: :decimal_string},
                    },
                  },
                },
              }
            end
          end
          # Answers to prompts presented to cardholder at point of sale.
          sig { returns(T.nilable(CardholderPromptData)) }
          def cardholder_prompt_data; end
          # The type of purchase. One of `fuel_purchase`, `non_fuel_purchase`, or `fuel_and_non_fuel_purchase`.
          sig { returns(T.nilable(String)) }
          def purchase_type; end
          # More information about the total amount. This information is not guaranteed to be accurate as some merchants may provide unreliable data.
          sig { returns(T.nilable(ReportedBreakdown)) }
          def reported_breakdown; end
          # The type of fuel service. One of `non_fuel_transaction`, `full_service`, or `self_service`.
          sig { returns(T.nilable(String)) }
          def service_type; end
          def self.inner_class_types
            @inner_class_types = {
              cardholder_prompt_data: CardholderPromptData,
              reported_breakdown: ReportedBreakdown,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              reported_breakdown: {
                kind: :nullable,
                inner: {
                  kind: :object,
                  fields: {
                    fuel: {
                      kind: :nullable,
                      inner: {
                        kind: :object,
                        fields: {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}},
                      },
                    },
                    non_fuel: {
                      kind: :nullable,
                      inner: {
                        kind: :object,
                        fields: {gross_amount_decimal: {kind: :nullable, inner: :decimal_string}},
                      },
                    },
                    tax: {
                      kind: :nullable,
                      inner: {
                        kind: :object,
                        fields: {
                          local_amount_decimal: {kind: :nullable, inner: :decimal_string},
                          national_amount_decimal: {kind: :nullable, inner: :decimal_string},
                        },
                      },
                    },
                  },
                },
              },
            }
          end
        end
        class Flight < ::Stripe::StripeObject
          class Segment < ::Stripe::StripeObject
            # The three-letter IATA airport code of the flight's destination.
            sig { returns(T.nilable(String)) }
            def arrival_airport_code; end
            # The airline carrier code.
            sig { returns(T.nilable(String)) }
            def carrier; end
            # The three-letter IATA airport code that the flight departed from.
            sig { returns(T.nilable(String)) }
            def departure_airport_code; end
            # The flight number.
            sig { returns(T.nilable(String)) }
            def flight_number; end
            # The flight's service class.
            sig { returns(T.nilable(String)) }
            def service_class; end
            # Whether a stopover is allowed on this flight.
            sig { returns(T.nilable(T::Boolean)) }
            def stopover_allowed; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The time that the flight departed.
          sig { returns(T.nilable(Integer)) }
          def departure_at; end
          # The name of the passenger.
          sig { returns(T.nilable(String)) }
          def passenger_name; end
          # Whether the ticket is refundable.
          sig { returns(T.nilable(T::Boolean)) }
          def refundable; end
          # The legs of the trip.
          sig { returns(T.nilable(T::Array[Segment])) }
          def segments; end
          # The travel agency that issued the ticket.
          sig { returns(T.nilable(String)) }
          def travel_agency; end
          def self.inner_class_types
            @inner_class_types = {segments: Segment}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Fuel < ::Stripe::StripeObject
          # [Conexxus Payment System Product Code](https://www.conexxus.org/conexxus-payment-system-product-codes) identifying the primary fuel product purchased.
          sig { returns(T.nilable(String)) }
          def industry_product_code; end
          # The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
          sig { returns(T.nilable(BigDecimal)) }
          def quantity_decimal; end
          # The type of fuel that was purchased. One of `diesel`, `unleaded_plus`, `unleaded_regular`, `unleaded_super`, or `other`.
          sig { returns(String) }
          def type; end
          # The units for `quantity_decimal`. One of `charging_minute`, `imperial_gallon`, `kilogram`, `kilowatt_hour`, `liter`, `pound`, `us_gallon`, or `other`.
          sig { returns(String) }
          def unit; end
          # The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
          sig { returns(BigDecimal) }
          def unit_cost_decimal; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              quantity_decimal: {kind: :nullable, inner: :decimal_string},
              unit_cost_decimal: :decimal_string,
            }
          end
        end
        class Fuels < ::Stripe::StripeObject
          # [Conexxus Payment System Product Code](https://www.conexxus.org/conexxus-payment-system-product-codes) identifying the primary fuel product purchased.
          sig { returns(T.nilable(String)) }
          def industry_product_code; end
          # The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
          sig { returns(T.nilable(BigDecimal)) }
          def quantity_decimal; end
          # The type of fuel that was purchased. One of `diesel`, `unleaded_plus`, `unleaded_regular`, `unleaded_super`, or `other`.
          sig { returns(String) }
          def type; end
          # The units for `quantity_decimal`. One of `charging_minute`, `imperial_gallon`, `kilogram`, `kilowatt_hour`, `liter`, `pound`, `us_gallon`, or `other`.
          sig { returns(String) }
          def unit; end
          # The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
          sig { returns(BigDecimal) }
          def unit_cost_decimal; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              quantity_decimal: {kind: :nullable, inner: :decimal_string},
              unit_cost_decimal: :decimal_string,
            }
          end
        end
        class Lodging < ::Stripe::StripeObject
          # The time of checking into the lodging.
          sig { returns(T.nilable(Integer)) }
          def check_in_at; end
          # The number of nights stayed at the lodging.
          sig { returns(T.nilable(Integer)) }
          def nights; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Receipt < ::Stripe::StripeObject
          # The description of the item. The maximum length of this field is 26 characters.
          sig { returns(T.nilable(String)) }
          def description; end
          # The quantity of the item.
          sig { returns(T.nilable(Float)) }
          def quantity; end
          # The total for this line item in cents.
          sig { returns(T.nilable(Integer)) }
          def total; end
          # The unit cost of the item in cents.
          sig { returns(T.nilable(Integer)) }
          def unit_cost; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Fleet-specific information for transactions using Fleet cards.
        sig { returns(T.nilable(Fleet)) }
        def fleet; end
        # Information about the flight that was purchased with this transaction.
        sig { returns(T.nilable(Flight)) }
        def flight; end
        # Information about fuel that was purchased with this transaction.
        sig { returns(T.nilable(Fuel)) }
        def fuel; end
        # Information about the list of fuel items that were purchased with this transaction. Typically this information is received from the merchant after the authorization has been approved and the fuel dispensed.
        sig { returns(T.nilable(T::Array[Fuels])) }
        def fuels; end
        # Information about lodging that was purchased with this transaction.
        sig { returns(T.nilable(Lodging)) }
        def lodging; end
        # The line items in the purchase.
        sig { returns(T.nilable(T::Array[Receipt])) }
        def receipt; end
        # A merchant-specific order number.
        sig { returns(T.nilable(String)) }
        def reference; end
        def self.inner_class_types
          @inner_class_types = {
            fleet: Fleet,
            flight: Flight,
            fuel: Fuel,
            fuels: Fuels,
            lodging: Lodging,
            receipt: Receipt,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
        def self.field_encodings
          @field_encodings = {
            fleet: {
              kind: :nullable,
              inner: {
                kind: :object,
                fields: {
                  reported_breakdown: {
                    kind: :nullable,
                    inner: {
                      kind: :object,
                      fields: {
                        fuel: {
                          kind: :nullable,
                          inner: {
                            kind: :object,
                            fields: {
                              gross_amount_decimal: {kind: :nullable, inner: :decimal_string},
                            },
                          },
                        },
                        non_fuel: {
                          kind: :nullable,
                          inner: {
                            kind: :object,
                            fields: {
                              gross_amount_decimal: {kind: :nullable, inner: :decimal_string},
                            },
                          },
                        },
                        tax: {
                          kind: :nullable,
                          inner: {
                            kind: :object,
                            fields: {
                              local_amount_decimal: {kind: :nullable, inner: :decimal_string},
                              national_amount_decimal: {kind: :nullable, inner: :decimal_string},
                            },
                          },
                        },
                      },
                    },
                  },
                },
              },
            },
            fuel: {
              kind: :nullable,
              inner: {
                kind: :object,
                fields: {
                  quantity_decimal: {kind: :nullable, inner: :decimal_string},
                  unit_cost_decimal: :decimal_string,
                },
              },
            },
            fuels: {
              kind: :nullable,
              inner: {
                kind: :array,
                element: {
                  kind: :object,
                  fields: {
                    quantity_decimal: {kind: :nullable, inner: :decimal_string},
                    unit_cost_decimal: :decimal_string,
                  },
                },
              },
            },
          }
        end
      end
      class Redaction < ::Stripe::StripeObject
        # Indicates whether this object and its related objects have been redacted or not.
        sig { returns(String) }
        def status; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SettlementDetails < ::Stripe::StripeObject
        # `merchant_amount` in the settlement currency.
        sig { returns(T.nilable(Integer)) }
        def amount; end
        # Settlement currency.
        sig { returns(T.nilable(String)) }
        def currency; end
        # Exchange rate used by the network to convert the `merchant_amount` to `settlement_details.amount`. The `merchant_amount` multiplied with this rate will equal to the `settlement_details.amount`.
        sig { returns(T.nilable(Float)) }
        def exchange_rate; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Treasury < ::Stripe::StripeObject
        # The Treasury [ReceivedCredit](https://docs.stripe.com/api/treasury/received_credits) representing this Issuing transaction if it is a refund
        sig { returns(T.nilable(String)) }
        def received_credit; end
        # The Treasury [ReceivedDebit](https://docs.stripe.com/api/treasury/received_debits) representing this Issuing transaction if it is a capture
        sig { returns(T.nilable(String)) }
        def received_debit; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # The transaction amount, which will be reflected in your balance. This amount is in your currency and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
      sig { returns(Integer) }
      def amount; end
      # Detailed breakdown of amount components. These amounts are denominated in `currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
      sig { returns(T.nilable(AmountDetails)) }
      def amount_details; end
      # Details about ATM activity, such as the ATM name and location. Present only for ATM transactions (MCC 6011) on supported networks; null otherwise.
      sig { returns(T.nilable(AtmData)) }
      def atm_data; end
      # The `Authorization` object that led to this transaction.
      sig { returns(T.nilable(T.any(String, ::Stripe::Issuing::Authorization))) }
      def authorization; end
      # ID of the [balance transaction](https://docs.stripe.com/api/balance_transactions) associated with this transaction.
      sig { returns(T.nilable(T.any(String, ::Stripe::BalanceTransaction))) }
      def balance_transaction; end
      # The card used to make this transaction.
      sig { returns(T.any(String, ::Stripe::Issuing::Card)) }
      def card; end
      # The cardholder to whom this transaction belongs.
      sig { returns(T.nilable(T.any(String, ::Stripe::Issuing::Cardholder))) }
      def cardholder; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Array of onchain crypto transactions linked to this resource.
      sig { returns(T.nilable(T::Array[CryptoTransaction])) }
      def crypto_transactions; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(String) }
      def currency; end
      # If you've disputed the transaction, the ID of the dispute.
      sig { returns(T.nilable(T.any(String, ::Stripe::Issuing::Dispute))) }
      def dispute; end
      # Details about the credential used on this transaction, if flexed.
      sig { returns(T.nilable(FlexibleCredential)) }
      def flexible_credential; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # The amount that the merchant will receive, denominated in `merchant_currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). It will be different from `amount` if the merchant is taking payment in a different currency.
      sig { returns(Integer) }
      def merchant_amount; end
      # The exchange rate used by the network to convert the `merchant_amount` to `amount`. The `merchant_amount` multiplied with this rate will equal to the `amount`.
      sig { returns(T.nilable(Float)) }
      def merchant_amount_exchange_rate; end
      # The currency with which the merchant is taking payment.
      sig { returns(String) }
      def merchant_currency; end
      # Attribute for field merchant_data
      sig { returns(MerchantData) }
      def merchant_data; end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      sig { returns(T::Hash[String, String]) }
      def metadata; end
      # Details about the transaction, such as processing dates, set by the card network.
      sig { returns(T.nilable(NetworkData)) }
      def network_data; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # Additional purchase information that is optionally provided by the merchant.
      sig { returns(T.nilable(PurchaseDetails)) }
      def purchase_details; end
      # Redaction status of this transaction. If the transaction is not redacted, this field will be null.
      sig { returns(T.nilable(Redaction)) }
      def redaction; end
      # The ID of the [settlement](https://docs.stripe.com/api/issuing/settlements) to which this transaction belongs.
      sig { returns(T.nilable(T.any(String, ::Stripe::Issuing::Settlement))) }
      def settlement; end
      # Details about the transaction for settlement reconciliation.
      sig { returns(T.nilable(SettlementDetails)) }
      def settlement_details; end
      # [Token](https://docs.stripe.com/api/issuing/tokens/object) object used for this transaction. If a network token was not used for this transaction, this field will be null.
      sig { returns(T.nilable(T.any(String, ::Stripe::Issuing::Token))) }
      def token; end
      # [Treasury](https://docs.stripe.com/api/treasury) details related to this transaction if it was created on a [FinancialAccount](/docs/api/treasury/financial_accounts
      sig { returns(T.nilable(Treasury)) }
      def treasury; end
      # The nature of the transaction.
      sig { returns(String) }
      def type; end
      # The digital wallet used for this transaction. One of `apple_pay`, `google_pay`, or `samsung_pay`.
      sig { returns(T.nilable(String)) }
      def wallet; end
      # Returns a list of Issuing Transaction objects. The objects are sorted in descending order by creation date, with the most recently created object appearing first.
      sig {
        params(params: T.any(::Stripe::Issuing::TransactionListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Updates the specified Issuing Transaction object by setting the values of the parameters passed. Any parameters not provided will be left unchanged.
      sig {
        params(transaction: String, params: T.any(::Stripe::Issuing::TransactionUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Issuing::Transaction)
       }
      def self.update(transaction, params = {}, opts = {}); end
    end
  end
end