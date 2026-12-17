# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module TestHelpers
    module Issuing
      class TransactionCreateForceCaptureParams < ::Stripe::RequestParams
        class AtmData < ::Stripe::RequestParams
          # The ATM location to simulate, such as a street address or branch descriptor.
          sig { returns(T.nilable(String)) }
          def location_descriptor; end
          sig { params(_location_descriptor: T.nilable(String)).returns(T.nilable(String)) }
          def location_descriptor=(_location_descriptor); end
          # The ATM institution or operator name, label, or identifier to simulate.
          sig { returns(T.nilable(String)) }
          def name_descriptor; end
          sig { params(_name_descriptor: T.nilable(String)).returns(T.nilable(String)) }
          def name_descriptor=(_name_descriptor); end
          sig {
            params(location_descriptor: T.nilable(String), name_descriptor: T.nilable(String)).void
           }
          def initialize(location_descriptor: nil, name_descriptor: nil); end
        end
        class MerchantData < ::Stripe::RequestParams
          # A categorization of the seller's type of business. See our [merchant categories guide](https://docs.stripe.com/issuing/merchant-categories) for a list of possible values.
          sig { returns(T.nilable(String)) }
          def category; end
          sig { params(_category: T.nilable(String)).returns(T.nilable(String)) }
          def category=(_category); end
          # City where the seller is located
          sig { returns(T.nilable(String)) }
          def city; end
          sig { params(_city: T.nilable(String)).returns(T.nilable(String)) }
          def city=(_city); end
          # Country where the seller is located
          sig { returns(T.nilable(String)) }
          def country; end
          sig { params(_country: T.nilable(String)).returns(T.nilable(String)) }
          def country=(_country); end
          # Name of the seller
          sig { returns(T.nilable(String)) }
          def name; end
          sig { params(_name: T.nilable(String)).returns(T.nilable(String)) }
          def name=(_name); end
          # Identifier assigned to the seller by the card network. Different card networks may assign different network_id fields to the same merchant.
          sig { returns(T.nilable(String)) }
          def network_id; end
          sig { params(_network_id: T.nilable(String)).returns(T.nilable(String)) }
          def network_id=(_network_id); end
          # The identifier of the payment facilitator (PayFac) that processed this authorization, as assigned by the card network.
          sig { returns(T.nilable(String)) }
          def payment_facilitator_id; end
          sig { params(_payment_facilitator_id: T.nilable(String)).returns(T.nilable(String)) }
          def payment_facilitator_id=(_payment_facilitator_id); end
          # Postal code where the seller is located
          sig { returns(T.nilable(String)) }
          def postal_code; end
          sig { params(_postal_code: T.nilable(String)).returns(T.nilable(String)) }
          def postal_code=(_postal_code); end
          # State where the seller is located
          sig { returns(T.nilable(String)) }
          def state; end
          sig { params(_state: T.nilable(String)).returns(T.nilable(String)) }
          def state=(_state); end
          # The identifier of the sub-merchant involved in this authorization, as assigned by the payment facilitator.
          sig { returns(T.nilable(String)) }
          def sub_merchant_id; end
          sig { params(_sub_merchant_id: T.nilable(String)).returns(T.nilable(String)) }
          def sub_merchant_id=(_sub_merchant_id); end
          # An ID assigned by the seller to the location of the sale.
          sig { returns(T.nilable(String)) }
          def terminal_id; end
          sig { params(_terminal_id: T.nilable(String)).returns(T.nilable(String)) }
          def terminal_id=(_terminal_id); end
          # URL provided by the merchant on a 3DS request
          sig { returns(T.nilable(String)) }
          def url; end
          sig { params(_url: T.nilable(String)).returns(T.nilable(String)) }
          def url=(_url); end
          sig {
            params(category: T.nilable(String), city: T.nilable(String), country: T.nilable(String), name: T.nilable(String), network_id: T.nilable(String), payment_facilitator_id: T.nilable(String), postal_code: T.nilable(String), state: T.nilable(String), sub_merchant_id: T.nilable(String), terminal_id: T.nilable(String), url: T.nilable(String)).void
           }
          def initialize(
            category: nil,
            city: nil,
            country: nil,
            name: nil,
            network_id: nil,
            payment_facilitator_id: nil,
            postal_code: nil,
            state: nil,
            sub_merchant_id: nil,
            terminal_id: nil,
            url: nil
          ); end
        end
        class NetworkData < ::Stripe::RequestParams
          # Optional. A test value to populate network_data.acquirer_reference_number on the resulting Issuing Transaction. Must contain only digits and be at most 23 characters long. This value is intended only for integration validation in a sandbox and doesn't need to correspond to a real network-assigned acquirer reference number.
          sig { returns(T.nilable(String)) }
          def acquirer_reference_number; end
          sig { params(_acquirer_reference_number: T.nilable(String)).returns(T.nilable(String)) }
          def acquirer_reference_number=(_acquirer_reference_number); end
          sig { params(acquirer_reference_number: T.nilable(String)).void }
          def initialize(acquirer_reference_number: nil); end
        end
        class PurchaseDetails < ::Stripe::RequestParams
          class Fleet < ::Stripe::RequestParams
            class CardholderPromptData < ::Stripe::RequestParams
              # Driver ID.
              sig { returns(T.nilable(String)) }
              def driver_id; end
              sig { params(_driver_id: T.nilable(String)).returns(T.nilable(String)) }
              def driver_id=(_driver_id); end
              # Odometer reading.
              sig { returns(T.nilable(Integer)) }
              def odometer; end
              sig { params(_odometer: T.nilable(Integer)).returns(T.nilable(Integer)) }
              def odometer=(_odometer); end
              # An alphanumeric ID. This field is used when a vehicle ID, driver ID, or generic ID is entered by the cardholder, but the merchant or card network did not specify the prompt type.
              sig { returns(T.nilable(String)) }
              def unspecified_id; end
              sig { params(_unspecified_id: T.nilable(String)).returns(T.nilable(String)) }
              def unspecified_id=(_unspecified_id); end
              # User ID.
              sig { returns(T.nilable(String)) }
              def user_id; end
              sig { params(_user_id: T.nilable(String)).returns(T.nilable(String)) }
              def user_id=(_user_id); end
              # Vehicle number.
              sig { returns(T.nilable(String)) }
              def vehicle_number; end
              sig { params(_vehicle_number: T.nilable(String)).returns(T.nilable(String)) }
              def vehicle_number=(_vehicle_number); end
              sig {
                params(driver_id: T.nilable(String), odometer: T.nilable(Integer), unspecified_id: T.nilable(String), user_id: T.nilable(String), vehicle_number: T.nilable(String)).void
               }
              def initialize(
                driver_id: nil,
                odometer: nil,
                unspecified_id: nil,
                user_id: nil,
                vehicle_number: nil
              ); end
            end
            class ReportedBreakdown < ::Stripe::RequestParams
              class Fuel < ::Stripe::RequestParams
                # Gross fuel amount that should equal Fuel Volume multiplied by Fuel Unit Cost, inclusive of taxes.
                sig { returns(T.nilable(BigDecimal)) }
                def gross_amount_decimal; end
                sig {
                  params(_gross_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def gross_amount_decimal=(_gross_amount_decimal); end
                sig { params(gross_amount_decimal: T.nilable(BigDecimal)).void }
                def initialize(gross_amount_decimal: nil); end
                def self.field_encodings
                  @field_encodings = {gross_amount_decimal: :decimal_string}
                end
              end
              class NonFuel < ::Stripe::RequestParams
                # Gross non-fuel amount that should equal the sum of the line items, inclusive of taxes.
                sig { returns(T.nilable(BigDecimal)) }
                def gross_amount_decimal; end
                sig {
                  params(_gross_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def gross_amount_decimal=(_gross_amount_decimal); end
                sig { params(gross_amount_decimal: T.nilable(BigDecimal)).void }
                def initialize(gross_amount_decimal: nil); end
                def self.field_encodings
                  @field_encodings = {gross_amount_decimal: :decimal_string}
                end
              end
              class Tax < ::Stripe::RequestParams
                # Amount of state or provincial Sales Tax included in the transaction amount. Null if not reported by merchant or not subject to tax.
                sig { returns(T.nilable(BigDecimal)) }
                def local_amount_decimal; end
                sig {
                  params(_local_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def local_amount_decimal=(_local_amount_decimal); end
                # Amount of national Sales Tax or VAT included in the transaction amount. Null if not reported by merchant or not subject to tax.
                sig { returns(T.nilable(BigDecimal)) }
                def national_amount_decimal; end
                sig {
                  params(_national_amount_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal))
                 }
                def national_amount_decimal=(_national_amount_decimal); end
                sig {
                  params(local_amount_decimal: T.nilable(BigDecimal), national_amount_decimal: T.nilable(BigDecimal)).void
                 }
                def initialize(local_amount_decimal: nil, national_amount_decimal: nil); end
                def self.field_encodings
                  @field_encodings = {
                    local_amount_decimal: :decimal_string,
                    national_amount_decimal: :decimal_string,
                  }
                end
              end
              # Breakdown of fuel portion of the purchase.
              sig {
                returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Fuel))
               }
              def fuel; end
              sig {
                params(_fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Fuel)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Fuel))
               }
              def fuel=(_fuel); end
              # Breakdown of non-fuel portion of the purchase.
              sig {
                returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::NonFuel))
               }
              def non_fuel; end
              sig {
                params(_non_fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::NonFuel)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::NonFuel))
               }
              def non_fuel=(_non_fuel); end
              # Information about tax included in this transaction.
              sig {
                returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Tax))
               }
              def tax; end
              sig {
                params(_tax: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Tax)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Tax))
               }
              def tax=(_tax); end
              sig {
                params(fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Fuel), non_fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::NonFuel), tax: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown::Tax)).void
               }
              def initialize(fuel: nil, non_fuel: nil, tax: nil); end
              def self.field_encodings
                @field_encodings = {
                  fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                  non_fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                  tax: {
                    kind: :object,
                    fields: {
                      local_amount_decimal: :decimal_string,
                      national_amount_decimal: :decimal_string,
                    },
                  },
                }
              end
            end
            # Answers to prompts presented to the cardholder at the point of sale. Prompted fields vary depending on the configuration of your physical fleet cards. Typical points of sale support only numeric entry.
            sig {
              returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::CardholderPromptData))
             }
            def cardholder_prompt_data; end
            sig {
              params(_cardholder_prompt_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::CardholderPromptData)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::CardholderPromptData))
             }
            def cardholder_prompt_data=(_cardholder_prompt_data); end
            # The type of purchase. One of `fuel_purchase`, `non_fuel_purchase`, or `fuel_and_non_fuel_purchase`.
            sig { returns(T.nilable(String)) }
            def purchase_type; end
            sig { params(_purchase_type: T.nilable(String)).returns(T.nilable(String)) }
            def purchase_type=(_purchase_type); end
            # More information about the total amount. This information is not guaranteed to be accurate as some merchants may provide unreliable data.
            sig {
              returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown))
             }
            def reported_breakdown; end
            sig {
              params(_reported_breakdown: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown))
             }
            def reported_breakdown=(_reported_breakdown); end
            # The type of fuel service. One of `non_fuel_transaction`, `full_service`, or `self_service`.
            sig { returns(T.nilable(String)) }
            def service_type; end
            sig { params(_service_type: T.nilable(String)).returns(T.nilable(String)) }
            def service_type=(_service_type); end
            sig {
              params(cardholder_prompt_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::CardholderPromptData), purchase_type: T.nilable(String), reported_breakdown: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet::ReportedBreakdown), service_type: T.nilable(String)).void
             }
            def initialize(
              cardholder_prompt_data: nil,
              purchase_type: nil,
              reported_breakdown: nil,
              service_type: nil
            ); end
            def self.field_encodings
              @field_encodings = {
                reported_breakdown: {
                  kind: :object,
                  fields: {
                    fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                    non_fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                    tax: {
                      kind: :object,
                      fields: {
                        local_amount_decimal: :decimal_string,
                        national_amount_decimal: :decimal_string,
                      },
                    },
                  },
                },
              }
            end
          end
          class Flight < ::Stripe::RequestParams
            class Segment < ::Stripe::RequestParams
              # The three-letter IATA airport code of the flight's destination.
              sig { returns(T.nilable(String)) }
              def arrival_airport_code; end
              sig { params(_arrival_airport_code: T.nilable(String)).returns(T.nilable(String)) }
              def arrival_airport_code=(_arrival_airport_code); end
              # The airline carrier code.
              sig { returns(T.nilable(String)) }
              def carrier; end
              sig { params(_carrier: T.nilable(String)).returns(T.nilable(String)) }
              def carrier=(_carrier); end
              # The three-letter IATA airport code that the flight departed from.
              sig { returns(T.nilable(String)) }
              def departure_airport_code; end
              sig { params(_departure_airport_code: T.nilable(String)).returns(T.nilable(String)) }
              def departure_airport_code=(_departure_airport_code); end
              # The flight number.
              sig { returns(T.nilable(String)) }
              def flight_number; end
              sig { params(_flight_number: T.nilable(String)).returns(T.nilable(String)) }
              def flight_number=(_flight_number); end
              # The flight's service class.
              sig { returns(T.nilable(String)) }
              def service_class; end
              sig { params(_service_class: T.nilable(String)).returns(T.nilable(String)) }
              def service_class=(_service_class); end
              # Whether a stopover is allowed on this flight.
              sig { returns(T.nilable(T::Boolean)) }
              def stopover_allowed; end
              sig {
                params(_stopover_allowed: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean))
               }
              def stopover_allowed=(_stopover_allowed); end
              sig {
                params(arrival_airport_code: T.nilable(String), carrier: T.nilable(String), departure_airport_code: T.nilable(String), flight_number: T.nilable(String), service_class: T.nilable(String), stopover_allowed: T.nilable(T::Boolean)).void
               }
              def initialize(
                arrival_airport_code: nil,
                carrier: nil,
                departure_airport_code: nil,
                flight_number: nil,
                service_class: nil,
                stopover_allowed: nil
              ); end
            end
            # The time that the flight departed.
            sig { returns(T.nilable(Integer)) }
            def departure_at; end
            sig { params(_departure_at: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def departure_at=(_departure_at); end
            # The name of the passenger.
            sig { returns(T.nilable(String)) }
            def passenger_name; end
            sig { params(_passenger_name: T.nilable(String)).returns(T.nilable(String)) }
            def passenger_name=(_passenger_name); end
            # Whether the ticket is refundable.
            sig { returns(T.nilable(T::Boolean)) }
            def refundable; end
            sig { params(_refundable: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean)) }
            def refundable=(_refundable); end
            # The legs of the trip.
            sig {
              returns(T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight::Segment]))
             }
            def segments; end
            sig {
              params(_segments: T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight::Segment])).returns(T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight::Segment]))
             }
            def segments=(_segments); end
            # The travel agency that issued the ticket.
            sig { returns(T.nilable(String)) }
            def travel_agency; end
            sig { params(_travel_agency: T.nilable(String)).returns(T.nilable(String)) }
            def travel_agency=(_travel_agency); end
            sig {
              params(departure_at: T.nilable(Integer), passenger_name: T.nilable(String), refundable: T.nilable(T::Boolean), segments: T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight::Segment]), travel_agency: T.nilable(String)).void
             }
            def initialize(
              departure_at: nil,
              passenger_name: nil,
              refundable: nil,
              segments: nil,
              travel_agency: nil
            ); end
          end
          class Fuel < ::Stripe::RequestParams
            # [Conexxus Payment System Product Code](https://www.conexxus.org/conexxus-payment-system-product-codes) identifying the primary fuel product purchased.
            sig { returns(T.nilable(String)) }
            def industry_product_code; end
            sig { params(_industry_product_code: T.nilable(String)).returns(T.nilable(String)) }
            def industry_product_code=(_industry_product_code); end
            # The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
            sig { returns(T.nilable(BigDecimal)) }
            def quantity_decimal; end
            sig { params(_quantity_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
            def quantity_decimal=(_quantity_decimal); end
            # The type of fuel that was purchased. One of `diesel`, `unleaded_plus`, `unleaded_regular`, `unleaded_super`, or `other`.
            sig { returns(T.nilable(String)) }
            def type; end
            sig { params(_type: T.nilable(String)).returns(T.nilable(String)) }
            def type=(_type); end
            # The units for `quantity_decimal`. One of `charging_minute`, `imperial_gallon`, `kilogram`, `kilowatt_hour`, `liter`, `pound`, `us_gallon`, or `other`.
            sig { returns(T.nilable(String)) }
            def unit; end
            sig { params(_unit: T.nilable(String)).returns(T.nilable(String)) }
            def unit=(_unit); end
            # The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
            sig { returns(T.nilable(BigDecimal)) }
            def unit_cost_decimal; end
            sig { params(_unit_cost_decimal: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
            def unit_cost_decimal=(_unit_cost_decimal); end
            sig {
              params(industry_product_code: T.nilable(String), quantity_decimal: T.nilable(BigDecimal), type: T.nilable(String), unit: T.nilable(String), unit_cost_decimal: T.nilable(BigDecimal)).void
             }
            def initialize(
              industry_product_code: nil,
              quantity_decimal: nil,
              type: nil,
              unit: nil,
              unit_cost_decimal: nil
            ); end
            def self.field_encodings
              @field_encodings = {
                quantity_decimal: :decimal_string,
                unit_cost_decimal: :decimal_string,
              }
            end
          end
          class Lodging < ::Stripe::RequestParams
            # The time of checking into the lodging.
            sig { returns(T.nilable(Integer)) }
            def check_in_at; end
            sig { params(_check_in_at: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def check_in_at=(_check_in_at); end
            # The number of nights stayed at the lodging.
            sig { returns(T.nilable(Integer)) }
            def nights; end
            sig { params(_nights: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def nights=(_nights); end
            sig { params(check_in_at: T.nilable(Integer), nights: T.nilable(Integer)).void }
            def initialize(check_in_at: nil, nights: nil); end
          end
          class Receipt < ::Stripe::RequestParams
            # Attribute for param field description
            sig { returns(T.nilable(String)) }
            def description; end
            sig { params(_description: T.nilable(String)).returns(T.nilable(String)) }
            def description=(_description); end
            # Attribute for param field quantity
            sig { returns(T.nilable(BigDecimal)) }
            def quantity; end
            sig { params(_quantity: T.nilable(BigDecimal)).returns(T.nilable(BigDecimal)) }
            def quantity=(_quantity); end
            # Attribute for param field total
            sig { returns(T.nilable(Integer)) }
            def total; end
            sig { params(_total: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def total=(_total); end
            # Attribute for param field unit_cost
            sig { returns(T.nilable(Integer)) }
            def unit_cost; end
            sig { params(_unit_cost: T.nilable(Integer)).returns(T.nilable(Integer)) }
            def unit_cost=(_unit_cost); end
            sig {
              params(description: T.nilable(String), quantity: T.nilable(BigDecimal), total: T.nilable(Integer), unit_cost: T.nilable(Integer)).void
             }
            def initialize(description: nil, quantity: nil, total: nil, unit_cost: nil); end
            def self.field_encodings
              @field_encodings = {quantity: :decimal_string}
            end
          end
          # Fleet-specific information for transactions using Fleet cards.
          sig {
            returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet))
           }
          def fleet; end
          sig {
            params(_fleet: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet))
           }
          def fleet=(_fleet); end
          # Information about the flight that was purchased with this transaction.
          sig {
            returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight))
           }
          def flight; end
          sig {
            params(_flight: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight))
           }
          def flight=(_flight); end
          # Information about fuel that was purchased with this transaction.
          sig {
            returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fuel))
           }
          def fuel; end
          sig {
            params(_fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fuel)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fuel))
           }
          def fuel=(_fuel); end
          # Information about lodging that was purchased with this transaction.
          sig {
            returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Lodging))
           }
          def lodging; end
          sig {
            params(_lodging: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Lodging)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Lodging))
           }
          def lodging=(_lodging); end
          # The line items in the purchase.
          sig {
            returns(T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Receipt]))
           }
          def receipt; end
          sig {
            params(_receipt: T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Receipt])).returns(T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Receipt]))
           }
          def receipt=(_receipt); end
          # A merchant-specific order number.
          sig { returns(T.nilable(String)) }
          def reference; end
          sig { params(_reference: T.nilable(String)).returns(T.nilable(String)) }
          def reference=(_reference); end
          sig {
            params(fleet: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fleet), flight: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Flight), fuel: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Fuel), lodging: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Lodging), receipt: T.nilable(T::Array[::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails::Receipt]), reference: T.nilable(String)).void
           }
          def initialize(
            fleet: nil,
            flight: nil,
            fuel: nil,
            lodging: nil,
            receipt: nil,
            reference: nil
          ); end
          def self.field_encodings
            @field_encodings = {
              fleet: {
                kind: :object,
                fields: {
                  reported_breakdown: {
                    kind: :object,
                    fields: {
                      fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                      non_fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                      tax: {
                        kind: :object,
                        fields: {
                          local_amount_decimal: :decimal_string,
                          national_amount_decimal: :decimal_string,
                        },
                      },
                    },
                  },
                },
              },
              fuel: {
                kind: :object,
                fields: {quantity_decimal: :decimal_string, unit_cost_decimal: :decimal_string},
              },
              receipt: {
                kind: :array,
                element: {kind: :object, fields: {quantity: :decimal_string}},
              },
            }
          end
        end
        class SettlementDetails < ::Stripe::RequestParams
          # Positive settlement amount magnitude in the smallest currency unit. Must match the converted merchant amount and, when settlement and cardholder currencies are the same, this capture's finalized transaction amount magnitude. The transaction type determines the output sign.
          sig { returns(Integer) }
          def amount; end
          sig { params(_amount: Integer).returns(Integer) }
          def amount=(_amount); end
          # Settlement currency.
          sig { returns(String) }
          def currency; end
          sig { params(_currency: String).returns(String) }
          def currency=(_currency); end
          # Exchange rate from merchant amount to settlement amount, expressed in minor units. Must be finite and positive for different currencies. Matching currencies ignore the supplied numeric rate and use 1.0.
          sig { returns(Float) }
          def exchange_rate; end
          sig { params(_exchange_rate: Float).returns(Float) }
          def exchange_rate=(_exchange_rate); end
          sig { params(amount: Integer, currency: String, exchange_rate: Float).void }
          def initialize(amount: nil, currency: nil, exchange_rate: nil); end
        end
        # The total amount to attempt to capture. This amount is in the provided currency, or defaults to the cards currency, and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        sig { returns(Integer) }
        def amount; end
        sig { params(_amount: Integer).returns(Integer) }
        def amount=(_amount); end
        # Details about ATM activity to simulate. Only allowed when `merchant_data.category` is `automated_cash_disburse`.
        sig {
          returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::AtmData))
         }
        def atm_data; end
        sig {
          params(_atm_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::AtmData)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::AtmData))
         }
        def atm_data=(_atm_data); end
        # Card associated with this transaction.
        sig { returns(String) }
        def card; end
        sig { params(_card: String).returns(String) }
        def card=(_card); end
        # The currency of the capture. If not provided, defaults to the currency of the card. Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(T.nilable(String)) }
        def currency; end
        sig { params(_currency: T.nilable(String)).returns(T.nilable(String)) }
        def currency=(_currency); end
        # Specifies which fields in the response should be expanded.
        sig { returns(T.nilable(T::Array[String])) }
        def expand; end
        sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def expand=(_expand); end
        # Exchange rate from merchant amount to cardholder amount, expressed in minor units. Must be finite and positive for different currencies. Matching currencies ignore the supplied numeric rate and use 1.0. The supplied amount remains the merchant amount.
        sig { returns(T.nilable(Float)) }
        def merchant_amount_exchange_rate; end
        sig { params(_merchant_amount_exchange_rate: T.nilable(Float)).returns(T.nilable(Float)) }
        def merchant_amount_exchange_rate=(_merchant_amount_exchange_rate); end
        # Details about the seller (grocery store, e-commerce website, etc.) where the card authorization happened.
        sig {
          returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::MerchantData))
         }
        def merchant_data; end
        sig {
          params(_merchant_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::MerchantData)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::MerchantData))
         }
        def merchant_data=(_merchant_data); end
        # Details about the transaction, such as processing dates, set by the card network.
        sig {
          returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::NetworkData))
         }
        def network_data; end
        sig {
          params(_network_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::NetworkData)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::NetworkData))
         }
        def network_data=(_network_data); end
        # Additional purchase information that is optionally provided by the merchant.
        sig {
          returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails))
         }
        def purchase_details; end
        sig {
          params(_purchase_details: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails))
         }
        def purchase_details=(_purchase_details); end
        # Synthetic settlement values for this purchase force capture. If omitted, defaults to the final signed transaction amount, transaction currency, and effective merchant-to-cardholder exchange rate. Supply all three fields to override. This does not create a settlement or change funding.
        sig {
          returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::SettlementDetails))
         }
        def settlement_details; end
        sig {
          params(_settlement_details: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::SettlementDetails)).returns(T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::SettlementDetails))
         }
        def settlement_details=(_settlement_details); end
        sig {
          params(amount: Integer, atm_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::AtmData), card: String, currency: T.nilable(String), expand: T.nilable(T::Array[String]), merchant_amount_exchange_rate: T.nilable(Float), merchant_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::MerchantData), network_data: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::NetworkData), purchase_details: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::PurchaseDetails), settlement_details: T.nilable(::Stripe::TestHelpers::Issuing::TransactionCreateForceCaptureParams::SettlementDetails)).void
         }
        def initialize(
          amount: nil,
          atm_data: nil,
          card: nil,
          currency: nil,
          expand: nil,
          merchant_amount_exchange_rate: nil,
          merchant_data: nil,
          network_data: nil,
          purchase_details: nil,
          settlement_details: nil
        ); end
        def self.field_encodings
          @field_encodings = {
            purchase_details: {
              kind: :object,
              fields: {
                fleet: {
                  kind: :object,
                  fields: {
                    reported_breakdown: {
                      kind: :object,
                      fields: {
                        fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                        non_fuel: {kind: :object, fields: {gross_amount_decimal: :decimal_string}},
                        tax: {
                          kind: :object,
                          fields: {
                            local_amount_decimal: :decimal_string,
                            national_amount_decimal: :decimal_string,
                          },
                        },
                      },
                    },
                  },
                },
                fuel: {
                  kind: :object,
                  fields: {quantity_decimal: :decimal_string, unit_cost_decimal: :decimal_string},
                },
                receipt: {
                  kind: :array,
                  element: {kind: :object, fields: {quantity: :decimal_string}},
                },
              },
            },
          }
        end
      end
    end
  end
end