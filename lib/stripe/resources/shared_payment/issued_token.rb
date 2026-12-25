# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module SharedPayment
    # A SharedPaymentIssuedToken is a limited-use reference to a PaymentMethod that you create on your server. Sharing it with another Stripe account (the seller) lets that account process a payment on Stripe with your account's PaymentMethod, or forward a usable credential to process the payment off-Stripe.
    #
    # {% if $features.spt_issuer_scoped_creation_lifecycle %}
    # With Vault for agents you can also create a token that you resolve yourself. To do this, omit `seller_details` or supply your account's own network business profile.
    # {% /if %}
    class IssuedToken < APIResource
      extend Stripe::APIOperations::Create

      OBJECT_NAME = "shared_payment.issued_token"
      def self.object_name
        "shared_payment.issued_token"
      end

      class NextAction < ::Stripe::StripeObject
        class ConfirmOtp < ::Stripe::StripeObject
          # The selected authentication method ID.
          attr_reader :auth_method_id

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
            attr_reader :id
            # The masked phone number or email address supplied by the issuer.
            attr_reader :masked_destination
            # The verification code delivery channel.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The available issuer-provided methods for receiving a verification code.
          attr_reader :auth_methods

          def self.inner_class_types
            @inner_class_types = { auth_methods: AuthMethod }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class RedirectToUrl < ::Stripe::StripeObject
          # If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.
          attr_reader :return_url
          # The URL you must redirect your customer to in order to authenticate the payment.
          attr_reader :url

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class UseStripeSdk < ::Stripe::StripeObject
          # A base64-encoded string used by Stripe.js and the iOS and Android client SDKs to handle the next action. Its content is subject to change.
          attr_reader :value

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The selected verification method when `next_action.type` is `confirm_otp`.
        attr_reader :confirm_otp
        # Available verification methods when `next_action.type` is `initiate_otp`.
        attr_reader :initiate_otp
        # Contains details for handling the next action by redirecting the customer. Present when `next_action.type` is `redirect_to_url`.
        attr_reader :redirect_to_url
        # Specifies the type of next action required. Determines which child attribute contains action details.
        attr_reader :type
        # Contains details for handling the next action using Stripe.js, iOS, or Android SDKs. Present when `next_action.type` is `use_stripe_sdk`.
        attr_reader :use_stripe_sdk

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
        attr_reader :customer
        # The account to be invoiced for fees assessed.
        attr_reader :customer_account
        # The percentage of the payment charged as a referral fee.
        attr_reader :referral_fee_percent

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
            attr_reader :recommended_action
            # Risk score for this insight.
            attr_reader :score

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class CardIssuerDecline < ::Stripe::StripeObject
            # Recommended action for this insight.
            attr_reader :recommended_action
            # Risk score for this insight.
            attr_reader :score

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class CardTesting < ::Stripe::StripeObject
            # Recommended action for this insight.
            attr_reader :recommended_action
            # Risk score for this insight.
            attr_reader :score

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class FraudulentDispute < ::Stripe::StripeObject
            # Recommended action for this insight.
            attr_reader :recommended_action
            # Risk score for this insight.
            attr_reader :score

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class StolenCard < ::Stripe::StripeObject
            # Recommended action for this insight.
            attr_reader :recommended_action
            # Risk score for this insight.
            attr_reader :score

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Bot risk insight.
          attr_reader :bot
          # Card issuer decline risk insight.
          attr_reader :card_issuer_decline
          # Card testing risk insight.
          attr_reader :card_testing
          # Fraudulent dispute risk insight.
          attr_reader :fraudulent_dispute
          # Stolen card risk insight.
          attr_reader :stolen_card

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
        attr_reader :insights

        def self.inner_class_types
          @inner_class_types = { insights: Insights }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class SellerDetails < ::Stripe::StripeObject
        # A unique id within a network that identifies a logical seller. This should usually be the merchant id on the seller platform.
        attr_reader :external_id
        # The unique and logical string that identifies the seller platform that this SharedToken is being created for.
        attr_reader :network_business_profile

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
          attr_reader :currency
          # Integer value of the amount in the smallest currency unit.
          attr_reader :value

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The total amount captured using this SharedPaymentToken.
        attr_reader :amount_captured

        def self.inner_class_types
          @inner_class_types = { amount_captured: AmountCaptured }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class UsageLimits < ::Stripe::StripeObject
        class Recurring < ::Stripe::StripeObject
          # The interval at which the shared payment token's amount usage restrictions reset.
          attr_reader :interval
          # The number of intervals between each reset.
          attr_reader :interval_count

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
        attr_reader :currency
        # Time at which this SharedPaymentToken expires and can no longer be used to confirm a PaymentIntent.
        attr_reader :expires_at
        # Max amount that can be captured using this SharedPaymentToken.
        attr_reader :max_amount
        # The recurring schedule for the shared payment token's amount usage restrictions.
        attr_reader :recurring
        # The recurring interval at which the shared payment token's amount usage restrictions reset.
        attr_reader :recurring_interval

        def self.inner_class_types
          @inner_class_types = { recurring: Recurring }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Time at which this SharedPaymentIssuedToken was deactivated.
      attr_reader :deactivated_at
      # The reason why the SharedPaymentIssuedToken has been deactivated.
      attr_reader :deactivated_reason
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # If present, describes the action required to make this `SharedPaymentIssuedToken` usable for payments. Present when the token is in `requires_action` state.
      attr_reader :next_action
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # ID of an existing PaymentMethod.
      attr_reader :payment_method
      # Referral fee details of the SharedPaymentIssuedToken.
      attr_reader :referral_fee_details
      # If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.
      attr_reader :return_url
      # Risk details of the SharedPaymentIssuedToken.
      attr_reader :risk_details
      # Seller details of the SharedPaymentIssuedToken, including network_id and external_id.
      attr_reader :seller_details
      # Indicates that you intend to save the PaymentMethod of this SharedPaymentToken to a customer later.
      attr_reader :setup_future_usage
      # Metadata about the SharedPaymentIssuedToken.
      attr_reader :shared_metadata
      # Status of this SharedPaymentIssuedToken, one of `active`, `requires_action`, or `deactivated`.
      attr_reader :status
      # Usage details of the SharedPaymentIssuedToken
      attr_reader :usage_details
      # Usage limits of the SharedPaymentIssuedToken.
      attr_reader :usage_limits
      # Set to true when using Stripe.js, iOS, or Android client-side SDKs to handle next actions.
      attr_reader :use_stripe_sdk

      # Creates a SharedPaymentIssuedToken.
      def self.create(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: "/v1/shared_payment/issued_tokens",
          params: params,
          opts: opts
        )
      end

      # Revokes a SharedPaymentIssuedToken
      def revoke(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/shared_payment/issued_tokens/%<shared_payment_issued_token>s/revoke", { shared_payment_issued_token: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Revokes a SharedPaymentIssuedToken
      def self.revoke(shared_payment_issued_token, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/shared_payment/issued_tokens/%<shared_payment_issued_token>s/revoke", { shared_payment_issued_token: CGI.escape(shared_payment_issued_token) }),
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = {
          next_action: NextAction,
          referral_fee_details: ReferralFeeDetails,
          risk_details: RiskDetails,
          seller_details: SellerDetails,
          usage_details: UsageDetails,
          usage_limits: UsageLimits,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
