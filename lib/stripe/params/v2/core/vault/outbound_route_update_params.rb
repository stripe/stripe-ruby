# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      module Vault
        class OutboundRouteUpdateParams < ::Stripe::RequestParams
          class Operation < ::Stripe::RequestParams
            # The HTTP method.
            attr_accessor :type

            def initialize(type: nil)
              @type = type
            end
          end

          class RequestHandling < ::Stripe::RequestParams
            class Injections < ::Stripe::RequestParams
              class Card < ::Stripe::RequestParams
                class Cvc < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ExpiryMonth < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ExpiryYear < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class Number < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class StripeManagedNetworkToken < ::Stripe::RequestParams
                  class Cryptogram < ::Stripe::RequestParams
                    class DynamicCvc < ::Stripe::RequestParams
                      # Where to inject the value in the request body.
                      attr_accessor :location

                      def initialize(location: nil)
                        @location = location
                      end
                    end

                    class TokenCryptogram < ::Stripe::RequestParams
                      # Where to inject the value in the request body.
                      attr_accessor :location

                      def initialize(location: nil)
                        @location = location
                      end
                    end
                    # The network token's dynamic CVC.
                    attr_accessor :dynamic_cvc
                    # The full-length network token cryptogram.
                    attr_accessor :token_cryptogram

                    def initialize(dynamic_cvc: nil, token_cryptogram: nil)
                      @dynamic_cvc = dynamic_cvc
                      @token_cryptogram = token_cryptogram
                    end
                  end

                  class ElectronicCommerceIndicator < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end

                  class ExpiryMonth < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end

                  class ExpiryYear < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end

                  class Number < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end
                  # Network token cryptogram injections.
                  attr_accessor :cryptogram
                  # The electronic commerce indicator.
                  attr_accessor :electronic_commerce_indicator
                  # The network token's zero-padded expiration month.
                  attr_accessor :expiry_month
                  # The network token's zero-padded expiration year.
                  attr_accessor :expiry_year
                  # The network token number.
                  attr_accessor :number
                  # Whether to require a valid cryptogram. Defaults to `TRUE`.
                  attr_accessor :require_cryptogram

                  def initialize(
                    cryptogram: nil,
                    electronic_commerce_indicator: nil,
                    expiry_month: nil,
                    expiry_year: nil,
                    number: nil,
                    require_cryptogram: nil
                  )
                    @cryptogram = cryptogram
                    @electronic_commerce_indicator = electronic_commerce_indicator
                    @expiry_month = expiry_month
                    @expiry_year = expiry_year
                    @number = number
                    @require_cryptogram = require_cryptogram
                  end
                end
                # The card's CVC.
                attr_accessor :cvc
                # The card's zero-padded expiration month.
                attr_accessor :expiry_month
                # The card's zero-padded expiration year.
                attr_accessor :expiry_year
                # The card number.
                attr_accessor :number
                # Stripe-managed network token injections. These take precedence over card
                # injections at the same location. Stripe falls back to card details when
                # it skips token injections.
                attr_accessor :stripe_managed_network_token

                def initialize(
                  cvc: nil,
                  expiry_month: nil,
                  expiry_year: nil,
                  number: nil,
                  stripe_managed_network_token: nil
                )
                  @cvc = cvc
                  @expiry_month = expiry_month
                  @expiry_year = expiry_year
                  @number = number
                  @stripe_managed_network_token = stripe_managed_network_token
                end
              end

              class Cvc < ::Stripe::RequestParams
                class Value < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end
                # The CVC.
                attr_accessor :value

                def initialize(value: nil)
                  @value = value
                end
              end

              class NetworkToken < ::Stripe::RequestParams
                class Cryptogram < ::Stripe::RequestParams
                  class DynamicCvc < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end

                  class TokenCryptogram < ::Stripe::RequestParams
                    # Where to inject the value in the request body.
                    attr_accessor :location

                    def initialize(location: nil)
                      @location = location
                    end
                  end
                  # The network token's dynamic CVC.
                  attr_accessor :dynamic_cvc
                  # The full-length network token cryptogram.
                  attr_accessor :token_cryptogram

                  def initialize(dynamic_cvc: nil, token_cryptogram: nil)
                    @dynamic_cvc = dynamic_cvc
                    @token_cryptogram = token_cryptogram
                  end
                end

                class ElectronicCommerceIndicator < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ExpiryMonth < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ExpiryYear < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class Number < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end
                # Network token cryptogram injections.
                attr_accessor :cryptogram
                # The electronic commerce indicator.
                attr_accessor :electronic_commerce_indicator
                # The network token's zero-padded expiration month.
                attr_accessor :expiry_month
                # The network token's zero-padded expiration year.
                attr_accessor :expiry_year
                # The network token number.
                attr_accessor :number
                # Whether to require a valid cryptogram. Defaults to `TRUE`.
                attr_accessor :require_cryptogram

                def initialize(
                  cryptogram: nil,
                  electronic_commerce_indicator: nil,
                  expiry_month: nil,
                  expiry_year: nil,
                  number: nil,
                  require_cryptogram: nil
                )
                  @cryptogram = cryptogram
                  @electronic_commerce_indicator = electronic_commerce_indicator
                  @expiry_month = expiry_month
                  @expiry_year = expiry_year
                  @number = number
                  @require_cryptogram = require_cryptogram
                end
              end

              class ThreeDSecure < ::Stripe::RequestParams
                class AuthenticationResponse < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class Cryptogram < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class CryptogramAlgorithm < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class DirectoryResponse < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class DsTransactionId < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ElectronicCommerceIndicator < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class ProtocolVersion < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end
                # The authentication response.
                attr_accessor :authentication_response
                # The cryptogram.
                attr_accessor :cryptogram
                # The cryptogram algorithm.
                attr_accessor :cryptogram_algorithm
                # The directory response.
                attr_accessor :directory_response
                # The directory server's transaction identifier.
                attr_accessor :ds_transaction_id
                # The electronic commerce indicator.
                attr_accessor :electronic_commerce_indicator
                # The protocol version.
                attr_accessor :protocol_version

                def initialize(
                  authentication_response: nil,
                  cryptogram: nil,
                  cryptogram_algorithm: nil,
                  directory_response: nil,
                  ds_transaction_id: nil,
                  electronic_commerce_indicator: nil,
                  protocol_version: nil
                )
                  @authentication_response = authentication_response
                  @cryptogram = cryptogram
                  @cryptogram_algorithm = cryptogram_algorithm
                  @directory_response = directory_response
                  @ds_transaction_id = ds_transaction_id
                  @electronic_commerce_indicator = electronic_commerce_indicator
                  @protocol_version = protocol_version
                end
              end

              class UsBankAccount < ::Stripe::RequestParams
                class AccountNumber < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end

                class RoutingNumber < ::Stripe::RequestParams
                  # Where to inject the value in the request body.
                  attr_accessor :location

                  def initialize(location: nil)
                    @location = location
                  end
                end
                # The bank account number.
                attr_accessor :account_number
                # The bank routing number.
                attr_accessor :routing_number

                def initialize(account_number: nil, routing_number: nil)
                  @account_number = account_number
                  @routing_number = routing_number
                end
              end
              # Card injections.
              attr_accessor :card
              # CVC token injections.
              attr_accessor :cvc
              # Network token injections.
              attr_accessor :network_token
              # Token injections for 3D Secure.
              attr_accessor :three_d_secure
              # US bank account injections.
              attr_accessor :us_bank_account

              def initialize(
                card: nil,
                cvc: nil,
                network_token: nil,
                three_d_secure: nil,
                us_bank_account: nil
              )
                @card = card
                @cvc = cvc
                @network_token = network_token
                @three_d_secure = three_d_secure
                @us_bank_account = us_bank_account
              end
            end
            # Injections for the request body.
            attr_accessor :injections

            def initialize(injections: nil)
              @injections = injections
            end
          end

          class ResponseHandling < ::Stripe::RequestParams
            class Redaction < ::Stripe::RequestParams
              # Where to redact a value in the response body.
              attr_accessor :location

              def initialize(location: nil)
                @location = location
              end
            end
            # Response body redactions. Omit or pass an empty list to return the response unchanged.
            attr_accessor :redactions

            def initialize(redactions: nil)
              @redactions = redactions
            end
          end
          # The request and response body format.
          attr_accessor :content_type
          # The destination hostname, without a scheme, port, path, or query string.
          attr_accessor :host
          # A name for the route.
          attr_accessor :name
          # The HTTP operation permitted by the route.
          attr_accessor :operation
          # Replaces the entire `request_handling` configuration.
          # Pass an empty object to remove the existing configuration.
          attr_accessor :request_handling
          # Replaces the entire `response_handling` configuration.
          # Pass an empty object or an empty `redactions` list to remove the existing configuration.
          attr_accessor :response_handling

          def initialize(
            content_type: nil,
            host: nil,
            name: nil,
            operation: nil,
            request_handling: nil,
            response_handling: nil
          )
            @content_type = content_type
            @host = host
            @name = name
            @operation = operation
            @request_handling = request_handling
            @response_handling = response_handling
          end
        end
      end
    end
  end
end
