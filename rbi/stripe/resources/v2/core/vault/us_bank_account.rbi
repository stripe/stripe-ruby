# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Vault
        # Use the USBankAccounts API to create and manage US bank accounts objects that you can use to receive funds. Note that these are not interchangeable with v1 Tokens.
        class UsBankAccount < APIResource
          class AlternativeReference < ::Stripe::StripeObject
            # The ID of the alternative resource being referenced.
            sig { returns(String) }
            def id; end
            # The type of the alternative reference (e.g., external_account for V1 external accounts).
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Verification < ::Stripe::StripeObject
            class MicrodepositVerificationDetails < ::Stripe::StripeObject
              # Time when microdeposits will expire and have to be re-sent.
              sig { returns(String) }
              def expires; end
              # Microdeposit type can be `amounts` or `descriptor_code`.
              sig { returns(String) }
              def microdeposit_type; end
              # Time when microdeposits were sent.
              sig { returns(String) }
              def sent; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The microdeposit verification details if the status is awaiting verification.
            sig { returns(T.nilable(MicrodepositVerificationDetails)) }
            def microdeposit_verification_details; end
            # The bank account verification status.
            sig { returns(String) }
            def status; end
            def self.inner_class_types
              @inner_class_types = {
                microdeposit_verification_details: MicrodepositVerificationDetails,
              }
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The alternative reference for this payout method, if it's a projected payout method.
          sig { returns(T.nilable(AlternativeReference)) }
          def alternative_reference; end
          # Whether this USBankAccount object was archived.
          sig { returns(T::Boolean) }
          def archived; end
          # Closed Enum. The type of bank account (checking or savings).
          sig { returns(String) }
          def bank_account_type; end
          # The name of the bank this bank account belongs to. This field is populated automatically by Stripe based on the routing number.
          sig { returns(String) }
          def bank_name; end
          # Creation time of the object.
          sig { returns(String) }
          def created; end
          # Same as `fingerprint`, but uniquely identifies the bank account using its `fedwire_routing_number` instead of its `routing_number`.
          sig { returns(T.nilable(String)) }
          def fedwire_fingerprint; end
          # The fedwire routing number of the bank account.
          sig { returns(T.nilable(String)) }
          def fedwire_routing_number; end
          # The ID of the Financial Connections Account used to create the bank account.
          sig { returns(T.nilable(String)) }
          def financial_connections_account; end
          # Uniquely identifies this particular bank account. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same bank account, for example.
          sig { returns(T.nilable(String)) }
          def fingerprint; end
          # The ID of the USBankAccount object.
          sig { returns(String) }
          def id; end
          # The last 4 digits of the account number.
          sig { returns(String) }
          def last4; end
          # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
          sig { returns(T::Boolean) }
          def livemode; end
          # String representing the object's type. Objects of the same type share the same value of the object field.
          sig { returns(String) }
          def object; end
          # Whether the US Bank Account is currently unusable for money movement, despite potentially being correctly set up. Please reach out to Stripe Support for more information.
          sig { returns(T::Boolean) }
          def restricted; end
          # The ACH routing number of the bank account.
          sig { returns(T.nilable(String)) }
          def routing_number; end
          # The list of currencies supported by this bank account.
          sig { returns(T::Array[String]) }
          def supported_currencies; end
          # The bank account verification details.
          sig { returns(Verification) }
          def verification; end
        end
      end
    end
  end
end