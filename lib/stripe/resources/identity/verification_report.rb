# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Identity
    # A VerificationReport is the result of an attempt to collect and verify data from a user.
    # The collection of verification checks performed is determined from the `type` and `options`
    # parameters used. You can find the result of each verification check performed in the
    # appropriate sub-resource: `document`, `id_number`, `selfie`.
    #
    # Each VerificationReport contains a copy of any data collected by the user as well as
    # reference IDs which can be used to access collected images through the [FileUpload](https://docs.stripe.com/api/files)
    # API. To configure and create VerificationReports, use the
    # [VerificationSession](https://docs.stripe.com/api/identity/verification_sessions) API.
    #
    # Related guide: [Accessing verification results](https://docs.stripe.com/identity/verification-sessions#results).
    class VerificationReport < APIResource
      extend Stripe::APIOperations::List

      OBJECT_NAME = "identity.verification_report"
      def self.object_name
        "identity.verification_report"
      end

      class Document < ::Stripe::StripeObject
        class Address < ::Stripe::StripeObject
          # City, district, suburb, town, or village.
          attr_reader :city
          # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
          attr_reader :country
          # Address line 1, such as the street, PO Box, or company name.
          attr_reader :line1
          # Address line 2, such as the apartment, suite, unit, or building.
          attr_reader :line2
          # ZIP or postal code.
          attr_reader :postal_code
          # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
          attr_reader :state

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Dob < ::Stripe::StripeObject
          # Numerical day between 1 and 31.
          attr_reader :day
          # Numerical month between 1 and 12.
          attr_reader :month
          # The four-digit year.
          attr_reader :year

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Error < ::Stripe::StripeObject
          # A short machine-readable string giving the reason for the verification failure.
          attr_reader :code
          # A human-readable message giving the reason for the failure. These messages can be shown to your users.
          attr_reader :reason

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ExpirationDate < ::Stripe::StripeObject
          # Numerical day between 1 and 31.
          attr_reader :day
          # Numerical month between 1 and 12.
          attr_reader :month
          # The four-digit year.
          attr_reader :year

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class IssuedDate < ::Stripe::StripeObject
          # Numerical day between 1 and 31.
          attr_reader :day
          # Numerical month between 1 and 12.
          attr_reader :month
          # The four-digit year.
          attr_reader :year

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Address as it appears in the document.
        attr_reader :address
        # If document was not verified due to extracted data being on the blocklist, this is the token of the BlocklistEntry that blocked it
        attr_reader :blocked_by_entry
        # Date of birth as it appears in the document.
        attr_reader :dob
        # Details on the verification error. Present when status is `unverified`.
        attr_reader :error
        # Expiration date of the document.
        attr_reader :expiration_date
        # Array of [File](https://docs.stripe.com/api/files) ids containing images for this document.
        attr_reader :files
        # First name as it appears in the document.
        attr_reader :first_name
        # Issued date of the document.
        attr_reader :issued_date
        # Issuing country of the document.
        attr_reader :issuing_country
        # Last name as it appears in the document.
        attr_reader :last_name
        # Document ID number.
        attr_reader :number
        # Sex of the person in the document.
        attr_reader :sex
        # Status of this `document` check.
        attr_reader :status
        # Type of the document.
        attr_reader :type
        # Place of birth as it appears in the document.
        attr_reader :unparsed_place_of_birth
        # Sex as it appears in the document.
        attr_reader :unparsed_sex

        def self.inner_class_types
          @inner_class_types = {
            address: Address,
            dob: Dob,
            error: Error,
            expiration_date: ExpirationDate,
            issued_date: IssuedDate,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Email < ::Stripe::StripeObject
        class Error < ::Stripe::StripeObject
          # A short machine-readable string giving the reason for the verification failure.
          attr_reader :code
          # A human-readable message giving the reason for the failure. These messages can be shown to your users.
          attr_reader :reason

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Confidence that the provided address matches the email records.
        attr_reader :address_match_confidence
        # Two-letter country code of the email domain's country.
        attr_reader :domain_country
        # Email to be verified.
        attr_reader :email
        # Confidence that the email address exists.
        attr_reader :email_exists_confidence
        # Details on the verification error. Present when status is `unverified`.
        attr_reader :error
        # Confidence that the provided name matches the email records.
        attr_reader :name_match_confidence
        # The observed number of days the email domain has existed.
        attr_reader :observed_domain_tenure_days
        # The observed number of days the email address has existed.
        attr_reader :observed_email_tenure_days
        # Whether ownership of the email address has been verified.
        attr_reader :ownership_verified
        # Confidence that the provided phone matches the email records.
        attr_reader :phone_match_confidence
        # Status of this `email` check.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = { error: Error }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class IdNumber < ::Stripe::StripeObject
        class Dob < ::Stripe::StripeObject
          # Numerical day between 1 and 31.
          attr_reader :day
          # Numerical month between 1 and 12.
          attr_reader :month
          # The four-digit year.
          attr_reader :year

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Error < ::Stripe::StripeObject
          # A short machine-readable string giving the reason for the verification failure.
          attr_reader :code
          # A human-readable message giving the reason for the failure. These messages can be shown to your users.
          attr_reader :reason

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Date of birth.
        attr_reader :dob
        # Details on the verification error. Present when status is `unverified`.
        attr_reader :error
        # First name.
        attr_reader :first_name
        # ID number. When `id_number_type` is `us_ssn`, only the last 4 digits are present.
        attr_reader :id_number
        # Type of ID number.
        attr_reader :id_number_type
        # Last name.
        attr_reader :last_name
        # Status of this `id_number` check.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = { dob: Dob, error: Error }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Options < ::Stripe::StripeObject
        class Document < ::Stripe::StripeObject
          # Array of strings of allowed identity document types. If the provided identity document isn’t one of the allowed types, the verification check will fail with a document_type_not_allowed error code.
          attr_reader :allowed_types
          # Collect an ID number and perform an [ID number check](https://docs.stripe.com/identity/verification-checks?type=id-number) with the document’s extracted name and date of birth.
          attr_reader :require_id_number
          # Disable image uploads, identity document images have to be captured using the device’s camera.
          attr_reader :require_live_capture
          # Capture a face image and perform a [selfie check](https://docs.stripe.com/identity/verification-checks?type=selfie) comparing a photo ID and a picture of your user’s face. [Learn more](https://docs.stripe.com/identity/selfie).
          attr_reader :require_matching_selfie

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class IdNumber < ::Stripe::StripeObject
          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field document
        attr_reader :document
        # Attribute for field id_number
        attr_reader :id_number

        def self.inner_class_types
          @inner_class_types = { document: Document, id_number: IdNumber }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Phone < ::Stripe::StripeObject
        class Error < ::Stripe::StripeObject
          # A short machine-readable string giving the reason for the verification failure.
          attr_reader :code
          # A human-readable message giving the reason for the failure. These messages can be shown to your users.
          attr_reader :reason

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Confidence that the provided address matches the phone records.
        attr_reader :address_match_confidence
        # The phone carrier.
        attr_reader :carrier
        # Details on the verification error. Present when status is `unverified`.
        attr_reader :error
        # The type of phone line.
        attr_reader :line_type
        # Confidence that the provided name matches the phone records.
        attr_reader :name_match_confidence
        # The observed number of days the person has owned the phone number.
        attr_reader :observed_phone_tenure_days
        # Whether ownership of the phone number has been verified.
        attr_reader :ownership_verified
        # Phone to be verified.
        attr_reader :phone
        # Status of this `phone` check.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = { error: Error }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Selfie < ::Stripe::StripeObject
        class Error < ::Stripe::StripeObject
          # A short machine-readable string giving the reason for the verification failure.
          attr_reader :code
          # A human-readable message giving the reason for the failure. These messages can be shown to your users.
          attr_reader :reason

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # If selfie was not verified due to being on the blocklist, this is the token of the BlocklistEntry that blocked it
        attr_reader :blocked_by_entry
        # ID of the [File](https://docs.stripe.com/api/files) holding the image of the identity document used in this check.
        attr_reader :document
        # Details on the verification error. Present when status is `unverified`.
        attr_reader :error
        # ID of the [File](https://docs.stripe.com/api/files) holding the image of the selfie used in this check.
        attr_reader :selfie
        # Status of this `selfie` check.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = { error: Error }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Signals < ::Stripe::StripeObject
        class FraudulentDocument < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level.
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the document risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FraudulentEmail < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the email risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FraudulentPerson < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the fraudulent person risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FraudulentPhone < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the phone risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FraudulentSelfie < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level.
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the selfie risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class SuspiciousBehavior < ::Stripe::StripeObject
          class Indicator < ::Stripe::StripeObject
            # A brief explanation of how this indicator contributed to the risk level.
            attr_reader :explanation
            # The effect this indicator had on the overall risk level.
            attr_reader :impact
            # The name of the specific indicator used in the risk assessment.
            attr_reader :indicator

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Array of objects representing individual factors that contributed to the calculated risk level.
          attr_reader :indicators
          # Categorical assessment of the behavior risk.
          attr_reader :risk_level

          def self.inner_class_types
            @inner_class_types = { indicators: Indicator }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field fraudulent_document
        attr_reader :fraudulent_document
        # Attribute for field fraudulent_email
        attr_reader :fraudulent_email
        # Attribute for field fraudulent_person
        attr_reader :fraudulent_person
        # Attribute for field fraudulent_phone
        attr_reader :fraudulent_phone
        # Attribute for field fraudulent_selfie
        attr_reader :fraudulent_selfie
        # Attribute for field suspicious_behavior
        attr_reader :suspicious_behavior

        def self.inner_class_types
          @inner_class_types = {
            fraudulent_document: FraudulentDocument,
            fraudulent_email: FraudulentEmail,
            fraudulent_person: FraudulentPerson,
            fraudulent_phone: FraudulentPhone,
            fraudulent_selfie: FraudulentSelfie,
            suspicious_behavior: SuspiciousBehavior,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # A string to reference this user. This can be a customer ID, a session ID, or similar, and can be used to reconcile this verification with your internal systems.
      attr_reader :client_reference_id
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Result from a document check
      attr_reader :document
      # Result from a email check
      attr_reader :email
      # Unique identifier for the object.
      attr_reader :id
      # Result from an id_number check
      attr_reader :id_number
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Attribute for field options
      attr_reader :options
      # Result from a phone check
      attr_reader :phone
      # Result from a selfie check
      attr_reader :selfie
      # Attribute for field signals
      attr_reader :signals
      # Type of report.
      attr_reader :type
      # The configuration token of a verification flow from the dashboard.
      attr_reader :verification_flow
      # ID of the VerificationSession that created this report.
      attr_reader :verification_session

      # List all verification reports.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/identity/verification_reports",
          params: params,
          opts: opts
        )
      end

      def self.inner_class_types
        @inner_class_types = {
          document: Document,
          email: Email,
          id_number: IdNumber,
          options: Options,
          phone: Phone,
          selfie: Selfie,
          signals: Signals,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
