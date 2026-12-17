# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Vault
        # A NetworkToken object represents a network token provisioned for a card.
        class NetworkToken < APIResource
          class Cryptogram < ::Stripe::StripeObject
            # The electronic commerce indicator associated with the cryptogram.
            sig { returns(T.nilable(String)) }
            def eci; end
            # The cryptogram type.
            sig { returns(String) }
            def type; end
            # The cryptogram value.
            sig { returns(String) }
            def value; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class UnderlyingCard < ::Stripe::StripeObject
            # The month the underlying card expires.
            sig { returns(T.nilable(String)) }
            def exp_month; end
            # The year the underlying card expires.
            sig { returns(T.nilable(String)) }
            def exp_year; end
            # The last four digits of the underlying card number.
            sig { returns(T.nilable(String)) }
            def last4; end
            # The Payment Account Reference (PAR) for the underlying card.
            sig { returns(T.nilable(String)) }
            def payment_account_reference; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Created timestamp.
          sig { returns(String) }
          def created; end
          # This field is unset in create and retrieve responses. It is populated only after a successful generate_cryptogram request.
          sig { returns(T.nilable(Cryptogram)) }
          def cryptogram; end
          # The month the network token expires.
          sig { returns(T.nilable(String)) }
          def exp_month; end
          # The year the network token expires.
          sig { returns(T.nilable(String)) }
          def exp_year; end
          # ID of the NetworkToken object.
          sig { returns(String) }
          def id; end
          # Whether the object exists in live mode or in test mode.
          sig { returns(T::Boolean) }
          def livemode; end
          # The network token number.
          sig { returns(T.nilable(String)) }
          def number; end
          # String representing the object's type. Objects of the same type share the same value of the object field.
          sig { returns(String) }
          def object; end
          # The origin of the resource used to provision this network token.
          sig { returns(String) }
          def origin; end
          # Closed Enum. The status of the network token.
          sig { returns(String) }
          def status; end
          # The card underlying this network token. Present when the card network has reported at least one of its fields.
          sig { returns(T.nilable(UnderlyingCard)) }
          def underlying_card; end
        end
      end
    end
  end
end