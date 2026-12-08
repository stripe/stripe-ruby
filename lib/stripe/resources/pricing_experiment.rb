# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # A pricing experiment tests a control Price against a treatment Price for one Product. Stripe assigns each visitor a variant and reports which Price performs better.
  class PricingExperiment < APIResource
    OBJECT_NAME = "pricing_experiment"
    def self.object_name
      "pricing_experiment"
    end

    class Variant < ::Stripe::StripeObject
      # Share of visitors assigned this variant, from 0.0 to 100.0.
      attr_reader :allocation_percent
      # The variant's name.
      attr_reader :name
      # Prices define the unit cost, currency, and (optional) billing cycle for both recurring and one-time purchases of products.
      # [Products](https://docs.stripe.com/api#products) help you track inventory or provisioning, and prices help you track payment terms. Different physical goods or levels of service should be represented by products, and pricing options should be represented by prices. This approach lets you change prices without having to change your provisioning scheme.
      #
      # For example, you might have a single "gold" product that has prices for $10/month, $100/year, and €9 once.
      #
      # Related guides: [Set up a subscription](https://docs.stripe.com/billing/subscriptions/set-up-subscription), [create an invoice](https://docs.stripe.com/billing/invoices/create), and more about [products and prices](https://docs.stripe.com/products-prices/overview).
      attr_reader :price

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    attr_reader :created
    # When the experiment ended. Null while in progress, or when the end time is unknown.
    attr_reader :ended_at
    # Unique identifier for the object.
    attr_reader :id
    # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
    attr_reader :livemode
    # The experiment's name, or null if it has none.
    attr_reader :name
    # Attribute for field object
    attr_reader :object
    # ID of the Product this experiment tests.
    attr_reader :product
    # `in_progress` while running, then `completed` once it reaches its scheduled end or is ended early.
    attr_reader :status
    # The control and treatment variants. Each visitor is assigned one.
    attr_reader :variants

    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    def resolve(params = {}, opts = {})
      request_stripe_object(
        method: :post,
        path: format("/v1/pricing_experiments/%<id>s/resolve", { id: CGI.escape(self["id"]) }),
        params: params,
        opts: opts
      )
    end

    # Resolves a visitor's assignment for a pricing experiment and returns the Price to show. The first qualified
    # resolution records the visitor's exposure, and repeat calls with the same visitor return the same assignment
    # until the experiment ends.
    def self.resolve(id, params = {}, opts = {})
      request_stripe_object(
        method: :post,
        path: format("/v1/pricing_experiments/%<id>s/resolve", { id: CGI.escape(id) }),
        params: params,
        opts: opts
      )
    end

    def self.inner_class_types
      @inner_class_types = { variants: Variant }
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
