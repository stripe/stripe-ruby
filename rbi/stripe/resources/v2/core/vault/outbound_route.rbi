# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Vault
        # An OutboundRoute configures a destination for the [outbound proxy](https://docs.stripe.com/payments/outbound-proxy),
        # including where Stripe injects vaulted credentials and redacts response fields.
        class OutboundRoute < APIResource
          class Operation < ::Stripe::StripeObject
            # The HTTP method.
            sig { returns(String) }
            def type; end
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
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ExpiryMonth < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ExpiryYear < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class Number < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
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
                      sig { returns(String) }
                      def location; end
                      def self.inner_class_types
                        @inner_class_types = {}
                      end
                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    class TokenCryptogram < ::Stripe::StripeObject
                      # Where to inject the value in the request body.
                      sig { returns(String) }
                      def location; end
                      def self.inner_class_types
                        @inner_class_types = {}
                      end
                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The network token's dynamic CVC.
                    sig { returns(T.nilable(DynamicCvc)) }
                    def dynamic_cvc; end
                    # The full-length network token cryptogram.
                    sig { returns(T.nilable(TokenCryptogram)) }
                    def token_cryptogram; end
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
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  class ExpiryMonth < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  class ExpiryYear < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  class Number < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # Network token cryptogram injections.
                  sig { returns(T.nilable(Cryptogram)) }
                  def cryptogram; end
                  # The electronic commerce indicator.
                  sig { returns(T.nilable(ElectronicCommerceIndicator)) }
                  def electronic_commerce_indicator; end
                  # The network token's zero-padded expiration month.
                  sig { returns(T.nilable(ExpiryMonth)) }
                  def expiry_month; end
                  # The network token's zero-padded expiration year.
                  sig { returns(T.nilable(ExpiryYear)) }
                  def expiry_year; end
                  # The network token number.
                  sig { returns(T.nilable(Number)) }
                  def number; end
                  # Whether to require a valid cryptogram. Defaults to `TRUE`.
                  sig { returns(T.nilable(String)) }
                  def require_cryptogram; end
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
                sig { returns(T.nilable(Cvc)) }
                def cvc; end
                # The card's zero-padded expiration month.
                sig { returns(T.nilable(ExpiryMonth)) }
                def expiry_month; end
                # The card's zero-padded expiration year.
                sig { returns(T.nilable(ExpiryYear)) }
                def expiry_year; end
                # The card number.
                sig { returns(T.nilable(Number)) }
                def number; end
                # Stripe-managed network token injections. These take precedence over card
                # injections at the same location. Stripe falls back to card details when
                # it skips token injections.
                sig { returns(T.nilable(StripeManagedNetworkToken)) }
                def stripe_managed_network_token; end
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
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The CVC.
                sig { returns(T.nilable(Value)) }
                def value; end
                def self.inner_class_types
                  @inner_class_types = {value: Value}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              class NetworkToken < ::Stripe::StripeObject
                class Cryptogram < ::Stripe::StripeObject
                  class DynamicCvc < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  class TokenCryptogram < ::Stripe::StripeObject
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    def self.inner_class_types
                      @inner_class_types = {}
                    end
                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The network token's dynamic CVC.
                  sig { returns(T.nilable(DynamicCvc)) }
                  def dynamic_cvc; end
                  # The full-length network token cryptogram.
                  sig { returns(T.nilable(TokenCryptogram)) }
                  def token_cryptogram; end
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
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ExpiryMonth < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ExpiryYear < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class Number < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Network token cryptogram injections.
                sig { returns(T.nilable(Cryptogram)) }
                def cryptogram; end
                # The electronic commerce indicator.
                sig { returns(T.nilable(ElectronicCommerceIndicator)) }
                def electronic_commerce_indicator; end
                # The network token's zero-padded expiration month.
                sig { returns(T.nilable(ExpiryMonth)) }
                def expiry_month; end
                # The network token's zero-padded expiration year.
                sig { returns(T.nilable(ExpiryYear)) }
                def expiry_year; end
                # The network token number.
                sig { returns(T.nilable(Number)) }
                def number; end
                # Whether to require a valid cryptogram. Defaults to `TRUE`.
                sig { returns(T.nilable(String)) }
                def require_cryptogram; end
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
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class Cryptogram < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class CryptogramAlgorithm < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class DirectoryResponse < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class DsTransactionId < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ElectronicCommerceIndicator < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class ProtocolVersion < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The authentication response.
                sig { returns(T.nilable(AuthenticationResponse)) }
                def authentication_response; end
                # The cryptogram.
                sig { returns(T.nilable(Cryptogram)) }
                def cryptogram; end
                # The cryptogram algorithm.
                sig { returns(T.nilable(CryptogramAlgorithm)) }
                def cryptogram_algorithm; end
                # The directory response.
                sig { returns(T.nilable(DirectoryResponse)) }
                def directory_response; end
                # The directory server's transaction identifier.
                sig { returns(T.nilable(DsTransactionId)) }
                def ds_transaction_id; end
                # The electronic commerce indicator.
                sig { returns(T.nilable(ElectronicCommerceIndicator)) }
                def electronic_commerce_indicator; end
                # The protocol version.
                sig { returns(T.nilable(ProtocolVersion)) }
                def protocol_version; end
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
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                class RoutingNumber < ::Stripe::StripeObject
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  def self.inner_class_types
                    @inner_class_types = {}
                  end
                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The bank account number.
                sig { returns(T.nilable(AccountNumber)) }
                def account_number; end
                # The bank routing number.
                sig { returns(T.nilable(RoutingNumber)) }
                def routing_number; end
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
              sig { returns(T.nilable(Card)) }
              def card; end
              # CVC token injections.
              sig { returns(T.nilable(Cvc)) }
              def cvc; end
              # Network token injections.
              sig { returns(T.nilable(NetworkToken)) }
              def network_token; end
              # Token injections for 3D Secure.
              sig { returns(T.nilable(ThreeDSecure)) }
              def three_d_secure; end
              # US bank account injections.
              sig { returns(T.nilable(UsBankAccount)) }
              def us_bank_account; end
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
            sig { returns(T.nilable(Injections)) }
            def injections; end
            def self.inner_class_types
              @inner_class_types = {injections: Injections}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class ResponseHandling < ::Stripe::StripeObject
            class Redaction < ::Stripe::StripeObject
              # Where to redact a value in the response body.
              sig { returns(String) }
              def location; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Response body redactions. Omit or pass an empty list to return the response unchanged.
            sig { returns(T.nilable(T::Array[Redaction])) }
            def redactions; end
            def self.inner_class_types
              @inner_class_types = {redactions: Redaction}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The request and response body format.
          sig { returns(String) }
          def content_type; end
          # Created timestamp.
          sig { returns(String) }
          def created; end
          # The destination hostname, without a scheme, port, path, or query string.
          sig { returns(String) }
          def host; end
          # Unique identifier for the route.
          sig { returns(String) }
          def id; end
          # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
          sig { returns(T::Boolean) }
          def livemode; end
          # A name for the route.
          sig { returns(String) }
          def name; end
          # String representing the object's type. Objects of the same type share the same value of the object field.
          sig { returns(String) }
          def object; end
          # The HTTP operation permitted by the route.
          sig { returns(Operation) }
          def operation; end
          # The Stripe-generated URL for making outbound requests through this route.
          sig { returns(String) }
          def proxy_url; end
          # Optional configuration to transform the route's requests.
          sig { returns(T.nilable(RequestHandling)) }
          def request_handling; end
          # Optional configuration to transform the destination's responses.
          sig { returns(T.nilable(ResponseHandling)) }
          def response_handling; end
        end
      end
    end
  end
end