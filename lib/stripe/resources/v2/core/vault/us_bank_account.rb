# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Vault
        # Use the USBankAccounts API to create and manage US bank accounts objects that you can use to receive funds. Note that these are not interchangeable with v1 Tokens.
        class UsBankAccount < APIResource
          OBJECT_NAME = "v2.core.vault.us_bank_account"
          def self.object_name
            "v2.core.vault.us_bank_account"
          end

          class AlternativeReference < ::Stripe::StripeObject
            # The ID of the alternative resource being referenced.
            attr_reader :id
            # The type of the alternative reference (e.g., external_account for V1 external accounts).
            attr_reader :type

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
              attr_reader :expires
              # Microdeposit type can be `amounts` or `descriptor_code`.
              attr_reader :microdeposit_type
              # Time when microdeposits were sent.
              attr_reader :sent

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The microdeposit verification details if the status is awaiting verification.
            attr_reader :microdeposit_verification_details
            # The bank account verification status.
            attr_reader :status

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
          attr_reader :alternative_reference
          # Whether this USBankAccount object was archived.
          attr_reader :archived
          # Closed Enum. The type of bank account (checking or savings).
          attr_reader :bank_account_type
          # The name of the bank this bank account belongs to. This field is populated automatically by Stripe based on the routing number.
          attr_reader :bank_name
          # Creation time of the object.
          attr_reader :created
          # Same as `fingerprint`, but uniquely identifies the bank account using its `fedwire_routing_number` instead of its `routing_number`.
          attr_reader :fedwire_fingerprint
          # The fedwire routing number of the bank account.
          attr_reader :fedwire_routing_number
          # The ID of the Financial Connections Account used to create the bank account.
          attr_reader :financial_connections_account
          # Uniquely identifies this particular bank account. You can use this attribute to check whether two
          # recipients who've signed up with you are using the same bank account, for example.
          attr_reader :fingerprint
          # The ID of the USBankAccount object.
          attr_reader :id
          # The last 4 digits of the account number.
          attr_reader :last4
          # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
          attr_reader :livemode
          # String representing the object's type. Objects of the same type share the same value of the object field.
          attr_reader :object
          # Whether the US Bank Account is currently unusable for money movement, despite potentially being correctly set up. Please reach out to Stripe Support for more information.
          attr_reader :restricted
          # The ACH routing number of the bank account.
          attr_reader :routing_number
          # The list of currencies supported by this bank account.
          attr_reader :supported_currencies
          # The bank account verification details.
          attr_reader :verification

          def self.inner_class_types
            @inner_class_types = {
              alternative_reference: AlternativeReference,
              verification: Verification,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
      end
    end
  end
end
