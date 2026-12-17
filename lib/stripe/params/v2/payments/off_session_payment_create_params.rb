# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Payments
      class OffSessionPaymentCreateParams < ::Stripe::RequestParams
        class AutomaticTax < ::Stripe::RequestParams
          # Whether to automatically calculate taxes for this OffSessionPayment.
          attr_accessor :enabled

          def initialize(enabled: nil)
            @enabled = enabled
          end
        end

        class Item < ::Stripe::RequestParams
          class OneTimePrice < ::Stripe::RequestParams
            class Item < ::Stripe::RequestParams
              class PriceData < ::Stripe::RequestParams
                class ProductData < ::Stripe::RequestParams
                  class TaxDetails < ::Stripe::RequestParams
                    # A tax location ID. Depending on the [tax code](https://docs.stripe.com/tax/tax-for-tickets/reference/tax-location-performance),
                    # this is required, optional, or not supported.
                    attr_accessor :performance_location
                    # A [tax code](https://docs.stripe.com/tax/tax-categories) ID.
                    attr_accessor :tax_code

                    def initialize(performance_location: nil, tax_code: nil)
                      @performance_location = performance_location
                      @tax_code = tax_code
                    end
                  end
                  # The product's description, meant to be displayable to the customer.
                  # Use this field to optionally store a long form explanation of the product being sold for your own rendering purposes.
                  attr_accessor :description
                  # A list of URLs of images for this product, meant to be displayable to the customer.
                  attr_accessor :images
                  # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to the product.
                  # This can be useful for storing additional information about the product in a structured format.
                  attr_accessor :metadata
                  # The product's name, meant to be displayable to the customer.
                  attr_accessor :name
                  # Tax details for this product, including the [tax code](https://docs.stripe.com/tax/tax-codes)
                  # and an optional performance location.
                  attr_accessor :tax_details
                  # A label that represents units of this product, such as seats or licenses.
                  attr_accessor :unit_label

                  def initialize(
                    description: nil,
                    images: nil,
                    metadata: nil,
                    name: nil,
                    tax_details: nil,
                    unit_label: nil
                  )
                    @description = description
                    @images = images
                    @metadata = metadata
                    @name = name
                    @tax_details = tax_details
                    @unit_label = unit_label
                  end
                end
                # The ID of the [Product](https://docs.stripe.com/api/products) that this
                # [Price](https://docs.stripe.com/api/prices) will belong to.
                # Provide exactly one of `product` or `product_data`.
                attr_accessor :product
                # Data used to generate a new [Product](https://docs.stripe.com/api/products) object inline.
                # Provide exactly one of `product` or `product_data`.
                attr_accessor :product_data
                # Specifies whether the price is considered inclusive of taxes or exclusive of taxes.
                # One of `inclusive`, `exclusive`, or `unspecified`.
                attr_accessor :tax_behavior
                # The amount to charge per unit and its currency. Specify `value` as a non-negative integer in
                # the currency's minor unit (for example, `100` for USD 1.00).
                attr_accessor :unit_amount

                def initialize(product: nil, product_data: nil, tax_behavior: nil, unit_amount: nil)
                  @product = product
                  @product_data = product_data
                  @tax_behavior = tax_behavior
                  @unit_amount = unit_amount
                end
              end
              # The ID of an existing one-time [Price](https://docs.stripe.com/api/prices).
              # Provide exactly one of `price` or `price_data`.
              attr_accessor :price
              # Data used to generate a new one-time [Price](https://docs.stripe.com/api/prices) object inline.
              # Provide exactly one of `price` or `price_data`.
              attr_accessor :price_data
              # Quantity for this item.
              attr_accessor :quantity

              def initialize(price: nil, price_data: nil, quantity: nil)
                @price = price
                @price_data = price_data
                @quantity = quantity
              end
            end
            # A description of this item group.
            attr_accessor :description
            # The list of one-time prices and quantities the customer will purchase. Contains 1 to 10 items.
            attr_accessor :items
            # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to this item group.
            # This can be useful for storing additional information about the item group in a structured format.
            attr_accessor :metadata

            def initialize(description: nil, items: nil, metadata: nil)
              @description = description
              @items = items
              @metadata = metadata
            end
          end
          # Configuration for the one-time price item.
          attr_accessor :one_time_price
          # The type of item. Currently, only `one_time_price` is supported.
          attr_accessor :type

          def initialize(one_time_price: nil, type: nil)
            @one_time_price = one_time_price
            @type = type
          end
        end

        class PaymentMethodOptions < ::Stripe::RequestParams
          class Card < ::Stripe::RequestParams
            # Indicates whether the saved card is used for a recurring or unscheduled payment.
            attr_accessor :stored_credential_usage

            def initialize(stored_credential_usage: nil)
              @stored_credential_usage = stored_credential_usage
            end
          end
          # Payment method options for the card payment type.
          attr_accessor :card

          def initialize(card: nil)
            @card = card
          end
        end

        class RawAmount < ::Stripe::RequestParams
          # The amount to collect and its currency.
          attr_accessor :amount

          def initialize(amount: nil)
            @amount = amount
          end
        end

        class Retries < ::Stripe::RequestParams
          # Whether Stripe retries this payment if an attempt fails. If `true`, Stripe follows the retry settings [configured in your Dashboard](https://dashboard.stripe.com/settings/payment-retries). If `false`, Stripe makes a single attempt and the payment fails if that attempt is unsuccessful.
          attr_accessor :enabled

          def initialize(enabled: nil)
            @enabled = enabled
          end
        end
        # Settings for automatic tax calculation. You can only use this parameter with `items`.
        attr_accessor :automatic_tax
        # Three-letter ISO currency code, in lowercase.
        attr_accessor :currency
        # ID of the Customer to which this OffSessionPayment belongs.
        # Provide exactly one of customer or customer_account.
        attr_accessor :customer
        # ID of the Account representing the customer to which this OffSessionPayment belongs.
        # Provide exactly one of customer or customer_account.
        # Payment methods attached to other Accounts cannot be used with this OffSessionPayment.
        attr_accessor :customer_account
        # An arbitrary string attached to the object. Often useful for displaying to users.
        attr_accessor :description
        # A list of items the customer will purchase. Provide exactly one of `raw_amount` or `items`.
        attr_accessor :items
        # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can
        # attach to an object. This can be useful for storing additional information about
        # the object in a structured format. Learn more about
        # [storing information in metadata](https://docs.stripe.com/payments/payment-intents#storing-information-in-metadata).
        attr_accessor :metadata
        # ID of the payment method used in this OffSessionPayment.
        attr_accessor :payment_method
        # Payment method options for the off-session payment.
        attr_accessor :payment_method_options
        # The amount to collect without itemization. Provide exactly one of `raw_amount` or `items`.
        attr_accessor :raw_amount
        # Retry configuration for this OffSessionPayment.
        attr_accessor :retries
        # Text that appears on the customer's statement as the statement descriptor for a
        # non-card charge. This value overrides the account's default statement descriptor.
        # For information about requirements, including the 22-character limit, see the
        # [Statement Descriptor docs](https://docs.stripe.com/get-started/account/statement-descriptors).
        attr_accessor :statement_descriptor
        # Provides information about a card charge. Concatenated to the account's
        # [statement descriptor prefix](https://docs.stripe.com/get-started/account/statement-descriptors#static)
        # to form the complete statement descriptor that appears on the customer's statement.
        attr_accessor :statement_descriptor_suffix
        # Provides a way to schedule deferred payments for cards and debits, in YYYY-MM-DD format.
        attr_accessor :target_date
        # Test clock that can be used to advance the retry attempts in a sandbox.
        attr_accessor :test_clock

        def initialize(
          automatic_tax: nil,
          currency: nil,
          customer: nil,
          customer_account: nil,
          description: nil,
          items: nil,
          metadata: nil,
          payment_method: nil,
          payment_method_options: nil,
          raw_amount: nil,
          retries: nil,
          statement_descriptor: nil,
          statement_descriptor_suffix: nil,
          target_date: nil,
          test_clock: nil
        )
          @automatic_tax = automatic_tax
          @currency = currency
          @customer = customer
          @customer_account = customer_account
          @description = description
          @items = items
          @metadata = metadata
          @payment_method = payment_method
          @payment_method_options = payment_method_options
          @raw_amount = raw_amount
          @retries = retries
          @statement_descriptor = statement_descriptor
          @statement_descriptor_suffix = statement_descriptor_suffix
          @target_date = target_date
          @test_clock = test_clock
        end
      end
    end
  end
end
