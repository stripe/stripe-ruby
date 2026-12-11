# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # A line item of a given PaymentIntent.
  class PaymentIntentAmountDetailsLineItem < APIResource
    OBJECT_NAME = "payment_intent_amount_details_line_item"
    def self.object_name
      "payment_intent_amount_details_line_item"
    end

    class PaymentMethodOptions < ::Stripe::StripeObject
      class Card < ::Stripe::StripeObject
        class EvCharging < ::Stripe::StripeObject
          # The carbon footprint avoided by the charging session, in grams of CO2.
          attr_reader :carbon_footprint_avoided_grams_co2
          # The time the charging session ended, measured in seconds since the Unix epoch.
          attr_reader :charging_ended_at
          # The power output capacity of the charging station, in kilowatts (kW).
          attr_reader :charging_power_output_capacity_kw
          # The time the charging session started, measured in seconds since the Unix epoch.
          attr_reader :charging_started_at
          # The type of connector used for the charging session.
          attr_reader :connector_type
          # The estimated distance in kilometers or miles added to the vehicle during the charging session.
          attr_reader :estimated_range_added
          # The estimated distance in kilometers or miles remaining in the vehicle after the charging session.
          attr_reader :estimated_range_left
          # The maximum power dispensed during the charging session, in kilowatts (kW).
          attr_reader :maximum_power_dispensed_kw

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FleetData < ::Stripe::StripeObject
          # The type of product being purchased at this line item.
          attr_reader :product_type
          # The type of service received at the acceptor location.
          attr_reader :service_type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field commodity_code
        attr_reader :commodity_code
        # Attribute for field ev_charging
        attr_reader :ev_charging
        # Attribute for field fleet_data
        attr_reader :fleet_data

        def self.inner_class_types
          @inner_class_types = { ev_charging: EvCharging, fleet_data: FleetData }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class CardPresent < ::Stripe::StripeObject
        class EvCharging < ::Stripe::StripeObject
          # The carbon footprint avoided by the charging session, in grams of CO2.
          attr_reader :carbon_footprint_avoided_grams_co2
          # The time the charging session ended, measured in seconds since the Unix epoch.
          attr_reader :charging_ended_at
          # The power output capacity of the charging station, in kilowatts (kW).
          attr_reader :charging_power_output_capacity_kw
          # The time the charging session started, measured in seconds since the Unix epoch.
          attr_reader :charging_started_at
          # The type of connector used for the charging session.
          attr_reader :connector_type
          # The estimated distance in kilometers or miles added to the vehicle during the charging session.
          attr_reader :estimated_range_added
          # The estimated distance in kilometers or miles remaining in the vehicle after the charging session.
          attr_reader :estimated_range_left
          # The maximum power dispensed during the charging session, in kilowatts (kW).
          attr_reader :maximum_power_dispensed_kw

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FleetData < ::Stripe::StripeObject
          # The type of product being purchased at this line item.
          attr_reader :product_type
          # The type of service received at the acceptor location.
          attr_reader :service_type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field commodity_code
        attr_reader :commodity_code
        # Attribute for field ev_charging
        attr_reader :ev_charging
        # Attribute for field fleet_data
        attr_reader :fleet_data

        def self.inner_class_types
          @inner_class_types = { ev_charging: EvCharging, fleet_data: FleetData }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Klarna < ::Stripe::StripeObject
        # Attribute for field image_url
        attr_reader :image_url
        # Attribute for field product_url
        attr_reader :product_url
        # Attribute for field reference
        attr_reader :reference
        # Attribute for field subscription_reference
        attr_reader :subscription_reference

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Paypal < ::Stripe::StripeObject
        # Type of the line item.
        attr_reader :category
        # Description of the line item.
        attr_reader :description
        # The Stripe account ID of the connected account that sells the item. This is only needed when using [Separate Charges and Transfers](https://docs.stripe.com/connect/separate-charges-and-transfers).
        attr_reader :sold_by

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field card
      attr_reader :card
      # Attribute for field card_present
      attr_reader :card_present
      # Attribute for field klarna
      attr_reader :klarna
      # Attribute for field paypal
      attr_reader :paypal

      def self.inner_class_types
        @inner_class_types = { card: Card, card_present: CardPresent, klarna: Klarna, paypal: Paypal }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class Tax < ::Stripe::StripeObject
      # The total amount of tax on a single line item represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Required for L3 rates. An integer greater than or equal to 0.
      #
      # This field is mutually exclusive with the `amount_details[tax][total_tax_amount]` field.
      attr_reader :total_tax_amount

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
    # The discount applied on this line item represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). An integer greater than 0.
    #
    # This field is mutually exclusive with the `amount_details[discount_amount]` field.
    attr_reader :discount_amount
    # Unique identifier for the object.
    attr_reader :id
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # Payment method-specific information for line items.
    attr_reader :payment_method_options
    # The product code of the line item, such as an SKU. Required for L3 rates. At most 12 characters long.
    attr_reader :product_code
    # The product name of the line item. Required for L3 rates. At most 1024 characters long.
    #
    # For Cards, this field is truncated to 26 alphanumeric characters before being sent to the card networks. For PayPal, this field is truncated to 127 characters.
    attr_reader :product_name
    # The quantity of items. Required for L3 rates. An integer greater than 0.
    attr_reader :quantity
    # The number of decimal places implied in the quantity. For example, if quantity is 10000 and quantity_precision is 2, the actual quantity is 100.00. Defaults to 0 if not provided.
    attr_reader :quantity_precision
    # Contains information about the tax on the item.
    attr_reader :tax
    # The unit cost of the line item represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Required for L3 rates. An integer greater than or equal to 0.
    attr_reader :unit_cost
    # The number of decimal places implied in the unit_cost. For example, if unit_cost is 10000 and unit_cost_precision is 1, the actual unit cost is 1000.0. Defaults to 0 if not provided.
    attr_reader :unit_cost_precision
    # A unit of measure for the line item, such as gallons, feet, meters, etc. Required for L3 rates. At most 12 alphanumeric characters long.
    attr_reader :unit_of_measure

    def self.inner_class_types
      @inner_class_types = { payment_method_options: PaymentMethodOptions, tax: Tax }
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
