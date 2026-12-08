# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # A pricing experiment tests a control Price against a treatment Price for one Product. Stripe assigns each visitor a variant and reports which Price performs better.
  class PricingExperiment < APIResource
    class Variant < ::Stripe::StripeObject
      # Share of visitors assigned this variant, from 0.0 to 100.0.
      sig { returns(Float) }
      def allocation_percent; end
      # The variant's name.
      sig { returns(String) }
      def name; end
      # Prices define the unit cost, currency, and (optional) billing cycle for both recurring and one-time purchases of products.
      # [Products](https://docs.stripe.com/api#products) help you track inventory or provisioning, and prices help you track payment terms. Different physical goods or levels of service should be represented by products, and pricing options should be represented by prices. This approach lets you change prices without having to change your provisioning scheme.
      #
      # For example, you might have a single "gold" product that has prices for $10/month, $100/year, and €9 once.
      #
      # Related guides: [Set up a subscription](https://docs.stripe.com/billing/subscriptions/set-up-subscription), [create an invoice](https://docs.stripe.com/billing/invoices/create), and more about [products and prices](https://docs.stripe.com/products-prices/overview).
      sig { returns(::Stripe::Price) }
      def price; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def created; end
    # When the experiment ended. Null while in progress, or when the end time is unknown.
    sig { returns(T.nilable(Integer)) }
    def ended_at; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
    sig { returns(T::Boolean) }
    def livemode; end
    # The experiment's name, or null if it has none.
    sig { returns(T.nilable(String)) }
    def name; end
    # Attribute for field object
    sig { returns(String) }
    def object; end
    # ID of the Product this experiment tests.
    sig { returns(String) }
    def product; end
    # `in_progress` while running, then `completed` once it reaches its scheduled end or is ended early.
    sig { returns(String) }
    def status; end
    # The control and treatment variants. Each visitor is assigned one.
    sig { returns(T::Array[Variant]) }
    def variants; end
    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    sig {
      params(params: T.any(::Stripe::PricingExperimentResolveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::PricingExperimentAssignment)
     }
    def resolve(params = {}, opts = {}); end

    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    sig {
      params(id: String, params: T.any(::Stripe::PricingExperimentResolveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::PricingExperimentAssignment)
     }
    def self.resolve(id, params = {}, opts = {}); end
  end
end