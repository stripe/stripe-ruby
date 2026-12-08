# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Vault
        # An OutboundRoute configures a destination for the [outbound proxy](https://docs.stripe.com/payments/outbound-proxy),
        # including where Stripe injects vaulted credentials and redacts response fields.
        class OutboundRoute < APIResource
          OBJECT_NAME = "v2.core.vault.outbound_route"
          def self.object_name
            "v2.core.vault.outbound_route"
          end

          class Operation < ::Stripe::StripeObject
            # The HTTP method.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class RequestHandling < ::Stripe::StripeObject
            class Injections < ::Stripe::StripeObject
              class Card < ::Stripe::StripeObject
                class Cvc < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ExpiryMonth < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ExpiryYear < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Number < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class StripeManagedNetworkToken < ::Stripe::StripeObject
                  class Cryptogram < ::Stripe::StripeObject
                    class DynamicCvc < ::Stripe::StripeObject
                      # Where to inject the value in the request body.
                      attr_reader :location

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end

                    class TokenCryptogram < ::Stripe::StripeObject
                      # Where to inject the value in the request body.
                      attr_reader :location

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The network token's dynamic CVC.
                    attr_reader :dynamic_cvc
                    # The full-length network token cryptogram.
                    attr_reader :token_cryptogram

                    def self.inner_class_types
                      @inner_class_types = {
                        dynamic_cvc: DynamicCvc,
                        token_cryptogram: TokenCryptogram,
                      }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class ElectronicCommerceIndicator < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class ExpiryMonth < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class ExpiryYear < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Number < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # Network token cryptogram injections.
                  attr_reader :cryptogram
                  # The electronic commerce indicator.
                  attr_reader :electronic_commerce_indicator
                  # The network token's zero-padded expiration month.
                  attr_reader :expiry_month
                  # The network token's zero-padded expiration year.
                  attr_reader :expiry_year
                  # The network token number.
                  attr_reader :number
                  # Whether to require a valid cryptogram. Defaults to `TRUE`.
                  attr_reader :require_cryptogram

                  def self.inner_class_types
                    @inner_class_types = {
                      cryptogram: Cryptogram,
                      electronic_commerce_indicator: ElectronicCommerceIndicator,
                      expiry_month: ExpiryMonth,
                      expiry_year: ExpiryYear,
                      number: Number,
                    }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The card's CVC.
                attr_reader :cvc
                # The card's zero-padded expiration month.
                attr_reader :expiry_month
                # The card's zero-padded expiration year.
                attr_reader :expiry_year
                # The card number.
                attr_reader :number
                # Stripe-managed network token injections. These take precedence over card
                # injections at the same location. Stripe falls back to card details when
                # it skips token injections.
                attr_reader :stripe_managed_network_token

                def self.inner_class_types
                  @inner_class_types = {
                    cvc: Cvc,
                    expiry_month: ExpiryMonth,
                    expiry_year: ExpiryYear,
                    number: Number,
                    stripe_managed_network_token: StripeManagedNetworkToken,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Cvc < ::Stripe::StripeObject
                class Value < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The CVC.
                attr_reader :value

                def self.inner_class_types
                  @inner_class_types = { value: Value }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class NetworkToken < ::Stripe::StripeObject
                class Cryptogram < ::Stripe::StripeObject
                  class DynamicCvc < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class TokenCryptogram < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    attr_reader :location

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The network token's dynamic CVC.
                  attr_reader :dynamic_cvc
                  # The full-length network token cryptogram.
                  attr_reader :token_cryptogram

                  def self.inner_class_types
                    @inner_class_types = {
                      dynamic_cvc: DynamicCvc,
                      token_cryptogram: TokenCryptogram,
                    }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ElectronicCommerceIndicator < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ExpiryMonth < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ExpiryYear < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Number < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Network token cryptogram injections.
                attr_reader :cryptogram
                # The electronic commerce indicator.
                attr_reader :electronic_commerce_indicator
                # The network token's zero-padded expiration month.
                attr_reader :expiry_month
                # The network token's zero-padded expiration year.
                attr_reader :expiry_year
                # The network token number.
                attr_reader :number
                # Whether to require a valid cryptogram. Defaults to `TRUE`.
                attr_reader :require_cryptogram

                def self.inner_class_types
                  @inner_class_types = {
                    cryptogram: Cryptogram,
                    electronic_commerce_indicator: ElectronicCommerceIndicator,
                    expiry_month: ExpiryMonth,
                    expiry_year: ExpiryYear,
                    number: Number,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ThreeDSecure < ::Stripe::StripeObject
                class AuthenticationResponse < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Cryptogram < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class CryptogramAlgorithm < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class DirectoryResponse < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class DsTransactionId < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ElectronicCommerceIndicator < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class ProtocolVersion < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The authentication response.
                attr_reader :authentication_response
                # The cryptogram.
                attr_reader :cryptogram
                # The cryptogram algorithm.
                attr_reader :cryptogram_algorithm
                # The directory response.
                attr_reader :directory_response
                # The directory server's transaction identifier.
                attr_reader :ds_transaction_id
                # The electronic commerce indicator.
                attr_reader :electronic_commerce_indicator
                # The protocol version.
                attr_reader :protocol_version

                def self.inner_class_types
                  @inner_class_types = {
                    authentication_response: AuthenticationResponse,
                    cryptogram: Cryptogram,
                    cryptogram_algorithm: CryptogramAlgorithm,
                    directory_response: DirectoryResponse,
                    ds_transaction_id: DsTransactionId,
                    electronic_commerce_indicator: ElectronicCommerceIndicator,
                    protocol_version: ProtocolVersion,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class UsBankAccount < ::Stripe::StripeObject
                class AccountNumber < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class RoutingNumber < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  attr_reader :location

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The bank account number.
                attr_reader :account_number
                # The bank routing number.
                attr_reader :routing_number

                def self.inner_class_types
                  @inner_class_types = {
                    account_number: AccountNumber,
                    routing_number: RoutingNumber,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Card injections.
              attr_reader :card
              # CVC token injections.
              attr_reader :cvc
              # Network token injections.
              attr_reader :network_token
              # Token injections for 3D Secure.
              attr_reader :three_d_secure
              # US bank account injections.
              attr_reader :us_bank_account

              def self.inner_class_types
                @inner_class_types = {
                  card: Card,
                  cvc: Cvc,
                  network_token: NetworkToken,
                  three_d_secure: ThreeDSecure,
                  us_bank_account: UsBankAccount,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Injections for the request body.
            attr_reader :injections

            def self.inner_class_types
              @inner_class_types = { injections: Injections }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class ResponseHandling < ::Stripe::StripeObject
            class Redaction < ::Stripe::StripeObject
              # Where to redact a value in the response body.
              attr_reader :location

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Response body redactions. Omit or pass an empty list to return the response unchanged.
            attr_reader :redactions

            def self.inner_class_types
              @inner_class_types = { redactions: Redaction }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The request and response body format.
          attr_reader :content_type
          # Created timestamp.
          attr_reader :created
          # The destination hostname, without a scheme, port, path, or query string.
          attr_reader :host
          # Unique identifier for the route.
          attr_reader :id
          # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
          attr_reader :livemode
          # A name for the route.
          attr_reader :name
          # String representing the object's type. Objects of the same type share the same value of the object field.
          attr_reader :object
          # The HTTP operation permitted by the route.
          attr_reader :operation
          # The Stripe-generated URL for making outbound requests through this route.
          attr_reader :proxy_url
          # Optional configuration to transform the route's requests.
          attr_reader :request_handling
          # Optional configuration to transform the destination's responses.
          attr_reader :response_handling

          def self.inner_class_types
            @inner_class_types = {
              operation: Operation,
              request_handling: RequestHandling,
              response_handling: ResponseHandling,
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
