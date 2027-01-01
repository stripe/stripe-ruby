# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      # A FeeEntry is an atomic record of an assessed fee. Its assessment attributes are
      # immutable, while its FeeBatch association and derived status can change as the fee
      # progresses through billing.
      class FeeEntry < APIResource
        class Amount < ::Stripe::StripeObject
          # A lowercase alpha3 currency code like "usd".
          sig { returns(String) }
          def currency; end
          # In major units like "1.23" for 1.23 USD.
          sig { returns(String) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class ChargedBy < ::Stripe::StripeObject
          class Application < ::Stripe::StripeObject
            # Human-readable product name, e.g. "Card payments - Stripe fee".
            sig { returns(T.nilable(String)) }
            def feature_name; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Network < ::Stripe::StripeObject
            # The card brand for this network cost, e.g. `visa`, `mastercard`, `amex`,
            # `cartes_bancaires` or `unknown`. The list of values is non-exhaustive. Null for network
            # fees that aren't tied to a card brand.
            sig { returns(T.nilable(String)) }
            def card_brand; end
            # The human-readable network plan name, matching the Cost+ IC+ report. This is a display
            # string, not a stable identifier.
            sig { returns(T.nilable(String)) }
            def cost_plan_name; end
            # The category of network cost. Currently populated only for IC+ network costs.
            sig { returns(T.nilable(String)) }
            def cost_type; end
            # Human-readable product name, e.g. "Card payments - Network fee".
            sig { returns(T.nilable(String)) }
            def feature_name; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class SharedPaymentTokenIssuer < ::Stripe::StripeObject
            # Human-readable product name, e.g. "Card payments - Stripe fee".
            sig { returns(T.nilable(String)) }
            def feature_name; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Stripe < ::Stripe::StripeObject
            # Human-readable product name, e.g. "Card payments - Stripe fee".
            sig { returns(T.nilable(String)) }
            def feature_name; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details for a fee charged by a Connect application.
          sig { returns(T.nilable(Application)) }
          def application; end
          # Details for a fee charged by the payment network.
          sig { returns(T.nilable(Network)) }
          def network; end
          # Details for a referral fee charged by a Shared Payment Token issuer.
          sig { returns(T.nilable(SharedPaymentTokenIssuer)) }
          def shared_payment_token_issuer; end
          # Details for a fee charged by Stripe.
          sig { returns(T.nilable(Stripe)) }
          def stripe; end
          # The type of entity that charged this fee.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              application: Application,
              network: Network,
              shared_payment_token_issuer: SharedPaymentTokenIssuer,
              stripe: Stripe,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class IncurredBy < ::Stripe::StripeObject
          # The account that incurred the usage (may differ from the billing account).
          sig { returns(T.nilable(String)) }
          def account; end
          # Public API object id, e.g. ch_xxx.
          sig { returns(String) }
          def id; end
          # Timestamp of when the usage event occurred.
          sig { returns(T.nilable(String)) }
          def occurred_at; end
          # Public API object type: "charge", "payment", "refund", "dispute", "payout", etc.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Tax < ::Stripe::StripeObject
          class Amount < ::Stripe::StripeObject
            # A lowercase alpha3 currency code like "usd".
            sig { returns(String) }
            def currency; end
            # In major units like "1.23" for 1.23 USD.
            sig { returns(String) }
            def value; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The tax amount calculated for this fee.
          sig { returns(Amount) }
          def amount; end
          def self.inner_class_types
            @inner_class_types = {amount: Amount}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The fee amount.
        sig { returns(Amount) }
        def amount; end
        # The entity that assessed this fee.
        sig { returns(ChargedBy) }
        def charged_by; end
        # Timestamp of when this fee entry was created.
        sig { returns(String) }
        def created; end
        # The ID of the FeeBatch currently assigned to collect this fee, if any. If Stripe
        # cancels the assigned FeeBatch before billing, Stripe reassigns the FeeEntry to a
        # replacement FeeBatch. During reassociation, this field can temporarily continue
        # to reference the canceled FeeBatch.
        sig { returns(T.nilable(String)) }
        def fee_batch; end
        # Unique identifier for the FeeEntry.
        sig { returns(String) }
        def id; end
        # The usage event that caused this fee to be assessed.
        sig { returns(IncurredBy) }
        def incurred_by; end
        # Has the value `true` if the object exists in live mode, or `false` if in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # The reason this fee entry was created.
        sig { returns(String) }
        def reason; end
        # The current billing status of the fee. Every FeeEntry eventually transitions
        # from `assessed` to `billed` when its associated FeeBatch is billed. While
        # `assessed`, its FeeBatch association can change if the assigned batch is canceled.
        # Once `billed`, the status and FeeBatch association are terminal.
        sig { returns(String) }
        def status; end
        # The tax portion of the fee, if applicable.
        sig { returns(T.nilable(Tax)) }
        def tax; end
        # The category of this fee.
        sig { returns(String) }
        def type; end
      end
    end
  end
end