# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Signals
      # An automatically evaluated signal on an account. Each Account Signal object corresponds to
      # exactly one signal type, indicated by type. Only the type-specific field is populated; other
      # type-specific payload fields are null. If an account has multiple signals, Stripe creates
      # separate account signal objects. Account signals are available through the API for 180 days after creation.
      class AccountSignal < APIResource
        OBJECT_NAME = "v2.signals.account_signal"
        def self.object_name
          "v2.signals.account_signal"
        end

        class AccountDetails < ::Stripe::StripeObject
          # The v2 account ID of the account.
          attr_reader :account
          # The v1 customer ID of the account, for users not yet migrated to v2/accounts.
          attr_reader :customer

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class AccountTakeover < ::Stripe::StripeObject
          # Categorical assessment of the account takeover risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class CustomerRisk < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class Indicator < ::Stripe::StripeObject
              # The name of the customer risk indicator.
              attr_reader :indicator

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicators providing risk context. Not all indicators directly contribute to the overall risk level.
            attr_reader :indicators

            def self.inner_class_types
              @inner_class_types = { indicators: Indicator }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators. Absent when no indicators are available.
          attr_reader :additional_details
          # Categorical assessment of the customer's risk of fraudulent or abusive activity.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { additional_details: AdditionalDetails }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FraudulentMerchant < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class Indicator < ::Stripe::StripeObject
              # A brief explanation of how this indicator contributed to the fraudulent merchant probability.
              attr_reader :explanation
              # The effect this indicator had on the overall risk level.
              attr_reader :impact
              # The name of the specific indicator used in the risk assessment.
              attr_reader :indicator

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Array of objects representing individual factors that contributed to the calculated probability. Absent when risk level is unknown,
            # or when the user is not on a product tier that includes indicators.
            attr_reader :indicators

            def self.inner_class_types
              @inner_class_types = { indicators: Indicator }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators.
          attr_reader :additional_details
          # The probability of the merchant being fraudulent. Can be between 0.00 and 100.00. Absent when risk level is unknown,
          # or when the user is not on a product tier that includes numeric scores.
          attr_reader :probability
          # Categorical assessment of the fraudulent merchant risk based on probability.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { additional_details: AdditionalDetails }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { probability: :decimal_string }
          end
        end

        class FraudulentWebsite < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            # Human-readable explanation of the fraudulent website evaluation.
            attr_reader :explanation

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Additional information about the fraudulent website evaluation, when available.
          attr_reader :additional_details
          # Categorical assessment of the fraudulent website risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { additional_details: AdditionalDetails }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class MerchantDelinquency < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class Indicator < ::Stripe::StripeObject
              # A brief explanation of how this indicator contributed to the delinquency probability.
              attr_reader :explanation
              # The effect this indicator had on the overall risk level.
              attr_reader :impact
              # The name of the specific indicator used in the risk assessment.
              attr_reader :indicator

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Array of objects representing individual factors that contributed to the calculated probability of delinquency. Absent when risk level is unknown,
            # or when the user is not on a product tier that includes indicators.
            attr_reader :indicators

            def self.inner_class_types
              @inner_class_types = { indicators: Indicator }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators.
          attr_reader :additional_details
          # The probability of delinquency. Can be between 0.00 and 100.00. Absent when risk level is unknown,
          # or when the user is not on a product tier that includes numeric scores.
          attr_reader :probability
          # Categorical assessment of the delinquency risk based on probability.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { additional_details: AdditionalDetails }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { probability: :decimal_string }
          end
        end

        class PaymentDelinquencyExposure < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class GrossExposureAmount < ::Stripe::StripeObject
              # ISO 4217 currency code.
              attr_reader :currency
              # Amount in minor units for the given currency.
              attr_reader :value

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end

              def self.field_encodings
                @field_encodings = { value: :int64_string }
              end
            end
            # Total payments still exposed to dispute or refund risk in the event of delinquency.
            attr_reader :gross_exposure_amount
            # Percentage of Gross Exposure expected to be disputed or refunded and materialize as a loss in the event of delinquency.
            attr_reader :loss_given_default_in_percentages
            # Predicted window size in days until dispute is raised.
            attr_reader :predicted_dispute_window_in_days

            def self.inner_class_types
              @inner_class_types = { gross_exposure_amount: GrossExposureAmount }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = {
                gross_exposure_amount: { kind: :object, fields: { value: :int64_string } },
              }
            end
          end

          class ExposureAmount < ::Stripe::StripeObject
            # ISO 4217 currency code.
            attr_reader :currency
            # Amount in minor units for the given currency.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { value: :int64_string }
            end
          end
          # Additional details about the exposure assessment.
          attr_reader :additional_details
          # The exposure amount if this account becomes delinquent.
          attr_reader :exposure_amount

          def self.inner_class_types
            @inner_class_types = {
              additional_details: AdditionalDetails,
              exposure_amount: ExposureAmount,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              additional_details: {
                kind: :object,
                fields: { gross_exposure_amount: { kind: :object, fields: { value: :int64_string } } },
              },
              exposure_amount: { kind: :object, fields: { value: :int64_string } },
            }
          end
        end

        class UserAccountSharing < ::Stripe::StripeObject
          # Categorical assessment of the account-sharing risk.
          attr_reader :risk_level
          # The specific risk score for the account, between 0.00 and 100.00. Absent when risk level is
          # not_assessed or unknown, or when the user is not on a product tier that includes numeric scores.
          attr_reader :score

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { score: :decimal_string }
          end
        end

        class UserAffinity < ::Stripe::StripeObject
          # Categorical assessment of the user affinity.
          attr_reader :level
          # The specific affinity score for the user, between 0.00 and 100.00. Absent when level is unknown.
          attr_reader :score

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { score: :decimal_string }
          end
        end

        class UserBuyerClassification < ::Stripe::StripeObject
          # Predicted type of buyer behind the user.
          attr_reader :buyer_type
          # The score for the predicted buyer type, between 0.00 and 100.00. Absent when buyer_type is unknown.
          attr_reader :buyer_type_score

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { buyer_type_score: :decimal_string }
          end
        end

        class UserMultiAccounting < ::Stripe::StripeObject
          # Categorical assessment of the multi-accounting risk.
          attr_reader :risk_level
          # The specific risk score for the account, between 0.00 and 100.00. Absent when risk level is
          # not_assessed or unknown, or when the user is not on a product tier that includes numeric scores.
          attr_reader :score

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { score: :decimal_string }
          end
        end
        # The account or customer this signal is associated with.
        attr_reader :account_details
        # The account evaluation that produced this signal, if applicable.
        attr_reader :account_evaluation
        # Data for the account takeover signal. Present only when type is account_takeover.
        attr_reader :account_takeover
        # Timestamp at which the signal was created.
        attr_reader :created
        # Data for the customer risk signal. Present only when type is customer_risk.
        attr_reader :customer_risk
        # Data for the fraudulent merchant signal. Present only when type is fraudulent_merchant.
        attr_reader :fraudulent_merchant
        # Data for the fraudulent website signal. Present only when type is fraudulent_website.
        attr_reader :fraudulent_website
        # Unique identifier for the account signal.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # Data for the merchant delinquency signal. Present only when type is merchant_delinquency.
        attr_reader :merchant_delinquency
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Data for the payment delinquency exposure signal. Present only when type is payment_delinquency_exposure.
        attr_reader :payment_delinquency_exposure
        # The type of signal.
        attr_reader :type
        # Data for the user account-sharing signal. Present only when type is user_account_sharing.
        attr_reader :user_account_sharing
        # Data for the user affinity signal. Present only when type is user_affinity.
        attr_reader :user_affinity
        # Data for the user buyer classification signal. Present only when type is user_buyer_classification.
        attr_reader :user_buyer_classification
        # Data for the user multi-accounting signal. Present only when type is user_multi_accounting.
        attr_reader :user_multi_accounting

        def self.inner_class_types
          @inner_class_types = {
            account_details: AccountDetails,
            account_takeover: AccountTakeover,
            customer_risk: CustomerRisk,
            fraudulent_merchant: FraudulentMerchant,
            fraudulent_website: FraudulentWebsite,
            merchant_delinquency: MerchantDelinquency,
            payment_delinquency_exposure: PaymentDelinquencyExposure,
            user_account_sharing: UserAccountSharing,
            user_affinity: UserAffinity,
            user_buyer_classification: UserBuyerClassification,
            user_multi_accounting: UserMultiAccounting,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            fraudulent_merchant: { kind: :object, fields: { probability: :decimal_string } },
            merchant_delinquency: { kind: :object, fields: { probability: :decimal_string } },
            payment_delinquency_exposure: {
              kind: :object,
              fields: {
                additional_details: {
                  kind: :object,
                  fields: { gross_exposure_amount: { kind: :object, fields: { value: :int64_string } } },
                },
                exposure_amount: { kind: :object, fields: { value: :int64_string } },
              },
            },
            user_account_sharing: { kind: :object, fields: { score: :decimal_string } },
            user_affinity: { kind: :object, fields: { score: :decimal_string } },
            user_buyer_classification: { kind: :object, fields: { buyer_type_score: :decimal_string } },
            user_multi_accounting: { kind: :object, fields: { score: :decimal_string } },
          }
        end
      end
    end
  end
end
