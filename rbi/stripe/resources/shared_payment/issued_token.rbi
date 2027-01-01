# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module SharedPayment
    # A SharedPaymentIssuedToken is a limited-use reference to a PaymentMethod that you create on your server. Sharing it with another Stripe account (the seller) lets that account process a payment on Stripe with your account's PaymentMethod, or forward a usable credential to process the payment off-Stripe.
    #
    # {% if $features.spt_issuer_scoped_creation_lifecycle %}
    # With Vault for agents you can also create a token that you resolve yourself. To do this, omit `seller_details` or supply your account's own network business profile.
    # {% /if %}
    class IssuedToken < APIResource
      class NextAction < ::Stripe::StripeObject
        class ConfirmOtp < ::Stripe::StripeObject
          # The selected authentication method ID.
          sig { returns(String) }
          def auth_method_id; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class InitiateOtp < ::Stripe::StripeObject
          class AuthMethod < ::Stripe::StripeObject
            # The opaque partner authentication method ID.
            sig { returns(String) }
            def id; end
            # The masked phone number or email address supplied by the issuer.
            sig { returns(T.nilable(String)) }
            def masked_destination; end
            # The verification code delivery channel.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The available issuer-provided methods for receiving a verification code.
          sig { returns(T::Array[AuthMethod]) }
          def auth_methods; end
          def self.inner_class_types
            @inner_class_types = {auth_methods: AuthMethod}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class RedirectToUrl < ::Stripe::StripeObject
          # If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.
          sig { returns(String) }
          def return_url; end
          # The URL you must redirect your customer to in order to authenticate the payment.
          sig { returns(String) }
          def url; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class UseStripeSdk < ::Stripe::StripeObject
          # A base64-encoded string used by Stripe.js and the iOS and Android client SDKs to handle the next action. Its content is subject to change.
          sig { returns(String) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The selected verification method when `next_action.type` is `confirm_otp`.
        sig { returns(T.nilable(ConfirmOtp)) }
        def confirm_otp; end
        # Available verification methods when `next_action.type` is `initiate_otp`.
        sig { returns(T.nilable(InitiateOtp)) }
        def initiate_otp; end
        # Contains details for handling the next action by redirecting the customer. Present when `next_action.type` is `redirect_to_url`.
        sig { returns(T.nilable(RedirectToUrl)) }
        def redirect_to_url; end
        # Specifies the type of next action required. Determines which child attribute contains action details.
        sig { returns(String) }
        def type; end
        # Contains details for handling the next action using Stripe.js, iOS, or Android SDKs. Present when `next_action.type` is `use_stripe_sdk`.
        sig { returns(T.nilable(UseStripeSdk)) }
        def use_stripe_sdk; end
        def self.inner_class_types
          @inner_class_types = {
            confirm_otp: ConfirmOtp,
            initiate_otp: InitiateOtp,
            redirect_to_url: RedirectToUrl,
            use_stripe_sdk: UseStripeSdk,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ReferralFeeDetails < ::Stripe::StripeObject
        # The Customer to be invoiced for fees assessed.
        sig { returns(String) }
        def customer; end
        # The account to be invoiced for fees assessed.
        sig { returns(T.nilable(String)) }
        def customer_account; end
        # The percentage of the payment charged as a referral fee.
        sig { returns(Float) }
        def referral_fee_percent; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class RiskDetails < ::Stripe::StripeObject
        class Insights < ::Stripe::StripeObject
          class Bot < ::Stripe::StripeObject
            # Recommended action for this insight.
            sig { returns(String) }
            def recommended_action; end
            # Risk score for this insight.
            sig { returns(Float) }
            def score; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class CardIssuerDecline < ::Stripe::StripeObject
            # Recommended action for this insight.
            sig { returns(String) }
            def recommended_action; end
            # Risk score for this insight.
            sig { returns(Float) }
            def score; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class CardTesting < ::Stripe::StripeObject
            # Recommended action for this insight.
            sig { returns(String) }
            def recommended_action; end
            # Risk score for this insight.
            sig { returns(Float) }
            def score; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class FraudulentDispute < ::Stripe::StripeObject
            # Recommended action for this insight.
            sig { returns(String) }
            def recommended_action; end
            # Risk score for this insight.
            sig { returns(Integer) }
            def score; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class StolenCard < ::Stripe::StripeObject
            # Recommended action for this insight.
            sig { returns(String) }
            def recommended_action; end
            # Risk score for this insight.
            sig { returns(Integer) }
            def score; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Bot risk insight.
          sig { returns(T.nilable(Bot)) }
          def bot; end
          # Card issuer decline risk insight.
          sig { returns(T.nilable(CardIssuerDecline)) }
          def card_issuer_decline; end
          # Card testing risk insight.
          sig { returns(T.nilable(CardTesting)) }
          def card_testing; end
          # Fraudulent dispute risk insight.
          sig { returns(T.nilable(FraudulentDispute)) }
          def fraudulent_dispute; end
          # Stolen card risk insight.
          sig { returns(T.nilable(StolenCard)) }
          def stolen_card; end
          def self.inner_class_types
            @inner_class_types = {
              bot: Bot,
              card_issuer_decline: CardIssuerDecline,
              card_testing: CardTesting,
              fraudulent_dispute: FraudulentDispute,
              stolen_card: StolenCard,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Risk insights for this token, including scores and recommended actions for each risk type.
        sig { returns(Insights) }
        def insights; end
        def self.inner_class_types
          @inner_class_types = {insights: Insights}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SellerDetails < ::Stripe::StripeObject
        # A unique id within a network that identifies a logical seller. This should usually be the merchant id on the seller platform.
        sig { returns(String) }
        def external_id; end
        # The unique and logical string that identifies the seller platform that this SharedToken is being created for.
        sig { returns(String) }
        def network_business_profile; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class UsageDetails < ::Stripe::StripeObject
        class AmountCaptured < ::Stripe::StripeObject
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          sig { returns(String) }
          def currency; end
          # Integer value of the amount in the smallest currency unit.
          sig { returns(Integer) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The total amount captured using this SharedPaymentToken.
        sig { returns(T.nilable(AmountCaptured)) }
        def amount_captured; end
        def self.inner_class_types
          @inner_class_types = {amount_captured: AmountCaptured}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class UsageLimits < ::Stripe::StripeObject
        class Recurring < ::Stripe::StripeObject
          # The interval at which the shared payment token's amount usage restrictions reset.
          sig { returns(String) }
          def interval; end
          # The number of intervals between each reset.
          sig { returns(Integer) }
          def interval_count; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        sig { returns(String) }
        def currency; end
        # Time at which this SharedPaymentToken expires and can no longer be used to confirm a PaymentIntent.
        sig { returns(T.nilable(Integer)) }
        def expires_at; end
        # Max amount that can be captured using this SharedPaymentToken.
        sig { returns(Integer) }
        def max_amount; end
        # The recurring schedule for the shared payment token's amount usage restrictions.
        sig { returns(T.nilable(Recurring)) }
        def recurring; end
        # The recurring interval at which the shared payment token's amount usage restrictions reset.
        sig { returns(T.nilable(String)) }
        def recurring_interval; end
        def self.inner_class_types
          @inner_class_types = {recurring: Recurring}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Time at which this SharedPaymentIssuedToken was deactivated.
      sig { returns(T.nilable(Integer)) }
      def deactivated_at; end
      # The reason why the SharedPaymentIssuedToken has been deactivated.
      sig { returns(T.nilable(String)) }
      def deactivated_reason; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # If present, describes the action required to make this `SharedPaymentIssuedToken` usable for payments. Present when the token is in `requires_action` state.
      sig { returns(T.nilable(NextAction)) }
      def next_action; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # ID of an existing PaymentMethod.
      sig { returns(String) }
      def payment_method; end
      # Referral fee details of the SharedPaymentIssuedToken.
      sig { returns(T.nilable(ReferralFeeDetails)) }
      def referral_fee_details; end
      # If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.
      sig { returns(T.nilable(String)) }
      def return_url; end
      # Risk details of the SharedPaymentIssuedToken.
      sig { returns(T.nilable(RiskDetails)) }
      def risk_details; end
      # Seller details of the SharedPaymentIssuedToken, including network_id and external_id.
      sig { returns(T.nilable(SellerDetails)) }
      def seller_details; end
      # Indicates that you intend to save the PaymentMethod of this SharedPaymentToken to a customer later.
      sig { returns(T.nilable(String)) }
      def setup_future_usage; end
      # Metadata about the SharedPaymentIssuedToken.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def shared_metadata; end
      # Status of this SharedPaymentIssuedToken, one of `active`, `requires_action`, or `deactivated`.
      sig { returns(T.nilable(String)) }
      def status; end
      # Usage details of the SharedPaymentIssuedToken
      sig { returns(T.nilable(UsageDetails)) }
      def usage_details; end
      # Usage limits of the SharedPaymentIssuedToken.
      sig { returns(T.nilable(UsageLimits)) }
      def usage_limits; end
      # Set to true when using Stripe.js, iOS, or Android client-side SDKs to handle next actions.
      sig { returns(T.nilable(T::Boolean)) }
      def use_stripe_sdk; end
      # Creates a SharedPaymentIssuedToken.
      sig {
        params(params: T.any(::Stripe::SharedPayment::IssuedTokenCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::SharedPayment::IssuedToken)
       }
      def self.create(params = {}, opts = {}); end

      # Revokes a SharedPaymentIssuedToken
      sig {
        params(params: T.any(::Stripe::SharedPayment::IssuedTokenRevokeParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::SharedPayment::IssuedToken)
       }
      def revoke(params = {}, opts = {}); end

      # Revokes a SharedPaymentIssuedToken
      sig {
        params(shared_payment_issued_token: String, params: T.any(::Stripe::SharedPayment::IssuedTokenRevokeParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::SharedPayment::IssuedToken)
       }
      def self.revoke(shared_payment_issued_token, params = {}, opts = {}); end
    end
  end
end