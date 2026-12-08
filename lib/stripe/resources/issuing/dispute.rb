# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Issuing
    # As a [card issuer](https://docs.stripe.com/issuing), you can dispute transactions that the cardholder does not recognize, suspects to be fraudulent, or has other issues with.
    #
    # Related guide: [Issuing disputes](https://docs.stripe.com/issuing/purchases/disputes)
    class Dispute < APIResource
      extend Stripe::APIOperations::Create
      extend Stripe::APIOperations::List
      include Stripe::APIOperations::Save

      OBJECT_NAME = "issuing.dispute"
      def self.object_name
        "issuing.dispute"
      end

      class CryptoTransaction < ::Stripe::StripeObject
        class CryptoTransactionConfirmed < ::Stripe::StripeObject
          class Fee < ::Stripe::StripeObject
            # The fee amount.
            attr_reader :amount
            # The fee currency.
            attr_reader :currency
            # The fee type.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the confirmed transaction.
          attr_reader :amount
          # The upcharged MCC amount, if one was applied.
          attr_reader :amount_mcc_upcharged
          # The blockchain network for the confirmed transaction.
          attr_reader :chain
          # When the transaction was confirmed onchain.
          attr_reader :confirmed_at
          # The currency of the crypto transaction amount.
          attr_reader :currency
          # Fees associated with the transaction.
          attr_reader :fees
          # The source wallet address for the transaction.
          attr_reader :from_address
          # Memo metadata attached to the transaction, if present.
          attr_reader :memo
          # The destination wallet address for the transaction.
          attr_reader :to_address
          # The blockchain transaction hash.
          attr_reader :transaction_hash

          def self.inner_class_types
            @inner_class_types = { fees: Fee }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class CryptoTransactionFailed < ::Stripe::StripeObject
          class Fee < ::Stripe::StripeObject
            # The fee amount.
            attr_reader :amount
            # The fee currency.
            attr_reader :currency
            # The fee type.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The crypto amount for the failed transaction.
          attr_reader :amount
          # The upcharged MCC amount, if one was applied.
          attr_reader :amount_mcc_upcharged
          # The blockchain network for the failed transaction.
          attr_reader :chain
          # The currency of the crypto transaction amount.
          attr_reader :currency
          # When the transaction failed.
          attr_reader :failed_at
          # The reason the transaction failed.
          attr_reader :failure_reason
          # Fees associated with the transaction.
          attr_reader :fees
          # The source wallet address for the attempted transaction.
          attr_reader :from_address
          # Memo metadata attached to the transaction, if present.
          attr_reader :memo
          # The destination wallet address for the attempted transaction when one exists.
          attr_reader :to_address
          # The blockchain transaction hash when one exists.
          attr_reader :transaction_hash

          def self.inner_class_types
            @inner_class_types = { fees: Fee }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The confirmed crypto transaction details when `type` is `crypto_transaction_confirmed`; otherwise null.
        attr_reader :crypto_transaction_confirmed
        # The failed crypto transaction details when `type` is `crypto_transaction_failed`; otherwise null.
        attr_reader :crypto_transaction_failed
        # The crypto transaction variant for this array entry.
        attr_reader :type

        def self.inner_class_types
          @inner_class_types = {
            crypto_transaction_confirmed: CryptoTransactionConfirmed,
            crypto_transaction_failed: CryptoTransactionFailed,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Evidence < ::Stripe::StripeObject
        class Canceled < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Date when order was canceled.
          attr_reader :canceled_at
          # Whether the cardholder was provided with a cancellation policy.
          attr_reader :cancellation_policy_provided
          # Reason for canceling the order.
          attr_reader :cancellation_reason
          # Date when the cardholder expected to receive the product.
          attr_reader :expected_at
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Description of the merchandise or service that was purchased.
          attr_reader :product_description
          # Whether the product was a merchandise or service.
          attr_reader :product_type
          # Result of cardholder's attempt to return the product.
          attr_reader :return_status
          # Date when the product was returned or attempted to be returned.
          attr_reader :returned_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Duplicate < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Copy of the card statement showing that the product had already been paid for.
          attr_reader :card_statement
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Copy of the receipt showing that the product had been paid for in cash.
          attr_reader :cash_receipt
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Image of the front and back of the check that was used to pay for the product.
          attr_reader :check_image
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Transaction (e.g., ipi_...) that the disputed transaction is a duplicate of. Of the two or more transactions that are copies of each other, this is original undisputed one.
          attr_reader :original_transaction

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Fraudulent < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class MerchandiseNotAsDescribed < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Date when the product was received.
          attr_reader :received_at
          # Description of the cardholder's attempt to return the product.
          attr_reader :return_description
          # Result of cardholder's attempt to return the product.
          attr_reader :return_status
          # Date when the product was returned or attempted to be returned.
          attr_reader :returned_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class NoValidAuthorization < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class NotReceived < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Date when the cardholder expected to receive the product.
          attr_reader :expected_at
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Description of the merchandise or service that was purchased.
          attr_reader :product_description
          # Whether the product was a merchandise or service.
          attr_reader :product_type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Other < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Description of the merchandise or service that was purchased.
          attr_reader :product_description
          # Whether the product was a merchandise or service.
          attr_reader :product_type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class ServiceNotAsDescribed < ::Stripe::StripeObject
          # (ID of a [file upload](https://stripe.com/docs/guides/file-upload)) Additional documentation supporting the dispute.
          attr_reader :additional_documentation
          # Date when order was canceled.
          attr_reader :canceled_at
          # Reason for canceling the order.
          attr_reader :cancellation_reason
          # Explanation of why the cardholder is disputing this transaction.
          attr_reader :explanation
          # Date when the product was received.
          attr_reader :received_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field canceled
        attr_reader :canceled
        # Attribute for field duplicate
        attr_reader :duplicate
        # Attribute for field fraudulent
        attr_reader :fraudulent
        # Attribute for field merchandise_not_as_described
        attr_reader :merchandise_not_as_described
        # Attribute for field no_valid_authorization
        attr_reader :no_valid_authorization
        # Attribute for field not_received
        attr_reader :not_received
        # Attribute for field other
        attr_reader :other
        # The reason for filing the dispute. Its value will match the field containing the evidence.
        attr_reader :reason
        # Attribute for field service_not_as_described
        attr_reader :service_not_as_described

        def self.inner_class_types
          @inner_class_types = {
            canceled: Canceled,
            duplicate: Duplicate,
            fraudulent: Fraudulent,
            merchandise_not_as_described: MerchandiseNotAsDescribed,
            no_valid_authorization: NoValidAuthorization,
            not_received: NotReceived,
            other: Other,
            service_not_as_described: ServiceNotAsDescribed,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class NetworkLifecycle < ::Stripe::StripeObject
        class DisputeResponse < ::Stripe::StripeObject
          # Error message if processing the acquiring merchant's initial dispute response failed.
          attr_reader :error
          # Array of [File](https://docs.stripe.com/api/files) ids containing evidence the acquiring merchant provided in support of their initial dispute response.
          attr_reader :merchant_evidence_files

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class PreArbitrationResponse < ::Stripe::StripeObject
          # Error message if processing the acquiring merchant's pre-arbitration response failed.
          attr_reader :error
          # Array of [File](https://docs.stripe.com/api/files) ids containing evidence the acquiring merchant provided with their pre-arbitration response.
          attr_reader :merchant_evidence_files

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class PreArbitrationSubmission < ::Stripe::StripeObject
          # Error message if processing the acquiring merchant's pre-arbitration submission failed.
          attr_reader :error
          # Array of [File](https://docs.stripe.com/api/files) ids containing evidence the acquiring merchant provided with their pre-arbitration submission.
          attr_reader :merchant_evidence_files

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Information related to the acquiring merchant's initial response to this dispute.
        attr_reader :dispute_response
        # Information related to the acquiring merchant's pre-arbitration response for this dispute.
        attr_reader :pre_arbitration_response
        # Information related to the acquiring merchant's pre-arbitration submission for this dispute.
        attr_reader :pre_arbitration_submission

        def self.inner_class_types
          @inner_class_types = {
            dispute_response: DisputeResponse,
            pre_arbitration_response: PreArbitrationResponse,
            pre_arbitration_submission: PreArbitrationSubmission,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class ProvisionalCredit < ::Stripe::StripeObject
        # The time by which the platform must grant a provisional credit to the consumer.
        attr_reader :grant_deadline
        # The time at which the platform reported granting the provisional credit.
        attr_reader :granted_at
        # The earliest time after which the platform can revoke the provisional credit.
        attr_reader :revocable_after
        # The time at which the platform reported revoking the provisional credit.
        attr_reader :revoked_at
        # The status of the provisional credit obligation.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Redaction < ::Stripe::StripeObject
        # Indicates whether this object and its related objects have been redacted or not.
        attr_reader :status

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      class Treasury < ::Stripe::StripeObject
        # The Treasury [DebitReversal](https://docs.stripe.com/api/treasury/debit_reversals) representing this Issuing dispute
        attr_reader :debit_reversal
        # The Treasury [ReceivedDebit](https://docs.stripe.com/api/treasury/received_debits) that is being disputed.
        attr_reader :received_debit

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Disputed amount in the card's currency and in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal). Usually the amount of the `transaction`, but can differ (usually because of currency fluctuation).
      attr_reader :amount
      # List of balance transactions associated with the dispute.
      attr_reader :balance_transactions
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      attr_reader :created
      # Array of onchain crypto transactions linked to this resource.
      attr_reader :crypto_transactions
      # The currency the `transaction` was made in.
      attr_reader :currency
      # Attribute for field evidence
      attr_reader :evidence
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # The enum that describes the dispute loss outcome. If the dispute is not lost, this field will be absent. New enum values may be added in the future, so be sure to handle unknown values.
      attr_reader :loss_reason
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      attr_reader :metadata
      # Incoming information from the card network for this dispute. Includes the acquiring merchant's initial response, pre-arbitration submission, and pre-arbitration response to the dispute.
      attr_reader :network_lifecycle
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Provisional credit details for this dispute.
      attr_reader :provisional_credit
      # Redaction status of this dispute. If the dispute is not redacted, this field will be null.
      attr_reader :redaction
      # Current status of the dispute.
      attr_reader :status
      # The transaction being disputed.
      attr_reader :transaction
      # [Treasury](https://docs.stripe.com/api/treasury) details related to this dispute if it was created on a [FinancialAccount](https://docs.stripe.com/api/treasury/financial_accounts)
      attr_reader :treasury

      # Creates an Issuing Dispute object. Individual pieces of evidence within the evidence object are optional at this point. Stripe only validates that required evidence is present during submission. Refer to [Dispute reasons and evidence](https://docs.stripe.com/docs/issuing/purchases/disputes#dispute-reasons-and-evidence) for more details about evidence requirements.
      def self.create(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: "/v1/issuing/disputes",
          params: params,
          opts: opts
        )
      end

      # Returns a list of Issuing Dispute objects. The objects are sorted in descending order by creation date, with the most recently created object appearing first.
      def self.list(params = {}, opts = {})
        request_stripe_object(
          method: :get,
          path: "/v1/issuing/disputes",
          params: params,
          opts: opts
        )
      end

      # Submits an Issuing Dispute to the card network. Stripe validates that all evidence fields required for the dispute's reason are present. For more details, see [Dispute reasons and evidence](https://docs.stripe.com/docs/issuing/purchases/disputes#dispute-reasons-and-evidence).
      def submit(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/disputes/%<dispute>s/submit", { dispute: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Submits an Issuing Dispute to the card network. Stripe validates that all evidence fields required for the dispute's reason are present. For more details, see [Dispute reasons and evidence](https://docs.stripe.com/docs/issuing/purchases/disputes#dispute-reasons-and-evidence).
      def self.submit(dispute, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/disputes/%<dispute>s/submit", { dispute: CGI.escape(dispute) }),
          params: params,
          opts: opts
        )
      end

      # Updates the specified Issuing Dispute object by setting the values of the parameters passed. Any parameters not provided will be left unchanged. Properties on the evidence object can be unset by passing in an empty string.
      def self.update(dispute, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/issuing/disputes/%<dispute>s", { dispute: CGI.escape(dispute) }),
          params: params,
          opts: opts
        )
      end

      def test_helpers
        TestHelpers.new(self)
      end

      class TestHelpers < APIResourceTestHelpers
        RESOURCE_CLASS = Dispute
        def self.resource_class
          "Dispute"
        end

        # Test helper: closes an Issuing dispute in a sandbox as won or lost.
        def self.close(dispute, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/close", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: closes an Issuing dispute in a sandbox as won or lost.
        def close(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/close", { dispute: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: overrides the grant_deadline and revocable_after timestamps on an Issuing dispute's provisional credit in a sandbox, allowing tests to simulate timer-driven status transitions without waiting for real regulatory deadlines to pass.
        def self.provisional_credit(dispute, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/provisional_credit", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: overrides the grant_deadline and revocable_after timestamps on an Issuing dispute's provisional credit in a sandbox, allowing tests to simulate timer-driven status transitions without waiting for real regulatory deadlines to pass.
        def provisional_credit(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/provisional_credit", { dispute: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.dispute_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def self.simulate_network_lifecycle_dispute_response(dispute, params = {}, opts = {})
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_dispute_response", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.dispute_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def simulate_network_lifecycle_dispute_response(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_dispute_response", { dispute: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes in the collaboration flow.
        def self.simulate_network_lifecycle_pre_arbitration_response(
          dispute,
          params = {},
          opts = {}
        )
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_response", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_response on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes in the collaboration flow.
        def simulate_network_lifecycle_pre_arbitration_response(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_response", { dispute: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_submission on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def self.simulate_network_lifecycle_pre_arbitration_submission(
          dispute,
          params = {},
          opts = {}
        )
          request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_submission", { dispute: CGI.escape(dispute) }),
            params: params,
            opts: opts
          )
        end

        # Test helper: populates network_lifecycle.pre_arbitration_submission on a Visa Issuing Dispute in a sandbox using placeholder file tokens. Only supported for Visa disputes.
        def simulate_network_lifecycle_pre_arbitration_submission(params = {}, opts = {})
          @resource.request_stripe_object(
            method: :post,
            path: format("/v1/test_helpers/issuing/disputes/%<dispute>s/simulate_network_lifecycle_pre_arbitration_submission", { dispute: CGI.escape(@resource["id"]) }),
            params: params,
            opts: opts
          )
        end
      end

      def self.inner_class_types
        @inner_class_types = {
          crypto_transactions: CryptoTransaction,
          evidence: Evidence,
          network_lifecycle: NetworkLifecycle,
          provisional_credit: ProvisionalCredit,
          redaction: Redaction,
          treasury: Treasury,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end
    end
  end
end
