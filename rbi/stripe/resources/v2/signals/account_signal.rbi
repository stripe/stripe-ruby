# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Signals
      # An automatically evaluated signal on an account. Each Account Signal object corresponds to
      # exactly one signal type, indicated by type. Only the type-specific field is populated; other
      # type-specific payload fields are null. If an account has multiple signals, Stripe creates
      # separate account signal objects. Account signals are available through the API for 180 days after creation.
      class AccountSignal < APIResource
        class AccountDetails < ::Stripe::StripeObject
          # The v2 account ID of the account.
          sig { returns(T.nilable(String)) }
          def account; end
          # The v1 customer ID of the account, for users not yet migrated to v2/accounts.
          sig { returns(T.nilable(String)) }
          def customer; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class AccountTakeover < ::Stripe::StripeObject
          # Categorical assessment of the account takeover risk.
          sig { returns(String) }
          def risk_level; end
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
              sig { returns(String) }
              def indicator; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicators providing risk context. Not all indicators directly contribute to the overall risk level.
            sig { returns(T::Array[Indicator]) }
            def indicators; end
            def self.inner_class_types
              @inner_class_types = {indicators: Indicator}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators. Absent when no indicators are available.
          sig { returns(T.nilable(AdditionalDetails)) }
          def additional_details; end
          # Categorical assessment of the customer's risk of fraudulent or abusive activity.
          sig { returns(String) }
          def risk_level; end
          def self.inner_class_types
            @inner_class_types = {additional_details: AdditionalDetails}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FraudulentMerchant < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class Indicator < ::Stripe::StripeObject
              # A brief explanation of how this indicator contributed to the fraudulent merchant probability.
              sig { returns(String) }
              def explanation; end
              # The effect this indicator had on the overall risk level.
              sig { returns(String) }
              def impact; end
              # The name of the specific indicator used in the risk assessment.
              sig { returns(String) }
              def indicator; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Array of objects representing individual factors that contributed to the calculated probability. Absent when risk level is unknown,
            # or when the user is not on a product tier that includes indicators.
            sig { returns(T::Array[Indicator]) }
            def indicators; end
            def self.inner_class_types
              @inner_class_types = {indicators: Indicator}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators.
          sig { returns(T.nilable(AdditionalDetails)) }
          def additional_details; end
          # The probability of the merchant being fraudulent. Can be between 0.00 and 100.00. Absent when risk level is unknown,
          # or when the user is not on a product tier that includes numeric scores.
          sig { returns(T.nilable(BigDecimal)) }
          def probability; end
          # Categorical assessment of the fraudulent merchant risk based on probability.
          sig { returns(String) }
          def risk_level; end
          def self.inner_class_types
            @inner_class_types = {additional_details: AdditionalDetails}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {probability: :decimal_string}
          end
        end
        class FraudulentWebsite < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            # Human-readable explanation of the fraudulent website evaluation.
            sig { returns(String) }
            def explanation; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Additional information about the fraudulent website evaluation, when available.
          sig { returns(T.nilable(AdditionalDetails)) }
          def additional_details; end
          # Categorical assessment of the fraudulent website risk.
          sig { returns(String) }
          def risk_level; end
          def self.inner_class_types
            @inner_class_types = {additional_details: AdditionalDetails}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class MerchantDelinquency < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class Indicator < ::Stripe::StripeObject
              # A brief explanation of how this indicator contributed to the delinquency probability.
              sig { returns(String) }
              def explanation; end
              # The effect this indicator had on the overall risk level.
              sig { returns(String) }
              def impact; end
              # The name of the specific indicator used in the risk assessment.
              sig { returns(String) }
              def indicator; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Array of objects representing individual factors that contributed to the calculated probability of delinquency. Absent when risk level is unknown,
            # or when the user is not on a product tier that includes indicators.
            sig { returns(T::Array[Indicator]) }
            def indicators; end
            def self.inner_class_types
              @inner_class_types = {indicators: Indicator}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Supplementary contextual data for the signal, including indicators.
          sig { returns(T.nilable(AdditionalDetails)) }
          def additional_details; end
          # The probability of delinquency. Can be between 0.00 and 100.00. Absent when risk level is unknown,
          # or when the user is not on a product tier that includes numeric scores.
          sig { returns(T.nilable(BigDecimal)) }
          def probability; end
          # Categorical assessment of the delinquency risk based on probability.
          sig { returns(String) }
          def risk_level; end
          def self.inner_class_types
            @inner_class_types = {additional_details: AdditionalDetails}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {probability: :decimal_string}
          end
        end
        class PaymentDelinquencyExposure < ::Stripe::StripeObject
          class AdditionalDetails < ::Stripe::StripeObject
            class GrossExposureAmount < ::Stripe::StripeObject
              # ISO 4217 currency code.
              sig { returns(String) }
              def currency; end
              # Amount in minor units for the given currency.
              sig { returns(Integer) }
              def value; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {value: :int64_string}
              end
            end
            # Total payments still exposed to dispute or refund risk in the event of delinquency.
            sig { returns(T.nilable(GrossExposureAmount)) }
            def gross_exposure_amount; end
            # Percentage of Gross Exposure expected to be disputed or refunded and materialize as a loss in the event of delinquency.
            sig { returns(T.nilable(Integer)) }
            def loss_given_default_in_percentages; end
            # Predicted window size in days until dispute is raised.
            sig { returns(T.nilable(Integer)) }
            def predicted_dispute_window_in_days; end
            def self.inner_class_types
              @inner_class_types = {gross_exposure_amount: GrossExposureAmount}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {
                gross_exposure_amount: {kind: :object, fields: {value: :int64_string}},
              }
            end
          end
          class ExposureAmount < ::Stripe::StripeObject
            # ISO 4217 currency code.
            sig { returns(String) }
            def currency; end
            # Amount in minor units for the given currency.
            sig { returns(Integer) }
            def value; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {value: :int64_string}
            end
          end
          # Additional details about the exposure assessment.
          sig { returns(AdditionalDetails) }
          def additional_details; end
          # The exposure amount if this account becomes delinquent.
          sig { returns(ExposureAmount) }
          def exposure_amount; end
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
                fields: {gross_exposure_amount: {kind: :object, fields: {value: :int64_string}}},
              },
              exposure_amount: {kind: :object, fields: {value: :int64_string}},
            }
          end
        end
        class UserAccountSharing < ::Stripe::StripeObject
          # Categorical assessment of the account-sharing risk.
          sig { returns(String) }
          def risk_level; end
          # The specific risk score for the account, between 0.00 and 100.00. Absent when risk level is
          # not_assessed or unknown, or when the user is not on a product tier that includes numeric scores.
          sig { returns(T.nilable(BigDecimal)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {score: :decimal_string}
          end
        end
        class UserAffinity < ::Stripe::StripeObject
          # Categorical assessment of the user affinity.
          sig { returns(String) }
          def level; end
          # The specific affinity score for the user, between 0.00 and 100.00. Absent when level is unknown.
          sig { returns(T.nilable(BigDecimal)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {score: :decimal_string}
          end
        end
        class UserBuyerClassification < ::Stripe::StripeObject
          # Predicted type of buyer behind the user.
          sig { returns(String) }
          def buyer_type; end
          # The score for the predicted buyer type, between 0.00 and 100.00. Absent when buyer_type is unknown.
          sig { returns(T.nilable(BigDecimal)) }
          def buyer_type_score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {buyer_type_score: :decimal_string}
          end
        end
        class UserMultiAccounting < ::Stripe::StripeObject
          # Categorical assessment of the multi-accounting risk.
          sig { returns(String) }
          def risk_level; end
          # The specific risk score for the account, between 0.00 and 100.00. Absent when risk level is
          # not_assessed or unknown, or when the user is not on a product tier that includes numeric scores.
          sig { returns(T.nilable(BigDecimal)) }
          def score; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {score: :decimal_string}
          end
        end
        # The account or customer this signal is associated with.
        sig { returns(T.nilable(AccountDetails)) }
        def account_details; end
        # The account evaluation that produced this signal, if applicable.
        sig { returns(T.nilable(String)) }
        def account_evaluation; end
        # Data for the account takeover signal. Present only when type is account_takeover.
        sig { returns(T.nilable(AccountTakeover)) }
        def account_takeover; end
        # Timestamp at which the signal was created.
        sig { returns(String) }
        def created; end
        # Data for the customer risk signal. Present only when type is customer_risk.
        sig { returns(T.nilable(CustomerRisk)) }
        def customer_risk; end
        # Data for the fraudulent merchant signal. Present only when type is fraudulent_merchant.
        sig { returns(T.nilable(FraudulentMerchant)) }
        def fraudulent_merchant; end
        # Data for the fraudulent website signal. Present only when type is fraudulent_website.
        sig { returns(T.nilable(FraudulentWebsite)) }
        def fraudulent_website; end
        # Unique identifier for the account signal.
        sig { returns(String) }
        def id; end
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Data for the merchant delinquency signal. Present only when type is merchant_delinquency.
        sig { returns(T.nilable(MerchantDelinquency)) }
        def merchant_delinquency; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Data for the payment delinquency exposure signal. Present only when type is payment_delinquency_exposure.
        sig { returns(T.nilable(PaymentDelinquencyExposure)) }
        def payment_delinquency_exposure; end
        # The type of signal.
        sig { returns(String) }
        def type; end
        # Data for the user account-sharing signal. Present only when type is user_account_sharing.
        sig { returns(T.nilable(UserAccountSharing)) }
        def user_account_sharing; end
        # Data for the user affinity signal. Present only when type is user_affinity.
        sig { returns(T.nilable(UserAffinity)) }
        def user_affinity; end
        # Data for the user buyer classification signal. Present only when type is user_buyer_classification.
        sig { returns(T.nilable(UserBuyerClassification)) }
        def user_buyer_classification; end
        # Data for the user multi-accounting signal. Present only when type is user_multi_accounting.
        sig { returns(T.nilable(UserMultiAccounting)) }
        def user_multi_accounting; end
      end
    end
  end
end