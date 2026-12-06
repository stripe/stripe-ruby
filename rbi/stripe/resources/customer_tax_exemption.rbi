# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # Location specific customer tax exemptions.
  class CustomerTaxExemption < APIResource
    class Ca < ::Stripe::StripeObject
      # Two-letter Canadian province code (ISO 3166-2). Null for country-wide GST/HST exemptions.
      sig { returns(T.nilable(String)) }
      def state; end
      # The type of Canadian tax (gst_hst, PST, QST, RST).
      sig { returns(String) }
      def tax_type; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Es < ::Stripe::StripeObject
      # Two-letter Spanish subdivision code (ISO 3166-2). Absent for country-wide Spain exemptions.
      sig { returns(T.nilable(String)) }
      def state; end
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
        sig { returns(T.nilable(String)) }
        def reason_text; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field other
      sig { returns(T.nilable(Other)) }
      def other; end
      def self.inner_class_types
        @inner_class_types = {other: Other}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class Us < ::Stripe::StripeObject
      # Two-letter US state code (ISO 3166-2).
      sig { returns(String) }
      def state; end
      # The group of tax codes this exemption applies to. Exemptions created without one have `all`.
      sig { returns(T.nilable(String)) }
      def tax_code_group; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Attribute for field ca
    sig { returns(T.nilable(Ca)) }
    def ca; end
    # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
    sig { returns(String) }
    def country; end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def created; end
    # How was the exemption created
    sig { returns(T.nilable(String)) }
    def creation_source; end
    # ID of the customer this tax exemption belongs to.
    sig { returns(String) }
    def customer; end
    # Present and true when the exemption has been deleted.
    sig { returns(T.nilable(T::Boolean)) }
    def deleted; end
    # ISO 8601 date (YYYY-MM-DD) when the exemption becomes effective.
    sig { returns(String) }
    def effective_date; end
    # Attribute for field es
    sig { returns(T.nilable(Es)) }
    def es; end
    # ISO 8601 date (YYYY-MM-DD) when the exemption expires.
    sig { returns(T.nilable(String)) }
    def expiration_date; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # The reason the customer is exempt.
    sig { returns(T.nilable(String)) }
    def reason; end
    # Additional details about the exemption reason.
    sig { returns(T.nilable(ReasonDetails)) }
    def reason_details; end
    # Attribute for field us
    sig { returns(T.nilable(Us)) }
    def us; end
  end
end