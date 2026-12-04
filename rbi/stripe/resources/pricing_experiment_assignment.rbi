# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # A pricing experiment assignment records the Price that a visitor receives from a pricing experiment. Pass its ID to Checkout Session creation so the purchase counts toward the experiment's results.
  class PricingExperimentAssignment < APIResource
    # Unique identifier for the object. Pass to Checkout Session creation as `pricing_experiment_assignment`.
    sig { returns(String) }
    def id; end
    # Whether the visitor is enrolled in the experiment. When `false`, `resolved_price` is the experiment's control
    # Price and purchases don't count toward results.
    sig { returns(T::Boolean) }
    def is_qualified; end
    # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
    sig { returns(T::Boolean) }
    def livemode; end
    # Attribute for field object
    sig { returns(String) }
    def object; end
    # ID of the pricing experiment this assignment belongs to.
    sig { returns(String) }
    def pricing_experiment; end
    # Prices define the unit cost, currency, and (optional) billing cycle for both recurring and one-time purchases of products.
    # [Products](https://docs.stripe.com/api#products) help you track inventory or provisioning, and prices help you track payment terms. Different physical goods or levels of service should be represented by products, and pricing options should be represented by prices. This approach lets you change prices without having to change your provisioning scheme.
    #
    # For example, you might have a single "gold" product that has prices for $10/month, $100/year, and €9 once.
    #
    # Related guides: [Set up a subscription](https://docs.stripe.com/billing/subscriptions/set-up-subscription), [create an invoice](https://docs.stripe.com/billing/invoices/create), and more about [products and prices](https://docs.stripe.com/products-prices/overview).
    sig { returns(::Stripe::Price) }
    def resolved_price; end
  end
end