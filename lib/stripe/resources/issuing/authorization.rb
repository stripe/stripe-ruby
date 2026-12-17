# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Issuing
    # When an [issued card](https://docs.stripe.com/issuing) is used to make a purchase, an Issuing `Authorization`
    # object is created. [Authorizations](https://docs.stripe.com/issuing/purchases/authorizations) must be approved for the
    # purchase to be completed successfully.
    #
    # Related guide: [Issued card authorizations](https://docs.stripe.com/issuing/purchases/authorizations)
    class Authorization < APIResource
      extend Gem::Deprecate
      extend Stripe::APIOperations::List
      include Stripe::APIOperations::Save

      OBJECT_NAME = "issuing.authorization"
      def self.object_name
        "issuing.authorization"
      end

      class AmountDetails < ::Stripe::StripeObject
        # The fee charged by the ATM for the cash withdrawal.
        attr_reader :atm_fee
        # The amount of cash requested by the cardholder.
        attr_reader :cashback_amount

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class AtmData < ::Stripe::StripeObject
        # The ATM location as provided by the card network, such as a street address or branch descriptor. Not a validated postal address.
        attr_reader :location_descriptor
        # The ATM institution or operator name, label, or identifier as provided by the card network. Not guaranteed to be human-readable.
        attr_reader :name_descriptor

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class BalanceResponse < ::Stripe::StripeObject
        # The cardholder account type affected by this authorization.
        attr_reader :account_type
        # The available balance or credit limit in the cardholder's account after the authorization, in the smallest currency unit.
        attr_reader :available_balance
        # The currency of the remaining balances in the cardholder's account after the authorization.
        attr_reader :currency
        # The current ledger balance or remaining credit amount in the cardholder's account after the authorization, in the smallest currency unit.
        attr_reader :current_balance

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
            attr_reader :amount
            # The fee currency.
            attr_reader :currency
            # The fee type.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the confirmed transaction.
          attr_reader :amount
          # The upcharged MCC amount, if one was applied.
          attr_reader :amount_mcc_upcharged
          # The blockchain network for the confirmed transaction.
          attr_reader :chain
          # When the transaction was confirmed onchain.
          attr_reader :confirmed_at
          # The currency of the crypto transaction amount.
          attr_reader :currency
          # Fees associated with the transaction.
          attr_reader :fees
          # The source wallet address for the transaction.
          attr_reader :from_address
          # Memo metadata attached to the transaction, if present.
          attr_reader :memo
          # The destination wallet address for the transaction.
          attr_reader :to_address
          # The blockchain transaction hash.
          attr_reader :transaction_hash

          def self.inner_class_types
            @inner_class_types = { fees: Fee }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class CryptoTransactionFailed < ::Stripe::StripeObject
          class Fee < ::Stripe::StripeObject
            # The fee amount.
            attr_reader :amount
            # The fee currency.
            attr_reader :currency
            # The fee type.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the failed transaction.
          attr_reader :amount
          # The upcharged MCC amount, if one was applied.
          attr_reader :amount_mcc_upcharged
          # The blockchain network for the failed transaction.
          attr_reader :chain
          # The currency of the crypto transaction amount.
          attr_reader :currency
          # When the transaction failed.
          attr_reader :failed_at
          # The reason the transaction failed.
          attr_reader :failure_reason
          # Fees associated with the transaction.
          attr_reader :fees
          # The source wallet address for the attempted transaction.
          attr_reader :from_address
          # Memo metadata attached to the transaction, if present.
          attr_reader :memo
          # The destination wallet address for the attempted transaction when one exists.
          attr_reader :to_address
          # The blockchain transaction hash when one exists.
          attr_reader :transaction_hash

          def self.inner_class_types
            @inner_class_types = { fees: Fee }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The confirmed crypto transaction details when `type` is `crypto_transaction_confirmed`; otherwise null.
        attr_reader :crypto_transaction_confirmed
        # The failed crypto transaction details when `type` is `crypto_transaction_failed`; otherwise null.
        attr_reader :crypto_transaction_failed
        # The crypto transaction variant for this array entry.
        attr_reader :type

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

      class EnrichedMerchantData < ::Stripe::StripeObject
        class Merchant < ::Stripe::StripeObject
          class Industry < ::Stripe::StripeObject
            # Most specific value of the seller's category.
            attr_reader :id
            # Increasingly specific textual representations of the seller's category.
            attr_reader :names

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Location < ::Stripe::StripeObject
            class Address < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              attr_reader :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_reader :country
              # Address line 1, such as the street, PO Box, or company name.
              attr_reader :line1
              # Address line 2, such as the apartment, suite, unit, or building.
              attr_reader :line2
              # ZIP or postal code.
              attr_reader :postal_code
              # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
              attr_reader :state

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Coordinates < ::Stripe::StripeObject
              # Latitude of the seller's location.
              attr_reader :latitude
              # Longitude of the seller's location.
              attr_reader :longitude

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Address details of the seller.
            attr_reader :address
            # Coordinates of the seller.
            attr_reader :coordinates

            def self.inner_class_types
              @inner_class_types = { address: Address, coordinates: Coordinates }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Spade < ::Stripe::StripeObject
            # Unified identifier for the seller.
            attr_reader :counterparty_id
            # Unified identifier for the seller's location.
            attr_reader :location_id

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field data_sources
          attr_reader :data_sources
          # Attribute for field industry
          attr_reader :industry
          # Location data of the seller.
          attr_reader :location
          # Image link to the seller's logo.
          attr_reader :logo
          # The name of the seller.
          attr_reader :name
          # Phone number of the seller.
          attr_reader :phone
          # If `spade` is a data source, this hash contains details provided by Spade.
          attr_reader :spade
          # URL of the seller's website.
          attr_reader :url

          def self.inner_class_types
            @inner_class_types = { industry: Industry, location: Location, spade: Spade }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ThirdParty < ::Stripe::StripeObject
          class Spade < ::Stripe::StripeObject
            # Unified identifier for the third party.
            attr_reader :third_party_id

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field data_sources
          attr_reader :data_sources
          # Image link to the third party's logo.
          attr_reader :logo
          # Name of the third party.
          attr_reader :name
          # If `spade` is a data source, this hash contains details provided by Spade.
          attr_reader :spade
          # Category of the third party.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { spade: Spade }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Additional details about the seller (grocery store, e-commerce website, and so on) where the card authorization happened.
        attr_reader :merchant
        # An array of third parties involved in the card authorization, when applicable.
        attr_reader :third_parties

        def self.inner_class_types
          @inner_class_types = { merchant: Merchant, third_parties: ThirdParty }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Fleet < ::Stripe::StripeObject
        class CardholderPromptData < ::Stripe::StripeObject
          # [Deprecated] An alphanumeric ID, though typical point of sales only support numeric entry. The card program can be configured to prompt for a vehicle ID, driver ID, or generic ID.
          attr_reader :alphanumeric_id
          # Driver ID.
          attr_reader :driver_id
          # Odometer reading.
          attr_reader :odometer
          # An alphanumeric ID. This field is used when a vehicle ID, driver ID, or generic ID is entered by the cardholder, but the merchant or card network did not specify the prompt type.
          attr_reader :unspecified_id
          # User ID.
          attr_reader :user_id
          # Vehicle number.
          attr_reader :vehicle_number

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ReportedBreakdown < ::Stripe::StripeObject
          class Fuel < ::Stripe::StripeObject
            # Gross fuel amount that should equal Fuel Quantity multiplied by Fuel Unit Cost, inclusive of taxes.
            attr_reader :gross_amount_decimal

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } }
            end
          end

          class NonFuel < ::Stripe::StripeObject
            # Gross non-fuel amount that should equal the sum of the line items, inclusive of taxes.
            attr_reader :gross_amount_decimal

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } }
            end
          end

          class Tax < ::Stripe::StripeObject
            # Amount of state or provincial Sales Tax included in the transaction amount. `null` if not reported by merchant or not subject to tax.
            attr_reader :local_amount_decimal
            # Amount of national Sales Tax or VAT included in the transaction amount. `null` if not reported by merchant or not subject to tax.
            attr_reader :national_amount_decimal

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = {
                local_amount_decimal: { kind: :nullable, inner: :decimal_string },
                national_amount_decimal: { kind: :nullable, inner: :decimal_string },
              }
            end
          end
          # Breakdown of fuel portion of the purchase.
          attr_reader :fuel
          # Breakdown of non-fuel portion of the purchase.
          attr_reader :non_fuel
          # Information about tax included in this transaction.
          attr_reader :tax

          def self.inner_class_types
            @inner_class_types = { fuel: Fuel, non_fuel: NonFuel, tax: Tax }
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
                  fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                },
              },
              non_fuel: {
                kind: :nullable,
                inner: {
                  kind: :object,
                  fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                },
              },
              tax: {
                kind: :nullable,
                inner: {
                  kind: :object,
                  fields: {
                    local_amount_decimal: { kind: :nullable, inner: :decimal_string },
                    national_amount_decimal: { kind: :nullable, inner: :decimal_string },
                  },
                },
              },
            }
          end
        end
        # Answers to prompts presented to the cardholder at the point of sale. Prompted fields vary depending on the configuration of your physical fleet cards. Typical points of sale support only numeric entry.
        attr_reader :cardholder_prompt_data
        # The type of purchase.
        attr_reader :purchase_type
        # More information about the total amount. Typically this information is received from the merchant after the authorization has been approved and the fuel dispensed. This information is not guaranteed to be accurate as some merchants may provide unreliable data.
        attr_reader :reported_breakdown
        # The type of fuel service.
        attr_reader :service_type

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
                      fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                    },
                  },
                  non_fuel: {
                    kind: :nullable,
                    inner: {
                      kind: :object,
                      fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                    },
                  },
                  tax: {
                    kind: :nullable,
                    inner: {
                      kind: :object,
                      fields: {
                        local_amount_decimal: { kind: :nullable, inner: :decimal_string },
                        national_amount_decimal: { kind: :nullable, inner: :decimal_string },
                      },
                    },
                  },
                },
              },
            },
          }
        end
      end

      class FlexibleCredential < ::Stripe::StripeObject
        class SecondaryCredential < ::Stripe::StripeObject
          # The funding source that this credential can support.
          attr_reader :funding
          # Unique reference of this credential within this array.
          attr_reader :key

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The authorization identifier of a prior product eligibility inquiry that selected the credential for this authorization, if exists.
        attr_reader :product_eligibility_inquiry
        # Details about the eligible secondary credentials for this authorization.
        attr_reader :secondary_credentials
        # The `key` of the selected secondary credential for this authorization. Null if the card's primary credential was selected.
        attr_reader :selected_secondary

        def self.inner_class_types
          @inner_class_types = { secondary_credentials: SecondaryCredential }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class FraudChallenge < ::Stripe::StripeObject
        # The method by which the fraud challenge was delivered to the cardholder.
        attr_reader :channel
        # The status of the fraud challenge.
        attr_reader :status
        # If the challenge is not deliverable, the reason why.
        attr_reader :undeliverable_reason

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Fuel < ::Stripe::StripeObject
        # [Conexxus Payment System Product Code](https://www.conexxus.org/conexxus-payment-system-product-codes) identifying the primary fuel product purchased.
        attr_reader :industry_product_code
        # The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
        attr_reader :quantity_decimal
        # The type of fuel that was purchased.
        attr_reader :type
        # The units for `quantity_decimal`.
        attr_reader :unit
        # The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
        attr_reader :unit_cost_decimal

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            quantity_decimal: { kind: :nullable, inner: :decimal_string },
            unit_cost_decimal: { kind: :nullable, inner: :decimal_string },
          }
        end
      end

      class Fuels < ::Stripe::StripeObject
        # [Conexxus Payment System Product Code](https://www.conexxus.org/conexxus-payment-system-product-codes) identifying the primary fuel product purchased.
        attr_reader :industry_product_code
        # The quantity of `unit`s of fuel that was dispensed, represented as a decimal string with at most 12 decimal places.
        attr_reader :quantity_decimal
        # The type of fuel that was purchased.
        attr_reader :type
        # The units for `quantity_decimal`.
        attr_reader :unit
        # The cost in cents per each unit of fuel, represented as a decimal string with at most 12 decimal places.
        attr_reader :unit_cost_decimal

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            quantity_decimal: { kind: :nullable, inner: :decimal_string },
            unit_cost_decimal: { kind: :nullable, inner: :decimal_string },
          }
        end
      end

      class Healthcare < ::Stripe::StripeObject
        # Clinic and urgent care sub-amount for Visa only. Null if the merchant did not include this amount.
        attr_reader :clinic_amount
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Dental care sub-amount for Visa only. Null if the merchant did not include this amount.
        attr_reader :dental_amount
        # Prescription drug sub-amount. Null if the merchant did not include this amount.
        attr_reader :prescription_amount
        # The type of healthcare transaction. `medical` for FSA/HSA-eligible healthcare purchases; `transit_for_healthcare` for FSA/HSA-eligible transit for healthcare purchases.
        attr_reader :purchase_type
        # Total FSA/HSA-eligible amount in the smallest currency unit.
        attr_reader :total_qualified_amount
        # IIAS verification status from the merchant terminal. For Visa, this value will always be iias_verified. Defaults to not_verified when the network does not provide IIAS status.
        attr_reader :verification_status
        # Vision/optical sub-amount. Null if the merchant did not include this amount.
        attr_reader :vision_amount

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class MerchantData < ::Stripe::StripeObject
        # A categorization of the seller's type of business. See our [merchant categories guide](https://docs.stripe.com/issuing/merchant-categories) for a list of possible values.
        attr_reader :category
        # The merchant category code for the seller’s business
        attr_reader :category_code
        # City where the seller is located
        attr_reader :city
        # Country where the seller is located
        attr_reader :country
        # Name of the seller
        attr_reader :name
        # Identifier assigned to the seller by the card network. Different card networks may assign different network_id fields to the same merchant.
        attr_reader :network_id
        # The identifier of the payment facilitator (PayFac) that processed this authorization, as assigned by the card network. Null when the transaction was not processed through a PayFac.
        attr_reader :payment_facilitator_id
        # Postal code where the seller is located
        attr_reader :postal_code
        # State where the seller is located
        attr_reader :state
        # The identifier of the sub-merchant involved in this authorization, as assigned by the payment facilitator. Null when the transaction was not processed through a PayFac or when no sub-merchant ID was provided.
        attr_reader :sub_merchant_id
        # The seller's tax identification number. Currently populated for French merchants only.
        attr_reader :tax_id
        # An ID assigned by the seller to the location of the sale.
        attr_reader :terminal_id
        # URL provided by the merchant on a 3DS request
        attr_reader :url

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class NetworkData < ::Stripe::StripeObject
        # Country code of the acquirer assigned by the card network.
        attr_reader :acquiring_institution_country
        # Identifier assigned to the acquirer by the card network. Sometimes this value is not provided by the network; in this case, the value will be `null`.
        attr_reader :acquiring_institution_id
        # Identifier assigned by the acquirer to track all messages related to this transaction.
        attr_reader :retrieval_reference_number
        # The System Trace Audit Number (STAN) is a 6-digit identifier assigned by the acquirer. Prefer `network_data.transaction_id` if present, unless you have special requirements.
        attr_reader :system_trace_audit_number
        # Unique identifier for the authorization assigned by the card network used to match subsequent messages, disputes, and transactions.
        attr_reader :transaction_id

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class PendingRequest < ::Stripe::StripeObject
        class AmountDetails < ::Stripe::StripeObject
          # The fee charged by the ATM for the cash withdrawal.
          attr_reader :atm_fee
          # The amount of cash requested by the cardholder.
          attr_reader :cashback_amount

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class HoldAmount < ::Stripe::StripeObject
          # Three-letter ISO currency code.
          attr_reader :currency
          # The amount in the smallest currency unit.
          attr_reader :value

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class HoldAmountDetails < ::Stripe::StripeObject
          class EstimatedFee < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class EstimatedFeeDetail < ::Stripe::StripeObject
            class Amount < ::Stripe::StripeObject
              # Three-letter ISO currency code.
              attr_reader :currency
              # The amount in the smallest currency unit.
              attr_reader :value

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ChargedBy < ::Stripe::StripeObject
              class Application < ::Stripe::StripeObject
                # Human-readable product name.
                attr_reader :feature_name

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Details for a fee charged by a Connect application.
              attr_reader :application
              # The type of entity that charged this fee.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = { application: Application }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Attribute for field amount
            attr_reader :amount
            # Attribute for field charged_by
            attr_reader :charged_by
            # The category of this fee.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = { amount: Amount, charged_by: ChargedBy }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Network < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Reserve < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Advisory estimate of total fees for this authorization request.
          attr_reader :estimated_fee
          # Per-fee-type breakdown of the estimated fees for this authorization request.
          attr_reader :estimated_fee_details
          # Attribute for field network
          attr_reader :network
          # The reserve amount held for this authorization. Present for certain MCCs that may have overcaptures.
          attr_reader :reserve

          def self.inner_class_types
            @inner_class_types = {
              estimated_fee: EstimatedFee,
              estimated_fee_details: EstimatedFeeDetail,
              network: Network,
              reserve: Reserve,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The additional amount Stripe will hold if the authorization is approved, in the card's [currency](https://docs.stripe.com/api#issuing_authorization_object-pending-request-currency) and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :amount
        # Detailed breakdown of amount components. These amounts are denominated in `currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :amount_details
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # The total amount to be held for this authorization request.
        attr_reader :hold_amount
        # Breakdown of the amounts contributing to hold_amount.
        attr_reader :hold_amount_details
        # If set `true`, you may provide [amount](https://docs.stripe.com/api/issuing/authorizations/approve#approve_issuing_authorization-amount) to approve a lower amount than requested. You can't approve more than the requested amount, except for [fuel dispenser status checks](https://docs.stripe.com/issuing/purchases/authorizations#fuel-dispenser-authorizations).
        attr_reader :is_amount_controllable
        # The amount the merchant is requesting to be authorized in the `merchant_currency`. The amount is in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :merchant_amount
        # The local currency the merchant is requesting to authorize.
        attr_reader :merchant_currency
        # The card network's estimate of the likelihood that an authorization is fraudulent. Takes on values between 1 and 99.
        attr_reader :network_risk_score

        def self.inner_class_types
          @inner_class_types = {
            amount_details: AmountDetails,
            hold_amount: HoldAmount,
            hold_amount_details: HoldAmountDetails,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class ProductEligibilityInquiry < ::Stripe::StripeObject
        # The anticipated amount that merchants can send before a payment authorization, in the smallest currency unit.
        attr_reader :anticipated_amount
        # The currency of the anticipated amount that merchants can send before a payment authorization.
        attr_reader :anticipated_currency

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Redaction < ::Stripe::StripeObject
        # Indicates whether this object and its related objects have been redacted or not.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class RequestHistory < ::Stripe::StripeObject
        class AmountDetails < ::Stripe::StripeObject
          # The fee charged by the ATM for the cash withdrawal.
          attr_reader :atm_fee
          # The amount of cash requested by the cardholder.
          attr_reader :cashback_amount

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class HoldAmount < ::Stripe::StripeObject
          # Three-letter ISO currency code.
          attr_reader :currency
          # The amount in the smallest currency unit.
          attr_reader :value

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class HoldAmountDetails < ::Stripe::StripeObject
          class EstimatedFee < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class EstimatedFeeDetail < ::Stripe::StripeObject
            class Amount < ::Stripe::StripeObject
              # Three-letter ISO currency code.
              attr_reader :currency
              # The amount in the smallest currency unit.
              attr_reader :value

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ChargedBy < ::Stripe::StripeObject
              class Application < ::Stripe::StripeObject
                # Human-readable product name.
                attr_reader :feature_name

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Details for a fee charged by a Connect application.
              attr_reader :application
              # The type of entity that charged this fee.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = { application: Application }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Attribute for field amount
            attr_reader :amount
            # Attribute for field charged_by
            attr_reader :charged_by
            # The category of this fee.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = { amount: Amount, charged_by: ChargedBy }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Network < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Reserve < ::Stripe::StripeObject
            # Three-letter ISO currency code.
            attr_reader :currency
            # The amount in the smallest currency unit.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Advisory estimate of total fees for this authorization request.
          attr_reader :estimated_fee
          # Per-fee-type breakdown of the estimated fees for this authorization request.
          attr_reader :estimated_fee_details
          # Attribute for field network
          attr_reader :network
          # The reserve amount held for this authorization. Present for certain MCCs that may have overcaptures.
          attr_reader :reserve

          def self.inner_class_types
            @inner_class_types = {
              estimated_fee: EstimatedFee,
              estimated_fee_details: EstimatedFeeDetail,
              network: Network,
              reserve: Reserve,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class NetworkData < ::Stripe::StripeObject
          class TraceId < ::Stripe::StripeObject
            # The unique reference number within the specified financial network on the specified network date.
            attr_reader :banknet_reference_number
            # The identifier of the program or service.
            attr_reader :financial_network_code
            # The card network's record date for this authorization.
            attr_reader :network_date

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Mastercard identifier for each authorization request.
          attr_reader :trace_id

          def self.inner_class_types
            @inner_class_types = { trace_id: TraceId }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The `pending_request.amount` at the time of the request, presented in your card's currency and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Stripe held this amount from your account to fund the authorization if the request was approved.
        attr_reader :amount
        # Detailed breakdown of amount components. These amounts are denominated in `currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :amount_details
        # Whether this request was approved.
        attr_reader :approved
        # A code created by Stripe which is shared with the merchant to validate the authorization. This field will be populated if the authorization message was approved. The code typically starts with the letter "S", followed by a six-digit number. For example, "S498162". Please note that the code is not guaranteed to be unique across authorizations.
        attr_reader :authorization_code
        # Time at which the object was created. Measured in seconds since the Unix epoch.
        attr_reader :created
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # The total amount that was held for this authorization request.
        attr_reader :hold_amount
        # Breakdown of the amounts contributing to hold_amount.
        attr_reader :hold_amount_details
        # The `pending_request.merchant_amount` at the time of the request, presented in the `merchant_currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
        attr_reader :merchant_amount
        # The currency that was collected by the merchant and presented to the cardholder for the authorization. Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :merchant_currency
        # Details about the authorization request, such as identifiers, set by the card network.
        attr_reader :network_data
        # The network-specific response code associated with the authorization decision for this authorization request. The value is a Visa or Mastercard response code depending on the network over which the authorization was routed.
        attr_reader :network_response_code
        # The card network's estimate of the likelihood that an authorization is fraudulent. Takes on values between 1 and 99.
        attr_reader :network_risk_score
        # When an authorization is approved or declined by you or by Stripe, this field provides additional detail on the reason for the outcome.
        attr_reader :reason
        # If the `request_history.reason` is `webhook_error` because the direct webhook response is invalid (for example, parsing errors or missing parameters), we surface a more detailed error message via this field.
        attr_reader :reason_message
        # Time when the card network received an authorization request from the acquirer in UTC. Referred to by networks as transmission time.
        attr_reader :requested_at

        def self.inner_class_types
          @inner_class_types = {
            amount_details: AmountDetails,
            hold_amount: HoldAmount,
            hold_amount_details: HoldAmountDetails,
            network_data: NetworkData,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class TerminalData < ::Stripe::StripeObject
        # The method used to confirm the cardholder's identity.
        attr_reader :cardholder_verification_result

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class TokenDetails < ::Stripe::StripeObject
        class NetworkData < ::Stripe::StripeObject
          class Device < ::Stripe::StripeObject
            # An identifier for the device used during wallet provisioning.
            attr_reader :device_id
            # The IP address of the device at provisioning time.
            attr_reader :ip_address
            # The ISO 639-1 language code of the device associated with the tokenization request.
            attr_reader :language
            # The phone number of the device used for tokenization.
            attr_reader :phone_number

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Mastercard < ::Stripe::StripeObject
            # A unique reference ID from the network to represent the card account number.
            attr_reader :card_reference_id
            # The network-unique identifier for the token.
            attr_reader :token_reference_id
            # The ID of the entity requesting tokenization.
            attr_reader :token_requestor_id

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Visa < ::Stripe::StripeObject
            # A unique reference ID from the network to represent the card account number.
            attr_reader :card_reference_id
            # The network's recommendation to Stripe for this token activation request.
            attr_reader :token_decision_recommendation
            # The network-unique identifier for the token.
            attr_reader :token_reference_id
            # The ID of the entity requesting tokenization.
            attr_reader :token_requestor_id
            # Degree of risk associated with the token between `01` and `99`, with higher number indicating higher risk. A `00` value indicates the token was not scored by Visa.
            attr_reader :token_risk_score
            # The ID of the token service provider, specific to Visa.
            attr_reader :token_service_provider_id

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class WalletProvider < ::Stripe::StripeObject
            # An evaluation on the trustworthiness of the wallet account between 1 and 5. A higher score indicates more trustworthy.
            attr_reader :account_trust_score
            # The method used for tokenizing a card.
            attr_reader :card_number_source
            # An evaluation on the trustworthiness of the device. A higher score indicates more trustworthy.
            attr_reader :device_trust_score
            # The reasons for suggested tokenization given by the card network.
            attr_reader :reason_codes
            # The recommendation on responding to the tokenization request.
            attr_reader :suggested_decision

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field device
          attr_reader :device
          # Attribute for field mastercard
          attr_reader :mastercard
          # The card network for this token.
          attr_reader :type
          # Attribute for field visa
          attr_reader :visa
          # Attribute for field wallet_provider
          attr_reader :wallet_provider

          def self.inner_class_types
            @inner_class_types = {
              device: Device,
              mastercard: Mastercard,
              visa: Visa,
              wallet_provider: WalletProvider,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The card associated with this token.
        attr_reader :card
        # Time at which the object was created. Measured in seconds since the Unix epoch.
        attr_reader :created
        # The hashed ID derived from the device ID from the card network associated with the token.
        attr_reader :device_fingerprint
        # Attribute for field network_data
        attr_reader :network_data
        # The decision made during token provisioning.
        attr_reader :provisioning_decision
        # The type of the token, indicating how it is used.
        attr_reader :token_type

        def self.inner_class_types
          @inner_class_types = { network_data: NetworkData }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Treasury < ::Stripe::StripeObject
        # The array of [ReceivedCredits](https://docs.stripe.com/api/treasury/received_credits) associated with this authorization
        attr_reader :received_credits
        # The array of [ReceivedDebits](https://docs.stripe.com/api/treasury/received_debits) associated with this authorization
        attr_reader :received_debits
        # The Treasury [Transaction](https://docs.stripe.com/api/treasury/transactions) associated with this authorization
        attr_reader :transaction

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class VerificationData < ::Stripe::StripeObject
        class AuthenticationExemption < ::Stripe::StripeObject
          # The entity that requested the exemption, either the acquiring merchant or the Issuing user.
          attr_reader :claimed_by
          # The specific exemption claimed for this authorization.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ThreeDSecure < ::Stripe::StripeObject
          # The outcome of the 3D Secure authentication request.
          attr_reader :result

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Whether the cardholder provided an address first line and if it matched the cardholder’s `billing.address.line1`.
        attr_reader :address_line1_check
        # Whether the cardholder provided a postal code and if it matched the cardholder’s `billing.address.postal_code`.
        attr_reader :address_postal_code_check
        # The exemption applied to this authorization.
        attr_reader :authentication_exemption
        # Whether the cardholder provided a CVC and if it matched Stripe’s record.
        attr_reader :cvc_check
        # Whether the cardholder provided an expiry date and if it matched Stripe’s record.
        attr_reader :expiry_check
        # The postal code submitted as part of the authorization used for postal code verification.
        attr_reader :postal_code
        # 3D Secure details.
        attr_reader :three_d_secure

        def self.inner_class_types
          @inner_class_types = {
            authentication_exemption: AuthenticationExemption,
            three_d_secure: ThreeDSecure,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # The total amount that was authorized or rejected. This amount is in `currency` and in the [smallest currency unit](https://stripe.com/docs/currencies#zero-decimal). `amount` should be the same as `merchant_amount`, unless `currency` and `merchant_currency` are different.
      attr_reader :amount
      # Detailed breakdown of amount components. These amounts are denominated in `currency` and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).
      attr_reader :amount_details
      # Whether the authorization has been approved.
      attr_reader :approved
      # Details about ATM activity, such as the ATM name and location. Present only for ATM transactions (MCC 6011) on supported networks; null otherwise.
      attr_reader :atm_data
      # How the card details were provided.
      attr_reader :authorization_method
      # Attribute for field balance_response
      attr_reader :balance_response
      # List of balance transactions associated with this authorization.
      attr_reader :balance_transactions
      # You can [create physical or virtual cards](https://docs.stripe.com/issuing) that are issued to cardholders.
      attr_reader :card
      # Whether the card was present at the point of sale for the authorization.
      attr_reader :card_presence
      # The cardholder to whom this authorization belongs.
      attr_reader :cardholder
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Array of onchain crypto transactions linked to this resource.
      attr_reader :crypto_transactions
      # The currency of the cardholder. This currency can be different from the currency presented at authorization and the `merchant_currency` field on this authorization. Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :currency
      # Enriched merchant data for this authorization.
      attr_reader :enriched_merchant_data
      # Fleet-specific information for authorizations using Fleet cards.
      attr_reader :fleet
      # Details about the flexible credential options for this authorization. This is only populated when enrolled to flex credentials
      attr_reader :flexible_credential
      # Fraud challenges sent to the cardholder, if this authorization was declined for fraud risk reasons.
      attr_reader :fraud_challenges
      # Information about fuel that was purchased with this transaction. Typically this information is received from the merchant after the authorization has been approved and the fuel dispensed.
      attr_reader :fuel
      # Information about the list of fuel items that were purchased with this transaction. Typically this information is received from the merchant after the authorization has been approved and the fuel dispensed.
      attr_reader :fuels
      # Details about the IIAS FSA/HSA healthcare amounts on this authorization.
      attr_reader :healthcare
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # The total amount that was authorized or rejected. This amount is in the `merchant_currency` and in the [smallest currency unit](https://stripe.com/docs/currencies#zero-decimal). `merchant_amount` should be the same as `amount`, unless `merchant_currency` and `currency` are different.
      attr_reader :merchant_amount
      # The exchange rate used by the network to convert the `merchant_amount` to `amount`. The `merchant_amount` multiplied with this rate will equal to the `amount`.
      attr_reader :merchant_amount_exchange_rate
      # The local currency that was presented to the cardholder for the authorization. This currency can be different from the cardholder currency and the `currency` field on this authorization. Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_reader :merchant_currency
      # Attribute for field merchant_data
      attr_reader :merchant_data
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      attr_reader :metadata
      # Details about the authorization, such as identifiers, set by the card network.
      attr_reader :network_data
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # The pending authorization request. This field will only be non-null during an `issuing_authorization.request` webhook.
      attr_reader :pending_request
      # The point-of-sale initiation condition. This is null when the card network did not provide one.
      attr_reader :pos_condition
      # Details about the authorization specific to product eligibility inquiries. This field is only populated for `product_eligibility_inquiry` type authorizations.
      attr_reader :product_eligibility_inquiry
      # Redaction status of this authorization. If the authorization is not redacted, this field will be null.
      attr_reader :redaction
      # History of every time a `pending_request` authorization was approved/declined, either by you directly or by Stripe (e.g. based on your spending_controls). If the merchant changes the authorization by performing an incremental authorization, you can look at this field to see the previous requests for the authorization. This field can be helpful in determining why a given authorization was approved/declined.
      attr_reader :request_history
      # The current status of the authorization in its lifecycle.
      attr_reader :status
      # Details about the cardholder verification outcome at the terminal.
      attr_reader :terminal_data
      # [Token](https://docs.stripe.com/api/issuing/tokens/object) object used for this authorization. If a network token was not used for this authorization, this field will be null.
      attr_reader :token
      # Attribute for field token_details
      attr_reader :token_details
      # List of [transactions](https://docs.stripe.com/api/issuing/transactions) associated with this authorization.
      attr_reader :transactions
      # [Treasury](https://docs.stripe.com/api/treasury) details related to this authorization if it was created on a [FinancialAccount](https://docs.stripe.com/api/treasury/financial_accounts).
      attr_reader :treasury
      # The type of the authorization, whether it is for a payment or another type.
      attr_reader :type
      # Attribute for field verification_data
      attr_reader :verification_data
      # Whether the authorization bypassed fraud risk checks because the cardholder has previously completed a fraud challenge on a similar high-risk authorization from the same merchant.
      attr_reader :verified_by_fraud_challenge
      # The digital wallet used for this transaction. One of `apple_pay`, `google_pay`, or `samsung_pay`. Will populate as `null` when no digital wallet was utilized.
      attr_reader :wallet

      # [Deprecated] Approves a pending Issuing Authorization object. This request should be made within the timeout window of the [real-time authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations) flow.
      # This method is deprecated. Instead, [respond directly to the webhook request to approve an authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations#authorization-handling).
      def approve(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/authorizations/%<authorization>s/approve", { authorization: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      deprecate :approve, :none, 2024, 3
      # [Deprecated] Approves a pending Issuing Authorization object. This request should be made within the timeout window of the [real-time authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations) flow.
      # This method is deprecated. Instead, [respond directly to the webhook request to approve an authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations#authorization-handling).
      def self.approve(authorization, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/authorizations/%<authorization>s/approve", { authorization: CGI.escape(authorization) }),
          params: params,
          opts: opts
        )
      end

      class << self
        extend Gem::Deprecate
        deprecate :approve, :none, 2024, 3
      end

      # [Deprecated] Declines a pending Issuing Authorization object. This request should be made within the timeout window of the [real time authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations) flow.
      # This method is deprecated. Instead, [respond directly to the webhook request to decline an authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations#authorization-handling).
      def decline(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/authorizations/%<authorization>s/decline", { authorization: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      deprecate :decline, :none, 2024, 3
      # [Deprecated] Declines a pending Issuing Authorization object. This request should be made within the timeout window of the [real time authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations) flow.
      # This method is deprecated. Instead, [respond directly to the webhook request to decline an authorization](https://docs.stripe.com/docs/issuing/controls/real-time-authorizations#authorization-handling).
      def self.decline(authorization, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/authorizations/%<authorization>s/decline", { authorization: CGI.escape(authorization) }),
          params: params,
          opts: opts
        )
      end

      class << self
        extend Gem::Deprecate
        deprecate :decline, :none, 2024, 3
      end

      # Returns a list of Issuing Authorization objects. The objects are sorted in descending order by creation date, with the most recently created object appearing first.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/issuing/authorizations",
          params: params,
          opts: opts
        )
      end

      # Updates the specified Issuing Authorization object by setting the values of the parameters passed. Any parameters not provided will be left unchanged.
      def self.update(authorization, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/authorizations/%<authorization>s", { authorization: CGI.escape(authorization) }),
          params: params,
          opts: opts
        )
      end

      def test_helpers
        TestHelpers.new(self)
      end

      class TestHelpers < APIResourceTestHelpers
        RESOURCE_CLASS = Authorization
        def self.resource_class
          "Authorization"
        end

        # Capture an Authorization in a sandbox.
        def self.capture(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/capture", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Capture an Authorization in a sandbox.
        def capture(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/capture", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Create an Authorization in a sandbox.
        def self.create(params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: "/v1/test_helpers/issuing/authorizations",
            params: params,
            opts: opts
          )
        end

        # Expire an Authorization in a sandbox.
        def self.expire(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/expire", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Expire an Authorization in a sandbox.
        def expire(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/expire", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Finalize the amount on an Authorization prior to capture, when the initial authorization was for an estimated amount.
        def self.finalize_amount(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/finalize_amount", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Finalize the amount on an Authorization prior to capture, when the initial authorization was for an estimated amount.
        def finalize_amount(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/finalize_amount", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Increment an Authorization in a sandbox.
        def self.increment(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/increment", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Increment an Authorization in a sandbox.
        def increment(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/increment", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Respond to a fraud challenge on an Issuing Authorization in a sandbox, simulating either a confirmation of fraud or a correction of legitimacy.
        def self.respond(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/fraud_challenges/respond", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Respond to a fraud challenge on an Issuing Authorization in a sandbox, simulating either a confirmation of fraud or a correction of legitimacy.
        def respond(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/fraud_challenges/respond", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Reverse an Authorization in a sandbox.
        def self.reverse(authorization, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/reverse", { authorization: CGI.escape(authorization) }),
            params: params,
            opts: opts
          )
        end

        # Reverse an Authorization in a sandbox.
        def reverse(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/authorizations/%<authorization>s/reverse", { authorization: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end
      end

      def self.inner_class_types
        @inner_class_types = {
          amount_details: AmountDetails,
          atm_data: AtmData,
          balance_response: BalanceResponse,
          crypto_transactions: CryptoTransaction,
          enriched_merchant_data: EnrichedMerchantData,
          fleet: Fleet,
          flexible_credential: FlexibleCredential,
          fraud_challenges: FraudChallenge,
          fuel: Fuel,
          fuels: Fuels,
          healthcare: Healthcare,
          merchant_data: MerchantData,
          network_data: NetworkData,
          pending_request: PendingRequest,
          product_eligibility_inquiry: ProductEligibilityInquiry,
          redaction: Redaction,
          request_history: RequestHistory,
          terminal_data: TerminalData,
          token_details: TokenDetails,
          treasury: Treasury,
          verification_data: VerificationData,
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
                          fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                        },
                      },
                      non_fuel: {
                        kind: :nullable,
                        inner: {
                          kind: :object,
                          fields: { gross_amount_decimal: { kind: :nullable, inner: :decimal_string } },
                        },
                      },
                      tax: {
                        kind: :nullable,
                        inner: {
                          kind: :object,
                          fields: {
                            local_amount_decimal: { kind: :nullable, inner: :decimal_string },
                            national_amount_decimal: { kind: :nullable, inner: :decimal_string },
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
                quantity_decimal: { kind: :nullable, inner: :decimal_string },
                unit_cost_decimal: { kind: :nullable, inner: :decimal_string },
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
                  quantity_decimal: { kind: :nullable, inner: :decimal_string },
                  unit_cost_decimal: { kind: :nullable, inner: :decimal_string },
                },
              },
            },
          },
        }
      end
    end
  end
end
