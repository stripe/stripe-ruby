# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # A line item of a given PaymentIntent.
  class PaymentIntentAmountDetailsLineItem < APIResource
    class PaymentMethodOptions < ::Stripe::StripeObject
      class Card < ::Stripe::StripeObject
        class EvCharging < ::Stripe::StripeObject
          # The carbon footprint avoided by the charging session, in grams of CO2.
          sig { returns(T.nilable(Integer)) }
          def carbon_footprint_avoided_grams_co2; end
          # The time the charging session ended, measured in seconds since the Unix epoch.
          sig { returns(T.nilable(Integer)) }
          def charging_ended_at; end
          # The power output capacity of the charging station, in kilowatts (kW).
          sig { returns(T.nilable(Integer)) }
          def charging_power_output_capacity_kw; end
          # The time the charging session started, measured in seconds since the Unix epoch.
          sig { returns(T.nilable(Integer)) }
          def charging_started_at; end
          # The type of connector used for the charging session.
          sig { returns(T.nilable(String)) }
          def connector_type; end
          # The estimated distance in kilometers or miles added to the vehicle during the charging session.
          sig { returns(T.nilable(Integer)) }
          def estimated_range_added; end
          # The estimated distance in kilometers or miles remaining in the vehicle after the charging session.
          sig { returns(T.nilable(Integer)) }
          def estimated_range_left; end
          # The maximum power dispensed during the charging session, in kilowatts (kW).
          sig { returns(T.nilable(Integer)) }
          def maximum_power_dispensed_kw; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FleetData < ::Stripe::StripeObject
          # The type of product being purchased at this line item.
          sig { returns(T.nilable(String)) }
          def product_type; end
          # The type of service received at the acceptor location.
          sig { returns(T.nilable(String)) }
          def service_type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field commodity_code
        sig { returns(T.nilable(String)) }
        def commodity_code; end
        # Attribute for field ev_charging
        sig { returns(T.nilable(EvCharging)) }
        def ev_charging; end
        # Attribute for field fleet_data
        sig { returns(T.nilable(FleetData)) }
        def fleet_data; end
        def self.inner_class_types
          @inner_class_types = {ev_charging: EvCharging, fleet_data: FleetData}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CardPresent < ::Stripe::StripeObject
        class EvCharging < ::Stripe::StripeObject
          # The carbon footprint avoided by the charging session, in grams of CO2.
          sig { returns(T.nilable(Integer)) }
          def carbon_footprint_avoided_grams_co2; end
          # The time the charging session ended, measured in seconds since the Unix epoch.
          sig { returns(T.nilable(Integer)) }
          def charging_ended_at; end
          # The power output capacity of the charging station, in kilowatts (kW).
          sig { returns(T.nilable(Integer)) }
          def charging_power_output_capacity_kw; end
          # The time the charging session started, measured in seconds since the Unix epoch.
          sig { returns(T.nilable(Integer)) }
          def charging_started_at; end
          # The type of connector used for the charging session.
          sig { returns(T.nilable(String)) }
          def connector_type; end
          # The estimated distance in kilometers or miles added to the vehicle during the charging session.
          sig { returns(T.nilable(Integer)) }
          def estimated_range_added; end
          # The estimated distance in kilometers or miles remaining in the vehicle after the charging session.
          sig { returns(T.nilable(Integer)) }
          def estimated_range_left; end
          # The maximum power dispensed during the charging session, in kilowatts (kW).
          sig { returns(T.nilable(Integer)) }
          def maximum_power_dispensed_kw; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class FleetData < ::Stripe::StripeObject
          # The type of product being purchased at this line item.
          sig { returns(T.nilable(String)) }
          def product_type; end
          # The type of service received at the acceptor location.
          sig { returns(T.nilable(String)) }
          def service_type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field commodity_code
        sig { returns(T.nilable(String)) }
        def commodity_code; end
        # Attribute for field ev_charging
        sig { returns(T.nilable(EvCharging)) }
        def ev_charging; end
        # Attribute for field fleet_data
        sig { returns(T.nilable(FleetData)) }
        def fleet_data; end
        def self.inner_class_types
          @inner_class_types = {ev_charging: EvCharging, fleet_data: FleetData}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Klarna < ::Stripe::StripeObject
        # Attribute for field image_url
        sig { returns(T.nilable(String)) }
        def image_url; end
        # Attribute for field product_url
        sig { returns(T.nilable(String)) }
        def product_url; end
        # Attribute for field reference
        sig { returns(T.nilable(String)) }
        def reference; end
        # Attribute for field subscription_reference
        sig { returns(T.nilable(String)) }
        def subscription_reference; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Paypal < ::Stripe::StripeObject
        # Type of the line item.
        sig { returns(T.nilable(String)) }
        def category; end
        # Description of the line item.
        sig { returns(T.nilable(String)) }
        def description; end
        # The Stripe account ID of the connected account that sells the item. This is only needed when using [Separate Charges and Transfers](https://docs.stripe.com/connect/separate-charges-and-transfers).
        sig { returns(T.nilable(String)) }
        def sold_by; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field card
      sig { returns(T.nilable(Card)) }
      def card; end
      # Attribute for field card_present
      sig { returns(T.nilable(CardPresent)) }
      def card_present; end
      # Attribute for field klarna
      sig { returns(T.nilable(Klarna)) }
      def klarna; end
      # Attribute for field paypal
      sig { returns(T.nilable(Paypal)) }
      def paypal; end
      def self.inner_class_types
        @inner_class_types = {card: Card, card_present: CardPresent, klarna: Klarna, paypal: Paypal}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Tax < ::Stripe::StripeObject
      # The total amount of tax on a single line item represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Required for L3 rates. An integer greater than or equal to 0.
      #
      # This field is mutually exclusive with the `amount_details[tax][total_tax_amount]` field.
      sig { returns(Integer) }
      def total_tax_amount; end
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
    sig { returns(T.nilable(Integer)) }
    def discount_amount; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Payment method-specific information for line items.
    sig { returns(T.nilable(PaymentMethodOptions)) }
    def payment_method_options; end
    # The product code of the line item, such as an SKU. Required for L3 rates. At most 12 characters long.
    sig { returns(T.nilable(String)) }
    def product_code; end
    # The product name of the line item. Required for L3 rates. At most 1024 characters long.
    #
    # For Cards, this field is truncated to 26 alphanumeric characters before being sent to the card networks. For PayPal, this field is truncated to 127 characters.
    sig { returns(String) }
    def product_name; end
    # The quantity of items. Required for L3 rates. An integer greater than 0.
    sig { returns(Integer) }
    def quantity; end
    # The number of decimal places implied in the quantity. For example, if quantity is 10000 and quantity_precision is 2, the actual quantity is 100.00. Defaults to 0 if not provided.
    sig { returns(T.nilable(Integer)) }
    def quantity_precision; end
    # Contains information about the tax on the item.
    sig { returns(T.nilable(Tax)) }
    def tax; end
    # The unit cost of the line item represented in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Required for L3 rates. An integer greater than or equal to 0.
    sig { returns(Integer) }
    def unit_cost; end
    # The number of decimal places implied in the unit_cost. For example, if unit_cost is 10000 and unit_cost_precision is 1, the actual unit cost is 1000.0. Defaults to 0 if not provided.
    sig { returns(T.nilable(Integer)) }
    def unit_cost_precision; end
    # A unit of measure for the line item, such as gallons, feet, meters, etc. Required for L3 rates. At most 12 alphanumeric characters long.
    sig { returns(T.nilable(String)) }
    def unit_of_measure; end
  end
end