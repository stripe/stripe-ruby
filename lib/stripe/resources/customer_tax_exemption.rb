# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  # Location specific customer tax exemptions.
  class CustomerTaxExemption < APIResource
    OBJECT_NAME = "customer_tax_exemption"
    def self.object_name
      "customer_tax_exemption"
    end

    class Ca < ::Stripe::StripeObject
      # Two-letter Canadian province code (ISO 3166-2). Null for country-wide GST/HST exemptions.
      attr_reader :state
      # The type of Canadian tax (gst_hst, PST, QST, RST).
      attr_reader :tax_type

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class Es < ::Stripe::StripeObject
      # Two-letter Spanish subdivision code (ISO 3166-2). Absent for country-wide Spain exemptions.
      attr_reader :state

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class ReasonDetails < ::Stripe::StripeObject
      class Other < ::Stripe::StripeObject
        # A free-text description of the exemption reason.
        attr_reader :reason_text

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field other
      attr_reader :other

      def self.inner_class_types
        @inner_class_types = { other: Other }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end

    class Us < ::Stripe::StripeObject
      # Two-letter US state code (ISO 3166-2).
      attr_reader :state
      # The group of tax codes this exemption applies to. Exemptions created without one have `all`.
      attr_reader :tax_code_group

      def self.inner_class_types
        @inner_class_types = {}
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Attribute for field ca
    attr_reader :ca
    # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
    attr_reader :country
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    attr_reader :created
    # How was the exemption created
    attr_reader :creation_source
    # ID of the customer this tax exemption belongs to.
    attr_reader :customer
    # Present and true when the exemption has been deleted.
    attr_reader :deleted
    # ISO 8601 date (YYYY-MM-DD) when the exemption becomes effective.
    attr_reader :effective_date
    # Attribute for field es
    attr_reader :es
    # ISO 8601 date (YYYY-MM-DD) when the exemption expires.
    attr_reader :expiration_date
    # Unique identifier for the object.
    attr_reader :id
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    attr_reader :livemode
    # String representing the object's type. Objects of the same type share the same value.
    attr_reader :object
    # The reason the customer is exempt.
    attr_reader :reason
    # Additional details about the exemption reason.
    attr_reader :reason_details
    # Attribute for field us
    attr_reader :us

    def self.inner_class_types
      @inner_class_types = { ca: Ca, es: Es, reason_details: ReasonDetails, us: Us }
    end

    def self.field_remappings
      @field_remappings = {}
    end
  end
end
