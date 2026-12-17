# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class PaymentRecordReportPaymentParams < ::Stripe::RequestParams
    class AmountRequested < ::Stripe::RequestParams
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      attr_accessor :currency
      # A positive integer representing the amount in the currency's [minor unit](https://docs.stripe.com/currencies#zero-decimal). For example, `100` can represent 1 USD or 100 JPY.
      attr_accessor :value

      def initialize(currency: nil, value: nil)
        @currency = currency
        @value = value
      end
    end

    class Canceled < ::Stripe::RequestParams
      # When the reported payment was canceled. Measured in seconds since the Unix epoch.
      attr_accessor :canceled_at
      # Payment evaluations associated with this reported payment.
      attr_accessor :payment_evaluations
      # The reason the payment attempt was canceled.
      attr_accessor :reason

      def initialize(canceled_at: nil, payment_evaluations: nil, reason: nil)
        @canceled_at = canceled_at
        @payment_evaluations = payment_evaluations
        @reason = reason
      end
    end

    class CustomerDetails < ::Stripe::RequestParams
      # The customer who made the payment.
      attr_accessor :customer
      # The customer's email address.
      attr_accessor :email
      # The customer's name.
      attr_accessor :name
      # The customer's phone number.
      attr_accessor :phone

      def initialize(customer: nil, email: nil, name: nil, phone: nil)
        @customer = customer
        @email = email
        @name = name
        @phone = phone
      end
    end

    class Failed < ::Stripe::RequestParams
      class ProcessorDetails < ::Stripe::RequestParams
        class Custom < ::Stripe::RequestParams
          # An opaque string for manual reconciliation of this payment, for example a check number or a payment processor ID.
          attr_accessor :payment_reference

          def initialize(payment_reference: nil)
            @payment_reference = payment_reference
          end
        end
        # Information about the custom processor used to make this payment.
        attr_accessor :custom
        # The type of the processor details. An additional hash is included on processor_details with a name matching this value. It contains additional information specific to the processor.
        attr_accessor :type

        def initialize(custom: nil, type: nil)
          @custom = custom
          @type = type
        end
      end
      # When the reported payment failed. Measured in seconds since the Unix epoch.
      attr_accessor :failed_at
      # The failure code for this payment attempt. Must be one of `payment_method_customer_decline`, `payment_method_provider_unknown_outcome`, `authentication_failure`, `expired_payment_method`, `incorrect_cvc`, `incorrect_number`, `incorrect_postal_code`, `insufficient_funds`, `processing_error`, or `payment_method_restricted`.
      attr_accessor :failure_code
      # Payment evaluations associated with this reported payment.
      attr_accessor :payment_evaluations
      # Processor information for this payment.
      attr_accessor :processor_details

      def initialize(
        failed_at: nil,
        failure_code: nil,
        payment_evaluations: nil,
        processor_details: nil
      )
        @failed_at = failed_at
        @failure_code = failure_code
        @payment_evaluations = payment_evaluations
        @processor_details = processor_details
      end
    end

    class Guaranteed < ::Stripe::RequestParams
      class ProcessorDetails < ::Stripe::RequestParams
        class Custom < ::Stripe::RequestParams
          # An opaque string for manual reconciliation of this payment, for example a check number or a payment processor ID.
          attr_accessor :payment_reference

          def initialize(payment_reference: nil)
            @payment_reference = payment_reference
          end
        end
        # Information about the custom processor used to make this payment.
        attr_accessor :custom
        # The type of the processor details. An additional hash is included on processor_details with a name matching this value. It contains additional information specific to the processor.
        attr_accessor :type

        def initialize(custom: nil, type: nil)
          @custom = custom
          @type = type
        end
      end
      # When the reported payment was guaranteed. Measured in seconds since the Unix epoch.
      attr_accessor :guaranteed_at
      # Payment evaluations associated with this reported payment.
      attr_accessor :payment_evaluations
      # Processor information for this payment.
      attr_accessor :processor_details

      def initialize(guaranteed_at: nil, payment_evaluations: nil, processor_details: nil)
        @guaranteed_at = guaranteed_at
        @payment_evaluations = payment_evaluations
        @processor_details = processor_details
      end
    end

    class PaymentMethodDetails < ::Stripe::RequestParams
      class BillingDetails < ::Stripe::RequestParams
        class Address < ::Stripe::RequestParams
          # City, district, suburb, town, or village.
          attr_accessor :city
          # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
          attr_accessor :country
          # Address line 1, such as the street, PO Box, or company name.
          attr_accessor :line1
          # Address line 2, such as the apartment, suite, unit, or building.
          attr_accessor :line2
          # ZIP or postal code.
          attr_accessor :postal_code
          # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
          attr_accessor :state

          def initialize(
            city: nil,
            country: nil,
            line1: nil,
            line2: nil,
            postal_code: nil,
            state: nil
          )
            @city = city
            @country = country
            @line1 = line1
            @line2 = line2
            @postal_code = postal_code
            @state = state
          end
        end
        # The billing address associated with the method of payment.
        attr_accessor :address
        # The billing email associated with the method of payment.
        attr_accessor :email
        # The billing name associated with the method of payment.
        attr_accessor :name
        # The billing phone number associated with the method of payment.
        attr_accessor :phone

        def initialize(address: nil, email: nil, name: nil, phone: nil)
          @address = address
          @email = email
          @name = name
          @phone = phone
        end
      end

      class Card < ::Stripe::RequestParams
        class Checks < ::Stripe::RequestParams
          # The result of the check on the cardholder's address line 1.
          attr_accessor :address_line1_check
          # The result of the check on the cardholder's postal code.
          attr_accessor :address_postal_code_check
          # The result of the check on the card's CVC.
          attr_accessor :cvc_check

          def initialize(address_line1_check: nil, address_postal_code_check: nil, cvc_check: nil)
            @address_line1_check = address_line1_check
            @address_postal_code_check = address_postal_code_check
            @cvc_check = cvc_check
          end
        end

        class ThreeDSecure < ::Stripe::RequestParams
          # For authenticated transactions: Indicates how the issuing bank authenticated the customer.
          attr_accessor :authentication_flow
          # The Electronic Commerce Indicator (ECI). A protocol-level field indicating what degree of authentication was performed.
          attr_accessor :electronic_commerce_indicator
          # The exemption requested via 3DS and accepted by the issuer at authentication time.
          attr_accessor :exemption_indicator
          # Indicates the outcome of 3D Secure authentication.
          attr_accessor :result
          # Additional information about why 3D Secure succeeded or failed, based on the `result`.
          attr_accessor :result_reason
          # The version of 3D Secure that was used.
          attr_accessor :version

          def initialize(
            authentication_flow: nil,
            electronic_commerce_indicator: nil,
            exemption_indicator: nil,
            result: nil,
            result_reason: nil,
            version: nil
          )
            @authentication_flow = authentication_flow
            @electronic_commerce_indicator = electronic_commerce_indicator
            @exemption_indicator = exemption_indicator
            @result = result
            @result_reason = result_reason
            @version = version
          end
        end
        # Verification checks performed on the card.
        attr_accessor :checks
        # The merchant category code (MCC) for this payment attempt, as a four-digit string. For example, `5812`.
        attr_accessor :mcc
        # Identifies which network this charge was processed on. Can be `amex`, `cartes_bancaires`, `diners`, `discover`, `eftpos_au`, `interac`, `jcb`, `link`, `mastercard`, `unionpay`, `visa`, or `unknown`.
        attr_accessor :network
        # Advice code from the card network for the failed payment.
        attr_accessor :network_advice_code
        # Decline code from the card network for the failed payment.
        attr_accessor :network_decline_code
        # Populated if this transaction used 3D Secure authentication.
        attr_accessor :three_d_secure

        def initialize(
          checks: nil,
          mcc: nil,
          network: nil,
          network_advice_code: nil,
          network_decline_code: nil,
          three_d_secure: nil
        )
          @checks = checks
          @mcc = mcc
          @network = network
          @network_advice_code = network_advice_code
          @network_decline_code = network_decline_code
          @three_d_secure = three_d_secure
        end
      end

      class Custom < ::Stripe::RequestParams
        # Display name for the custom (user-defined) payment method type used to make this payment.
        attr_accessor :display_name
        # The custom payment method type associated with this payment.
        attr_accessor :type

        def initialize(display_name: nil, type: nil)
          @display_name = display_name
          @type = type
        end
      end

      class UsBankAccount < ::Stripe::RequestParams
        # NACHA ACH return code for a failed US bank account payment.
        attr_accessor :return_code

        def initialize(return_code: nil)
          @return_code = return_code
        end
      end
      # The billing details associated with the method of payment.
      attr_accessor :billing_details
      # Information about the card payment method used to make this payment.
      attr_accessor :card
      # Information about the custom (user-defined) payment method used to make this payment.
      attr_accessor :custom
      # ID of the Stripe Payment Method used to make this payment.
      attr_accessor :payment_method
      # The type of the payment method details. An additional hash is included on the payment_method_details with a name matching this value. It contains additional information specific to the type.
      attr_accessor :type
      # Details about the US bank account payment method.
      attr_accessor :us_bank_account

      def initialize(
        billing_details: nil,
        card: nil,
        custom: nil,
        payment_method: nil,
        type: nil,
        us_bank_account: nil
      )
        @billing_details = billing_details
        @card = card
        @custom = custom
        @payment_method = payment_method
        @type = type
        @us_bank_account = us_bank_account
      end
    end

    class ProcessorDetails < ::Stripe::RequestParams
      class Custom < ::Stripe::RequestParams
        # An opaque string for manual reconciliation of this payment, for example a check number or a payment processor ID.
        attr_accessor :payment_reference

        def initialize(payment_reference: nil)
          @payment_reference = payment_reference
        end
      end
      # Information about the custom processor used to make this payment.
      attr_accessor :custom
      # The type of the processor details. An additional hash is included on processor_details with a name matching this value. It contains additional information specific to the processor.
      attr_accessor :type

      def initialize(custom: nil, type: nil)
        @custom = custom
        @type = type
      end
    end

    class ShippingDetails < ::Stripe::RequestParams
      class Address < ::Stripe::RequestParams
        # City, district, suburb, town, or village.
        attr_accessor :city
        # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
        attr_accessor :country
        # Address line 1, such as the street, PO Box, or company name.
        attr_accessor :line1
        # Address line 2, such as the apartment, suite, unit, or building.
        attr_accessor :line2
        # ZIP or postal code.
        attr_accessor :postal_code
        # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
        attr_accessor :state

        def initialize(
          city: nil,
          country: nil,
          line1: nil,
          line2: nil,
          postal_code: nil,
          state: nil
        )
          @city = city
          @country = country
          @line1 = line1
          @line2 = line2
          @postal_code = postal_code
          @state = state
        end
      end
      # The physical shipping address.
      attr_accessor :address
      # The shipping recipient's name.
      attr_accessor :name
      # The shipping recipient's phone number.
      attr_accessor :phone

      def initialize(address: nil, name: nil, phone: nil)
        @address = address
        @name = name
        @phone = phone
      end
    end
    # The amount you initially requested for this payment.
    attr_accessor :amount_requested
    # Information about the payment attempt cancelation.
    attr_accessor :canceled
    # Customer information for this payment.
    attr_accessor :customer_details
    # Indicates whether the customer was present in your checkout flow during this payment.
    attr_accessor :customer_presence
    # An arbitrary string attached to the object. Often useful for displaying to users.
    attr_accessor :description
    # Specifies which fields in the response should be expanded.
    attr_accessor :expand
    # Information about the payment attempt failure.
    attr_accessor :failed
    # Information about the payment attempt guarantee.
    attr_accessor :guaranteed
    # When the reported payment was initiated. Measured in seconds since the Unix epoch.
    attr_accessor :initiated_at
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Individual keys can be unset by posting an empty value to them. All keys can be unset by posting an empty value to `metadata`.
    attr_accessor :metadata
    # The outcome of the reported payment.
    attr_accessor :outcome
    # Information about the Payment Method debited for this payment.
    attr_accessor :payment_method_details
    # Processor information for this payment.
    attr_accessor :processor_details
    # Shipping information for this payment.
    attr_accessor :shipping_details

    def initialize(
      amount_requested: nil,
      canceled: nil,
      customer_details: nil,
      customer_presence: nil,
      description: nil,
      expand: nil,
      failed: nil,
      guaranteed: nil,
      initiated_at: nil,
      metadata: nil,
      outcome: nil,
      payment_method_details: nil,
      processor_details: nil,
      shipping_details: nil
    )
      @amount_requested = amount_requested
      @canceled = canceled
      @customer_details = customer_details
      @customer_presence = customer_presence
      @description = description
      @expand = expand
      @failed = failed
      @guaranteed = guaranteed
      @initiated_at = initiated_at
      @metadata = metadata
      @outcome = outcome
      @payment_method_details = payment_method_details
      @processor_details = processor_details
      @shipping_details = shipping_details
    end
  end
end
