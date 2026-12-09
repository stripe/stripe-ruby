# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      module Vault
        class OutboundRouteCreateParams < ::Stripe::RequestParams
          class Operation < ::Stripe::RequestParams
            # The HTTP method.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig { params(type: String).void }
            def initialize(type: nil); end
          end
          class RequestHandling < ::Stripe::RequestParams
            class Injections < ::Stripe::RequestParams
              class Card < ::Stripe::RequestParams
                class Cvc < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ExpiryMonth < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ExpiryYear < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class Number < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class StripeManagedNetworkToken < ::Stripe::RequestParams
                  class Cryptogram < ::Stripe::RequestParams
                    class DynamicCvc < ::Stripe::RequestParams
                      # Where to inject the value in the request body.
                      sig { returns(String) }
                      def location; end
                      sig { params(_location: String).returns(String) }
                      def location=(_location); end
                      sig { params(location: String).void }
                      def initialize(location: nil); end
                    end
                    class TokenCryptogram < ::Stripe::RequestParams
                      # Where to inject the value in the request body.
                      sig { returns(String) }
                      def location; end
                      sig { params(_location: String).returns(String) }
                      def location=(_location); end
                      sig { params(location: String).void }
                      def initialize(location: nil); end
                    end
                    # The network token's dynamic CVC.
                    sig {
                      returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::DynamicCvc))
                     }
                    def dynamic_cvc; end
                    sig {
                      params(_dynamic_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::DynamicCvc)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::DynamicCvc))
                     }
                    def dynamic_cvc=(_dynamic_cvc); end
                    # The full-length network token cryptogram.
                    sig {
                      returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::TokenCryptogram))
                     }
                    def token_cryptogram; end
                    sig {
                      params(_token_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::TokenCryptogram)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::TokenCryptogram))
                     }
                    def token_cryptogram=(_token_cryptogram); end
                    sig {
                      params(dynamic_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::DynamicCvc), token_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram::TokenCryptogram)).void
                     }
                    def initialize(dynamic_cvc: nil, token_cryptogram: nil); end
                  end
                  class ElectronicCommerceIndicator < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  class ExpiryMonth < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  class ExpiryYear < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  class Number < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  # Network token cryptogram injections.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram))
                   }
                  def cryptogram; end
                  sig {
                    params(_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram))
                   }
                  def cryptogram=(_cryptogram); end
                  # The electronic commerce indicator.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ElectronicCommerceIndicator))
                   }
                  def electronic_commerce_indicator; end
                  sig {
                    params(_electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ElectronicCommerceIndicator)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ElectronicCommerceIndicator))
                   }
                  def electronic_commerce_indicator=(_electronic_commerce_indicator); end
                  # The network token's zero-padded expiration month.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryMonth))
                   }
                  def expiry_month; end
                  sig {
                    params(_expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryMonth)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryMonth))
                   }
                  def expiry_month=(_expiry_month); end
                  # The network token's zero-padded expiration year.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryYear))
                   }
                  def expiry_year; end
                  sig {
                    params(_expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryYear)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryYear))
                   }
                  def expiry_year=(_expiry_year); end
                  # The network token number.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Number))
                   }
                  def number; end
                  sig {
                    params(_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Number)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Number))
                   }
                  def number=(_number); end
                  # Whether to require a valid cryptogram. Defaults to `TRUE`.
                  sig { returns(T.nilable(String)) }
                  def require_cryptogram; end
                  sig { params(_require_cryptogram: T.nilable(String)).returns(T.nilable(String)) }
                  def require_cryptogram=(_require_cryptogram); end
                  sig {
                    params(cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Cryptogram), electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ElectronicCommerceIndicator), expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryMonth), expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::ExpiryYear), number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken::Number), require_cryptogram: T.nilable(String)).void
                   }
                  def initialize(
                    cryptogram: nil,
                    electronic_commerce_indicator: nil,
                    expiry_month: nil,
                    expiry_year: nil,
                    number: nil,
                    require_cryptogram: nil
                  ); end
                end
                # The card's CVC.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Cvc))
                 }
                def cvc; end
                sig {
                  params(_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Cvc)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Cvc))
                 }
                def cvc=(_cvc); end
                # The card's zero-padded expiration month.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryMonth))
                 }
                def expiry_month; end
                sig {
                  params(_expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryMonth)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryMonth))
                 }
                def expiry_month=(_expiry_month); end
                # The card's zero-padded expiration year.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryYear))
                 }
                def expiry_year; end
                sig {
                  params(_expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryYear)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryYear))
                 }
                def expiry_year=(_expiry_year); end
                # The card number.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Number))
                 }
                def number; end
                sig {
                  params(_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Number)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Number))
                 }
                def number=(_number); end
                # Stripe-managed network token injections. These take precedence over card
                # injections at the same location. Stripe falls back to card details when
                # it skips token injections.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken))
                 }
                def stripe_managed_network_token; end
                sig {
                  params(_stripe_managed_network_token: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken))
                 }
                def stripe_managed_network_token=(_stripe_managed_network_token); end
                sig {
                  params(cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Cvc), expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryMonth), expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::ExpiryYear), number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::Number), stripe_managed_network_token: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card::StripeManagedNetworkToken)).void
                 }
                def initialize(
                  cvc: nil,
                  expiry_month: nil,
                  expiry_year: nil,
                  number: nil,
                  stripe_managed_network_token: nil
                ); end
              end
              class Cvc < ::Stripe::RequestParams
                class Value < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                # The CVC.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc::Value))
                 }
                def value; end
                sig {
                  params(_value: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc::Value)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc::Value))
                 }
                def value=(_value); end
                sig {
                  params(value: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc::Value)).void
                 }
                def initialize(value: nil); end
              end
              class NetworkToken < ::Stripe::RequestParams
                class Cryptogram < ::Stripe::RequestParams
                  class DynamicCvc < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  class TokenCryptogram < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    sig { returns(String) }
                    def location; end
                    sig { params(_location: String).returns(String) }
                    def location=(_location); end
                    sig { params(location: String).void }
                    def initialize(location: nil); end
                  end
                  # The network token's dynamic CVC.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::DynamicCvc))
                   }
                  def dynamic_cvc; end
                  sig {
                    params(_dynamic_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::DynamicCvc)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::DynamicCvc))
                   }
                  def dynamic_cvc=(_dynamic_cvc); end
                  # The full-length network token cryptogram.
                  sig {
                    returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::TokenCryptogram))
                   }
                  def token_cryptogram; end
                  sig {
                    params(_token_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::TokenCryptogram)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::TokenCryptogram))
                   }
                  def token_cryptogram=(_token_cryptogram); end
                  sig {
                    params(dynamic_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::DynamicCvc), token_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram::TokenCryptogram)).void
                   }
                  def initialize(dynamic_cvc: nil, token_cryptogram: nil); end
                end
                class ElectronicCommerceIndicator < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ExpiryMonth < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ExpiryYear < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class Number < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                # Network token cryptogram injections.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram))
                 }
                def cryptogram; end
                sig {
                  params(_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram))
                 }
                def cryptogram=(_cryptogram); end
                # The electronic commerce indicator.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ElectronicCommerceIndicator))
                 }
                def electronic_commerce_indicator; end
                sig {
                  params(_electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ElectronicCommerceIndicator)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ElectronicCommerceIndicator))
                 }
                def electronic_commerce_indicator=(_electronic_commerce_indicator); end
                # The network token's zero-padded expiration month.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryMonth))
                 }
                def expiry_month; end
                sig {
                  params(_expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryMonth)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryMonth))
                 }
                def expiry_month=(_expiry_month); end
                # The network token's zero-padded expiration year.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryYear))
                 }
                def expiry_year; end
                sig {
                  params(_expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryYear)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryYear))
                 }
                def expiry_year=(_expiry_year); end
                # The network token number.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Number))
                 }
                def number; end
                sig {
                  params(_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Number)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Number))
                 }
                def number=(_number); end
                # Whether to require a valid cryptogram. Defaults to `TRUE`.
                sig { returns(T.nilable(String)) }
                def require_cryptogram; end
                sig { params(_require_cryptogram: T.nilable(String)).returns(T.nilable(String)) }
                def require_cryptogram=(_require_cryptogram); end
                sig {
                  params(cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Cryptogram), electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ElectronicCommerceIndicator), expiry_month: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryMonth), expiry_year: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::ExpiryYear), number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken::Number), require_cryptogram: T.nilable(String)).void
                 }
                def initialize(
                  cryptogram: nil,
                  electronic_commerce_indicator: nil,
                  expiry_month: nil,
                  expiry_year: nil,
                  number: nil,
                  require_cryptogram: nil
                ); end
              end
              class ThreeDSecure < ::Stripe::RequestParams
                class AuthenticationResponse < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class Cryptogram < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class CryptogramAlgorithm < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class DirectoryResponse < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class DsTransactionId < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ElectronicCommerceIndicator < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class ProtocolVersion < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                # The authentication response.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::AuthenticationResponse))
                 }
                def authentication_response; end
                sig {
                  params(_authentication_response: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::AuthenticationResponse)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::AuthenticationResponse))
                 }
                def authentication_response=(_authentication_response); end
                # The cryptogram.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::Cryptogram))
                 }
                def cryptogram; end
                sig {
                  params(_cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::Cryptogram)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::Cryptogram))
                 }
                def cryptogram=(_cryptogram); end
                # The cryptogram algorithm.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::CryptogramAlgorithm))
                 }
                def cryptogram_algorithm; end
                sig {
                  params(_cryptogram_algorithm: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::CryptogramAlgorithm)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::CryptogramAlgorithm))
                 }
                def cryptogram_algorithm=(_cryptogram_algorithm); end
                # The directory response.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DirectoryResponse))
                 }
                def directory_response; end
                sig {
                  params(_directory_response: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DirectoryResponse)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DirectoryResponse))
                 }
                def directory_response=(_directory_response); end
                # The directory server's transaction identifier.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DsTransactionId))
                 }
                def ds_transaction_id; end
                sig {
                  params(_ds_transaction_id: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DsTransactionId)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DsTransactionId))
                 }
                def ds_transaction_id=(_ds_transaction_id); end
                # The electronic commerce indicator.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ElectronicCommerceIndicator))
                 }
                def electronic_commerce_indicator; end
                sig {
                  params(_electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ElectronicCommerceIndicator)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ElectronicCommerceIndicator))
                 }
                def electronic_commerce_indicator=(_electronic_commerce_indicator); end
                # The protocol version.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ProtocolVersion))
                 }
                def protocol_version; end
                sig {
                  params(_protocol_version: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ProtocolVersion)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ProtocolVersion))
                 }
                def protocol_version=(_protocol_version); end
                sig {
                  params(authentication_response: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::AuthenticationResponse), cryptogram: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::Cryptogram), cryptogram_algorithm: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::CryptogramAlgorithm), directory_response: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DirectoryResponse), ds_transaction_id: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::DsTransactionId), electronic_commerce_indicator: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ElectronicCommerceIndicator), protocol_version: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure::ProtocolVersion)).void
                 }
                def initialize(
                  authentication_response: nil,
                  cryptogram: nil,
                  cryptogram_algorithm: nil,
                  directory_response: nil,
                  ds_transaction_id: nil,
                  electronic_commerce_indicator: nil,
                  protocol_version: nil
                ); end
              end
              class UsBankAccount < ::Stripe::RequestParams
                class AccountNumber < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                class RoutingNumber < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  sig { returns(String) }
                  def location; end
                  sig { params(_location: String).returns(String) }
                  def location=(_location); end
                  sig { params(location: String).void }
                  def initialize(location: nil); end
                end
                # The bank account number.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::AccountNumber))
                 }
                def account_number; end
                sig {
                  params(_account_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::AccountNumber)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::AccountNumber))
                 }
                def account_number=(_account_number); end
                # The bank routing number.
                sig {
                  returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::RoutingNumber))
                 }
                def routing_number; end
                sig {
                  params(_routing_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::RoutingNumber)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::RoutingNumber))
                 }
                def routing_number=(_routing_number); end
                sig {
                  params(account_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::AccountNumber), routing_number: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount::RoutingNumber)).void
                 }
                def initialize(account_number: nil, routing_number: nil); end
              end
              # Card injections.
              sig {
                returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card))
               }
              def card; end
              sig {
                params(_card: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card))
               }
              def card=(_card); end
              # CVC token injections.
              sig {
                returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc))
               }
              def cvc; end
              sig {
                params(_cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc))
               }
              def cvc=(_cvc); end
              # Network token injections.
              sig {
                returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken))
               }
              def network_token; end
              sig {
                params(_network_token: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken))
               }
              def network_token=(_network_token); end
              # Token injections for 3D Secure.
              sig {
                returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure))
               }
              def three_d_secure; end
              sig {
                params(_three_d_secure: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure))
               }
              def three_d_secure=(_three_d_secure); end
              # US bank account injections.
              sig {
                returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount))
               }
              def us_bank_account; end
              sig {
                params(_us_bank_account: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount))
               }
              def us_bank_account=(_us_bank_account); end
              sig {
                params(card: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Card), cvc: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::Cvc), network_token: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::NetworkToken), three_d_secure: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::ThreeDSecure), us_bank_account: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections::UsBankAccount)).void
               }
              def initialize(
                card: nil,
                cvc: nil,
                network_token: nil,
                three_d_secure: nil,
                us_bank_account: nil
              ); end
            end
            # Injections for the request body.
            sig {
              returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections))
             }
            def injections; end
            sig {
              params(_injections: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections))
             }
            def injections=(_injections); end
            sig {
              params(injections: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling::Injections)).void
             }
            def initialize(injections: nil); end
          end
          class ResponseHandling < ::Stripe::RequestParams
            class Redaction < ::Stripe::RequestParams
              # Where to redact a value in the response body.
              sig { returns(String) }
              def location; end
              sig { params(_location: String).returns(String) }
              def location=(_location); end
              sig { params(location: String).void }
              def initialize(location: nil); end
            end
            # Response body redactions. Omit or pass an empty list to return the response unchanged.
            sig {
              returns(T.nilable(T::Array[::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling::Redaction]))
             }
            def redactions; end
            sig {
              params(_redactions: T.nilable(T::Array[::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling::Redaction])).returns(T.nilable(T::Array[::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling::Redaction]))
             }
            def redactions=(_redactions); end
            sig {
              params(redactions: T.nilable(T::Array[::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling::Redaction])).void
             }
            def initialize(redactions: nil); end
          end
          # The request and response body format.
          sig { returns(String) }
          def content_type; end
          sig { params(_content_type: String).returns(String) }
          def content_type=(_content_type); end
          # The destination hostname, without a scheme, port, path, or query string.
          sig { returns(String) }
          def host; end
          sig { params(_host: String).returns(String) }
          def host=(_host); end
          # A name for the route.
          sig { returns(String) }
          def name; end
          sig { params(_name: String).returns(String) }
          def name=(_name); end
          # The HTTP operation permitted by the route.
          sig { returns(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::Operation) }
          def operation; end
          sig {
            params(_operation: ::Stripe::V2::Core::Vault::OutboundRouteCreateParams::Operation).returns(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::Operation)
           }
          def operation=(_operation); end
          # Optional configuration to transform the route's requests.
          sig {
            returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling))
           }
          def request_handling; end
          sig {
            params(_request_handling: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling))
           }
          def request_handling=(_request_handling); end
          # Optional configuration to transform the destination's responses.
          sig {
            returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling))
           }
          def response_handling; end
          sig {
            params(_response_handling: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling)).returns(T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling))
           }
          def response_handling=(_response_handling); end
          sig {
            params(content_type: String, host: String, name: String, operation: ::Stripe::V2::Core::Vault::OutboundRouteCreateParams::Operation, request_handling: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::RequestHandling), response_handling: T.nilable(::Stripe::V2::Core::Vault::OutboundRouteCreateParams::ResponseHandling)).void
           }
          def initialize(
            content_type: nil,
            host: nil,
            name: nil,
            operation: nil,
            request_handling: nil,
            response_handling: nil
          ); end
        end
      end
    end
  end
end