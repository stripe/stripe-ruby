<!--
THIS IS A GENERATED FILE. Any changes you make to it directly will be blown away.
Instead, edit a corresponding `.change.md` file and run `hark build`.
-->

# Changelog

## <a id="22-0-0"></a>22.0.0 - 2026-12-17
This release changes the pinned API version to `2026-12-16.endive`.

* Format request ID in `StripeError#to_s` as `[req_xxx]` <!-- .hark/changes/2026-11-18_markisaackogan_prefix-reqid-to-error-message.change.md -->

  `StripeError#to_s` now formats the request ID as `[req_xxx]` instead of `(Request req_xxx)`, e.g. `(Status 404) [req_xxx] message`.
* Decode V2 int64 strings in base 10 and encode Float decimals in fixed-point notation <!-- .hark/changes/2026-11-18_zacchua_v2-coercion-base10-fixed-point.change.md -->
  - `int64_string` response values are now always parsed as base 10. Previously, `"010"` decoded to `8` and `"0x1A"` decoded to `26`; now `"010"` decodes to `10` and radix prefixes raise `ArgumentError`.
  - A `Float` passed for a `decimal_string` request field is now sent in fixed-point notation. Previously, `0.00001` was sent as `"1.0e-05"` and `1e15` as `"1.0e+15"`; now they are sent as `"0.00001"` and `"1000000000000000.0"`.
* Reject request paths with a "." or ".." segment, such as an ID of ".", before sending the request <!-- .hark/changes/2026-11-20_zacchua_reject-dot-segments.change.md -->
* `Webhook.construct_event` and `StripeClient#parse_event_notification` now verify and parse a private copy of the payload <!-- .hark/changes/2026-11-24_jar_webhook-payload-snapshot.change.md -->

  This prevents external changes to the payload after calling these methods from affecting the parsed event or event notification.
* Preserve request state when restoring Stripe resources <!-- .hark/changes/2026-11-25_jar_preserve-resource-restore-state.change.md -->

  After you reattach an API key, individual resources restored from Marshal or YAML keep the original refresh parameters. YAML dumps also preserve the resource's account, context, and API mode. Re-fetch resources saved before this release so new dumps capture the missing state.
* `Source#detach` and `save` on singleton resources such as `BalanceSettings` use the resource's own client configuration <!-- .hark/changes/2026-11-30_jar_bound-requestor.change.md -->
* Keep credentials and callbacks out of event notification handler YAML dumps <!-- .hark/changes/2026-12-03_jar_omit-handler-secrets-from-yaml.change.md -->
  - YAML dumps contain only the registered event types.
  - Loading a handler from YAML raises an error.
  - Inspecting a webhook handler shows a masked signing secret such as `whsec_...abcd` or `[redacted]` if it doesn't recognize the signing secret format.
* Keep credentials out of Stripe SDK JSON output in Rails <!-- .hark/changes/2026-12-04_jar_redact-sdk-json.change.md -->

  ActiveSupport JSON output masks API keys and omits webhook signing secrets. Recognized API keys show only the prefix and last four characters.
* ⚠️ [#2054](https://github.com/stripe/stripe-ruby/pull/2054) `Webhook::Signature.verify_header` now rejects old webhooks by default <!-- .hark/changes/2026-12-04_xavdid_fix-verify-header-default-tolerance.change.md -->
  - Before, `Webhook::Signature.verify_header` had a default `tolerance` of `nil`, meaning the recency check was skipped. This is different from `Webhook.construct_event` and `StripeClient#parse_event_notification`, which use a 5 minute window by default.
  - `Webhook::Signature.verify_header` now uses the same 5 minute default `tolerance`.
  - If you verify old webhooks with `Webhook::Signature.verify_header`, see the [migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v22).
* Escape the customer and bank account IDs in `BankAccount.verify` so characters like `#`, `?` and `/` cannot change the request path <!-- .hark/changes/2026-12-16_zacchua_escape-bank-account-verify-ids.change.md -->
* [#2061](https://github.com/stripe/stripe-ruby/pull/2061) Update generated code <!-- .hark/changes/2026-12-17_stripe-openapi_3d258408.change.md -->
  * Add support for new resources `Terminal::DeployPlan`, `Terminal::DeviceAssetVersion`, `Terminal::DeviceAsset`, `Terminal::DeviceDeployGroup`, `V2::Signals::AccountActivity`, `V2::Signals::AccountEvaluation`, and `V2::Signals::AccountSignal`
  * Add support for `activate`, `advance`, `create`, `list`, `pause`, and `retrieve` methods on resource `Terminal::DeployPlan`
  * Add support for `archive`, `create`, `list`, `retrieve`, `unarchive`, and `update` methods on resource `Terminal::DeviceAssetVersion`
  * Add support for `archive`, `create`, `list`, `retrieve`, and `unarchive` methods on resource `Terminal::DeviceAsset`
  * Add support for `create`, `delete`, `list`, `retrieve`, and `update` methods on resource `Terminal::DeviceDeployGroup`
  * Add support for `list` and `retrieve` methods on resource `V2::Signals::AccountSignal`
  * Add support for `create` and `retrieve` methods on resource `V2::Signals::AccountEvaluation`
  * Add support for `create`, `delete`, and `retrieve` methods on resource `V2::Signals::AccountActivity`
  * Add support for `reject` and `unreject` methods on resource `V2::Core::Account`
  * Add support for `collection_threshold` on `Reserve::Plan`
  * Add support for `vipps_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `proof_of_registration` on `AccountCreateParams::Document`
  * Add support for `settlement_currencies` on `BalanceSettings::Payment` and `BalanceSettingsUpdateParams::Payment`
  * Add support for `default_settlement_currency` on `BalanceSettings::Payment`
  * Add support for `browser_binding` on `BillingPortal::Configuration::Feature`, `BillingPortal::ConfigurationCreateParams::Feature`, and `BillingPortal::ConfigurationUpdateParams::Feature`
  * Add support for `wero` on `Charge::PaymentMethodDetail`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
  * Change `Charge::PaymentMethodDetail::Pix.bank_transaction_id`, `PaymentAttemptRecord::PaymentMethodDetail::Pix.bank_transaction_id`, and `PaymentRecord::PaymentMethodDetail::Pix.bank_transaction_id` to be required
  * Add support for `token` on `ConfirmationTokenCreateParams::PaymentMethodDatum::UsBankAccount`, `PaymentIntentConfirmParams::PaymentMethodDatum::UsBankAccount`, `PaymentIntentCreateParams::PaymentMethodDatum::UsBankAccount`, `PaymentIntentUpdateParams::PaymentMethodDatum::UsBankAccount`, `PaymentMethodCreateParams::UsBankAccount`, `SetupIntentConfirmParams::PaymentMethodDatum::UsBankAccount`, `SetupIntentCreateParams::PaymentMethodDatum::UsBankAccount`, `SetupIntentUpdateParams::PaymentMethodDatum::UsBankAccount`, and `Treasury::OutboundPaymentCreateParams::DestinationPaymentMethodDatum::UsBankAccount`
  * Add support for `appeal_method` on `Dispute::EvidenceDetail`
  * Add support for `dispute_id` on `Dispute::PaymentMethodDetail::Klarna`
  * Add support for `funding_source_group` on `PaymentAttemptRecord::PaymentMethodDetail::Card::Wallet::Link` and `PaymentRecord::PaymentMethodDetail::Card::Wallet::Link`
  * Add support for `funding_sources` on `PaymentAttemptRecord::PaymentMethodDetail::Link` and `PaymentRecord::PaymentMethodDetail::Link`
  * Add support for `is_free_trial` on `PaymentIntentConfirmParams::RadarOption` and `PaymentIntentCreateParams::RadarOption`
  * Change `PaymentIntent::NextAction::PixDisplayQrCode.data` to be required
  * Change `PaymentIntent::NextAction::PixDisplayQrCode.expires_at` to be required
  * Change `PaymentIntent::NextAction::PixDisplayQrCode.hosted_instructions_url` to be required
  * Change `PaymentIntent::NextAction::PixDisplayQrCode.image_url_png` to be required
  * Change `PaymentIntent::NextAction::PixDisplayQrCode.image_url_svg` to be required
  * Add support for `requested_signals` on `Radar::PaymentEvaluationCreateParams`
  * Add support for `additional_details` on `Radar::PaymentEvaluation`
  * Add support for `bot` and `card_testing` on `Radar::PaymentEvaluation::Signal`
  * Add support for `radar_options` on `SetupIntentConfirmParams` and `SetupIntentCreateParams`
  * Add support for `collection_details` on `Subscription`
  * Add support for `device_deploy_groups` on `Terminal::LocationUpdateParams` and `Terminal::Location`
  * Add support for `device_deploy_group` on `Terminal::LocationListParams`, `Terminal::ReaderListParams`, and `Terminal::Reader`
  * Add support for `device_deploy_group_details` on `Terminal::Location`
  * Add support for `deployment_details` on `Terminal::ReaderListParams` and `Terminal::Reader`
  * Add support for `last_reported_at` and `software` on `Terminal::Reader`
  * Add support for `rejection` on `V2::Core::Account`
  * Add support for `wero_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
  * Add support for `sepa_instant` on `V2::Core::Account::Configuration::Recipient::Capability::BankAccount`, `V2::Core::AccountCreateParams::Configuration::Recipient::Capability::BankAccount`, and `V2::Core::AccountUpdateParams::Configuration::Recipient::Capability::BankAccount`
  * Add support for `application_controller` on `V2::Core::Account::Default::Responsibility`
  * Add support for `metadata` on `V2::MoneyManagement::InboundTransferCreateParams` and `V2::MoneyManagement::InboundTransfer`
  * Add support for `failure_message` on `V2::MoneyManagement::PayoutIntent::NextAction::HandleFailure`
  * Add support for `card` on `V2::MoneyManagement::OutboundSetupIntentCreateParams::PayoutMethodDatum` and `V2::MoneyManagement::OutboundSetupIntentUpdateParams::PayoutMethodDatum`
  * Add support for `status` on `V2::Core::EventDestinationCreateParams`
  * Add support for event notifications `V1AccountBusinessTypeChangedEvent`, `V1AccountDetailsSubmittedEvent`, `V1AccountRequirementsChangedEvent`, and `V1AccountTosAcceptanceChangedEvent` with related object `Account`
  * Add support for event notifications `V1AccountExternalAccountDefaultForCurrencyChangedEvent`, `V1AccountExternalAccountErroredEvent`, `V1AccountExternalAccountPayoutMethodAddedEvent`, `V1AccountExternalAccountPayoutMethodRemovedEvent`, `V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent`, `V1AccountExternalAccountVerificationFailedEvent`, `V1CustomerSourceErroredEvent`, `V1CustomerSourceExpirationChangedEvent`, `V1CustomerSourceTokenizedAccountNumberDeactivatedEvent`, `V1CustomerSourceValidatedEvent`, `V1CustomerSourceVerificationFailedEvent`, `V1CustomerSourceVerifiedEvent`, `V1PaymentAttemptRecordEntryAnomalousGuaranteedEvent`, `V1PaymentAttemptRecordEntryAuthenticatedEvent`, `V1PaymentAttemptRecordEntryAuthorizedEvent`, `V1PaymentAttemptRecordEntryCanceledEvent`, `V1PaymentAttemptRecordEntryCaptureInitiatedEvent`, `V1PaymentAttemptRecordEntryCaptureSettledEvent`, `V1PaymentAttemptRecordEntryFailedEvent`, `V1PaymentAttemptRecordEntryGuaranteedEvent`, `V1PaymentAttemptRecordEntryInitiatedEvent`, `V1PaymentAttemptRecordEntryRefundFailedEvent`, `V1PaymentAttemptRecordEntryRefundInitiatedEvent`, `V1PaymentAttemptRecordEntryRefundedEvent`, `V1ReserveHoldReleaseScheduleChangedEvent`, `V1ReservePlanPercentChangedEvent`, `V1SourceMandateNotificationPendingEvent`, `V1SourceMandateNotificationSubmittedEvent`, `V1SourceTransactionFailedEvent`, `V1SourceTransactionPendingEvent`, and `V1SourceTransactionSucceededEvent`
  * Add support for event notifications `V1BillingCreditGrantExpiresAtChangedEvent` and `V1BillingCreditGrantVoidedEvent` with related object `Billing::CreditGrant`
  * Add support for event notifications `V1BillingPortalConfigurationDeactivatedEvent`, `V1BillingPortalConfigurationFeaturesChangedEvent`, and `V1BillingPortalConfigurationReactivatedEvent` with related object `BillingPortal::Configuration`
  * Add support for event notifications `V1CapabilityActiveEvent`, `V1CapabilityInactiveEvent`, `V1CapabilityRequirementsChangedEvent`, and `V1CapabilityUnrequestedEvent` with related object `Capability`
  * Add support for event notifications `V1ChargeBalanceTransactionCreatedEvent`, `V1ChargeDisputedEvent`, `V1ChargeFraudDetailsUpdatedEvent`, `V1ChargeReauthorizationFailedEvent`, and `V1ChargeReauthorizationSucceededEvent` with related object `Charge`
  * Add support for event notifications `V1ChargeDisputeAppealNeedsResponseEvent`, `V1ChargeDisputeAppealUnderReviewEvent`, `V1ChargeDisputeEnhancedEligibilityChangedEvent`, `V1ChargeDisputeEvidenceDueByChangedEvent`, `V1ChargeDisputeLostEvent`, `V1ChargeDisputeNeedsResponseEvent`, `V1ChargeDisputePreventedEvent`, `V1ChargeDisputeSmartDisputesAvailableEvent`, `V1ChargeDisputeSmartDisputesRequiresEvidenceEvent`, `V1ChargeDisputeSmartDisputesUnavailableEvent`, `V1ChargeDisputeUnderReviewEvent`, `V1ChargeDisputeWarningClosedEvent`, `V1ChargeDisputeWarningNeedsResponseEvent`, `V1ChargeDisputeWarningUnderReviewEvent`, and `V1ChargeDisputeWonEvent` with related object `Dispute`
  * Add support for event notification `V1CheckoutSessionCreatedEvent` with related object `Checkout::Session`
  * Add support for event notifications `V1CustomerAddressChangedEvent`, `V1CustomerDefaultSourceChangedEvent`, `V1CustomerDelinquentEvent`, `V1CustomerInvoiceSettingsChangedEvent`, `V1CustomerNoLongerDelinquentEvent`, `V1CustomerNoLongerTaxExemptEvent`, `V1CustomerTaxExemptEvent`, and `V1CustomerTaxExemptReverseEvent` with related object `Customer`
  * Add support for event notification `V1CustomerSubscriptionTrialEndChangedEvent` with related object `Subscription`
  * Add support for event notifications `V1CustomerTaxIdUnavailableEvent`, `V1CustomerTaxIdUnverifiedEvent`, and `V1CustomerTaxIdVerifiedEvent` with related object `TaxId`
  * Add support for event notifications `V1IssuingAuthorizationClosedEvent`, `V1IssuingAuthorizationExpiredEvent`, and `V1IssuingAuthorizationReversedEvent` with related object `Issuing::Authorization`
  * Add support for event notifications `V1IssuingCardActivatedEvent`, `V1IssuingCardCanceledEvent`, `V1IssuingCardCardDeliveredEvent`, `V1IssuingCardCardDeliveryFailedEvent`, `V1IssuingCardCardReturnedEvent`, `V1IssuingCardCardShippedEvent`, `V1IssuingCardDeactivatedEvent`, `V1IssuingCardOfflinePinActiveEvent`, `V1IssuingCardOfflinePinBlockedEvent`, `V1IssuingCardOfflinePinUpdatingEvent`, `V1IssuingCardOnlinePinActiveEvent`, `V1IssuingCardOnlinePinBlockedEvent`, and `V1IssuingCardReplacedEvent` with related object `Issuing::Card`
  * Add support for event notifications `V1IssuingCardholderActivatedEvent`, `V1IssuingCardholderBillingAddressChangedEvent`, `V1IssuingCardholderBlockedEvent`, `V1IssuingCardholderDeactivatedEvent`, `V1IssuingCardholderRequirementsChangedEvent`, and `V1IssuingCardholderSpendingControlsChangedEvent` with related object `Issuing::Cardholder`
  * Add support for event notifications `V1IssuingDisputeExpiredEvent`, `V1IssuingDisputeLostEvent`, and `V1IssuingDisputeWonEvent` with related object `Issuing::Dispute`
  * Add support for event notification `V1IssuingPersonalizationDesignCreatedEvent` with related object `Issuing::PersonalizationDesign`
  * Add support for event notifications `V1IssuingTokenActivatedEvent`, `V1IssuingTokenDeletedEvent`, `V1IssuingTokenMigratedEvent`, and `V1IssuingTokenSuspendedEvent` with related object `Issuing::Token`
  * Add support for event notification `V1IssuingTransactionDisputeLinkedEvent` with related object `Issuing::Transaction`
  * Add support for event notifications `V1MandateActiveEvent`, `V1MandateInactiveEvent`, and `V1MandatePendingEvent` with related object `Mandate`
  * Add support for event notifications `V1PaymentIntentRequiresCaptureEvent` and `V1PaymentIntentRequiresReauthorizationEvent` with related object `PaymentIntent`
  * Add support for event notifications `V1PaymentLinkActivatedEvent` and `V1PaymentLinkDeactivatedEvent` with related object `PaymentLink`
  * Add support for event notifications `V1PaymentMethodAllowRedisplayChangedEvent` and `V1PaymentMethodCreatedEvent` with related object `PaymentMethod`
  * Add support for event notification `V1PayoutInTransitEvent` with related object `Payout`
  * Add support for event notifications `V1PersonAddressChangedEvent`, `V1PersonIdNumberChangedEvent`, `V1PersonRelationshipChangedEvent`, and `V1PersonRequirementsChangedEvent` with related object `Person`
  * Add support for event notification `V1RadarEarlyFraudWarningActionableChangedEvent` with related object `Radar::EarlyFraudWarning`
  * Add support for event notifications `V1RefundCanceledEvent`, `V1RefundPendingEvent`, `V1RefundRequiresActionEvent`, and `V1RefundSucceededEvent` with related object `Refund`
  * Add support for event notification `V1ReportingReportTypeDataAvailableEvent` with related object `Reporting::ReportType`
  * Add support for event notification `V1ReviewApprovedEvent` with related object `Review`
  * Add support for event notifications `V1SetupIntentProcessingEvent`, `V1SetupIntentRequiresConfirmationEvent`, and `V1SetupIntentRequiresPaymentMethodEvent` with related object `SetupIntent`
  * Add support for event notifications `V1SourceConsumedEvent`, `V1SourceMandateRevokedEvent`, and `V1SourcePendingEvent` with related object `Source`
  * Add support for event notification `V1SubscriptionSchedulePhaseStartedEvent` with related object `SubscriptionSchedule`
  * Add support for event notifications `V1TaxSettingsActiveEvent` and `V1TaxSettingsPendingEvent` with related object `Tax::Settings`
  * Add support for event notifications `V1TaxRateActivatedEvent` and `V1TaxRateDeactivatedEvent` with related object `TaxRate`
  * Add support for event notifications `V1TreasuryReceivedDebitFailedEvent` and `V1TreasuryReceivedDebitSucceededEvent` with related object `Treasury::ReceivedDebit`
  * Add support for event notifications `V2CoreAccountConnectedEvent` and `V2CoreAccountDisconnectedEvent` with related object `V2::Core::Account`
  * Add support for event notification `V2SignalsAccountEvaluationCompleteEvent` with related object `V2::Signals::AccountEvaluation`
  * Add support for event notifications `V2SignalsAccountSignalFraudulentMerchantReadyEvent` and `V2SignalsAccountSignalFraudulentWebsiteReadyEvent` with related object `V2::Signals::AccountSignal`

## <a id="21-1-0"></a>21.1.0 - 2026-11-18
This release changes the pinned API version to `2026-11-18.endive`.

* Fixes ListObject#next_page/#previous_page and SearchResultObject#next_search_result_page using the global requestor instead of the client that retrieved the page <!-- .hark/changes/2026-11-06_jar_list-pagination-requestor.change.md -->
* Preserve resource authorization scope across Marshal round-trips and event-related requests <!-- .hark/changes/2026-11-09_jar_persist-stripe-context-on-opts.change.md -->

  Resources retain their account and context when restored from a new `Marshal.dump`, including resources fetched from thin event notifications. Restoring an unscoped resource clears the loading process's account and context defaults. Full events bind to their payload's context when constructed, so related-object requests and subsequent mutations use that scope.

  Resources copy account and context selectors so mutating caller-provided strings cannot change their retained scope.

  Existing Marshal cache entries continue to load using the legacy behavior. Their original scope may already be missing, so clear cached SDK objects and re-fetch them after upgrading to benefit from this fix. Caching resource IDs together with their explicit context and reconstructing them through a scoped client is also supported.
* Keep API keys out of the inspect output of clients and event notifications <!-- .hark/changes/2026-11-10_zacchua_redact-client-inspect.change.md -->

  `inspect` on `StripeClient`, `StripeConfiguration`, `APIRequestor`, event notification handlers, and `EventNotification` no longer includes API keys, webhook secrets, or proxy credentials, so passing these objects to `Logger`, `p`, or `pp` doesn't write credentials to logs.
* [#2026](https://github.com/stripe/stripe-ruby/pull/2026) Reuse connections across account and context scopes <!-- .hark/changes/2026-11-11_jar_reuse-connections-across-authorization-scopes.change.md -->

  Account and context selectors no longer create separate connection pools when other configuration matches. Requests retain their own authorization headers, while proxy, TLS, certificate, and timeout differences still select separate pools.
* [#2026](https://github.com/stripe/stripe-ruby/pull/2026) Support nested request blocks and track responses across requestors <!-- .hark/changes/2026-11-11_jar_track-nested-request-block-responses.change.md -->

  Request blocks return the last response produced in that block, including requests through another client or a resource bound to a different requestor. Nested blocks track their own responses, including when they use the same requestor. Request routing continues to use each resource or client’s configured credentials and scope.
* Keep API keys out of YAML dumps of clients and event notifications <!-- .hark/changes/2026-11-12_zacchua_omit-api-keys-from-client-yaml.change.md -->

  `YAML.dump` of an `EventNotification`, `StripeClient`, or `APIRequestor` no longer includes API keys or proxy credentials. A notification restored from YAML keeps its fields but has no client, so `fetch_event` and `fetch_related_object` raise `Stripe::AuthenticationError`. Parse the original payload with `StripeClient#parse_event_notification` to make requests.
* [#2024](https://github.com/stripe/stripe-ruby/pull/2024) Update generated code <!-- .hark/changes/2026-11-19_stripe-openapi_90abcc73.change.md -->
  * Add support for new resource `V2::Core::ClaimableSandbox`
  * Add support for `create`, `renew_onboarding_link`, and `retrieve` methods on resource `V2::Core::ClaimableSandbox`
  * Add support for `funding_sources` on `Charge::PaymentMethodDetail::Card::Wallet::Link` and `Charge::PaymentMethodDetail::Link`
  * Add support for `fingerprint` on `Charge::PaymentMethodDetail::Paypay`, `PaymentAttemptRecord::PaymentMethodDetail::Paypay`, and `PaymentRecord::PaymentMethodDetail::Paypay`
  * Add support for `address_collection_precision` on `Checkout::Session::AutomaticTax` and `Checkout::SessionCreateParams::AutomaticTax`
  * Change `Dispute::Evidence.appeal` to be required
  * Change `Issuing::Card::Shipping.delivered_at` to be required
  * Change `Issuing::Card::Shipping.shipped_at` to be required
  * Change `PaymentAttemptRecord::PaymentMethodDetail::Card.stored_credential_usage` and `PaymentRecord::PaymentMethodDetail::Card.stored_credential_usage` to be required
  * Add support for `car_rental_data` and `lodging_data` on `PaymentIntent::PaymentDetail`, `PaymentIntentCaptureParams::PaymentDetail`, `PaymentIntentConfirmParams::PaymentDetail`, `PaymentIntentCreateParams::PaymentDetail`, and `PaymentIntentUpdateParams::PaymentDetail`
  * Change type of `PaymentLinkCreateParams::PaymentIntentDatum.capture_method` from `enum('automatic'|'automatic_async'|'manual')` to `emptyable(enum('automatic'|'automatic_async'|'manual'))`
  * Add support for `capture_method` on `PaymentLinkUpdateParams::PaymentIntentDatum`
  * Add support for `loss_message` on `Product::MarketingFeature`, `ProductCreateParams::MarketingFeature`, and `ProductUpdateParams::MarketingFeature`
  * Add support for `application` on `Refund`
  * Add support for `bizum` and `upi` on `Refund::DestinationDetail`
  * Add support for `tax_invoice_month` on `Reporting::ReportRun::Parameter` and `Reporting::ReportRunCreateParams::Parameter`
  * Add support for `igic` on `Tax::Registration::CountryOption::E` and `Tax::RegistrationCreateParams::CountryOption::E`
  * Add support for `network_details` on `Treasury::InboundTransfer::FailureDetail`, `Treasury::InboundTransferFailParams::FailureDetail`, `Treasury::OutboundPayment::ReturnedDetail`, and `Treasury::OutboundTransfer::ReturnedDetail`
  * Add support for `failure_details` on `Treasury::InboundTransferReturnInboundTransferParams`
  * Add support for `account_dashboard` on `V2::Core::AccountLink::UseCase` and `V2::Core::AccountLinkCreateParams::UseCase`
  * Add support for `paypay_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::Account::Configuration::Merchant`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant`, `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant`
  * Add support for `billie_payments`, `mb_way_payments`, `nz_bank_account_becs_debit_payments`, and `pix_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
  * Add support for `additional_material` on `V2::Core::Account::Configuration::Merchant::KonbiniPayment`, `V2::Core::AccountCreateParams::Configuration::Merchant::KonbiniPayment`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::KonbiniPayment`
  * Add support for event notifications `V2CoreClaimableSandboxClaimedEvent`, `V2CoreClaimableSandboxCreatedEvent`, `V2CoreClaimableSandboxExpiredEvent`, `V2CoreClaimableSandboxExpiringEvent`, and `V2CoreClaimableSandboxUpdatedEvent` with related object `V2::Core::ClaimableSandbox`

## <a id="21-0-0"></a>21.0.0 - 2026-11-11
* Improve webhook signature verification error messages <!-- .hark/changes/2026-10-12_orrc_webhook-signature-diagnostics.change.md -->
  - When diagnostic metadata is present in the `Stripe-Signature` header, errors help identify an incorrect signing secret or altered request body.
* [#2011](https://github.com/stripe/stripe-ruby/pull/2011) Accept binary webhook payloads with non-ASCII characters <!-- .hark/changes/2026-10-28_zacchua_fix-binary-webhook-payloads.change.md -->
  - Parse UTF-8 webhook payloads tagged as binary in `construct_event_without_verification` and `parse_event_notification_without_verification`.
* ⚠️ Omit API keys from Marshal and YAML dumps of StripeObjects <!-- .hark/changes/2026-11-05_zacchua_omit-serialized-api-keys.change.md -->

  Marshal and YAML dumps of StripeObjects no longer preserve API keys. Before making requests through a restored object, call `reattach_api_key(api_key)`. This also reattaches API keys to nested objects.

  See the [v21 migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v21#api-keys-are-no-longer-preserved-in-marshal-and-yaml-dumps-of-stripeobjects) for details.
* [#2022](https://github.com/stripe/stripe-ruby/pull/2022) Fix stripe_account and stripe_context scoping on Event#fetch_related_object <!-- .hark/changes/2026-11-06_jar_fix-event-context-scoping.change.md -->

  When fetching a related object, directly-retrieved `Event` objects used the retaining client's own `stripe_context` rather than the event's `stripe_context`. `fetch_related_object` now routes through a requestor scoped to the event's context.  This mirrors how `EventNotification` scopes its client.

## <a id="20-1-0"></a>20.1.0 - 2026-10-29
This release changes the pinned API version to `2026-10-28.endive`.

* [#1990](https://github.com/stripe/stripe-ruby/pull/1990) Reject ASCII-whitespace-only webhook secrets <!-- .hark/changes/2026-10-02_zacchua_reject-blank-webhook-secrets.change.md -->
  - Reject webhook signing secrets made entirely of ASCII whitespace instead of using them as HMAC keys.
* [#1992](https://github.com/stripe/stripe-ruby/pull/1992) Add V2 condition to top of SingletonAPIResource self.resource_url <!-- .hark/changes/2026-10-06_jar_add-v2-condition-singleton-api-resource-resource-url.change.md -->
* [#1989](https://github.com/stripe/stripe-ruby/pull/1989) Add API v2 Search support <!-- .hark/changes/2026-10-08_jar_v2-search-support.change.md -->

  Adds `Stripe::V2::SearchResultObject` and support for auto pagination of search results.
* Preserve event context on fetched related objects <!-- .hark/changes/2026-10-27_zacchua_preserve-event-context.change.md -->
* [#2010](https://github.com/stripe/stripe-ruby/pull/2010) Update the bundled CA certificates <!-- .hark/changes/2026-10-27_zacchua_update-bundled-ca-certificates.change.md -->

  Remove compromised, expired, revoked, and distrusted certificates and add the current root certificates trusted by Stripe.
* [#2007](https://github.com/stripe/stripe-ruby/pull/2007) Update generated code <!-- .hark/changes/2026-10-29_stripe-openapi_ab21f184.change.md -->
  * Add support for new resources `V2::Core::Vault::GbBankAccount`, `V2::Core::Vault::UsBankAccount`, `V2::MoneyManagement::Adjustment`, `V2::MoneyManagement::FinancialAccount`, `V2::MoneyManagement::FinancialAddressCreditSimulation`, `V2::MoneyManagement::FinancialAddress`, `V2::MoneyManagement::InboundTransfer`, `V2::MoneyManagement::OutboundPayment`, `V2::MoneyManagement::OutboundSetupIntent`, `V2::MoneyManagement::PayoutIntent`, `V2::MoneyManagement::PayoutMethod`, `V2::MoneyManagement::PayoutMethodsBankAccountSpec`, `V2::MoneyManagement::ReceivedCredit`, `V2::MoneyManagement::RecipientVerification`, `V2::MoneyManagement::TransactionEntry`, and `V2::MoneyManagement::Transaction`
  * Add support for `acknowledge`, `create`, `recipient_verifications`, and `retrieve` methods on resource `V2::MoneyManagement::RecipientVerification`
  * Add support for `list` and `retrieve` methods on resources `V2::MoneyManagement::Adjustment`, `V2::MoneyManagement::ReceivedCredit`, and `V2::MoneyManagement::TransactionEntry`
  * Add support for `list`, `refresh_regulatory_receipt`, `retrieve`, and `update` methods on resource `V2::MoneyManagement::Transaction`
  * Add support for `credit` method on resource `V2::MoneyManagement::FinancialAddressCreditSimulation`
  * Add support for `retrieve` method on resource `V2::MoneyManagement::PayoutMethodsBankAccountSpec`
  * Add support for `archive`, `list`, `retrieve`, and `unarchive` methods on resource `V2::MoneyManagement::PayoutMethod`
  * Add support for `cancel`, `confirm`, `create`, `list`, `refresh_fx_quote`, `refresh_recipient_verification`, `retrieve`, and `update` methods on resource `V2::MoneyManagement::PayoutIntent`
  * Add support for `cancel`, `create`, `list`, `retrieve`, and `update` methods on resource `V2::MoneyManagement::OutboundSetupIntent`
  * Add support for `cancel`, `create`, `list`, and `retrieve` methods on resource `V2::MoneyManagement::OutboundPayment`
  * Add support for `create`, `list`, and `retrieve` methods on resources `V2::MoneyManagement::FinancialAddress` and `V2::MoneyManagement::InboundTransfer`
  * Add support for `list`, `retrieve`, and `update` methods on resource `V2::MoneyManagement::FinancialAccount`
  * Add support for `archive`, `confirm_microdeposits`, `create`, `list`, `retrieve`, `send_microdeposits`, `unarchive`, and `update` methods on resource `V2::Core::Vault::UsBankAccount`
  * Add support for `archive`, `create`, `list`, `retrieve`, and `unarchive` methods on resource `V2::Core::Vault::GbBankAccount`
  * Add support for `reporting_chart`, `terminal_hardware_orders`, and `terminal_hardware_shop` on `AccountSession::Component` and `AccountSessionCreateParams::Component`
  * Add support for `wero_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `physical_address` on `Account::Company`, `AccountCreateParams::Company`, `AccountUpdateParams::Company`, and `TokenCreateParams::Account::Company`
  * Add support for `proof_of_business_presence` on `AccountCreateParams::Document` and `AccountUpdateParams::Document`
  * Add support for `subscription_pause` on `BillingPortal::Configuration::Feature`, `BillingPortal::ConfigurationCreateParams::Feature`, `BillingPortal::ConfigurationUpdateParams::Feature`, `BillingPortal::Session::Flow`, and `BillingPortal::SessionCreateParams::FlowDatum`
  * Add support for `after_expiration` on `BillingPortal::SessionCreateParams` and `BillingPortal::Session`
  * Add support for `setup_credential_usage` on `Charge::PaymentMethodDetail::Card`, `PaymentIntent::PaymentMethodOption::Card`, `PaymentIntentConfirmParams::PaymentMethodOption::Card`, `PaymentIntentCreateParams::PaymentMethodOption::Card`, `PaymentIntentUpdateParams::PaymentMethodOption::Card`, `SetupIntent::PaymentMethodOption::Card`, `SetupIntentConfirmParams::PaymentMethodOption::Card`, `SetupIntentCreateParams::PaymentMethodOption::Card`, and `SetupIntentUpdateParams::PaymentMethodOption::Card`
  * Add support for `stored_credential_usage` on `Charge::PaymentMethodDetail::Card`, `PaymentAttemptRecord::PaymentMethodDetail::Card`, `PaymentIntent::PaymentMethodOption::Card`, `PaymentIntentConfirmParams::PaymentMethodOption::Card`, `PaymentIntentCreateParams::PaymentMethodOption::Card`, `PaymentIntentUpdateParams::PaymentMethodOption::Card`, and `PaymentRecord::PaymentMethodDetail::Card`
  * Add support for `account_tax_ids`, `custom_fields`, `description`, and `footer` on `Checkout::SessionCreateParams::SubscriptionDatum::InvoiceSetting`, `PaymentLink::SubscriptionDatum::InvoiceSetting`, `PaymentLinkCreateParams::SubscriptionDatum::InvoiceSetting`, and `PaymentLinkUpdateParams::SubscriptionDatum::InvoiceSetting`
  * Add support for `payment_intent_data` on `Checkout::SessionUpdateParams`
  * Add support for `intended_submission_method` on `DisputeUpdateParams` and `Dispute`
  * Add support for `appeal` on `Dispute::Evidence` and `DisputeUpdateParams::Evidence`
  * Add support for `submission_method` on `Dispute::EvidenceDetail`
  * Add support for `pause_schedules` on `InvoiceCreatePreviewParams::ScheduleDetail`
  * Add support for `financial_account` on `Issuing::CardUpdateParams`
  * Add support for `delivered_at` and `shipped_at` on `Issuing::Card::Shipping`
  * Add support for `reference_status` and `reference` on `Refund::DestinationDetail::AfterpayClearpay`, `Refund::DestinationDetail::Klarna`, and `Refund::DestinationDetail::Paypal`
  * Change `SubscriptionSchedule.pause_schedules` to be required
  * Add support for `bw`, `ci`, `gh`, and `mu` on `Tax::Registration::CountryOption` and `Tax::RegistrationCreateParams::CountryOption`
  * Add support for `utility_users_tax` on `Tax::Registration::CountryOption::Me` and `Tax::RegistrationCreateParams::CountryOption::Me`
  * Add support for `reader_security` and `stripe_t600` on `Terminal::ConfigurationCreateParams`, `Terminal::ConfigurationUpdateParams`, and `Terminal::Configuration`
  * Add support for `bank_accounts` and `cards` on `V2::Core::Account::Configuration::Recipient::Capability`, `V2::Core::AccountCreateParams::Configuration::Recipient::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Recipient::Capability`
  * Add support for `payout_methods` on `V2::Core::Account::Default` and `V2::Core::AccountUpdateParams::Default`
  * Add support for `alternatives` on `V2::Core::Account::FutureRequirement` and `V2::Core::Account::Requirement`
  * Add support for `customer` and `subscription` on `EventsV1InvoiceUpcomingEvent`
  * Add support for event notifications `V1CustomerDiscountSourceChangedEvent`, `V1EntitlementsActiveEntitlementSummaryEntitlementAddedEvent`, and `V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEvent`
  * Add support for event notifications `V1CustomerSubscriptionActiveEvent`, `V1CustomerSubscriptionCancelAtChangedEvent`, `V1CustomerSubscriptionDefaultPaymentMethodChangedEvent`, `V1CustomerSubscriptionIncompleteEvent`, `V1CustomerSubscriptionIncompleteExpiredEvent`, `V1CustomerSubscriptionItemAddedEvent`, `V1CustomerSubscriptionItemPriceChangedEvent`, `V1CustomerSubscriptionItemQuantityChangedEvent`, `V1CustomerSubscriptionItemRemovedEvent`, `V1CustomerSubscriptionItemTaxRatesChangedEvent`, `V1CustomerSubscriptionPastDueEvent`, `V1CustomerSubscriptionTrialingEvent`, and `V1CustomerSubscriptionUnpaidEvent` with related object `Subscription`
  * Add support for event notifications `V1FinancialConnectionsAccountBalanceRefreshFailedEvent`, `V1FinancialConnectionsAccountBalanceRefreshSucceededEvent`, `V1FinancialConnectionsAccountInferredBalancesRefreshFailedEvent`, `V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEvent`, `V1FinancialConnectionsAccountOwnershipRefreshFailedEvent`, `V1FinancialConnectionsAccountOwnershipRefreshSucceededEvent`, `V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEvent`, `V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEvent`, `V1FinancialConnectionsAccountTransactionsRefreshFailedEvent`, and `V1FinancialConnectionsAccountTransactionsRefreshSucceededEvent` with related object `FinancialConnections::Account`
  * Add support for event notifications `V1InvoiceDiscountAddedEvent`, `V1InvoiceDiscountRemovedEvent`, `V1InvoiceLineItemAddedEvent`, `V1InvoiceLineItemPricingChangedEvent`, `V1InvoiceLineItemQuantityChangedEvent`, and `V1InvoiceLineItemRemovedEvent` with related object `Invoice`
  * Add support for event notifications `V1InvoicePaymentCanceledEvent` and `V1InvoicePaymentOpenEvent` with related object `InvoicePayment`
  * Add support for event notifications `V1InvoiceitemAmountChangedEvent`, `V1InvoiceitemDiscountAddedEvent`, and `V1InvoiceitemDiscountRemovedEvent` with related object `InvoiceItem`
  * Add support for event notifications `V1PriceActivatedEvent`, `V1PriceDeactivatedEvent`, `V1PriceLookupKeyChangedEvent`, and `V1PriceTaxBehaviorChangedEvent` with related object `Price`
  * Add support for event notifications `V1ProductActivatedEvent`, `V1ProductDeactivatedEvent`, `V1ProductDefaultPriceChangedEvent`, and `V1ProductTaxCodeChangedEvent` with related object `Product`
  * Add support for event notification `V1PromotionCodeFullyRedeemedEvent` with related object `PromotionCode`
  * Add support for event notifications `V1SubscriptionSchedulePhaseAddedEvent`, `V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEvent`, `V1SubscriptionSchedulePhaseEndDateChangedEvent`, `V1SubscriptionSchedulePhaseRemovedEvent`, and `V1SubscriptionSchedulePhaseTrialEndChangedEvent` with related object `SubscriptionSchedule`
  * Add support for event notification `V2MoneyManagementAdjustmentCreatedEvent` with related object `V2::MoneyManagement::Adjustment`
  * Add support for event notifications `V2MoneyManagementFinancialAccountCreatedEvent` and `V2MoneyManagementFinancialAccountUpdatedEvent` with related object `V2::MoneyManagement::FinancialAccount`
  * Add support for event notifications `V2MoneyManagementFinancialAddressActivatedEvent` and `V2MoneyManagementFinancialAddressFailedEvent` with related object `V2::MoneyManagement::FinancialAddress`
  * Add support for event notifications `V2MoneyManagementInboundTransferAvailableEvent`, `V2MoneyManagementInboundTransferBankDebitFailedEvent`, `V2MoneyManagementInboundTransferBankDebitProcessingEvent`, `V2MoneyManagementInboundTransferBankDebitQueuedEvent`, `V2MoneyManagementInboundTransferBankDebitReturnedEvent`, and `V2MoneyManagementInboundTransferBankDebitSucceededEvent` with related object `V2::MoneyManagement::InboundTransfer`
  * Add support for event notifications `V2MoneyManagementOutboundPaymentCanceledEvent`, `V2MoneyManagementOutboundPaymentCreatedEvent`, `V2MoneyManagementOutboundPaymentFailedEvent`, `V2MoneyManagementOutboundPaymentPostedEvent`, `V2MoneyManagementOutboundPaymentReturnedEvent`, `V2MoneyManagementOutboundPaymentUnderReviewEvent`, and `V2MoneyManagementOutboundPaymentUpdatedEvent` with related object `V2::MoneyManagement::OutboundPayment`
  * Add support for event notifications `V2MoneyManagementPayoutIntentCanceledEvent`, `V2MoneyManagementPayoutIntentCreatedEvent`, `V2MoneyManagementPayoutIntentPendingEvent`, `V2MoneyManagementPayoutIntentPostedEvent`, `V2MoneyManagementPayoutIntentProcessingEvent`, `V2MoneyManagementPayoutIntentRequiresActionEvent`, and `V2MoneyManagementPayoutIntentUpdatedEvent` with related object `V2::MoneyManagement::PayoutIntent`
  * Add support for event notifications `V2MoneyManagementPayoutMethodCreatedEvent` and `V2MoneyManagementPayoutMethodUpdatedEvent` with related object `V2::MoneyManagement::PayoutMethod`
  * Add support for event notifications `V2MoneyManagementReceivedCreditAvailableEvent`, `V2MoneyManagementReceivedCreditFailedEvent`, `V2MoneyManagementReceivedCreditReturnedEvent`, and `V2MoneyManagementReceivedCreditSucceededEvent` with related object `V2::MoneyManagement::ReceivedCredit`
  * Add support for event notifications `V2MoneyManagementRecipientVerificationCreatedEvent` and `V2MoneyManagementRecipientVerificationUpdatedEvent` with related object `V2::MoneyManagement::RecipientVerification`
  * Add support for event notifications `V2MoneyManagementTransactionCreatedEvent` and `V2MoneyManagementTransactionUpdatedEvent` with related object `V2::MoneyManagement::Transaction`
  * Add support for error types `AlreadyCanceledError`, `BlockedByStripeError`, `CannotProceedError`, `CapabilityNotEnabledError`, `ControlledByAlternateResourceError`, `FeatureNotEnabledError`, `FinancialAccountNotOpenError`, `FxQuoteNeedsRefreshError`, `InsufficientFundsError`, `InvalidPaymentMethodError`, `InvalidPayoutMethodError`, `InvalidVaultedCredentialError`, `NotCancelableError`, `QuotaExceededError`, `RecipientNotNotifiableError`, `VerificationAttemptFailedError`, `VerificationExpiredError`, and `VerificationNotInitiatedError`

## <a id="20-0-0"></a>20.0.0 - 2026-09-30
This release changes the pinned API version to `2026-09-30.endive`.

* [#1964](https://github.com/stripe/stripe-ruby/pull/1964) Support `EventNotification`s with singleton related objects <!-- .hark/changes/2026-09-11_xavdid_singleton-related-object.change.md -->
* [#1968](https://github.com/stripe/stripe-ruby/pull/1968) Allow suppressing Stripe notices <!-- .hark/changes/2026-09-15_zacchua_add-stripe-suppress-notices.change.md -->

  Set the `STRIPE_SUPPRESS_NOTICES` environment variable to `true` to suppress Stripe notices in test and sandbox environments when not running under a detected AI agent. Notices remain enabled by default and continue to be shown to AI agents.
* [#1969](https://github.com/stripe/stripe-ruby/pull/1969) Fix account scoping for event notification handler callback clients <!-- .hark/changes/2026-09-16_zacchua_fix-event-handler-account-scoping.change.md -->
  - Fix callback clients to use the event's Stripe context and preserve the original client's non-account configuration.
  - Fix API errors when using an event notification handler with a client configured with a Stripe account.
* ⚠️ [#1971](https://github.com/stripe/stripe-ruby/pull/1971) Rename `Stripe::Reversal` to `Stripe::TransferReversal` <!-- .hark/changes/2026-09-17_zacchua_rename-reversal-transferreversal.change.md -->
  - Rename the `Stripe::Reversal` resource class to `Stripe::TransferReversal`. Update references and Sorbet type annotations to use `Stripe::TransferReversal`.
* ⚠️ Drop support for Ruby 2.7 <!-- .hark/changes/2026-09-25_unknown_drop-support-ruby-2-7.change.md -->
* ⚠️ [#1958](https://github.com/stripe/stripe-ruby/pull/1958) Update generated code <!-- .hark/changes/2026-09-30_stripe-openapi_6992ee55.change.md -->
  * Add support for new resources `Apps::Install`, `ProductCatalog::TrialOffer`, `Tax::Location`, and `ThreeDSecure::Authentication`
  * Add support for `create`, `list`, `retrieve`, `uninstall`, and `update` methods on resource `Apps::Install`
  * Add support for `create`, `list`, `retrieve`, and `update` methods on resource `ProductCatalog::TrialOffer`
  * Add support for `create`, `list`, and `retrieve` methods on resource `Tax::Location`
  * Add support for `cancel`, `create`, `list`, `retrieve`, and `submit` methods on resource `ThreeDSecure::Authentication`
  * Add support for `pause` method on resource `Subscription`
  * Add support for `performance_location` on `Tax::CalculationCreateParams::LineItem` and `Tax::CalculationLineItem`
  * Add support for `destination` on `Reserve::Hold`, `Reserve::Plan`, and `Reserve::Release`
  * Add support for `manual_release` on `Reserve::Plan`
  * Add support for `specified_commercial_transactions_act_url` on `Account::BusinessProfile`, `AccountCreateParams::BusinessProfile`, and `AccountUpdateParams::BusinessProfile`
  * Add support for `blik_recurring_payments` and `sequra_payments` on `Account::Capability`, `AccountCreateParams::Capability`, `AccountUpdateParams::Capability`, `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
  * Add support for `paypay_payments` on `Account::Capability`, `Account::Setting`, `AccountCreateParams::Capability`, `AccountCreateParams::Setting`, `AccountUpdateParams::Capability`, and `AccountUpdateParams::Setting`
  * Add support for `sepa_debit_payments` on `AccountCreateParams::Setting`, `V2::Core::AccountCreateParams::Configuration::Merchant`, and `V2::Core::AccountUpdateParams::Configuration::Merchant`
  * Add support for `paypay` on `Charge::PaymentMethodDetail`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
  * Add support for `sequra` on `Charge::PaymentMethodDetail`, `Checkout::Session::PaymentMethodOption`, `Checkout::SessionCreateParams::PaymentMethodOption`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
  * Add support for `electronic_commerce_indicator` on `Charge::PaymentMethodDetail::Card`
  * Change type of `Charge::PaymentMethodDetail::Card.mandate` from `string` to `expandable($Mandate)`
  * Add support for `allowed_payment_method_types` on `Checkout::SessionCreateParams` and `Checkout::Session`
  * ⚠️ Remove support for `payment_method_types` on `Checkout::SessionCreateParams`, `PaymentIntentConfirmParams`, `PaymentIntentCreateParams`, `PaymentIntentUpdateParams`, `SetupIntentCreateParams`, and `SetupIntentUpdateParams`
  * Add support for `tax_details` on `Checkout::SessionCreateParams::LineItem::PriceDatum::ProductDatum`, `Checkout::SessionUpdateParams::LineItem::PriceDatum::ProductDatum`, `InvoiceAddLinesParams::Line::PriceDatum::ProductDatum`, `InvoiceLineItemUpdateParams::PriceDatum::ProductDatum`, `InvoiceUpdateLinesParams::Line::PriceDatum::ProductDatum`, `PaymentLinkCreateParams::LineItem::PriceDatum::ProductDatum`, `PlanCreateParams::Product`, `PriceCreateParams::ProductDatum`, `ProductCreateParams`, `ProductUpdateParams`, and `Product`
  * Add support for `blik` on `Checkout::SessionCreateParams::PaymentMethodOption`, `Invoice::PaymentSetting::PaymentMethodOption`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption`, `Mandate::PaymentMethodDetail`, `SetupAttempt::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodOption`, `SetupIntentUpdateParams::PaymentMethodOption`, `Subscription::PaymentSetting::PaymentMethodOption`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption`
  * Change type of `Checkout::SessionCreateParams::PaymentMethodOption::Bancontact.setup_future_usage`, `PaymentIntentConfirmParams::PaymentMethodOption::Blik.setup_future_usage`, `PaymentIntentCreateParams::PaymentMethodOption::Blik.setup_future_usage`, and `PaymentIntentUpdateParams::PaymentMethodOption::Blik.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * ⚠️ Change type of `Checkout::Session::PaymentMethodOption::Bancontact.setup_future_usage` and `PaymentIntent::PaymentMethodOption::Blik.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * Add support for `country` on `FinancialConnections::SessionCreateParams::Filter`
  * ⚠️ Remove support for `countries` on `FinancialConnections::Session::Filter` and `FinancialConnections::SessionCreateParams::Filter`
  * Add support for `invoicing_rules` on `InvoiceItemUpdateParams` and `InvoiceItem`
  * Add support for `company_details` on `Invoice::PaymentSetting::PaymentMethodOption::Billie`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption::Billie`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption::Billie`, `PaymentIntent::PaymentMethodOption::Billie`, `PaymentIntentConfirmParams::PaymentMethodOption::Billie`, `PaymentIntentCreateParams::PaymentMethodOption::Billie`, `PaymentIntentUpdateParams::PaymentMethodOption::Billie`, `Subscription::PaymentSetting::PaymentMethodOption::Billie`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption::Billie`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption::Billie`
  * Add support for `reference` on `Invoice::PaymentSetting::PaymentMethodOption::Billie`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption::Billie`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption::Billie`, `PaymentIntent::PaymentMethodOption::Billie`, `PaymentIntentConfirmParams::PaymentMethodOption::Billie`, `PaymentIntentCreateParams::PaymentMethodOption::Billie`, and `PaymentIntentUpdateParams::PaymentMethodOption::Billie`
  * Add support for `pause` on `InvoiceCreatePreviewParams::SubscriptionDetail`
  * ⚠️ Change type of `InvoiceCreatePreviewParams::SubscriptionDetail.billing_cycle_anchor` from `enum('now'|'unchanged') | DateTime` to `billing_cycle_anchor_param`
  * Add support for `current_trial` on `InvoiceCreatePreviewParams::SubscriptionDetail::Item`, `SubscriptionCreateParams::Item`, `SubscriptionItemCreateParams`, `SubscriptionItemUpdateParams`, `SubscriptionItem`, and `SubscriptionUpdateParams::Item`
  * Add support for `status_details` on `Invoice` and `Subscription`
  * Add support for `india` on `Mandate::PaymentMethodDetail::Card`
  * Add support for `momo` on `PaymentAttemptRecord::PaymentMethodDetail` and `PaymentRecord::PaymentMethodDetail`
  * Add support for `link` on `PaymentAttemptRecord::PaymentMethodDetail::Card::Wallet` and `PaymentRecord::PaymentMethodDetail::Card::Wallet`
  * Add support for `funding_source_group` on `PaymentAttemptRecord::PaymentMethodDetail::Link` and `PaymentRecord::PaymentMethodDetail::Link`
  * Add support for `mandate_options` on `PaymentIntent::PaymentMethodOption::Blik`, `PaymentIntentConfirmParams::PaymentMethodOption::Blik`, `PaymentIntentCreateParams::PaymentMethodOption::Blik`, and `PaymentIntentUpdateParams::PaymentMethodOption::Blik`
  * Add support for `payment_record` on `PaymentIntent`
  * Add support for `expires_at` on `PaymentIntent::NextAction::SwishHandleRedirectOrDisplayQrCode::QrCode`
  * ⚠️ Remove support for `payto` on `PaymentMethodUpdateParams`
  * Add support for `canceled` on `PaymentRecordReportPaymentAttemptParams` and `PaymentRecordReportPaymentParams`
  * Add support for `early_fraud_warning` and `fraudulent_dispute` on `Radar::PaymentEvaluation::Signal`
  * ⚠️ Change type of `Radar::PaymentEvaluation::Signal::FraudulentPayment.score` from `number` to `nullable(number)`
  * Add support for `pause_schedules` on `SubscriptionScheduleCreateParams`, `SubscriptionScheduleUpdateParams`, and `SubscriptionSchedule`
  * ⚠️ Change type of `SubscriptionResumeParams.billing_cycle_anchor` and `SubscriptionUpdateParams.billing_cycle_anchor` from `enum('now'|'unchanged')` to `billing_cycle_anchor_param`
  * Add support for `billing_cycle_anchor` on `Subscription::TrialSetting::EndBehavior`, `SubscriptionCreateParams::TrialSetting::EndBehavior`, and `SubscriptionUpdateParams::TrialSetting::EndBehavior`
  * Change `SubscriptionCreateParams::TrialSetting::EndBehavior.missing_payment_method` and `SubscriptionUpdateParams::TrialSetting::EndBehavior.missing_payment_method` to be optional
  * Add support for `payment_behavior` on `SubscriptionResumeParams`
  * Add support for `cancel_at_period_end` on `Subscription::PendingUpdate`
  * ⚠️ Remove support for `igic` on `Tax::Registration::CountryOption::At`, `Tax::Registration::CountryOption::Be`, `Tax::Registration::CountryOption::Bg`, `Tax::Registration::CountryOption::Cy`, `Tax::Registration::CountryOption::Cz`, `Tax::Registration::CountryOption::De`, `Tax::Registration::CountryOption::Dk`, `Tax::Registration::CountryOption::E`, `Tax::Registration::CountryOption::Ee`, `Tax::Registration::CountryOption::Fi`, `Tax::Registration::CountryOption::Fr`, `Tax::Registration::CountryOption::Gr`, `Tax::Registration::CountryOption::Hr`, `Tax::Registration::CountryOption::Hu`, `Tax::Registration::CountryOption::Ie`, `Tax::Registration::CountryOption::It`, `Tax::Registration::CountryOption::Lt`, `Tax::Registration::CountryOption::Lu`, `Tax::Registration::CountryOption::Lv`, `Tax::Registration::CountryOption::Mt`, `Tax::Registration::CountryOption::Nl`, `Tax::Registration::CountryOption::Pl`, `Tax::Registration::CountryOption::Pt`, `Tax::Registration::CountryOption::Ro`, `Tax::Registration::CountryOption::Se`, `Tax::Registration::CountryOption::Si`, `Tax::Registration::CountryOption::Sk`, `Tax::RegistrationCreateParams::CountryOption::At`, `Tax::RegistrationCreateParams::CountryOption::Be`, `Tax::RegistrationCreateParams::CountryOption::Bg`, `Tax::RegistrationCreateParams::CountryOption::Cy`, `Tax::RegistrationCreateParams::CountryOption::Cz`, `Tax::RegistrationCreateParams::CountryOption::De`, `Tax::RegistrationCreateParams::CountryOption::Dk`, `Tax::RegistrationCreateParams::CountryOption::E`, `Tax::RegistrationCreateParams::CountryOption::Ee`, `Tax::RegistrationCreateParams::CountryOption::Fi`, `Tax::RegistrationCreateParams::CountryOption::Fr`, `Tax::RegistrationCreateParams::CountryOption::Gr`, `Tax::RegistrationCreateParams::CountryOption::Hr`, `Tax::RegistrationCreateParams::CountryOption::Hu`, `Tax::RegistrationCreateParams::CountryOption::Ie`, `Tax::RegistrationCreateParams::CountryOption::It`, `Tax::RegistrationCreateParams::CountryOption::Lt`, `Tax::RegistrationCreateParams::CountryOption::Lu`, `Tax::RegistrationCreateParams::CountryOption::Lv`, `Tax::RegistrationCreateParams::CountryOption::Mt`, `Tax::RegistrationCreateParams::CountryOption::Nl`, `Tax::RegistrationCreateParams::CountryOption::Pl`, `Tax::RegistrationCreateParams::CountryOption::Pt`, `Tax::RegistrationCreateParams::CountryOption::Ro`, `Tax::RegistrationCreateParams::CountryOption::Se`, `Tax::RegistrationCreateParams::CountryOption::Si`, and `Tax::RegistrationCreateParams::CountryOption::Sk`
  * Add support for `admissions_tax`, `attendance_tax`, `entertainment_tax`, `gross_receipts_tax`, `hospitality_tax`, `luxury_tax`, `resort_tax`, and `tourism_tax` on `Tax::Registration::CountryOption::Me` and `Tax::RegistrationCreateParams::CountryOption::Me`
  * Add support for `requirements` on `TaxCode`
  * ⚠️ Remove support for `configurations` on `V2::Core::AccountLink::UseCase::AccountOnboarding`, `V2::Core::AccountLink::UseCase::AccountUpdate`, `V2::Core::AccountLinkCreateParams::UseCase::AccountOnboarding`, and `V2::Core::AccountLinkCreateParams::UseCase::AccountUpdate`
  * Add support for `satispay_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
  * Add support for `snapshot_event` on `V2::Core::Event`
  * Add support for event notifications `V1AccountApplicationAuthorizedEvent`, `V1AccountApplicationDeauthorizedEvent`, `V1AccountExternalAccountCreatedEvent`, `V1AccountExternalAccountDeletedEvent`, `V1AccountExternalAccountUpdatedEvent`, `V1BillingPortalSessionCreatedEvent`, and `V1EntitlementsActiveEntitlementSummaryUpdatedEvent`
  * Add support for event notification `V1AccountUpdatedEvent` with related object `Account`
  * Add support for event notifications `V1ApplicationFeeCreatedEvent` and `V1ApplicationFeeRefundedEvent` with related object `ApplicationFee`
  * Add support for event notification `V1ApplicationFeeRefundUpdatedEvent` with related object `ApplicationFeeRefund`
  * Add support for event notification `V1BalanceAvailableEvent` with related object `Balance`
  * Add support for event notification `V1BalanceSettingsUpdatedEvent` with related object `BalanceSettings`
  * Add support for event notification `V1BillingAlertTriggeredEvent` with related object `Billing::Alert`
  * Add support for event notification `V1BillingCreditBalanceTransactionCreatedEvent` with related object `Billing::CreditBalanceTransaction`
  * Add support for event notifications `V1BillingCreditGrantCreatedEvent` and `V1BillingCreditGrantUpdatedEvent` with related object `Billing::CreditGrant`
  * Add support for event notifications `V1BillingMeterCreatedEvent`, `V1BillingMeterDeactivatedEvent`, `V1BillingMeterReactivatedEvent`, and `V1BillingMeterUpdatedEvent` with related object `Billing::Meter`
  * Add support for event notifications `V1BillingPortalConfigurationCreatedEvent` and `V1BillingPortalConfigurationUpdatedEvent` with related object `BillingPortal::Configuration`
  * Add support for event notification `V1CapabilityUpdatedEvent` with related object `Capability`
  * Add support for event notification `V1CashBalanceFundsAvailableEvent` with related object `CashBalance`
  * Add support for event notifications `V1ChargeCapturedEvent`, `V1ChargeExpiredEvent`, `V1ChargeFailedEvent`, `V1ChargePendingEvent`, `V1ChargeRefundedEvent`, `V1ChargeSucceededEvent`, and `V1ChargeUpdatedEvent` with related object `Charge`
  * Add support for event notifications `V1ChargeDisputeClosedEvent`, `V1ChargeDisputeCreatedEvent`, `V1ChargeDisputeFundsReinstatedEvent`, `V1ChargeDisputeFundsWithdrawnEvent`, and `V1ChargeDisputeUpdatedEvent` with related object `Dispute`
  * Add support for event notifications `V1ChargeRefundUpdatedEvent`, `V1RefundCreatedEvent`, `V1RefundFailedEvent`, and `V1RefundUpdatedEvent` with related object `Refund`
  * Add support for event notifications `V1CheckoutSessionAsyncPaymentFailedEvent`, `V1CheckoutSessionAsyncPaymentSucceededEvent`, `V1CheckoutSessionCompletedEvent`, and `V1CheckoutSessionExpiredEvent` with related object `Checkout::Session`
  * Add support for event notifications `V1ClimateOrderCanceledEvent`, `V1ClimateOrderCreatedEvent`, `V1ClimateOrderDelayedEvent`, `V1ClimateOrderDeliveredEvent`, and `V1ClimateOrderProductSubstitutedEvent` with related object `Climate::Order`
  * Add support for event notifications `V1ClimateProductCreatedEvent` and `V1ClimateProductPricingUpdatedEvent` with related object `Climate::Product`
  * Add support for event notifications `V1CouponCreatedEvent`, `V1CouponDeletedEvent`, and `V1CouponUpdatedEvent` with related object `Coupon`
  * Add support for event notifications `V1CreditNoteCreatedEvent`, `V1CreditNoteUpdatedEvent`, and `V1CreditNoteVoidedEvent` with related object `CreditNote`
  * Add support for event notifications `V1CustomerCreatedEvent`, `V1CustomerDeletedEvent`, and `V1CustomerUpdatedEvent` with related object `Customer`
  * Add support for event notifications `V1CustomerDiscountCreatedEvent`, `V1CustomerDiscountDeletedEvent`, and `V1CustomerDiscountUpdatedEvent` with related object `Discount`
  * Add support for event notifications `V1CustomerSubscriptionCreatedEvent`, `V1CustomerSubscriptionDeletedEvent`, `V1CustomerSubscriptionPausedEvent`, `V1CustomerSubscriptionPendingUpdateAppliedEvent`, `V1CustomerSubscriptionPendingUpdateExpiredEvent`, `V1CustomerSubscriptionResumedEvent`, `V1CustomerSubscriptionTrialWillEndEvent`, and `V1CustomerSubscriptionUpdatedEvent` with related object `Subscription`
  * Add support for event notifications `V1CustomerTaxIdCreatedEvent`, `V1CustomerTaxIdDeletedEvent`, and `V1CustomerTaxIdUpdatedEvent` with related object `TaxId`
  * Add support for event notification `V1CustomerCashBalanceTransactionCreatedEvent` with related object `CustomerCashBalanceTransaction`
  * Add support for event notification `V1FileCreatedEvent` with related object `File`
  * Add support for event notifications `V1FinancialConnectionsAccountAccountNumbersUpdatedEvent`, `V1FinancialConnectionsAccountCreatedEvent`, `V1FinancialConnectionsAccountDeactivatedEvent`, `V1FinancialConnectionsAccountDisconnectedEvent`, `V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEvent`, `V1FinancialConnectionsAccountReactivatedEvent`, `V1FinancialConnectionsAccountRefreshedBalanceEvent`, `V1FinancialConnectionsAccountRefreshedOwnershipEvent`, `V1FinancialConnectionsAccountRefreshedTransactionsEvent`, `V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEvent`, `V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEvent`, and `V1FinancialConnectionsAccountUpcomingDeactivationEvent` with related object `FinancialConnections::Account`
  * Add support for event notifications `V1IdentityVerificationSessionCanceledEvent`, `V1IdentityVerificationSessionCreatedEvent`, `V1IdentityVerificationSessionProcessingEvent`, `V1IdentityVerificationSessionRedactedEvent`, `V1IdentityVerificationSessionRequiresInputEvent`, and `V1IdentityVerificationSessionVerifiedEvent` with related object `Identity::VerificationSession`
  * Add support for event notifications `V1InvoiceCreatedEvent`, `V1InvoiceDeletedEvent`, `V1InvoiceFinalizationFailedEvent`, `V1InvoiceFinalizedEvent`, `V1InvoiceMarkedUncollectibleEvent`, `V1InvoiceOverdueEvent`, `V1InvoiceOverpaidEvent`, `V1InvoicePaidEvent`, `V1InvoicePaymentActionRequiredEvent`, `V1InvoicePaymentAttemptRequiredEvent`, `V1InvoicePaymentFailedEvent`, `V1InvoicePaymentSucceededEvent`, `V1InvoiceSentEvent`, `V1InvoiceUpcomingEvent`, `V1InvoiceUpdatedEvent`, `V1InvoiceVoidedEvent`, and `V1InvoiceWillBeDueEvent` with related object `Invoice`
  * Add support for event notification `V1InvoicePaymentPaidEvent` with related object `InvoicePayment`
  * Add support for event notifications `V1InvoiceitemCreatedEvent` and `V1InvoiceitemDeletedEvent` with related object `InvoiceItem`
  * Add support for event notifications `V1IssuingAuthorizationCreatedEvent`, `V1IssuingAuthorizationRequestEvent`, and `V1IssuingAuthorizationUpdatedEvent` with related object `Issuing::Authorization`
  * Add support for event notifications `V1IssuingCardCreatedEvent` and `V1IssuingCardUpdatedEvent` with related object `Issuing::Card`
  * Add support for event notifications `V1IssuingCardholderCreatedEvent` and `V1IssuingCardholderUpdatedEvent` with related object `Issuing::Cardholder`
  * Add support for event notifications `V1IssuingDisputeClosedEvent`, `V1IssuingDisputeCreatedEvent`, `V1IssuingDisputeFundsReinstatedEvent`, `V1IssuingDisputeFundsRescindedEvent`, `V1IssuingDisputeSubmittedEvent`, and `V1IssuingDisputeUpdatedEvent` with related object `Issuing::Dispute`
  * Add support for event notifications `V1IssuingPersonalizationDesignActivatedEvent`, `V1IssuingPersonalizationDesignDeactivatedEvent`, `V1IssuingPersonalizationDesignRejectedEvent`, and `V1IssuingPersonalizationDesignUpdatedEvent` with related object `Issuing::PersonalizationDesign`
  * Add support for event notifications `V1IssuingTokenCreatedEvent` and `V1IssuingTokenUpdatedEvent` with related object `Issuing::Token`
  * Add support for event notifications `V1IssuingTransactionCreatedEvent`, `V1IssuingTransactionPurchaseDetailsReceiptUpdatedEvent`, and `V1IssuingTransactionUpdatedEvent` with related object `Issuing::Transaction`
  * Add support for event notification `V1MandateUpdatedEvent` with related object `Mandate`
  * Add support for event notifications `V1PaymentIntentAmountCapturableUpdatedEvent`, `V1PaymentIntentCanceledEvent`, `V1PaymentIntentCreatedEvent`, `V1PaymentIntentPartiallyFundedEvent`, `V1PaymentIntentPaymentFailedEvent`, `V1PaymentIntentProcessingEvent`, `V1PaymentIntentRequiresActionEvent`, and `V1PaymentIntentSucceededEvent` with related object `PaymentIntent`
  * Add support for event notifications `V1PaymentLinkCreatedEvent` and `V1PaymentLinkUpdatedEvent` with related object `PaymentLink`
  * Add support for event notifications `V1PaymentMethodAttachedEvent`, `V1PaymentMethodAutomaticallyUpdatedEvent`, `V1PaymentMethodDetachedEvent`, and `V1PaymentMethodUpdatedEvent` with related object `PaymentMethod`
  * Add support for event notifications `V1PayoutCanceledEvent`, `V1PayoutCreatedEvent`, `V1PayoutFailedEvent`, `V1PayoutPaidEvent`, `V1PayoutReconciliationCompletedEvent`, and `V1PayoutUpdatedEvent` with related object `Payout`
  * Add support for event notifications `V1PersonCreatedEvent`, `V1PersonDeletedEvent`, and `V1PersonUpdatedEvent` with related object `Person`
  * Add support for event notifications `V1PlanCreatedEvent`, `V1PlanDeletedEvent`, and `V1PlanUpdatedEvent` with related object `Plan`
  * Add support for event notifications `V1PriceCreatedEvent`, `V1PriceDeletedEvent`, and `V1PriceUpdatedEvent` with related object `Price`
  * Add support for event notifications `V1ProductCreatedEvent`, `V1ProductDeletedEvent`, and `V1ProductUpdatedEvent` with related object `Product`
  * Add support for event notifications `V1PromotionCodeCreatedEvent` and `V1PromotionCodeUpdatedEvent` with related object `PromotionCode`
  * Add support for event notifications `V1QuoteAcceptedEvent`, `V1QuoteCanceledEvent`, `V1QuoteCreatedEvent`, and `V1QuoteFinalizedEvent` with related object `Quote`
  * Add support for event notifications `V1RadarEarlyFraudWarningCreatedEvent` and `V1RadarEarlyFraudWarningUpdatedEvent` with related object `Radar::EarlyFraudWarning`
  * Add support for event notifications `V1ReviewClosedEvent` and `V1ReviewOpenedEvent` with related object `Review`
  * Add support for event notifications `V1SetupIntentCanceledEvent`, `V1SetupIntentCreatedEvent`, `V1SetupIntentRequiresActionEvent`, `V1SetupIntentSetupFailedEvent`, and `V1SetupIntentSucceededEvent` with related object `SetupIntent`
  * Add support for event notification `V1SigmaScheduledQueryRunCreatedEvent` with related object `Sigma::ScheduledQueryRun`
  * Add support for event notifications `V1SourceCanceledEvent`, `V1SourceChargeableEvent`, `V1SourceFailedEvent`, and `V1SourceRefundAttributesRequiredEvent` with related object `Source`
  * Add support for event notifications `V1SubscriptionScheduleAbortedEvent`, `V1SubscriptionScheduleCanceledEvent`, `V1SubscriptionScheduleCompletedEvent`, `V1SubscriptionScheduleCreatedEvent`, `V1SubscriptionScheduleExpiringEvent`, `V1SubscriptionScheduleReleasedEvent`, and `V1SubscriptionScheduleUpdatedEvent` with related object `SubscriptionSchedule`
  * Add support for event notification `V1TaxSettingsUpdatedEvent` with related object `Tax::Settings`
  * Add support for event notifications `V1TaxRateCreatedEvent` and `V1TaxRateUpdatedEvent` with related object `TaxRate`
  * Add support for event notifications `V1TerminalReaderActionFailedEvent`, `V1TerminalReaderActionSucceededEvent`, and `V1TerminalReaderActionUpdatedEvent` with related object `Terminal::Reader`
  * Add support for event notifications `V1TestHelpersTestClockAdvancingEvent`, `V1TestHelpersTestClockCreatedEvent`, `V1TestHelpersTestClockDeletedEvent`, `V1TestHelpersTestClockInternalFailureEvent`, and `V1TestHelpersTestClockReadyEvent` with related object `TestHelpers::TestClock`
  * Add support for event notifications `V1TopupCanceledEvent`, `V1TopupCreatedEvent`, `V1TopupFailedEvent`, `V1TopupReversedEvent`, and `V1TopupSucceededEvent` with related object `Topup`
  * Add support for event notifications `V1TransferCreatedEvent`, `V1TransferReversedEvent`, and `V1TransferUpdatedEvent` with related object `Transfer`
* [#1982](https://github.com/stripe/stripe-ruby/pull/1982) Update generated code <!-- .hark/changes/2026-09-30_stripe-openapi_da6f3238.change.md -->
  * Release specs are identical.

## <a id="19-6-2"></a>19.6.2 - 2026-09-09
* [#1959](https://github.com/stripe/stripe-ruby/pull/1959) Fix `StripeContext` hash key behavior <!-- .hark/changes/2026-09-04_jar_fix-stripecontex-hash.change.md -->
  - Fixes `StripeContext` value hashing so equivalent contexts work interchangeably as `Hash` and `Set` keys.
* [#1962](https://github.com/stripe/stripe-ruby/pull/1962) Fix webhook tolerance reference <!-- .hark/changes/2026-09-09_xavdid_fix-webhook-tolerance.change.md -->
* [#1960](https://github.com/stripe/stripe-ruby/pull/1960) Validate that webhook secrets are non-empty <!-- .hark/changes/2026-09-09_xavdid_validate-webhook-secrets.change.md -->

## <a id="19-6-1"></a>19.6.1 - 2026-09-01
* [#1950](https://github.com/stripe/stripe-ruby/pull/1950) Harden API requestor code against malicious URLs <!-- .hark/changes/2026-08-31_xavdid_harden-api-requestor.change.md -->
* [#1956](https://github.com/stripe/stripe-ruby/pull/1956) Fix OAuth authorize response type defaulting <!-- .hark/changes/2026-09-01_jar_fix-oauth-authorize.change.md -->
  - Fixes `OAuthService#authorize_url` to default `response_type` to `code` without overwriting an explicit value.
* [#1955](https://github.com/stripe/stripe-ruby/pull/1955) Forward request options when fetching V2 list pages <!-- .hark/changes/2026-09-01_jar_forward-request-options.change.md -->
  - Fixes V2 `fetch_next_page` ignoring per-request API key and Stripe context overrides.

## <a id="19-6-0"></a>19.6.0 - 2026-08-26
This release changes the pinned API version to `2026-08-26.dahlia`.

* [#1926](https://github.com/stripe/stripe-ruby/pull/1926) Extract V2TypeCoercion module for bidirectional field encoding <!-- .hark/changes/2026-08-11_jar_extract-v2typecoerci-module.change.md -->
  - Fixes V2 `int64_string` response fields so they return `Integer` (to match the field's Sorbet type) instead of `String`
* [#1937](https://github.com/stripe/stripe-ruby/pull/1937) Add new `EventNotificationHandler` class for better thin event management <!-- .hark/changes/2026-08-19_xavdid_add-new-eventnotific.change.md -->
  - We've been putting a lot of time into rethinking the event handling experience in the SDKs. This new class is the culmination [of that effort](https://stripe.dev/blog/event-notification-handlers-thin-events).
  - They're designed for a tight coupling with both `StripeClient` and the fully-typed nature of [thin events](https://docs.stripe.com/event-destinations#thin-events). This delivers painless event destination upgrades, in-editor checks for common mistakes, and better code modularity.
  - Now that we've released [thin event notifications for v1 objects](https://docs.stripe.com/changelog#2026-08-26.dahlia), these new handlers are our recommended path for all integrations using thin event notifications.
  - See more detailed docs here: https://docs.stripe.com/webhooks/event-notification-handlers
* [#1923](https://github.com/stripe/stripe-ruby/pull/1923) Support discriminated unions in the V2 runtime <!-- .hark/changes/2026-08-25_jar_support-discriminate-unions.change.md -->
  - Adds support for discriminated union (polymorphic) parameters and response fields in the V2 runtime. 
  - Serializing a discriminated union parameter whose discriminator is missing, or not a String or Symbol, raises `ArgumentError` rather than sending the value uncoerced. Callers building a union parameter as a plain Hash must include the discriminator.
  - Adds `nullable` field encoding support, so `int64_string` and `decimal_string` fields wrapped in a nullable coerce correctly.
* ⚠️ [#1934](https://github.com/stripe/stripe-ruby/pull/1934) Update generated code <!-- .hark/changes/2026-08-26_xavdid_update-generated-code.change.md -->
  * Add support for new resource `Billing::FeedbackOption`
  * Add support for `create`, `deactivate`, `list`, `retrieve`, and `update` methods on resource `Billing::FeedbackOption`
  * Add support for `payment_method_settings` on `AccountSession::Component` and `AccountSessionCreateParams::Component`
  * Add support for `feedback_options` on `BillingPortal::Configuration::Feature::SubscriptionCancel::CancellationReason`, `BillingPortal::ConfigurationCreateParams::Feature::SubscriptionCancel::CancellationReason`, and `BillingPortal::ConfigurationUpdateParams::Feature::SubscriptionCancel::CancellationReason`
  * Add support for `customer_update` on `BillingPortal::Session::Flow`
  * Add support for `funding_source_group` on `Charge::PaymentMethodDetail::Card::Wallet::Link` and `Charge::PaymentMethodDetail::Link`
  * Add support for `funding_types_blocked` on `Checkout::Session::PaymentMethodOption::Card::Restriction` and `Checkout::SessionCreateParams::PaymentMethodOption::Card::Restriction`
  * Add support for `metadata` on `ConfirmationToken`
  * Add support for `active_entitlements` and `customer_portal` on `CustomerSession::Component` and `CustomerSessionCreateParams::Component`
  * Add support for `country` on `FinancialConnections::Session::Filter`
  * Add support for `frozen_fields` on `InvoiceItem`
  * Add support for `billie` on `Invoice::PaymentSetting::PaymentMethodOption`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption`, `Subscription::PaymentSetting::PaymentMethodOption`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption`
  * ⚠️ Remove support for `cryptogram` on `PaymentAttemptRecord::PaymentMethodDetail::Card::ThreeDSecure` and `PaymentRecord::PaymentMethodDetail::Card::ThreeDSecure`
  * Change `PaymentIntent.allowed_payment_method_types` and `SetupIntent.allowed_payment_method_types` to be required
  * Add support for `application_fee_amount`, `application_fee_percent`, `on_behalf_of`, and `transfer_data` on `PaymentLinkUpdateParams`
  * Add support for `feedback_option` on `Subscription::CancellationDetail`, `SubscriptionCancelParams::CancellationDetail`, and `SubscriptionUpdateParams::CancellationDetail`
  * Add support for `igic` on `Tax::Registration::CountryOption::At`, `Tax::Registration::CountryOption::Be`, `Tax::Registration::CountryOption::Bg`, `Tax::Registration::CountryOption::Cy`, `Tax::Registration::CountryOption::Cz`, `Tax::Registration::CountryOption::De`, `Tax::Registration::CountryOption::Dk`, `Tax::Registration::CountryOption::E`, `Tax::Registration::CountryOption::Ee`, `Tax::Registration::CountryOption::Fi`, `Tax::Registration::CountryOption::Fr`, `Tax::Registration::CountryOption::Gr`, `Tax::Registration::CountryOption::Hr`, `Tax::Registration::CountryOption::Hu`, `Tax::Registration::CountryOption::Ie`, `Tax::Registration::CountryOption::It`, `Tax::Registration::CountryOption::Lt`, `Tax::Registration::CountryOption::Lu`, `Tax::Registration::CountryOption::Lv`, `Tax::Registration::CountryOption::Mt`, `Tax::Registration::CountryOption::Nl`, `Tax::Registration::CountryOption::Pl`, `Tax::Registration::CountryOption::Pt`, `Tax::Registration::CountryOption::Ro`, `Tax::Registration::CountryOption::Se`, `Tax::Registration::CountryOption::Si`, `Tax::Registration::CountryOption::Sk`, `Tax::RegistrationCreateParams::CountryOption::At`, `Tax::RegistrationCreateParams::CountryOption::Be`, `Tax::RegistrationCreateParams::CountryOption::Bg`, `Tax::RegistrationCreateParams::CountryOption::Cy`, `Tax::RegistrationCreateParams::CountryOption::Cz`, `Tax::RegistrationCreateParams::CountryOption::De`, `Tax::RegistrationCreateParams::CountryOption::Dk`, `Tax::RegistrationCreateParams::CountryOption::E`, `Tax::RegistrationCreateParams::CountryOption::Ee`, `Tax::RegistrationCreateParams::CountryOption::Fi`, `Tax::RegistrationCreateParams::CountryOption::Fr`, `Tax::RegistrationCreateParams::CountryOption::Gr`, `Tax::RegistrationCreateParams::CountryOption::Hr`, `Tax::RegistrationCreateParams::CountryOption::Hu`, `Tax::RegistrationCreateParams::CountryOption::Ie`, `Tax::RegistrationCreateParams::CountryOption::It`, `Tax::RegistrationCreateParams::CountryOption::Lt`, `Tax::RegistrationCreateParams::CountryOption::Lu`, `Tax::RegistrationCreateParams::CountryOption::Lv`, `Tax::RegistrationCreateParams::CountryOption::Mt`, `Tax::RegistrationCreateParams::CountryOption::Nl`, `Tax::RegistrationCreateParams::CountryOption::Pl`, `Tax::RegistrationCreateParams::CountryOption::Pt`, `Tax::RegistrationCreateParams::CountryOption::Ro`, `Tax::RegistrationCreateParams::CountryOption::Se`, `Tax::RegistrationCreateParams::CountryOption::Si`, and `Tax::RegistrationCreateParams::CountryOption::Sk`

## <a id="19-5-0"></a>19.5.0 - 2026-08-10
* [#1924](https://github.com/stripe/stripe-ruby/pull/1924) Discard the connection when a request is interrupted <!-- .hark/changes/2026-08-05_zacchua_discard-connection-request.change.md -->
  - Fix connection reuse after a request is interrupted by a non-StandardError exception (e.g. from rack-timeout), which could cause subsequent requests to receive a previous request's response
* [#1918](https://github.com/stripe/stripe-ruby/pull/1918) add/adjust event parsing helpers <!-- .hark/changes/2026-08-07_xavdid_add-adjust-event.change.md -->
  - Added methods that return their respective `Event`/`EventNotification` class instances without verifying authenticity. Use them when you've previously verified an event (e.g. you verified, put the event in a queue, and are now processing). Supports events from [AWS EventBridge](https://docs.stripe.com/event-destinations/eventbridge) and [Azure Event Grid](https://docs.stripe.com/event-destinations/eventgrid) natively.
    - `Webhook#construct_event_without_verification(payload)`
    - `StripeClient#parse_event_notification_without_verification(payload)`
* [#1927](https://github.com/stripe/stripe-ruby/pull/1927) Surface `object` property on `EventNotification` <!-- .hark/changes/2026-08-07_xavdid_surface-object-property.change.md -->
* [#1932](https://github.com/stripe/stripe-ruby/pull/1932) Handle break in auto-paging blocks <!-- .hark/changes/2026-08-10_jar_handle-break-auto.change.md -->
  - Rescues `LocalJumpError` to prevent crash when calling `break` inside an `auto_paging_each`

## <a id="19-4-0"></a>19.4.0 - 2026-07-29
This release changes the pinned API version to `2026-07-29.dahlia`.

* [#1906](https://github.com/stripe/stripe-ruby/pull/1906) Adds `error_object.rbi` file, allowing users to get full typing for API Error Objects <!-- .hark/changes/2026-07-17_zacchua_adds-errorobject-rbi.change.md -->
* [#1913](https://github.com/stripe/stripe-ruby/pull/1913) Update generated code <!-- .hark/changes/2026-07-29_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `FinancialConnections::Authorization`
  * Add support for `unreject` method on resource `Account`
  * Add support for `list` method on resource `PaymentRecord`
  * Add support for `smart_disputes_management` on `AccountSession::Component::DisputesList::Feature`, `AccountSession::Component::Payment::Feature`, `AccountSession::Component::PaymentDetail::Feature`, `AccountSession::Component::PaymentDispute::Feature`, `AccountSessionCreateParams::Component::DisputesList::Feature`, `AccountSessionCreateParams::Component::Payment::Feature`, `AccountSessionCreateParams::Component::PaymentDetail::Feature`, and `AccountSessionCreateParams::Component::PaymentDispute::Feature`
  * Add support for `administrative_address` and `principal_place_of_business` on `Account::Company`, `AccountCreateParams::Company`, `AccountUpdateParams::Company`, and `TokenCreateParams::Account::Company`
  * Add support for `sepa_debit_payments` on `AccountUpdateParams::Setting`
  * Remove support for `proof_of_registration` on `AccountCreateParams::Document`.  This field was limited-use and is being deprecated.
  * Add support for `payouts_action` on `AccountRejectParams`
  * Remove support for `dynamic_tax_rates` on `Checkout::SessionCreateParams::LineItem`.  This field was limited-use and is being deprecated.
  * Add support for `setup_future_usage` on `Checkout::Session::PaymentMethodOption::Payco`, `Checkout::Session::PaymentMethodOption::SamsungPay`, `Checkout::SessionCreateParams::PaymentMethodOption::Payco`, `Checkout::SessionCreateParams::PaymentMethodOption::SamsungPay`, `PaymentIntent::PaymentMethodOption::Payco`, `PaymentIntent::PaymentMethodOption::SamsungPay`, `PaymentIntentConfirmParams::PaymentMethodOption::Payco`, `PaymentIntentConfirmParams::PaymentMethodOption::SamsungPay`, `PaymentIntentCreateParams::PaymentMethodOption::Payco`, `PaymentIntentCreateParams::PaymentMethodOption::SamsungPay`, `PaymentIntentUpdateParams::PaymentMethodOption::Payco`, `PaymentIntentUpdateParams::PaymentMethodOption::SamsungPay`, and `PaymentLinkUpdateParams::PaymentIntentDatum`
  * Add support for `network` on `Dispute::PaymentMethodDetail::Card`
  * Add support for `limits` and `manual_entry` on `FinancialConnections::SessionCreateParams` and `FinancialConnections::Session`
  * Add support for `require_payment_method_support` on `FinancialConnections::Session::Filter` and `FinancialConnections::SessionCreateParams::Filter`
  * Add support for `bank_account_token` on `FinancialConnections::Session`
  * Add support for `metadata` on `InvoiceCreatePreviewParams::SubscriptionDetail`
  * Add support for `business_name` on `Issuing::Card::Shipping`, `Issuing::CardCreateParams::Shipping`, and `Issuing::CardUpdateParams::Shipping`
  * Add support for `allowed_payment_method_types` on `PaymentIntentConfirmParams`, `PaymentIntentCreateParams`, `PaymentIntentUpdateParams`, `PaymentIntent`, `SetupIntentConfirmParams`, `SetupIntentCreateParams`, `SetupIntentUpdateParams`, and `SetupIntent`
  * Add support for `referrer` on `PaymentIntentConfirmParams::RadarOption` and `PaymentIntentCreateParams::RadarOption`
  * Add support for `consent_collection` and `shipping_options` on `PaymentLinkUpdateParams`
  * Add support for `custom_fields`, `description`, and `footer` on `Quote::InvoiceSetting`, `QuoteCreateParams::InvoiceSetting`, `QuoteUpdateParams::InvoiceSetting`, `SubscriptionSchedule::DefaultSetting::InvoiceSetting`, `SubscriptionSchedule::Phase::InvoiceSetting`, `SubscriptionScheduleCreateParams::DefaultSetting::InvoiceSetting`, `SubscriptionScheduleCreateParams::Phase::InvoiceSetting`, `SubscriptionScheduleUpdateParams::DefaultSetting::InvoiceSetting`, and `SubscriptionScheduleUpdateParams::Phase::InvoiceSetting`
  * Add support for `customer_account` and `customer` on `Refund`
  * Add support for `payment_method` on `Refund` and `Topup`
  * Add support for `trial` on `SubscriptionSchedule::Phase`
  * Add support for `mass_transit_parking_tax` and `parking_tax` on `Tax::Registration::CountryOption::Me` and `Tax::RegistrationCreateParams::CountryOption::Me`
  * Add support for `initiated_by` and `payment_method_options` on `Topup`
  * Add support for `additional_addresses` on `V2::Core::Account::Identity::BusinessDetail`, `V2::Core::AccountCreateParams::Identity::BusinessDetail`, `V2::Core::AccountTokenCreateParams::Identity::BusinessDetail`, and `V2::Core::AccountUpdateParams::Identity::BusinessDetail`

## <a id="19-3-1"></a>19.3.1 - 2026-07-15
* [#1901](https://github.com/stripe/stripe-ruby/pull/1901) Make Error fields generated <!-- .hark/changes/2026-07-13_xavdid_make-error-fields.change.md -->
* [#1902](https://github.com/stripe/stripe-ruby/pull/1902) Replace source hash with Telemetry UUID <!-- .hark/changes/2026-07-16_xavdid_replace-source-hash.change.md -->

## <a id="19-3-0"></a>19.3.0 - 2026-06-24
This release changes the pinned API version to `2026-06-24.dahlia`.

* ⚠️ [#1896](https://github.com/stripe/stripe-ruby/pull/1896) Update generated code <!-- .hark/changes/2026-06-24_stripe-openapi_update-generated-code.change.md -->
  * Add support for `release_details` on `Reserve::Hold`
  * Change `Billing::CreditGrant.priority` to be required
  * Add support for `buyer_id` on `Charge::PaymentMethodDetail::Bizum`, `ConfirmationToken::PaymentMethodPreview::Bizum`, `ConfirmationToken::PaymentMethodPreview::Blik`, `PaymentAttemptRecord::PaymentMethodDetail::Bizum`, `PaymentMethod::Bizum`, `PaymentMethod::Blik`, and `PaymentRecord::PaymentMethodDetail::Bizum`
  * Add support for `transaction_link_id` on `Charge::PaymentMethodDetail::Card`
  * Add support for `fingerprint` on `Charge::PaymentMethodDetail::Pix`, `ConfirmationToken::PaymentMethodPreview::Pix`, `PaymentMethod::Pix`, and `SetupAttempt::PaymentMethodDetail::Pix`
  * Add support for `sunbit` on `Checkout::Session::PaymentMethodOption`, `Checkout::SessionCreateParams::PaymentMethodOption`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodOption`, and `PaymentIntentUpdateParams::PaymentMethodOption`
  * Add support for `billing_cycle_anchor_config` on `Checkout::SessionCreateParams::SubscriptionDatum`
  * Add support for `wechat_pay` on `Checkout::Session::PaymentMethodOption`
  * Add support for `mastercard_compliance` on `Dispute::Evidence::EnhancedEvidence`, `Dispute::EvidenceDetail::EnhancedEligibility`, and `DisputeUpdateParams::Evidence::EnhancedEvidence`
  * Add support for `status_details` on `FinancialConnections::Account`
  * ⚠️ Remove support for `stored_credential_usage` on `PaymentAttemptRecord::PaymentMethodDetail::Card` and `PaymentRecord::PaymentMethodDetail::Card`
  * ⚠️ Change `PaymentAttemptRecord::PaymentMethodDetail::Card.description` and `PaymentRecord::PaymentMethodDetail::Card.description` to be optional
  * ⚠️ Change `PaymentAttemptRecord::PaymentMethodDetail::Card.iin` and `PaymentRecord::PaymentMethodDetail::Card.iin` to be optional
  * ⚠️ Change `PaymentAttemptRecord::PaymentMethodDetail::Card.issuer` and `PaymentRecord::PaymentMethodDetail::Card.issuer` to be optional
  * Add support for `setup_future_usage` on `PaymentIntent::PaymentMethodOption::Satispay`, `PaymentIntentConfirmParams::PaymentMethodOption::Satispay`, `PaymentIntentCreateParams::PaymentMethodOption::Satispay`, and `PaymentIntentUpdateParams::PaymentMethodOption::Satispay`
  * Change `PaymentRecordReportRefundParams.refunded` to be optional
  * Add support for `satispay` on `SetupAttempt::PaymentMethodDetail`
  * Add support for `custom_fields`, `description`, and `footer` on `Subscription::InvoiceSetting`, `SubscriptionCreateParams::InvoiceSetting`, and `SubscriptionUpdateParams::InvoiceSetting`
  * Add support for `payment_method_options` and `payment_method` on `TopupCreateParams`
  * Add support for `mode` on `V2::Commerce::ProductCatalogImport`
  * Add support for `sunbit_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
  * Add support for `crypto_money_manager` and `money_manager` on `V2::Core::AccountUpdateParams::Identity::Attestation::TermsOfService`
  * ⚠️ Remove support for `crypto_storer` and `storer` on `V2::Core::AccountUpdateParams::Identity::Attestation::TermsOfService`

## <a id="19-2-1"></a>19.2.1 - 2026-06-12
* [#1874](https://github.com/stripe/stripe-ruby/pull/1874) Add "source" field to user-agent header <!-- .hark/changes/2026-06-04_xavdid_add-source-field.change.md -->

## <a id="19-2-0"></a>19.2.0 - 2026-05-27
This release changes the pinned API version to `2026-05-27.dahlia`.

* [#1855](https://github.com/stripe/stripe-ruby/pull/1855) Use autoload instead of eager require for generated resource, service, and param files <!-- .hark/changes/2026-05-08_mbroshi_use-autoload-instead.change.md -->
* [#1866](https://github.com/stripe/stripe-ruby/pull/1866) Emit warning when `stripe-notify` header is present in response <!-- .hark/changes/2026-05-27_xavdid_emit-warning-stripe.change.md -->
* ⚠️ [#1864](https://github.com/stripe/stripe-ruby/pull/1864) Update generated code <!-- .hark/changes/2026-05-27_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `V2::Commerce::ProductCatalogImport`
  * Add support for `create` and `retrieve` methods on resource `V2::Commerce::ProductCatalogImport`
  * Add support for `bizum_payments` and `scalapay_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `automatic_transfer_rules_by_currency` on `BalanceSettings::Payment::Payout` and `BalanceSettingsUpdateParams::Payment::Payout`
  * Add support for `start_of_day` on `BalanceSettings::Payment::SettlementTiming` and `BalanceSettingsUpdateParams::Payment::SettlementTiming`
  * Add support for `description` on `ChargeCreateParams::TransferDatum`, `PaymentIntent::TransferDatum`, `PaymentIntentCreateParams::TransferDatum`, and `PaymentIntentUpdateParams::TransferDatum`
  * Add support for `bizum` on `Charge::PaymentMethodDetail`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodOption`, `SetupIntentUpdateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodOption`
  * Add support for `scalapay` on `Charge::PaymentMethodDetail`, `Checkout::Session::PaymentMethodOption`, `Checkout::SessionCreateParams::PaymentMethodOption`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `Refund::DestinationDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
  * Add support for `mandate` on `Charge::PaymentMethodDetail::Twint`, `PaymentAttemptRecord::PaymentMethodDetail::Twint`, and `PaymentRecord::PaymentMethodDetail::Twint`
  * Change type of `Checkout::SessionCreateParams::PaymentMethodOption::Twint.setup_future_usage`, `PaymentIntentConfirmParams::PaymentMethodOption::Twint.setup_future_usage`, `PaymentIntentCreateParams::PaymentMethodOption::Twint.setup_future_usage`, and `PaymentIntentUpdateParams::PaymentMethodOption::Twint.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * ⚠️ Change type of `Checkout::Session::PaymentMethodOption::Twint.setup_future_usage` and `PaymentIntent::PaymentMethodOption::Twint.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * Add support for `credited_items` on `InvoiceItem::ProrationDetail`
  * Add support for `discountable` on `InvoiceCreatePreviewParams::ScheduleDetail::Phase::AddInvoiceItem`, `SubscriptionCreateParams::AddInvoiceItem`, `SubscriptionSchedule::Phase::AddInvoiceItem`, `SubscriptionScheduleCreateParams::Phase::AddInvoiceItem`, `SubscriptionScheduleUpdateParams::Phase::AddInvoiceItem`, and `SubscriptionUpdateParams::AddInvoiceItem`
  * Add support for `billing_schedules` on `InvoiceCreatePreviewParams::SubscriptionDetail`, `SubscriptionCreateParams`, `SubscriptionUpdateParams`, and `Subscription`
  * Add support for `amount_paid_off_stripe` on `Invoice`
  * Add support for `twint` on `Mandate::PaymentMethodDetail` and `SetupAttempt::PaymentMethodDetail`
  * Add support for `metadata` on `PaymentIntent::TransferDatum`, `PaymentIntentCreateParams::TransferDatum`, `PaymentIntentUpdateParams::TransferDatum`, and `Subscription::PendingUpdate`
  * Add support for `payment_data` on `PaymentIntent::TransferDatum`, `PaymentIntentCreateParams::TransferDatum`, and `PaymentIntentUpdateParams::TransferDatum`
  * Add support for `blik_authorize` on `PaymentIntent::NextAction` and `SetupIntent::NextAction`
  * Add support for `payment_method_options` on `PaymentLinkCreateParams`, `PaymentLinkUpdateParams`, and `PaymentLink`
  * Add support for `active` on `PaymentMethodConfigurationListParams`
  * Add support for `billed_until` on `SubscriptionItem`
  * Add support for `discount` and `discounts` on `Subscription::PendingUpdate`
  * Add support for `verifone_m425`, `verifone_p630`, `verifone_ux700`, and `verifone_v660p` on `Terminal::ConfigurationCreateParams`, `Terminal::ConfigurationUpdateParams`, and `Terminal::Configuration`
  * Add support for `api_error` and `print_content` on `Terminal::Reader::Action`
  * Add support for `customer` on `TestHelpers::TestClockCreateParams`
  * Add support for `signer` on `V2::Core::Account::Identity::BusinessDetail::Document::ProofOfRegistration`, `V2::Core::Account::Identity::BusinessDetail::Document::ProofOfUltimateBeneficialOwnership`, `V2::Core::AccountCreateParams::Identity::BusinessDetail::Document::ProofOfRegistration`, `V2::Core::AccountCreateParams::Identity::BusinessDetail::Document::ProofOfUltimateBeneficialOwnership`, `V2::Core::AccountTokenCreateParams::Identity::BusinessDetail::Document::ProofOfRegistration`, `V2::Core::AccountTokenCreateParams::Identity::BusinessDetail::Document::ProofOfUltimateBeneficialOwnership`, `V2::Core::AccountUpdateParams::Identity::BusinessDetail::Document::ProofOfRegistration`, and `V2::Core::AccountUpdateParams::Identity::BusinessDetail::Document::ProofOfUltimateBeneficialOwnership`
  * Add support for `azure_event_grid` on `V2::Core::EventDestinationCreateParams` and `V2::Core::EventDestination`
  * Add support for event notifications `V2CommerceProductCatalogImportsFailedEvent`, `V2CommerceProductCatalogImportsProcessingEvent`, `V2CommerceProductCatalogImportsSucceededEvent`, and `V2CommerceProductCatalogImportsSucceededWithErrorsEvent` with related object `V2::Commerce::ProductCatalogImport`

## <a id="19-1-0"></a>19.1.0 - 2026-04-23
This release changes the pinned API version to `2026-04-22.dahlia`.

* [#1841](https://github.com/stripe/stripe-ruby/pull/1841) Replace other require cgi with require cgi/escape <!-- .hark/changes/2026-03-27_xavdid_replace-other-require.change.md -->
* [#1846](https://github.com/stripe/stripe-ruby/pull/1846) Fix 2D array parameter encoding <!-- .hark/changes/2026-04-01_jar_fix-2d-array.change.md -->
  - Fixes an issue encoding two-dimensional array request params where the SDK incorrectly flattens the array.
* ⚠️ [#1842](https://github.com/stripe/stripe-ruby/pull/1842) Update generated code <!-- .hark/changes/2026-04-23_stripe-openapi_update-generated-code.change.md -->
  * Add support for `balance_report` and `payout_reconciliation_report` on `AccountSession::Component` and `AccountSessionCreateParams::Component`
  * Add support for `app_distribution` and `sunbit_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `sunbit` on `Charge::PaymentMethodDetail`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
  * Add support for `location` and `reader` on `Charge::PaymentMethodDetail::Klarna`, `PaymentAttemptRecord::PaymentMethodDetail::Klarna`, and `PaymentRecord::PaymentMethodDetail::Klarna`
  * Add support for `mandate` on `Charge::PaymentMethodDetail::Pix`, `PaymentAttemptRecord::PaymentMethodDetail::Pix`, and `PaymentRecord::PaymentMethodDetail::Pix`
  * Add support for `managed_payments` on `Checkout::SessionCreateParams`, `Checkout::Session`, `PaymentIntent`, `PaymentLinkCreateParams`, `PaymentLink`, `SetupIntent`, and `Subscription`
  * Add support for `mandate_options` on `Checkout::Session::PaymentMethodOption::Pix`, `Checkout::SessionCreateParams::PaymentMethodOption::Pix`, `PaymentIntent::PaymentMethodOption::Pix`, `PaymentIntentConfirmParams::PaymentMethodOption::Pix`, `PaymentIntentCreateParams::PaymentMethodOption::Pix`, and `PaymentIntentUpdateParams::PaymentMethodOption::Pix`
  * Change type of `Checkout::SessionCreateParams::PaymentMethodOption::Pix.setup_future_usage`, `PaymentIntentConfirmParams::PaymentMethodOption::Pix.setup_future_usage`, `PaymentIntentCreateParams::PaymentMethodOption::Pix.setup_future_usage`, and `PaymentIntentUpdateParams::PaymentMethodOption::Pix.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * ⚠️ Change type of `Checkout::Session::PaymentMethodOption::Pix.setup_future_usage` and `PaymentIntent::PaymentMethodOption::Pix.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
  * Add support for `pix` on `Invoice::PaymentSetting::PaymentMethodOption`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption`, `Mandate::PaymentMethodDetail`, `SetupAttempt::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodOption`, `SetupIntentUpdateParams::PaymentMethodOption`, `Subscription::PaymentSetting::PaymentMethodOption`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption`
  * Add support for `upi` on `Invoice::PaymentSetting::PaymentMethodOption`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption`, `Subscription::PaymentSetting::PaymentMethodOption`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption`
  * Add support for `card_presence` on `Issuing::Authorization`
  * Add support for `allowed_card_presences` and `blocked_card_presences` on `Issuing::Card::SpendingControl`, `Issuing::CardCreateParams::SpendingControl`, `Issuing::CardUpdateParams::SpendingControl`, `Issuing::Cardholder::SpendingControl`, `Issuing::CardholderCreateParams::SpendingControl`, and `Issuing::CardholderUpdateParams::SpendingControl`
  * Add support for `amount` and `currency` on `Mandate::MultiUse`
  * Add support for `amount_to_confirm` on `PaymentIntentConfirmParams`
  * Add support for `klarna_display_qr_code` on `PaymentIntent::NextAction`
  * Add support for `moto` on `SetupAttempt::PaymentMethodDetail::Card`
  * Add support for `pix_display_qr_code` on `SetupIntent::NextAction`

## <a id="19-0-0"></a>19.0.0 - 2026-03-25
This release changes the pinned API version to `2026-03-25.dahlia`.

This release contains breaking changes (prefixed with ⚠️ below). There's also a [detailed migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v19) to simplify your upgrade process.

Please review details for the breaking changes and alternatives in the [Stripe API changelog](https://docs.stripe.com/changelog/dahlia) before upgrading.

* ⚠️ [#1817](https://github.com/stripe/stripe-ruby/pull/1817) Remove AlipayAccount and RecipientTransfer resource files <!-- .hark/changes/2026-03-17_mbroshi_remove-alipayaccoun-recipienttra.change.md -->
  - ⚠️ Removes `Stripe::AlipayAccount` and `Stripe::RecipientTransfer` resource classes (dead code since v7.0.0)
* [#1816](https://github.com/stripe/stripe-ruby/pull/1816) remove v2-specific guards for removing nils from request params <!-- .hark/changes/2026-03-17_xavdid_remove-v2-specific.change.md -->
* [#1814](https://github.com/stripe/stripe-ruby/pull/1814) Add runtime support for V2 int64 string-encoded fields <!-- .hark/changes/2026-03-18_mbroshi_add-runtime-support.change.md -->
* ⚠️ [#1823](https://github.com/stripe/stripe-ruby/pull/1823) Drop support for Ruby 2.6 <!-- .hark/changes/2026-03-18_xavdid_drop-support-ruby.change.md -->
* [#1825](https://github.com/stripe/stripe-ruby/pull/1825) Require cgi/escape instead of cgi <!-- .hark/changes/2026-03-19_xavdid_require-cgi-escape.change.md -->
* [#1824](https://github.com/stripe/stripe-ruby/pull/1824) Add gem dependency on logger <!-- .hark/changes/2026-03-23_xavdid_add-gem-dependency.change.md -->
* ⚠️ [#1828](https://github.com/stripe/stripe-ruby/pull/1828) Throw an error when using the wrong webhook parsing method <!-- .hark/changes/2026-03-23_xavdid_throw-error-using.change.md -->
* ⚠️ [#1829](https://github.com/stripe/stripe-ruby/pull/1829) Add decimal_string coercion for v1 and v2 API fields <!-- .hark/changes/2026-03-24_jar_add-decimalstrin-coercion.change.md -->
  - All `decimal_string` fields changed type from `String` to `BigDecimal` in both request params and response objects. Code that reads or writes these fields as `String` will need to use `BigDecimal` instead. Affected fields across v1 and v2 APIs:
    - **Checkout::Session**: `fx_rate`
    - **Climate::Order**: `metric_tons`; **Climate::Product**: `metric_tons_available`
    - **CreditNoteLineItem**: `unit_amount_decimal`
    - **InvoiceItem**: `quantity_decimal`, `unit_amount_decimal`
    - **InvoiceLineItem**: `quantity_decimal`, `unit_amount_decimal`
    - **Issuing::Authorization** / **Issuing::Transaction** (and TestHelpers): `quantity_decimal`, `unit_cost_decimal`, `gross_amount_decimal`, `local_amount_decimal`, `national_amount_decimal`
    - **Plan**: `amount_decimal`, `flat_amount_decimal`, `unit_amount_decimal`
    - **Price**: `unit_amount_decimal`, `flat_amount_decimal` (including `currency_options` and `tiers`)
    - **V2::Core::Account** / **V2::Core::AccountPerson**: `percent_ownership`
    - Request params on **Invoice**, **Product**, **Quote**, **Subscription**, **SubscriptionItem**, **SubscriptionSchedule**, **PaymentLink**: `unit_amount_decimal`, `flat_amount_decimal`, `quantity_decimal` (where applicable)

### ⚠️ Breaking changes due to changes in the Stripe API
* ⚠️ Generated changes from [#1804](https://github.com/stripe/stripe-ruby/pull/1804), [#1834](https://github.com/stripe/stripe-ruby/pull/1834), [#1831](https://github.com/stripe/stripe-ruby/pull/1831), [#1830](https://github.com/stripe/stripe-ruby/pull/1830) <!-- .hark/changes/2026-03-25_unknown_generated-changes-1804.change.md -->
  * Add support for `upi_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `upi` on `Charge::PaymentMethodDetail`, `Checkout::Session::PaymentMethodOption`, `Checkout::SessionCreateParams::PaymentMethodOption`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `Mandate::PaymentMethodDetail`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupAttempt::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodOption`, `SetupIntentUpdateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodOption`
  * Add support for `integration_identifier` on `Checkout::SessionCreateParams` and `Checkout::Session`
  * Add support for `crypto` on `Checkout::SessionCreateParams::PaymentMethodOption`
  * Add support for `pending_invoice_item_interval` on `Checkout::SessionCreateParams::SubscriptionDatum`
  * Add support for `metadata` on `CreditNoteCreateParams::Line`, `CreditNoteLineItem`, `CreditNoteListPreviewLineItemsParams::Line`, and `CreditNotePreviewParams::Line`
  * Add support for `quantity_decimal` on `InvoiceAddLinesParams::Line`, `InvoiceCreatePreviewParams::InvoiceItem`, `InvoiceItemCreateParams`, `InvoiceItemUpdateParams`, `InvoiceItem`, `InvoiceLineItemUpdateParams`, `InvoiceLineItem`, and `InvoiceUpdateLinesParams::Line`
  * ⚠️ Add support for `level` on `Issuing::AuthorizationCreateParams::RiskAssessment::CardTestingRisk` and `Issuing::AuthorizationCreateParams::RiskAssessment::MerchantDisputeRisk`
  * ⚠️ Remove support for `risk_level` on `Issuing::AuthorizationCreateParams::RiskAssessment::CardTestingRisk` and `Issuing::AuthorizationCreateParams::RiskAssessment::MerchantDisputeRisk`
  * Add support for `lifecycle_controls` on `Issuing::CardCreateParams` and `Issuing::Card`
  * ⚠️ Change type of `Issuing::Token::NetworkDatum::Visa.card_reference_id` from `string` to `nullable(string)`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.brand` and `PaymentRecord::PaymentMethodDetail::Card.brand` from `enum` to `nullable(enum)`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.exp_month` and `PaymentRecord::PaymentMethodDetail::Card.exp_month` from `longInteger` to `nullable(longInteger)`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.exp_year` and `PaymentRecord::PaymentMethodDetail::Card.exp_year` from `longInteger` to `nullable(longInteger)`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.funding` and `PaymentRecord::PaymentMethodDetail::Card.funding` from `enum('credit'|'debit'|'prepaid'|'unknown')` to `nullable(enum('credit'|'debit'|'prepaid'|'unknown'))`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.last4` and `PaymentRecord::PaymentMethodDetail::Card.last4` from `string` to `nullable(string)`
  * ⚠️ Change type of `PaymentAttemptRecord::PaymentMethodDetail::Card.moto` and `PaymentRecord::PaymentMethodDetail::Card.moto` from `boolean` to `nullable(boolean)`
  * Add support for `cryptogram`, `electronic_commerce_indicator`, `exemption_indicator_applied`, and `exemption_indicator` on `PaymentAttemptRecord::PaymentMethodDetail::Card::ThreeDSecure` and `PaymentRecord::PaymentMethodDetail::Card::ThreeDSecure`
  * Add support for `upi_handle_redirect_or_display_qr_code` on `PaymentIntent::NextAction` and `SetupIntent::NextAction`
  * Add support for `recommended_action` and `signals` on `Radar::PaymentEvaluation`
  * ⚠️ Remove support for `insights` on `Radar::PaymentEvaluation`

## <a id="18-4-2"></a>18.4.2 - 2026-03-10
* [#1811](https://github.com/stripe/stripe-ruby/pull/1811) Retry on Net::HTTPFatalError <!-- .hark/changes/2026-03-10_mbroshi_retry-net-httpfatalerr.change.md -->
  - Fixes a bug where `Net::HTTPFatalError` errors were being thrown and not retried (unlike other 5xx responses from the Stripe API)

## <a id="18-4-1"></a>18.4.1 - 2026-03-06
* [#1803](https://github.com/stripe/stripe-ruby/pull/1803) Add agent information to UserAgent <!-- .hark/changes/2026-03-03_xavdid_add-agent-information.change.md -->
* [#1805](https://github.com/stripe/stripe-ruby/pull/1805) Add Stripe-Request-Trigger header <!-- .hark/changes/2026-03-05_xavdid_add-stripe-request.change.md -->

## <a id="18-4-0"></a>18.4.0 - 2026-02-25
This release changes the pinned API version to `2026-02-25.clover`.

* [#1786](https://github.com/stripe/stripe-ruby/pull/1786) Properly serialize null values in V2 <!-- .hark/changes/2026-02-16_mbroshi_properly-serialize-null.change.md -->
  - Fixes a bug where V2 POST requests were not serializing `null` values.
* [#1796](https://github.com/stripe/stripe-ruby/pull/1796) Ignore unset properties of V2 Request param classes when making requests <!-- .hark/changes/2026-02-23_prathmesh_ignore-unset-properties.change.md -->
* [#1797](https://github.com/stripe/stripe-ruby/pull/1797) Update generated code <!-- .hark/changes/2026-02-23_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Reserve::Hold`, `Reserve::Plan`, and `Reserve::Release`
  * Add support for `location` and `reader` on `Charge::PaymentMethodDetail::CardPresent`, `Charge::PaymentMethodDetail::InteracPresent`, `ConfirmationToken::PaymentMethodPreview::Card::GeneratedFrom::PaymentMethodDetail::CardPresent`, `PaymentAttemptRecord::PaymentMethodDetail::CardPresent`, `PaymentAttemptRecord::PaymentMethodDetail::InteracPresent`, `PaymentMethod::Card::GeneratedFrom::PaymentMethodDetail::CardPresent`, `PaymentRecord::PaymentMethodDetail::CardPresent`, and `PaymentRecord::PaymentMethodDetail::InteracPresent`
  * Add support for `display_name` and `service_user_number` on `Mandate::PaymentMethodDetail::BacsDebit`
  * Change type of `PaymentAttemptRecord::PaymentMethodDetail::Boleto.tax_id` and `PaymentRecord::PaymentMethodDetail::Boleto.tax_id` from `string` to `nullable(string)`
  * Change type of `PaymentAttemptRecord::PaymentMethodDetail::UsBankAccount.expected_debit_date` and `PaymentRecord::PaymentMethodDetail::UsBankAccount.expected_debit_date` from `nullable(string)` to `string`
  * Add support for `transaction_purpose` on `PaymentIntent::PaymentMethodOption::UsBankAccount`, `PaymentIntentConfirmParams::PaymentMethodOption::UsBankAccount`, `PaymentIntentCreateParams::PaymentMethodOption::UsBankAccount`, and `PaymentIntentUpdateParams::PaymentMethodOption::UsBankAccount`
  * Add support for `optional_items` on `PaymentLinkUpdateParams`
  * Remove support for unused `card_issuer_decline` on `Radar::PaymentEvaluation::Insight`
  * Add support for `payment_behavior` on `SubscriptionItemDeleteParams`
  * Add support for `lk` on `Tax::Registration::CountryOption` and `Tax::RegistrationCreateParams::CountryOption`
  * Add support for `cellular` and `stripe_s710` on `Terminal::ConfigurationCreateParams`, `Terminal::ConfigurationUpdateParams`, and `Terminal::Configuration`

## <a id="18-3-1"></a>18.3.1 - 2026-02-03
* [#1777](https://github.com/stripe/stripe-ruby/pull/1777) Update generated code <!-- .hark/changes/2026-02-04_stripe-openapi_update-generated-code.change.md -->
  * References to Stripe objects from *Param class fields are now fully qualified in `stripe.rbi`.  This ensures that the class fields in .rbi files generated with tapioca are able to refer to the correct type.

## <a id="18-3-0"></a>18.3.0 - 2026-01-28
This release changes the pinned API version to `2026-01-28.clover`.

* [#1769](https://github.com/stripe/stripe-ruby/pull/1769) Document usage of undocumented API parameters <!-- .hark/changes/2026-01-19_ramya_document-usage-undocumented.change.md -->
* [#1771](https://github.com/stripe/stripe-ruby/pull/1771) Update generated code <!-- .hark/changes/2026-01-28_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `Radar::PaymentEvaluation`
  * Add support for `create` method on resource `Radar::PaymentEvaluation`
  * Add support for `adjustable_quantity` on `LineItem`
  * Change `Invoice::PaymentSetting::PaymentMethodOption.payto` and `Subscription::PaymentSetting::PaymentMethodOption.payto` to be required
  * Add support for `enforce_arithmetic_validation` on `PaymentIntentCaptureParams::AmountDetail`, `PaymentIntentConfirmParams::AmountDetail`, `PaymentIntentCreateParams::AmountDetail`, `PaymentIntentIncrementAuthorizationParams::AmountDetail`, and `PaymentIntentUpdateParams::AmountDetail`
  * Add support for `error` on `PaymentIntent::AmountDetail`
  * Remove support for `bgn` on `Terminal::Configuration::Tipping`, `Terminal::ConfigurationCreateParams::Tipping`, and `Terminal::ConfigurationUpdateParams::Tipping`
  * Add support for `topup` on `Treasury::ReceivedDebit::LinkedFlow`
  * Add support for `contact_phone` on `V2::Core::AccountCreateParams`, `V2::Core::AccountTokenCreateParams`, `V2::Core::AccountUpdateParams`, and `V2::Core::Account`
  * Add support for `registration_date` on `V2::Core::Account::Identity::BusinessDetail`, `V2::Core::AccountCreateParams::Identity::BusinessDetail`, `V2::Core::AccountTokenCreateParams::Identity::BusinessDetail`, and `V2::Core::AccountUpdateParams::Identity::BusinessDetail`

## <a id="18-2-0"></a>18.2.0 - 2026-01-16
* [#1767](https://github.com/stripe/stripe-ruby/pull/1767) Update generated code <!-- .hark/changes/2026-01-15_stripe-openapi_update-generated-code.change.md -->
  * Add support for event notifications `V2CoreAccountClosedEvent`, `V2CoreAccountCreatedEvent`, `V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEvent`, `V2CoreAccountIncludingConfigurationCustomerUpdatedEvent`, `V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEvent`, `V2CoreAccountIncludingConfigurationMerchantUpdatedEvent`, `V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEvent`, `V2CoreAccountIncludingConfigurationRecipientUpdatedEvent`, `V2CoreAccountIncludingDefaultsUpdatedEvent`, `V2CoreAccountIncludingFutureRequirementsUpdatedEvent`, `V2CoreAccountIncludingIdentityUpdatedEvent`, `V2CoreAccountIncludingRequirementsUpdatedEvent`, and `V2CoreAccountUpdatedEvent` with related object `V2::Core::Account`
  * Add support for event notification `V2CoreAccountLinkReturnedEvent`
  * Add support for event notifications `V2CoreAccountPersonCreatedEvent`, `V2CoreAccountPersonDeletedEvent`, and `V2CoreAccountPersonUpdatedEvent` with related object `V2::Core::AccountPerson`

## <a id="18-1-0"></a>18.1.0 - 2025-12-16
This release changes the pinned API version to `2025-12-15.clover`.

* [#1742](https://github.com/stripe/stripe-ruby/pull/1742) Updated bundled CA certs <!-- .hark/changes/2025-12-08_prathmesh_updated-bundled-ca.change.md -->
* [#1741](https://github.com/stripe/stripe-ruby/pull/1741) Format breaking change warning to improve discoverability <!-- .hark/changes/2025-12-09_xavdid_format-breaking-change.change.md -->
* [#1744](https://github.com/stripe/stripe-ruby/pull/1744) Update generated code <!-- .hark/changes/2025-12-15_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `V2::Core::AccountLink`, `V2::Core::AccountPersonToken`, `V2::Core::AccountPerson`, `V2::Core::AccountToken`, and `V2::Core::Account`
  * Add support for `create` and `retrieve` methods on resources `V2::Core::AccountPersonToken` and `V2::Core::AccountToken`
  * Add support for `create` method on resource `V2::Core::AccountLink`
  * Add support for `close`, `create`, `list`, `retrieve`, and `update` methods on resource `V2::Core::Account`
  * Add support for `create`, `delete`, `list`, `retrieve`, and `update` methods on resource `V2::Core::AccountPerson`
  * Add support for `customer_account` on `Billing::CreditBalanceSummaryRetrieveParams`, `Billing::CreditBalanceSummary`, `Billing::CreditBalanceTransactionListParams`, `Billing::CreditGrantCreateParams`, `Billing::CreditGrantListParams`, `Billing::CreditGrant`, `BillingPortal::SessionCreateParams`, `BillingPortal::Session`, `CashBalance`, `Checkout::SessionCreateParams`, `Checkout::SessionListParams`, `Checkout::Session`, `ConfirmationToken::PaymentMethodPreview`, `CreditNoteListParams`, `CreditNote`, `CustomerBalanceTransaction`, `CustomerCashBalanceTransaction`, `CustomerSessionCreateParams`, `CustomerSession`, `Customer`, `Discount`, `FinancialConnections::Account::AccountHolder`, `FinancialConnections::AccountListParams::AccountHolder`, `FinancialConnections::Session::AccountHolder`, `FinancialConnections::SessionCreateParams::AccountHolder`, `InvoiceCreateParams`, `InvoiceCreatePreviewParams`, `InvoiceItemCreateParams`, `InvoiceItemListParams`, `InvoiceItem`, `InvoiceListParams`, `Invoice`, `PaymentIntentCreateParams`, `PaymentIntentListParams`, `PaymentIntentUpdateParams`, `PaymentIntent`, `PaymentMethodAttachParams`, `PaymentMethodListParams`, `PaymentMethod`, `PromotionCodeCreateParams`, `PromotionCodeListParams`, `PromotionCode`, `QuoteCreateParams`, `QuoteListParams`, `QuoteUpdateParams`, `Quote`, `SetupAttempt`, `SetupIntentCreateParams`, `SetupIntentListParams`, `SetupIntentUpdateParams`, `SetupIntent`, `SubscriptionCreateParams`, `SubscriptionListParams`, `SubscriptionScheduleCreateParams`, `SubscriptionScheduleListParams`, `SubscriptionSchedule`, `Subscription`, `TaxId::Owner`, `TaxIdCreateParams::Owner`, `TaxIdListParams::Owner`, and `TaxId`
  * Add support for `metadata` on `Checkout::SessionCreateParams::LineItem` and `LineItem`
  * Add support for `payto_payments` on `Account::Capability`, `AccountCreateParams::Capability`, and `AccountUpdateParams::Capability`
  * Add support for `signer` on `AccountCreateParams::Document::ProofOfRegistration`, `AccountCreateParams::Document::ProofOfUltimateBeneficialOwnership`, `AccountUpdateParams::Document::ProofOfRegistration`, and `AccountUpdateParams::Document::ProofOfUltimateBeneficialOwnership`
  * Change `Billing::CreditBalanceSummaryRetrieveParams.customer`, `Billing::CreditBalanceTransactionListParams.customer`, `Billing::CreditGrantCreateParams.customer`, `BillingPortal::SessionCreateParams.customer`, `CustomerSessionCreateParams.customer`, `InvoiceItemCreateParams.customer`, `PaymentMethodAttachParams.customer`, and `SubscriptionCreateParams.customer` to be optional
  * Add support for `billing_cycle_anchor` on `BillingPortal::Configuration::Feature::SubscriptionUpdate`, `BillingPortal::ConfigurationCreateParams::Feature::SubscriptionUpdate`, and `BillingPortal::ConfigurationUpdateParams::Feature::SubscriptionUpdate`
  * Add support for `payto` on `Charge::PaymentMethodDetail`, `Checkout::Session::PaymentMethodOption`, `Checkout::SessionCreateParams::PaymentMethodOption`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `Invoice::PaymentSetting::PaymentMethodOption`, `InvoiceCreateParams::PaymentSetting::PaymentMethodOption`, `InvoiceUpdateParams::PaymentSetting::PaymentMethodOption`, `Mandate::PaymentMethodDetail`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethodUpdateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupAttempt::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodOption`, `SetupIntentUpdateParams::PaymentMethodDatum`, `SetupIntentUpdateParams::PaymentMethodOption`, `Subscription::PaymentSetting::PaymentMethodOption`, `SubscriptionCreateParams::PaymentSetting::PaymentMethodOption`, and `SubscriptionUpdateParams::PaymentSetting::PaymentMethodOption`
  * Add support for `expected_debit_date` on `Charge::PaymentMethodDetail::AcssDebit`, `Charge::PaymentMethodDetail::AuBecsDebit`, `Charge::PaymentMethodDetail::BacsDebit`, `Charge::PaymentMethodDetail::NzBankAccount`, `Charge::PaymentMethodDetail::SepaDebit`, `Charge::PaymentMethodDetail::UsBankAccount`, `PaymentAttemptRecord::PaymentMethodDetail::AcssDebit`, `PaymentAttemptRecord::PaymentMethodDetail::AuBecsDebit`, `PaymentAttemptRecord::PaymentMethodDetail::BacsDebit`, `PaymentAttemptRecord::PaymentMethodDetail::NzBankAccount`, `PaymentAttemptRecord::PaymentMethodDetail::SepaDebit`, `PaymentAttemptRecord::PaymentMethodDetail::UsBankAccount`, `PaymentRecord::PaymentMethodDetail::AcssDebit`, `PaymentRecord::PaymentMethodDetail::AuBecsDebit`, `PaymentRecord::PaymentMethodDetail::BacsDebit`, `PaymentRecord::PaymentMethodDetail::NzBankAccount`, `PaymentRecord::PaymentMethodDetail::SepaDebit`, and `PaymentRecord::PaymentMethodDetail::UsBankAccount`
  * Add support for `line_items` on `Checkout::SessionUpdateParams`
  * Add support for `invoice` on `CustomerCustomerBalanceTransactionListParams`
  * Add support for `related_customer_account` on `Identity::VerificationSessionCreateParams`, `Identity::VerificationSessionListParams`, and `Identity::VerificationSession`
  * Change type of `InvoiceItem::Pricing::PriceDetail.price` and `InvoiceLineItem::Pricing::PriceDetail.price` from `string` to `expandable($Price)`
  * Add support for `subtotal` on `InvoiceLineItem`
  * Add support for `authorization_code`, `description`, `iin`, `installments`, `issuer`, `network_advice_code`, `network_decline_code`, and `stored_credential_usage` on `PaymentAttemptRecord::PaymentMethodDetail::Card` and `PaymentRecord::PaymentMethodDetail::Card`
  * Change `PaymentIntent.transfer_data` to be optional
  * Add support for `allow_redisplay` on `PaymentMethodListParams`
  * Add support for `reported_by` on `PaymentRecord`
  * Change `Product.tax_code` to be optional
  * Add support for `changes` on `V2::Core::Event`

## <a id="18-0-1"></a>18.0.1 - 2025-11-21
* [#1736](https://github.com/stripe/stripe-ruby/pull/1736) Throw a specific error when accessing `payment_intent` property on `Invoice` object to ease debugging. <!-- .hark/changes/2025-11-21_xavdid_throw-specific-error.change.md -->

## <a id="18-0-0"></a>18.0.0 - 2025-11-18
This release changes the pinned API version to `2025-11-17.clover`.

* [#1727](https://github.com/stripe/stripe-ruby/pull/1727) Update v2 array parameter serialization to use indexed format <!-- .hark/changes/2025-11-17_mbroshi_update-v2-array.change.md -->
  - `Retrieve` and `List` calls for `/v2` endpoints now use indexed format (e.g., `?include[0]=foo&include[1]=bar`) instead of repeated parameter format (e.g., `?include=foo&include=bar`) when communicating with the Stripe API. This may break any unit tests that expect the latter behavior when setting up a mock server. Instead, they should now expect the former.
* [#1725](https://github.com/stripe/stripe-ruby/pull/1725) Update generated code <!-- .hark/changes/2025-11-15_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Tax::Association` and `Terminal::OnboardingLink`
  * Add support for `find` method on resource `Tax::Association`
  * Add support for `create` method on resource `Terminal::OnboardingLink`
  * Add support for `payment_method_configuration` on `BillingPortal::Configuration::Feature::PaymentMethodUpdate`
  * Add support for `transaction_id` on `Charge::PaymentMethodDetail::Ideal`, `PaymentAttemptRecord::PaymentMethodDetail::Ideal`, and `PaymentRecord::PaymentMethodDetail::Ideal`
  * Add support for `created` on `CustomerCustomerBalanceTransactionListParams` and `InvoicePaymentListParams`
  * Add support for `account_numbers` on `FinancialConnections::Account`
  * Change type of `FinancialConnections::Session.client_secret` from `string` to `nullable(string)`
  * Add support for `fraud_risk` on `Issuing::AuthorizationCreateParams::RiskAssessment`
  * Add support for `latest_fraud_warning` on `Issuing::Card`
  * Add support for `hooks` on `PaymentIntentCaptureParams`, `PaymentIntentConfirmParams`, `PaymentIntentCreateParams`, `PaymentIntentIncrementAuthorizationParams`, `PaymentIntentUpdateParams`, and `PaymentIntent`
  * Add support for `mb_way` and `twint` on `Refund::DestinationDetail`
* ⚠️ [#1729](https://github.com/stripe/stripe-ruby/pull/1729) Update generated code <!-- .hark/changes/2025-11-17_stripe-openapi_update-generated-code.change.md -->
  * ⚠️ Remove support for `gt`, `gte`, `lt`, and `lte` on `V2::Core::EventListParams` in favor of `created`.

## <a id="17-2-0"></a>17.2.0 - 2025-11-05
* [#1721](https://github.com/stripe/stripe-ruby/pull/1721) Update generated code <!-- .hark/changes/2025-11-05_stripe-openapi_update-generated-code.change.md -->
  * Add support for `capture_method` on `PaymentIntent::PaymentMethodOption::CardPresent`, `PaymentIntentConfirmParams::PaymentMethodOption::CardPresent`, `PaymentIntentCreateParams::PaymentMethodOption::CardPresent`, and `PaymentIntentUpdateParams::PaymentMethodOption::CardPresent`

## <a id="17-1-0"></a>17.1.0 - 2025-10-29
This release changes the pinned API version to `2025-10-29.clover`.

* [#1700](https://github.com/stripe/stripe-ruby/pull/1700) Update generated code <!-- .hark/changes/2025-10-27_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `PaymentAttemptRecord`, `PaymentIntentAmountDetailsLineItem`, and `PaymentRecord`
  * Add support for `list` and `retrieve` methods on resource `PaymentAttemptRecord`
  * Add support for `report_payment_attempt_canceled`, `report_payment_attempt_failed`, `report_payment_attempt_guaranteed`, `report_payment_attempt_informational`, `report_payment_attempt`, `report_payment`, `report_refund`, and `retrieve` methods on resource `PaymentRecord`
  * Add support for `list` method on resource `PaymentIntentAmountDetailsLineItem`
  * Add support for `representative_declaration` on `Account::Company`, `AccountCreateParams::Company`, `AccountUpdateParams::Company`, and `TokenCreateParams::Account::Company`
  * Change `Billing::CreditGrantCreateParams.category` to be optional
  * Add support for `payment_method_configuration` on `BillingPortal::ConfigurationCreateParams::Feature::PaymentMethodUpdate` and `BillingPortal::ConfigurationUpdateParams::Feature::PaymentMethodUpdate`
  * Add support for `twint` on `Checkout::Session::PaymentMethodOption` and `Checkout::SessionCreateParams::PaymentMethodOption`
  * Add support for `payment_record_refund` and `type` on `CreditNote::Refund`, `CreditNoteCreateParams::Refund`, `CreditNoteListPreviewLineItemsParams::Refund`, and `CreditNotePreviewParams::Refund`
  * Add support for `customer_sheet` and `mobile_payment_element` on `CustomerSession::Component` and `CustomerSessionCreateParams::Component`
  * Add support for `provider` on `Customer::Tax`
  * Add support for `payment_record` on `InvoiceAttachPaymentParams`, `InvoicePayment::Payment`, and `InvoicePaymentListParams::Payment`
  * Change type of `InvoicePaymentListParams::Payment.type` from `literal('payment_intent')` to `enum('payment_intent'|'payment_record')`
  * Add support for `amount_details` on `PaymentIntentCaptureParams`, `PaymentIntentConfirmParams`, `PaymentIntentCreateParams`, `PaymentIntentIncrementAuthorizationParams`, and `PaymentIntentUpdateParams`
  * Add support for `payment_details` on `PaymentIntentCaptureParams`, `PaymentIntentConfirmParams`, `PaymentIntentCreateParams`, `PaymentIntentIncrementAuthorizationParams`, `PaymentIntentUpdateParams`, and `PaymentIntent`
  * Add support for `discount_amount`, `line_items`, `shipping`, and `tax` on `PaymentIntent::AmountDetail`
  * Add support for `name_collection` on `PaymentLinkCreateParams`, `PaymentLinkUpdateParams`, and `PaymentLink`
  * Add support for `crypto` on `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, and `Refund::DestinationDetail`
  * Add support for `mb_way` on `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, and `PaymentMethodConfiguration`
  * Add support for `custom` on `PaymentMethodCreateParams` and `PaymentMethod`
  * Add support for `excluded_payment_method_types` on `SetupIntentCreateParams`, `SetupIntentUpdateParams`, and `SetupIntent`
  * Change `SetupIntent.flow_directions` to be optional
  * Add support for `tw` on `Tax::Registration::CountryOption` and `Tax::RegistrationCreateParams::CountryOption`
  * Add support for `gip` on `Terminal::Configuration::Tipping`, `Terminal::ConfigurationCreateParams::Tipping`, and `Terminal::ConfigurationUpdateParams::Tipping`
  * Add support for `last_seen_at` on `Terminal::Reader`
  * Add support for `gt`, `gte`, `lt`, `lte`, and `types` on `V2::Core::EventListParams`
  * Change `V2::Core::EventListParams.object_id` to be optional
* [#1715](https://github.com/stripe/stripe-ruby/pull/1715) Update generated code <!-- .hark/changes/2025-10-28_stripe-openapi_update-generated-code.change.md -->
  * Improve docs for PaymentIntent related endpoints

## <a id="17-0-1"></a>17.0.1 - 2025-10-16
* [#1705](https://github.com/stripe/stripe-ruby/pull/1705) Require `V2::Amount` and `V2::DeletedObject` in gem <!-- .hark/changes/2025-10-13_helenye_require-v2-amount.change.md -->

## <a id="17-0-0"></a>17.0.0 - 2025-10-09
* [#1691](https://github.com/stripe/stripe-ruby/pull/1691) Remove manual promotion code test <!-- .hark/changes/2025-10-01_jar_remove-manual-promotion.change.md -->
* [#1687](https://github.com/stripe/stripe-ruby/pull/1687) Update CHANGELOG.md to point to right API version <!-- .hark/changes/2025-10-01_ramya_update-changelog-md.change.md -->
* [#1690](https://github.com/stripe/stripe-ruby/pull/1690) Update param in deprecation docs link <!-- .hark/changes/2025-10-01_xavdid_update-param-deprecation.change.md -->
* ⚠️ [#1698](https://github.com/stripe/stripe-ruby/pull/1698) Remove expanded instance variables after a resource has been updated <!-- .hark/changes/2025-10-07_mbroshi_remove-expanded-instance.change.md -->
  - ⚠️ Removes dynamically added instance variables on subsequent non-expanded updates to a resource that had previously been expanded. For example,
  ```ruby
  # expand `payments` field on an invoice
  invoice = Stripe::Invoice.retrieve(id: 'in_123', expand: ['payments'])

  # `pay` invoice without expanding `payments`, so that field would have stale data
  # Use `expand` to keep `payments` like this: `invoice.pay(expand: ['payments'])`
  invoice.pay

  # This is now nil instead of a stale Hash
  invoice.payments
  ```

## <a id="16-0-0"></a>16.0.0 - 2025-09-30
This release changes the pinned API version to `2025-09-30.clover`.

This release contains breaking changes (prefixed with ⚠️ below)

* [#1649](https://github.com/stripe/stripe-ruby/pull/1649) Explicitly define methods for RBIs and ship combined RBI for Tapioca <!-- .hark/changes/2025-09-03_helenye_explicitly-define-methods.change.md -->
  * Improvements for Tapioca
       * Explicitly define methods for attributes in RBIs to allow Tapioca to reflect them
       * Ship combined RBI for shorter Tapioca time
* ⚠️ [#1651](https://github.com/stripe/stripe-ruby/pull/1651) Build SDK w/ V2 OpenAPI spec <!-- .hark/changes/2025-09-09_xavdid_build-sdk-w.change.md -->
  - ⚠️ The delete methods for v2 APIs (the ones in the `StripeClient.v2` namespace) now return a `V2DeletedObject` which has the id of the object that has been deleted and a string representing the type of the object that has been deleted.
  - ⚠️ Deeply nested param hashes with no properties no longer have classes generated for them. Instead, they're typed as `T::Hash[String, T.untyped]`. Because there were no params, it's unlikely you were using these classes.
* ⚠️ [#1652](https://github.com/stripe/stripe-ruby/pull/1652) Deserialize inner types in resources for more detailed types <!-- .hark/changes/2025-09-23_helenye_deserialize-inner-types.change.md -->
  * ⚠️ Deserialize inner classes, so inner class types will now reflect generated inner classes
    * For example, `Stripe::Customer.address` is deserialized to specific a `Stripe::Customer::Address` class instead of the generic `Stripe::StripeObject`, as is suggested by the static type annotations
    * This should not affect any normal use cases of the SDK, as inner types remain children of `Stripe::StripeObject`
* ⚠️ [#1650](https://github.com/stripe/stripe-ruby/pull/1650) Add strongly typed EventNotifications <!-- .hark/changes/2025-09-24_xavdid_add-strongly-typed.change.md -->

  We've overhauled how V2 Events are handled in the SDK! This approach should provide a lot more information at authoring and compile time, leading to more robust integrations. As part of this process, there are a number of changes to be aware of.
  - Added matching `EventNotification` classes to every v2 `Event`
    - For example, there's now a `V1BillingMeterErrorReportTriggeredEventNotification` to match the existing `V1BillingMeterErrorReportTriggeredEvent`
    - Each notification class defines a `fetch_event()` method to retrieve its corresponding event
    - For events with related objects, there's a `fetch_related_object()` method that performs the API call and casts the response to the correct type on both the `EventNotification` and `Event`.
  - ⚠️ Rename function `StripeClient.parse_thin_event` to `StripeClient.parse_event_notification` and remove the `Stripe::ThinEvent` class.
      - This function now returns a `Stripe::V2::Core::EventNotification` (which is the shared base class that all of the more specific `Stripe::Event::*EventNotification` classes  share) instead of `Stripe::ThinEvent`. When applicable, these event notifications will have the `relatedObject` property and a `fetch_related_object()` function. They also have a `fetch_event()` method to retrieve their corresponding `Stripe::Events::*Event` instance.
      - If you parse an event the SDK doesn't have types for (e.g. it's newer than the SDK you're using), you'll get an instance of `Stripe::Events::UnknownEventNotification` instead of a more specific type. It has both the `related_object` property and the `fetch_related_object()` function (but they may be/return `nil`)
  - ⚠️ Move all Event Classes into the `Events` module
    - For example, `Stripe::V1BillingMeterErrorReportTriggeredEvent` is now `Stripe::Events::V1BillingMeterErrorReportTriggeredEvent`
* ⚠️ [#1664](https://github.com/stripe/stripe-ruby/pull/1664) Add `StripeContext` object <!-- .hark/changes/2025-09-25_xavdid_add-stripecontex-object.change.md -->
  - Add the `StripeContext` class. Previously you could set the stripe_context to only a string value. Now you can use the new class as well
  - ⚠️ Change `EventNotification` (formerly known as `ThinEvent`)'s `context` property from `string` to `StripeContext`
* ⚠️ [#1677](https://github.com/stripe/stripe-ruby/pull/1677) Move `V2.Event` API resources to `V2.Core.Events` <!-- .hark/changes/2025-09-29_xavdid_move-v2-event.change.md -->
  - ⚠️ Move `Stripe::V2::Event` and `Stripe::V2::EventDestination` to `Stripe::V2::Core::Event` and `Stripe::V2::Core::EventDestination` respectively. They now correctly match their API path
* ⚠️ [#1684](https://github.com/stripe/stripe-ruby/pull/1684) Drop support for Ruby < 2.6 & clarify version policy <!-- .hark/changes/2025-09-30_xavdid_drop-support-ruby.change.md -->
  - Read our new [language version support policy](https://docs.stripe.com/sdks/versioning?lang=ruby#stripe-sdk-language-version-support-policy)
      - ⚠️ In this release, we drop support for Ruby 2.3, 2.4, and 2.5
      -  Ruby 2.6 support is deprecated and will be removed in the next scheduled major release (March 2026)
* ⚠️ [#1670](https://github.com/stripe/stripe-ruby/pull/1670) Unify resource and service method parameters into one class <!-- .hark/changes/2025-09-30_xavdid_unify-resource-service.change.md -->
  * ⚠️ Resource and service request parameter types have been moved to the top-level and are shared.
    * For example, `Stripe::Account::CreateParams` and `Stripe::AccountService::CreateParams` have moved to `Stripe::AccountCreateParams`
    * This change only affects users who use Sorbet types for parameters
* ⚠️ [#1643](https://github.com/stripe/stripe-ruby/pull/1643) , [#1667](https://github.com/stripe/stripe-ruby/pull/1667), [#1680](https://github.com/stripe/stripe-ruby/pull/1680), [#1678](https://github.com/stripe/stripe-ruby/pull/1678) Update generated code based on incoming API changes in the `2025-09-30.clover` API version. <!-- .hark/changes/2025-09-23_stripe-openapi_1667-1680-1678.change.md -->
  * ⚠️ Remove support for `balance_report` and `payout_reconciliation_report` on `AccountSession::Component` and `AccountSession::CreateParams::Component`
  * Change `Invoice.id` to be required (i.e. not nilable).
  * Add support for new resource `BalanceSettings`
  * Add support for `retrieve` and `update` methods on resource `BalanceSettings`
  * Add support for `source` on `Discount`
  * Remove support for `coupon` on `Discount`, `PromotionCode::CreateParams`, and `PromotionCode`
  * Add support for `mb_way_payments`on `Account::Capability`, `Account::CreateParams::Capability`, and `Account::UpdateParams::Capability`
  * Add support for `trial_update_behavior` on `BillingPortal::Configuration::CreateParams::Feature::SubscriptionUpdate`, `BillingPortal::Configuration::Feature::SubscriptionUpdate`, and `BillingPortal::Configuration::UpdateParams::Feature::SubscriptionUpdate`
  * Add support for `mb_way` on `Charge::PaymentMethodDetail`, `ConfirmationToken::CreateParams::PaymentMethodDatum`, `ConfirmationToken::PaymentMethodPreview`, `PaymentIntent::ConfirmParams::PaymentMethodDatum`, `PaymentIntent::ConfirmParams::PaymentMethodOption`, `PaymentIntent::CreateParams::PaymentMethodDatum`, `PaymentIntent::CreateParams::PaymentMethodOption`, `PaymentIntent::PaymentMethodOption`, `PaymentIntent::UpdateParams::PaymentMethodDatum`, `PaymentIntent::UpdateParams::PaymentMethodOption`, `PaymentMethod::CreateParams`, `PaymentMethod`, `SetupIntent::ConfirmParams::PaymentMethodDatum`, `SetupIntent::CreateParams::PaymentMethodDatum`, and `SetupIntent::UpdateParams::PaymentMethodDatum`
  * Add support for `branding_settings` and `name_collection` on `Checkout::Session::CreateParams` and `Checkout::Session`
  * Add support for `excluded_payment_method_types` on `Checkout::Session::CreateParams`, `Checkout::Session`, `PaymentIntent::ConfirmParams`, and `PaymentIntent::UpdateParams`
  * Add support for `unit_label` on `Checkout::Session::CreateParams::LineItem::PriceDatum::ProductDatum`, `Invoice::AddLinesParams::Line::PriceDatum::ProductDatum`, `Invoice::UpdateLinesParams::Line::PriceDatum::ProductDatum`, `InvoiceLineItem::UpdateParams::PriceDatum::ProductDatum`, and `PaymentLink::CreateParams::LineItem::PriceDatum::ProductDatum`
  * Add support for `alma`, `billie`, and `satispay` on `Checkout::Session::CreateParams::PaymentMethodOption` and `Checkout::Session::PaymentMethodOption`
  * Add support for `demo_pay` on `Checkout::Session::CreateParams::PaymentMethodOption`
  * Add support for `capture_method` on `Checkout::Session::CreateParams::PaymentMethodOption::Affirm`, `Checkout::Session::CreateParams::PaymentMethodOption::AfterpayClearpay`, `Checkout::Session::CreateParams::PaymentMethodOption::AmazonPay`, `Checkout::Session::CreateParams::PaymentMethodOption::Card`, `Checkout::Session::CreateParams::PaymentMethodOption::Cashapp`, `Checkout::Session::CreateParams::PaymentMethodOption::Klarna`, `Checkout::Session::CreateParams::PaymentMethodOption::Link`, `Checkout::Session::CreateParams::PaymentMethodOption::Mobilepay`, `Checkout::Session::CreateParams::PaymentMethodOption::RevolutPay`, `Checkout::Session::PaymentMethodOption::Affirm`, `Checkout::Session::PaymentMethodOption::AfterpayClearpay`, `Checkout::Session::PaymentMethodOption::AmazonPay`, `Checkout::Session::PaymentMethodOption::Card`, `Checkout::Session::PaymentMethodOption::Cashapp`, `Checkout::Session::PaymentMethodOption::Klarna`, `Checkout::Session::PaymentMethodOption::Link`, `Checkout::Session::PaymentMethodOption::Mobilepay`, and `Checkout::Session::PaymentMethodOption::RevolutPay`
  * Add support for `flexible` on `Checkout::Session::CreateParams::SubscriptionDatum::BillingMode`, `Invoice::CreatePreviewParams::ScheduleDetail::BillingMode`, `Invoice::CreatePreviewParams::SubscriptionDetail::BillingMode`, `Quote::CreateParams::SubscriptionDatum::BillingMode`, `Quote::SubscriptionDatum::BillingMode`, `Subscription::BillingMode`, `Subscription::CreateParams::BillingMode`, `Subscription::MigrateParams::BillingMode`, `SubscriptionSchedule::BillingMode`, and `SubscriptionSchedule::CreateParams::BillingMode`
  * Add support for `business_name` and `individual_name` on `Checkout::Session::CollectedInformation`, `Checkout::Session::CustomerDetail`, `Customer::CreateParams`, `Customer::UpdateParams`, and `Customer`
  * Add support for `chargeback_loss_reason_code` on `Dispute::PaymentMethodDetail::Klarna`
  * Add support for `net_amount` and `proration_details` on `InvoiceItem`
  * Remove support for `iterations` on `Invoice::CreatePreviewParams::ScheduleDetail::Phase`, `SubscriptionSchedule::CreateParams::Phase`, and `SubscriptionSchedule::UpdateParams::Phase`
  * Add support for `fraud_disputability_likelihood` and `risk_assessment` on `Issuing::Authorization::CreateParams`
  * Add support for `second_line` on `Issuing::Card`
  * Add support for `fr_meal_voucher_conecs` on `PaymentMethodConfiguration::CreateParams` and `PaymentMethodConfiguration::UpdateParams`
  * Remove support for `link` and `pay_by_bank` on `PaymentMethod::UpdateParams`
  * Add support for `promotion` on `PromotionCode::CreateParams` and `PromotionCode`
  * Add support for `provider` on `Tax::Settings::Default`
  * Add support for `bbpos_wisepad3` on `Terminal::Configuration::CreateParams`, `Terminal::Configuration::UpdateParams`, and `Terminal::Configuration`
  * Add support for `address_kana`, `address_kanji`, `display_name_kana`, `display_name_kanji`, and `phone` on `Terminal::Location::CreateParams`, `Terminal::Location::UpdateParams`, and `Terminal::Location`
  * Change `Terminal::Location::CreateParams.address` to be optional
  * Change `Terminal::Location::CreateParams.display_name` to be optional

## <a id="15-5-0"></a>15.5.0 - 2025-08-27
This release changes the pinned API version to `2025-08-27.basil`.

* [#1633](https://github.com/stripe/stripe-ruby/pull/1633) Remove double `T.nilable` before every emptyable field in update methods <!-- .hark/changes/2025-08-11_helenye_remove-double-t.change.md -->
* [#1637](https://github.com/stripe/stripe-ruby/pull/1637) Add `stripe_client` usage tracking for StripeClient <!-- .hark/changes/2025-08-25_helenye_add-stripeclient-usage.change.md -->
* [#1638](https://github.com/stripe/stripe-ruby/pull/1638) Add section on private preview SDKs in readme <!-- .hark/changes/2025-08-27_ramya_add-section-private.change.md -->
* [#1631](https://github.com/stripe/stripe-ruby/pull/1631) Update generated code. <!-- .hark/changes/2025-08-27_stripe-openapi_update-generated-code.change.md -->
  * Add support for `balance_report`, `payout_details`, and `payout_reconciliation_report` on `AccountSession::Component` and `AccountSession::CreateParams::Component`
  * Add support for `name` on `BillingPortal::Configuration::CreateParams`, `BillingPortal::Configuration::UpdateParams`, and `BillingPortal::Configuration`
  * Add support for `installments` on `Charge::PaymentMethodDetail::Alma`
  * Add support for `transaction_id` on `Charge::PaymentMethodDetail::Alma`, `Charge::PaymentMethodDetail::AmazonPay`, `Charge::PaymentMethodDetail::Billie`, `Charge::PaymentMethodDetail::KakaoPay`, `Charge::PaymentMethodDetail::KrCard`, `Charge::PaymentMethodDetail::NaverPay`, `Charge::PaymentMethodDetail::Payco`, `Charge::PaymentMethodDetail::RevolutPay`, `Charge::PaymentMethodDetail::SamsungPay`, and `Charge::PaymentMethodDetail::Satispay`
  * Add support for `location` and `reader` on `Charge::PaymentMethodDetail::Paynow`
  * Add support for `amount_includes_iof` on `Checkout::Session::CreateParams::PaymentMethodOption::Pix`, `Checkout::Session::PaymentMethodOption::Pix`, `PaymentIntent::ConfirmParams::PaymentMethodOption::Pix`, `PaymentIntent::CreateParams::PaymentMethodOption::Pix`, `PaymentIntent::PaymentMethodOption::Pix`, and `PaymentIntent::UpdateParams::PaymentMethodOption::Pix`
  * Add support for `metadata` and `period` on `Invoice::CreatePreviewParams::ScheduleDetail::Phase::AddInvoiceItem`, `Subscription::CreateParams::AddInvoiceItem`, `Subscription::UpdateParams::AddInvoiceItem`, `SubscriptionSchedule::CreateParams::Phase::AddInvoiceItem`, `SubscriptionSchedule::Phase::AddInvoiceItem`, and `SubscriptionSchedule::UpdateParams::Phase::AddInvoiceItem`
  * Add support for `exp_month` and `exp_year` on `Issuing::Card::CreateParams`
  * Add support for `excluded_payment_method_types` on `PaymentIntent::CreateParams` and `PaymentIntent`
  * Add support for `payout_method` on `Payout::CreateParams` and `Payout`
  * Add support for `mxn` on `Terminal::Configuration::CreateParams::Tipping`, `Terminal::Configuration::Tipping`, and `Terminal::Configuration::UpdateParams::Tipping`
  * Add support for `card` on `Terminal::Reader::PresentPaymentMethodParams`

## <a id="15-4-0"></a>15.4.0 - 2025-07-30
This release changes the pinned API version to `2025-07-30.basil`.

* [#1627](https://github.com/stripe/stripe-ruby/pull/1627) Update generated code <!-- .hark/changes/2025-07-30_stripe-openapi_update-generated-code.change.md -->
  * Add support for `instant_payouts_promotion` on `AccountSession::Component` and `AccountSession::CreateParams::Component`
  * Add support for `adjustable_quantity` on `BillingPortal::Configuration::CreateParams::Feature::SubscriptionUpdate::Product`, `BillingPortal::Configuration::Feature::SubscriptionUpdate::Product`, and `BillingPortal::Configuration::UpdateParams::Feature::SubscriptionUpdate::Product`
  * Add support for `transaction_id` on `Charge::PaymentMethodDetail::Cashapp`
  * Add support for `origin_context` on `Checkout::Session::CreateParams` and `Checkout::Session`
  * Add support for `template` on `Checkout::Session::CreateParams::InvoiceCreation::InvoiceDatum::RenderingOption`, `Checkout::Session::InvoiceCreation::InvoiceDatum::RenderingOption`, `PaymentLink::CreateParams::InvoiceCreation::InvoiceDatum::RenderingOption`, `PaymentLink::InvoiceCreation::InvoiceDatum::RenderingOption`, and `PaymentLink::UpdateParams::InvoiceCreation::InvoiceDatum::RenderingOption`
  * Add support for `setup_future_usage` on `Checkout::Session::CreateParams::PaymentMethodOption::Pix` and `Checkout::Session::PaymentMethodOption::Pix`
  * Change `Identity::VerificationSession::RelatedPerson.account` to be required
  * Change `Identity::VerificationSession::RelatedPerson.person` to be required
  * Add support for `duration` on `Invoice::CreatePreviewParams::ScheduleDetail::Phase`, `SubscriptionSchedule::CreateParams::Phase`, and `SubscriptionSchedule::UpdateParams::Phase`
  * Change type of `Invoice::CreatePreviewParams::SubscriptionDetail.cancel_at`, `Subscription::CreateParams.cancel_at`, and `Subscription::UpdateParams.cancel_at` from `DateTime` to `DateTime | enum('max_period_end'|'min_period_end')`
  * Add support for `price_data` on `PaymentLink::CreateParams::LineItem`
  * Change `PaymentLink::CreateParams::LineItem.price` to be optional
  * Add support for `standard` on `Tax::Registration::CountryOption::Ae`, `Tax::Registration::CountryOption::Au`, `Tax::Registration::CountryOption::Ch`, `Tax::Registration::CountryOption::Gb`, `Tax::Registration::CountryOption::Jp`, `Tax::Registration::CountryOption::No`, `Tax::Registration::CountryOption::Nz`, `Tax::Registration::CountryOption::Sg`, `Tax::Registration::CreateParams::CountryOption::Ae`, `Tax::Registration::CreateParams::CountryOption::Al`, `Tax::Registration::CreateParams::CountryOption::Ao`, `Tax::Registration::CreateParams::CountryOption::Au`, `Tax::Registration::CreateParams::CountryOption::Aw`, `Tax::Registration::CreateParams::CountryOption::B`, `Tax::Registration::CreateParams::CountryOption::Ba`, `Tax::Registration::CreateParams::CountryOption::Bb`, `Tax::Registration::CreateParams::CountryOption::Bd`, `Tax::Registration::CreateParams::CountryOption::Bf`, `Tax::Registration::CreateParams::CountryOption::Bh`, `Tax::Registration::CreateParams::CountryOption::Cd`, `Tax::Registration::CreateParams::CountryOption::Ch`, `Tax::Registration::CreateParams::CountryOption::Et`, `Tax::Registration::CreateParams::CountryOption::Gb`, `Tax::Registration::CreateParams::CountryOption::Gn`, `Tax::Registration::CreateParams::CountryOption::Is`, `Tax::Registration::CreateParams::CountryOption::Jp`, `Tax::Registration::CreateParams::CountryOption::Me`, `Tax::Registration::CreateParams::CountryOption::Mk`, `Tax::Registration::CreateParams::CountryOption::Mr`, `Tax::Registration::CreateParams::CountryOption::No`, `Tax::Registration::CreateParams::CountryOption::Nz`, `Tax::Registration::CreateParams::CountryOption::Om`, `Tax::Registration::CreateParams::CountryOption::R`, `Tax::Registration::CreateParams::CountryOption::Sg`, `Tax::Registration::CreateParams::CountryOption::Sr`, `Tax::Registration::CreateParams::CountryOption::Uy`, `Tax::Registration::CreateParams::CountryOption::Za`, and `Tax::Registration::CreateParams::CountryOption::Zw`
  * Add support for `aed`, `bgn`, `huf`, and `ron` on `Terminal::Configuration::CreateParams::Tipping`, `Terminal::Configuration::Tipping`, and `Terminal::Configuration::UpdateParams::Tipping`

## <a id="15-3-0"></a>15.3.0 - 2025-07-01
This release changes the pinned API version to `2025-06-30.basil`.

* [#1620](https://github.com/stripe/stripe-ruby/pull/1620) Fix `raw_request` example in README <!-- .hark/changes/2025-06-16_ramya_fix-rawrequest-example.change.md -->
* [#1619](https://github.com/stripe/stripe-ruby/pull/1619) Updated StripeClient snippets in README <!-- .hark/changes/2025-06-23_prathmesh_updated-stripeclient-snippets.change.md -->
* [#1615](https://github.com/stripe/stripe-ruby/pull/1615) Update README to mention that APIResource.request was removed <!-- .hark/changes/2025-07-01_helenye_update-readme-mention.change.md -->
* [#1618](https://github.com/stripe/stripe-ruby/pull/1618) Update generated code <!-- .hark/changes/2025-07-01_stripe-openapi_update-generated-code.change.md -->
  * Add support for `migrate` method on resource `Subscription`
  * Add support for `collect_payment_method` and `confirm_payment_intent` methods on resource `Terminal::Reader`
  * Add support for `crypto_payments` on `Account::Capability`, `Account::CreateParams::Capability`, and `Account::UpdateParams::Capability`
  * Add support for `proof_of_address` on `Account::CreateParams::Document` and `Account::UpdateParams::Document`
  * Add support for `monthly_payout_days` and `weekly_payout_days` on `Account::CreateParams::Setting::Payout::Schedule`, `Account::Setting::Payout::Schedule`, and `Account::UpdateParams::Setting::Payout::Schedule`
  * Change `Account::Setting::Invoice.hosted_payment_method_save` to be required
  * Add support for `crypto` on `Charge::PaymentMethodDetail`, `ConfirmationToken::CreateParams::PaymentMethodDatum`, `ConfirmationToken::PaymentMethodPreview`, `PaymentIntent::ConfirmParams::PaymentMethodDatum`, `PaymentIntent::ConfirmParams::PaymentMethodOption`, `PaymentIntent::CreateParams::PaymentMethodDatum`, `PaymentIntent::CreateParams::PaymentMethodOption`, `PaymentIntent::PaymentMethodOption`, `PaymentIntent::UpdateParams::PaymentMethodDatum`, `PaymentIntent::UpdateParams::PaymentMethodOption`, `PaymentMethod::CreateParams`, `PaymentMethod`, `SetupIntent::ConfirmParams::PaymentMethodDatum`, `SetupIntent::CreateParams::PaymentMethodDatum`, and `SetupIntent::UpdateParams::PaymentMethodDatum`
  * Change type of `Charge::PaymentMethodDetail::Card::Installment::Plan.type`, `ConfirmationToken::CreateParams::PaymentMethodOption::Card::Installment::Plan.type`, `ConfirmationToken::PaymentMethodOption::Card::Installment::Plan.type`, `Invoice::CreateParams::PaymentSetting::PaymentMethodOption::Card::Installment::Plan.type`, `Invoice::UpdateParams::PaymentSetting::PaymentMethodOption::Card::Installment::Plan.type`, `PaymentIntent::ConfirmParams::PaymentMethodOption::Card::Installment::Plan.type`, `PaymentIntent::CreateParams::PaymentMethodOption::Card::Installment::Plan.type`, `PaymentIntent::PaymentMethodOption::Card::Installment::AvailablePlan.type`, `PaymentIntent::PaymentMethodOption::Card::Installment::Plan.type`, and `PaymentIntent::UpdateParams::PaymentMethodOption::Card::Installment::Plan.type` from `literal('fixed_count')` to `enum('bonus'|'fixed_count'|'revolving')`
  * Add support for `subscriptions` on `Checkout::Session::CreateParams::PaymentMethodOption::Klarna`, `PaymentIntent::ConfirmParams::PaymentMethodOption::Klarna`, `PaymentIntent::CreateParams::PaymentMethodOption::Klarna`, and `PaymentIntent::UpdateParams::PaymentMethodOption::Klarna`
  * Add support for `billing_mode` on `Checkout::Session::CreateParams::SubscriptionDatum`, `Invoice::CreatePreviewParams::ScheduleDetail`, `Invoice::CreatePreviewParams::SubscriptionDetail`, `Quote::CreateParams::SubscriptionDatum`, `Quote::SubscriptionDatum`, `Subscription::CreateParams`, `SubscriptionSchedule::CreateParams`, `SubscriptionSchedule`, and `Subscription`
  * Change type of `Dispute.enhanced_eligibility_types` from `literal('visa_compelling_evidence_3')` to `enum('visa_compelling_evidence_3'|'visa_compliance')`
  * Add support for `related_person` on `Identity::VerificationSession::CreateParams` and `Identity::VerificationSession`
  * Add support for `matching` on `Identity::VerificationSession::Option`
  * Add support for `klarna` on `Mandate::PaymentMethodDetail`, `SetupIntent::ConfirmParams::PaymentMethodOption`, `SetupIntent::CreateParams::PaymentMethodOption`, `SetupIntent::PaymentMethodOption`, and `SetupIntent::UpdateParams::PaymentMethodOption`
  * Add support for `on_demand` on `PaymentIntent::ConfirmParams::PaymentMethodOption::Klarna`, `PaymentIntent::CreateParams::PaymentMethodOption::Klarna`, and `PaymentIntent::UpdateParams::PaymentMethodOption::Klarna`
  * Change type of `PaymentIntent::ConfirmParams::PaymentMethodOption::Klarna.setup_future_usage`, `PaymentIntent::CreateParams::PaymentMethodOption::Klarna.setup_future_usage`, `PaymentIntent::PaymentMethodOption::Klarna.setup_future_usage`, and `PaymentIntent::UpdateParams::PaymentMethodOption::Klarna.setup_future_usage` from `literal('none')` to `enum('none'|'off_session'|'on_session')`
  * Add support for `ua` on `Tax::Registration::CountryOption` and `Tax::Registration::CreateParams::CountryOption`
  * Change type of `Terminal::Location::UpdateParams.display_name` from `string` to `emptyable(string)`
  * Add support for `collect_payment_method` and `confirm_payment_intent` on `Terminal::Reader::Action`
  * Add support for `status` on `Treasury::FinancialAccount::ListParams`

## <a id="15-2-1"></a>15.2.1 - 2025-06-04
* [#1617](https://github.com/stripe/stripe-ruby/pull/1617) Fix `nil` requestor in `Webhook.construct_event` to allow for event data refresh <!-- .hark/changes/2025-06-04_helenye_fix-nil-requestor.change.md -->
  * Fix bug where `Event` constructed from `Webhook.construct_event` could not be refreshed due to a `nil` APIRequestor
    * Raised in https://github.com/stripe/stripe-ruby/issues/1616

## <a id="15-2-0"></a>15.2.0 - 2025-05-29
This release changes the pinned API version to `2025-05-28.basil`.

* [#1601](https://github.com/stripe/stripe-ruby/pull/1601) Adds CONTRIBUTING.md <!-- .hark/changes/2025-05-02_jar_adds-contributing-md.change.md -->
* [#1605](https://github.com/stripe/stripe-ruby/pull/1605) Update generated code <!-- .hark/changes/2025-05-27_stripe-openapi_update-generated-code.change.md -->
  * Add support for `attach_payment` method on resource `Invoice`
  * Add support for `collect_inputs` method on resource `Terminal::Reader`
  * Add support for `succeed_input_collection` and `timeout_input_collection` test helper methods on resource `Terminal::Reader`
  * Add support for `pix_payments` on `Account::Capability`, `Account::CreateParams::Capability`, and `Account::UpdateParams::Capability`
  * Add support for `disputes_list` and `payment_disputes` on `AccountSession::Component` and `AccountSession::CreateParams::Component`
  * Add support for `refund_and_dispute_prefunding` on `Balance`
  * Add support for `balance_type` on `BalanceTransaction`
  * Change `Billing::Alert::CreateParams::UsageThreshold.meter` to be required
  * Add support for `location` and `reader` on `Charge::PaymentMethodDetail::Affirm` and `Charge::PaymentMethodDetail::WechatPay`
  * Add support for `payment_method_remove` on `Checkout::Session::CreateParams::SavedPaymentMethodOption`
  * Add support for `setup_future_usage` on `Checkout::Session::PaymentMethodOption::NaverPay`
  * Change `ConfirmationToken::PaymentMethodPreview::NaverPay.buyer_id` and `PaymentMethod::NaverPay.buyer_id` to be required
  * Add support for `post_payment_amount` and `pre_payment_amount` on `CreditNote`
  * Add support for `sex`, `unparsed_place_of_birth`, and `unparsed_sex` on `Identity::VerificationReport::Document` and `Identity::VerificationSession::VerifiedOutput`
  * Add support for `billing_thresholds` on `Invoice::CreatePreviewParams::ScheduleDetail::Phase::Item`, `Invoice::CreatePreviewParams::ScheduleDetail::Phase`, `Invoice::CreatePreviewParams::SubscriptionDetail::Item`, `Subscription::CreateParams::Item`, `Subscription::CreateParams`, `Subscription::UpdateParams::Item`, `Subscription::UpdateParams`, `SubscriptionItem::CreateParams`, `SubscriptionItem::UpdateParams`, `SubscriptionItem`, `SubscriptionSchedule::CreateParams::DefaultSetting`, `SubscriptionSchedule::CreateParams::Phase::Item`, `SubscriptionSchedule::CreateParams::Phase`, `SubscriptionSchedule::DefaultSetting`, `SubscriptionSchedule::Phase::Item`, `SubscriptionSchedule::Phase`, `SubscriptionSchedule::UpdateParams::DefaultSetting`, `SubscriptionSchedule::UpdateParams::Phase::Item`, `SubscriptionSchedule::UpdateParams::Phase`, and `Subscription`
  * Add support for `satispay` on `PaymentIntent::ConfirmParams::PaymentMethodOption`, `PaymentIntent::CreateParams::PaymentMethodOption`, `PaymentIntent::PaymentMethodOption`, and `PaymentIntent::UpdateParams::PaymentMethodOption`
  * Add support for `capture_method` on `PaymentIntent::PaymentMethodOption::Billie`
  * Add support for `kakao_pay`, `kr_card`, `naver_pay`, `payco`, and `samsung_pay` on `PaymentMethodConfiguration::CreateParams`, `PaymentMethodConfiguration::UpdateParams`, and `PaymentMethodConfiguration`
  * Add support for `network_decline_code` on `Refund::DestinationDetail::Paypal`
  * Add support for `metadata` on `Tax::Calculation::CreateParams::LineItem` and `Tax::CalculationLineItem`
  * Add support for `return_url` on `Terminal::Reader::Action::ProcessPaymentIntent::ProcessConfig` and `Terminal::Reader::ProcessPaymentIntentParams::ProcessConfig`
  * Add support for `collect_inputs` on `Terminal::Reader::Action`

## <a id="15-1-0"></a>15.1.0 - 2025-04-30
This release changes the pinned API version to `2025-04-30.basil`.

* [#1581](https://github.com/stripe/stripe-ruby/pull/1581) Added rubocop exclusion for generated tests <!-- .hark/changes/2025-04-11_prathmesh_added-rubocop-exclusion.change.md -->
* [#1583](https://github.com/stripe/stripe-ruby/pull/1583) Include new Ruby 3.4 in CI <!-- .hark/changes/2025-04-15_prathmesh_include-new-ruby.change.md -->
* [#1585](https://github.com/stripe/stripe-ruby/pull/1585) Updated rubocop from 1.57.2 to 1.75.2 <!-- .hark/changes/2025-04-16_prathmesh_updated-rubocop-1.change.md -->
* [#1566](https://github.com/stripe/stripe-ruby/pull/1566) Update generated code <!-- .hark/changes/2025-04-24_stripe-openapi_update-generated-code.change.md -->
  * Add support for `minority_owned_business_designation` on `Account::BusinessProfile`, `Account::CreateParams::BusinessProfile`, and `Account::UpdateParams::BusinessProfile`
  * Add support for `registration_date` on `Account::Company`, `Account::CreateParams::Company`, `Account::UpdateParams::Company`, and `Token::CreateParams::Account::Company`
  * Add support for `us_cfpb_data` on `Account::CreateParams`, `Account::UpdateParams`, `AccountPerson::CreateParams`, `AccountPerson::UpdateParams`, `Person`, and `Token::CreateParams::Person`
  * Add support for `tax_id` on `Charge::BillingDetail`, `ConfirmationToken::CreateParams::PaymentMethodDatum::BillingDetail`, `ConfirmationToken::PaymentMethodPreview::BillingDetail`, `PaymentIntent::ConfirmParams::PaymentMethodDatum::BillingDetail`, `PaymentIntent::CreateParams::PaymentMethodDatum::BillingDetail`, `PaymentIntent::UpdateParams::PaymentMethodDatum::BillingDetail`, `PaymentMethod::BillingDetail`, `PaymentMethod::CreateParams::BillingDetail`, `PaymentMethod::UpdateParams::BillingDetail`, `SetupIntent::ConfirmParams::PaymentMethodDatum::BillingDetail`, `SetupIntent::CreateParams::PaymentMethodDatum::BillingDetail`, `SetupIntent::UpdateParams::PaymentMethodDatum::BillingDetail`, `TestHelpers::ConfirmationToken::CreateParams::PaymentMethodDatum::BillingDetail`, and `Treasury::OutboundPayment::CreateParams::DestinationPaymentMethodDatum::BillingDetail`
  * Add support for `wallet_options` on `Checkout::Session::CreateParams` and `Checkout::Session`
  * Add support for `provider` on `Checkout::Session::AutomaticTax`, `Invoice::AutomaticTax`, and `Quote::AutomaticTax`
  * Add support for `payment_method_options` on `ConfirmationToken::CreateParams` and `TestHelpers::ConfirmationToken::CreateParams`
  * Add support for `installments` on `ConfirmationToken::PaymentMethodOption::Card`
  * Add support for `context` on `Event`
  * Change type of `InvoiceLineItem::Parent::SubscriptionItemDetail.subscription` from `string` to `nullable(string)`
  * Add support for `billie` on `PaymentIntent::ConfirmParams::PaymentMethodOption`, `PaymentIntent::CreateParams::PaymentMethodOption`, `PaymentIntent::PaymentMethodOption`, and `PaymentIntent::UpdateParams::PaymentMethodOption`
  * Add support for `pix` on `PaymentMethodConfiguration::CreateParams`, `PaymentMethodConfiguration::UpdateParams`, and `PaymentMethodConfiguration`
  * Add support for `klarna` on `PaymentMethodDomain`
  * Add support for `pending_reason` on `Refund`
  * Change type of `Tax::CalculationLineItem.reference` from `nullable(string)` to `string`
  * Add support for `aw`, `az`, `bd`, `bf`, `bj`, `cm`, `cv`, `et`, `in`, `kg`, `la`, and `ph` on `Tax::Registration::CountryOption` and `Tax::Registration::CreateParams::CountryOption`

## <a id="13-5-1"></a>13.5.1 - 2025-04-21
* [#1576](https://github.com/stripe/stripe-ruby/pull/1576) Explicitly pass through custom headers in retrieve <!-- .hark/changes/2025-04-21_helenye_explicitly-pass-through.change.md -->
  * Fix custom options passing for resource-based retrieve

## <a id="15-0-0"></a>15.0.0 - 2025-04-09

### Breaking change
* [#1571](https://github.com/stripe/stripe-ruby/pull/1571) Validate all instance variable keys returned from the API <!-- .hark/changes/2025-04-08_helenye_validate-all-instance.change.md -->
  * Validate all keys returned from the API, including custom response fields, to make sure they can be set in an instance variable, as brought up in https://github.com/stripe/stripe-ruby/issues/1564
    * We do not set instance variables for invalid field names (as defined by the [Ruby spec](https://ruby-doc.org/docs/ruby-doc-bundle/Manual/man-1.4/syntax.html#ident)). We recommend for custom hash map response fields, use the `[]` accessor.
       ```ruby
       c = client.v1.customers.retrieve("cus_123")
       c.metadata["invalid-variable-name!"]
       c.metadata["valid_key_name_works_too"]
      ```
* [#1573](https://github.com/stripe/stripe-ruby/pull/1573) Remove link for stale youtube video playlist <!-- .hark/changes/2025-04-08_ramya_remove-link-stale.change.md -->
* [#1575](https://github.com/stripe/stripe-ruby/pull/1575) Remove unused youtube playlist link <!-- .hark/changes/2025-04-08_ramya_remove-unused-youtube.change.md -->
* [#1576](https://github.com/stripe/stripe-ruby/pull/1576) Explicitly pass through custom headers in retrieve <!-- .hark/changes/2025-04-09_helenye_explicitly-pass-through.change.md -->
  * Fix custom options passing for resource-based retrieve
* ⚠️ [#1574](https://github.com/stripe/stripe-ruby/pull/1574) Rename `object_id` in V2::Core::EventService::ListParams to `object_id_` <!-- .hark/changes/2025-04-09_helenye_rename-objectid-v2.change.md -->
  * ⚠️ Change name of parameter from `object_id` to `object_id_` on `Stripe::V2::Core::EventService::ListParams` to avoid conflict with Ruby native attribute, as found in https://github.com/stripe/stripe-ruby/issues/1567
  * This is a no-op unless you are using this specific parameter that was introduced in `v14.0.0`

## <a id="14-0-0"></a>14.0.0 - 2025-04-01
This release changes the pinned API version to `2025-03-31.basil`.

* [#1559](https://github.com/stripe/stripe-ruby/pull/1559) Add RBI annotations for fields and params <!-- .hark/changes/2025-03-31_helenye_add-rbi-annotations.change.md -->
  * Adds explicit field types for resources and parameters for methods, and add RBI static annotations for all resources and services
  ![image](https://github.com/user-attachments/assets/1b6cd994-d3ea-4f47-8487-f5c7b9ebf885)
  * See [the wiki](https://github.com/stripe/stripe-ruby/wiki/Static-Type-Annotations) for more details
* ⚠️ [#1543](https://github.com/stripe/stripe-ruby/pull/1543) Support for APIs in the new API version 2025-03-31.basil <!-- .hark/changes/2025-03-31_stripe-openapi_support-apis-new.change.md -->

  This release changes the pinned API version to `2025-03-31.basil`.

  ### ⚠️ Breaking changes  due to changes in the Stripe API

  Please review details for the breaking changes and alternatives in the [Stripe API changelog](https://docs.stripe.com/changelog/basil) before upgrading.

  * Remove support for resources `SubscriptionItemUsageRecordSummary` and `SubscriptionItemUsageRecord`
  * Remove support for `create` method on resource `SubscriptionItemUsageRecord`
  * Remove support for `list` method on resource `SubscriptionItemUsageRecordSummary`
  * Remove support for `upcomingLines` and `upcoming` methods on resource `Invoice`

  ### ⚠️ Other breaking changes in the SDK
  * [#1553](https://github.com/stripe/stripe-ruby/pull/1553) Remove public idempotent_replayed? method
    * ⚠️ Remove the `idempotent_replayed?` method on `StripeError`
      * The information is accessible indirectly via the raw response headers, `StripeResponse.http_headers`. For example, use `resource.last_response.http_headers['Idempotent-Replayed']`

  ### Additions to the Stripe API

  * Add support for new resource `InvoicePayment`
  * Add support for `list` and `retrieve` methods on resource `InvoicePayment`

## <a id="13-5-0"></a>13.5.0 - 2025-02-24
This release changes the pinned API version to `2025-02-24.acacia`.

* [#1533](https://github.com/stripe/stripe-ruby/pull/1533) add codeowners file <!-- .hark/changes/2025-02-13_xavdid_add-codeowners-file.change.md -->
* [#1536](https://github.com/stripe/stripe-ruby/pull/1536) Fix InvoiceLineItem parent class <!-- .hark/changes/2025-02-21_helenye_fix-invoicelinei-parent.change.md -->
  * Fix bug where `Stripe::InvoiceLineItem` had the incorrect parent class, making it error when `update` was called
* [#1534](https://github.com/stripe/stripe-ruby/pull/1534) Update generated code <!-- .hark/changes/2025-02-24_stripe-openapi_update-generated-code.change.md -->
  * Fixed `Stripe::InvoiceLineItem.update` method.

## <a id="13-4-1"></a>13.4.1 - 2025-01-28
* ⚠️ [#1528](https://github.com/stripe/stripe-ruby/pull/1528) Update generated code <!-- .hark/changes/2025-01-28_stripe-openapi_update-generated-code.change.md -->
  * ⚠️ Bugfix: `invoice` and `line_item_id` can be passed to `update` method in `InvoiceLineItem`.

## <a id="13-4-0"></a>13.4.0 - 2025-01-27
This release changes the pinned API version to `2025-01-27.acacia`.

* [#1515](https://github.com/stripe/stripe-ruby/pull/1515) Added CONTRIBUTING.md file <!-- .hark/changes/2025-01-15_jar_added-contributing-md.change.md -->
* [#1513](https://github.com/stripe/stripe-ruby/pull/1513) add justfile <!-- .hark/changes/2025-01-16_xavdid_add-justfile.change.md -->
* [#1519](https://github.com/stripe/stripe-ruby/pull/1519) Fixed typos in CONTRIBUTING.MD <!-- .hark/changes/2025-01-17_jar_fixed-typos-contributing.change.md -->
* [#1521](https://github.com/stripe/stripe-ruby/pull/1521) pipe rubocop output to devnull <!-- .hark/changes/2025-01-17_xavdid_pipe-rubocop-output.change.md -->
* [#1510](https://github.com/stripe/stripe-ruby/pull/1510) Update generated code <!-- .hark/changes/2025-01-27_stripe-openapi_update-generated-code.change.md -->
  * Add support for `close` method on resource `Treasury.FinancialAccount`

## <a id="13-3-1"></a>13.3.1 - 2025-01-13
* [#1508](https://github.com/stripe/stripe-ruby/pull/1508) Added pull request template <!-- .hark/changes/2024-12-19_jar_added-pull-request.change.md -->
* [#1512](https://github.com/stripe/stripe-ruby/pull/1512) Import global configuration for options not available on StripeClient options <!-- .hark/changes/2025-01-13_helenye_import-global-configuratio.change.md -->
  * Fixes bug where `StripeClient` was not falling back to global options for options that are not available to be set per-client
* [#1518](https://github.com/stripe/stripe-ruby/pull/1518) Pin ubuntu version in Test action <!-- .hark/changes/2025-01-13_jar_pin-ubuntu-version.change.md -->
* [#1516](https://github.com/stripe/stripe-ruby/pull/1516) ThinEvent reason and livemode <!-- .hark/changes/2025-01-13_jar_thinevent-reason-livemode.change.md -->
  - Add `livemode` and optional `reason` fields to ThinEvent

## <a id="13-3-0"></a>13.3.0 - 2024-12-18
This release changes the pinned API version to `2024-12-18.acacia`.

* [#1507](https://github.com/stripe/stripe-ruby/pull/1507) Pass requestor to all deserialized objects including lists <!-- .hark/changes/2024-12-17_helenye_pass-requestor-all.change.md -->
  * Fixes bug where `StripeObject` retrieved from lists could not be used to make requests, such as `refresh`
* [#1500](https://github.com/stripe/stripe-ruby/pull/1500) Update generated code <!-- .hark/changes/2024-12-18_stripe-openapi_update-generated-code.change.md -->

## <a id="13-2-0"></a>13.2.0 - 2024-11-20
This release changes the pinned API version to `2024-11-20.acacia`.

* [#1486](https://github.com/stripe/stripe-ruby/pull/1486) Update generated code <!-- .hark/changes/2024-11-20_stripe-openapi_update-generated-code.change.md -->
  * Add support for `respond` test helper method on resource `Issuing.Authorization`

## <a id="13-1-2"></a>13.1.2 - 2024-11-15
* [#1488](https://github.com/stripe/stripe-ruby/pull/1488) Fix incorrect key in param encoding <!-- .hark/changes/2024-11-15_helenye_fix-incorrect-key.change.md -->

## <a id="13-1-1"></a>13.1.1 - 2024-11-06
* [#1483](https://github.com/stripe/stripe-ruby/pull/1483) Fix APIResource#retrieve not sending `stripe_version` <!-- .hark/changes/2024-11-06_helenye_fix-apiresource-retrieve-stripe-version.change.md -->

## <a id="13-1-0"></a>13.1.0 - 2024-10-29
This release changes the pinned API version to `2024-10-28.acacia`.

* [#1476](https://github.com/stripe/stripe-ruby/pull/1476) Fix APIResource#retrieve bug not returning instance of custom resources <!-- .hark/changes/2024-10-28_helenye_fix-apiresource-retrieve-custom-resources.change.md -->
  * Fix bug in APIResource#refresh and APIResource#retrieve where they returned an instance of `StripeObject` for custom resources. They should now return the instance of the custom resource.
* [#1472](https://github.com/stripe/stripe-ruby/pull/1472) Update generated code <!-- .hark/changes/2024-10-29_stripe-openapi_update-generated-code.change.md -->
  * Add support for `submit_card` test helper method on resource `Issuing.Card`
  * Add support for new resource `V2.EventDestinations`
  * Add support for `create`, `retrieve`, `update`, `list`, `delete`, `disable`, `enable` and `ping` methods on resource `V2.EventDestinations`

## <a id="13-0-2"></a>13.0.2 - 2024-10-23
* [#1473](https://github.com/stripe/stripe-ruby/pull/1473) Always return the result of APIResource#refresh in APIResource.retrieve <!-- .hark/changes/2024-10-23_helenye_always-return-result.change.md -->
  * Fix bug where we would not return the mutated `self` object when calling `APIResource.retrieve`

## <a id="13-0-1"></a>13.0.1 - 2024-10-18
* [#1470](https://github.com/stripe/stripe-ruby/pull/1470) Cleaned up examples and added documentation <!-- .hark/changes/2024-10-10_jar_cleaned-up-examples.change.md -->
* [#1471](https://github.com/stripe/stripe-ruby/pull/1471) update object tags for meter-related classes <!-- .hark/changes/2024-10-18_xavdid_update-object-tags.change.md -->
  - fixes a bug where the `object` property of the `MeterEvent`, `MeterEventAdjustment`, and `MeterEventSession` didn't match the server.

## <a id="13-0-0"></a>13.0.0 - 2024-10-01
This release changes the pinned API version to `2024-09-30.acacia`.

* [#1458](https://github.com/stripe/stripe-ruby/pull/1458) Support for APIs in the new API version 2024-09-30.acacia <!-- .hark/changes/2024-10-01_ramya_support-apis-new.change.md -->

  This release changes the pinned API version to `2024-09-30.acacia`. Please read the [API Changelog](https://docs.stripe.com/changelog/acacia#2024-09-30.acacia) and carefully review the API changes before upgrading.

  ### ⚠️ Breaking changes

  Please refer to our [migration guide for v13](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v13) for more information about the backwards incompatible changes.

  #### ❗ `StripeClient` and related changes
  * Move `StripeClient` and requestor logic to `APIRequestor`.
    * `StripeClient#request` is still available, but is deprecated and will be removed. We encourage `StripeClient#raw_request` as a replacement (see other breaking changes for more detail).
  * Repurpose and introduce `StripeClient` as the the entry-point to the service-based pattern, a new interface for calling the Stripe API with many benefits over the existing resource-based paradigm. Services are available under the `v1` and `v2` accessors.
      * No global config: you can simultaneously use multiple clients with different configuration options (such as API keys)
      * No extra API calls. All API endpoints can be accessed with a single method call. You don't have to call `retrieve` before doing an `update`.
      * No static methods. Much easier mocking.

  #### Other breaking changes

  * Adjust default values around retries for HTTP requests. You can use the old defaults by setting them explicitly. New values are:
    - max retries: `0` -> `2`
    - max retry delay (seconds) `2` -> `5`
  * Remove `StripeClient#connection_manager`. This was a legacy method from years ago.
  * Singleton `retrieve` method now requires `params` to be passed as the first argument. Existing calls to singleton `retrieve` method with only `opts` argument will have to be updated to account for the addition of `params` argument.
      ```ruby
      params = { expand: ["available"] }
      opts = { stripe_account: "acct_123" }

      # ❌ No longer works
      Stripe::Balance.retrieve(opts)

      # ✅ Correct way to call retrieve method
      Stripe::Balance.retrieve(params, opts)
      ```
  * Moved the `Stripe.raw_request()` method that was recently added to `StripeClient`. This will use the configuration set on the StripeClient instead of the global configuration used before.
  * Remove `APIResource.request`. Instead, use `StripeClient#raw_request` now.
      ```ruby
      # Instead of
      Stripe::APIResource.request(:get, "/v1/endpoint", params, opts)

      # do
      client = Stripe::StripeClient.new(...)
      resp = client.raw_request(:get, "/v1/endpoint", params: params, opts: opts)
      ```
  * Add an additional parameter to `APIResource.execute_resource_request`. However, we discourage use of this in favor of `StripeClient#raw_request`.
      ```ruby
      APIResource.execute_resource_request(method, url, params = {}, opts = {}, usage = [])
      # is now, with base_address being one of [:api, :files, :connect, :meter_events]
      APIResource.execute_resource_request(method, url, base_address = :api, params = {}, opts = {}, usage = [])
      ```
  * Change parameters to `APIRequestor.execute_request` (previously `StripeClient.execute_request`). It now returns all request options from our internal request framework as the second value in the returned tuple, instead of only the API key used:
    ```ruby
    # Before
    obj, api_key = StripeClient.execute_request(method, path, api_base: nil,
                                                api_key: nil, headers: {}, params: {}, usage: [])

    # is now, with base_address being one of [:api, :files, :connect, :meter_events]

    obj, opts = APIRequestor.execute_request(method, path, base_address,
                                            params: {}, opts: {}, usage: [])
    puts(opts) # will output {api_key: "sk_test_123", stripe_account: "acct_123"}
    ```


  ### Additions
  * Add support for new Usage Billing APIs `Billing.MeterEvent`, `Billing.MeterEventAdjustments`, `Billing.MeterEventSession`, `Billing.MeterEventStream` and the new Events API `Core.Events` in the [v2 namespace ](https://docs.corp.stripe.com/api-v2-overview)
  * Add method `parse_thin_event()` on the `StripeClient` class to parse [thin events](https://docs.corp.stripe.com/event-destinations#events-overview).

## <a id="12-6-0"></a>12.6.0 - 2024-09-12
* [#1443](https://github.com/stripe/stripe-ruby/pull/1443) Removed v1/files override <!-- .hark/changes/2024-08-29_prathmesh_removed-v1-files.change.md -->
* [#1442](https://github.com/stripe/stripe-ruby/pull/1442) Update generated code <!-- .hark/changes/2024-09-12_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `InvoiceRenderingTemplate`
  * Add support for `archive`, `list`, `retrieve`, and `unarchive` methods on resource `InvoiceRenderingTemplate`

## <a id="12-5-0"></a>12.5.0 - 2024-08-08
* [#1440](https://github.com/stripe/stripe-ruby/pull/1440) Update generated code <!-- .hark/changes/2024-08-08_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Billing.AlertTriggered` and `Billing.Alert`
  * Add support for `activate`, `archive`, `create`, `deactivate`, `list`, and `retrieve` methods on resource `Alert`
  * Add support for `retrieve` method on resource `Tax.Calculation`

## <a id="12-4-0"></a>12.4.0 - 2024-07-25
* [#1437](https://github.com/stripe/stripe-ruby/pull/1437) Update generated code <!-- .hark/changes/2024-07-25_stripe-openapi_update-generated-code.change.md -->
  * Add support for `update` method on resource `Checkout.Session`

## <a id="12-3-0"></a>12.3.0 - 2024-07-18
* [#1435](https://github.com/stripe/stripe-ruby/pull/1435) Add deprecation warning for `APIResource.request` <!-- .hark/changes/2024-07-16_helenye_add-deprecation-warning.change.md -->
* [#1436](https://github.com/stripe/stripe-ruby/pull/1436) Fixed changelog for major release 12.0.0 <!-- .hark/changes/2024-07-17_prathmesh_fixed-changelog-major.change.md -->

## <a id="12-2-0"></a>12.2.0 - 2024-07-12
* [#1431](https://github.com/stripe/stripe-ruby/pull/1431) Add `raw_request` <!-- .hark/changes/2024-07-10_helenye_add-rawrequest.change.md -->
  - Adds the ability to make raw requests to the Stripe API, by providing an HTTP method and url. This is an alternative to using `Stripe::APIResource.request(...)` to make custom requests, which is discouraged and will be broken in a future major version.
* [#1433](https://github.com/stripe/stripe-ruby/pull/1433) Add usage to raw_request call <!-- .hark/changes/2024-07-11_helenye_add-usage-rawrequest.change.md -->
* [#1430](https://github.com/stripe/stripe-ruby/pull/1430) Update generated code <!-- .hark/changes/2024-07-12_stripe-openapi_update-generated-code.change.md -->

## <a id="12-1-0"></a>12.1.0 - 2024-07-05
* [#1427](https://github.com/stripe/stripe-ruby/pull/1427) Regenerate rbis <!-- .hark/changes/2024-06-26_helenye_regenerate-rbis.change.md -->
* [#1426](https://github.com/stripe/stripe-ruby/pull/1426) Remove coveralls and re-added JRuby <!-- .hark/changes/2024-06-26_prathmesh_remove-coveralls-re.change.md -->
* [#1420](https://github.com/stripe/stripe-ruby/pull/1420) Update static methods for delete/list on BankAccount/Card to throw NotImplementedError <!-- .hark/changes/2024-06-27_ramya_update-static-methods.change.md -->
  * The below methods have been throwing `InvalidRequestError` because the urls used to make the requests have been buggy. Updating them to throw `NotImplementedError` instead just like their counterparts for update & retrieve because they cannot be implemented without the parent id.

  Methods affected | Use these instead in the context of payment method | Use these in the context of external accounts
  ------ | ------ | ----
  Stripe:: BankAccount.delete | Stripe::Customer.delete_source | Stripe::Account.delete_external_account
  Stripe:: BankAccount.list | Stripe::Customer.list_sources | Stripe::Customer.list_external_accounts
  Stripe:: Card.delete | Stripe::Customer.delete_source | Stripe::Account.delete_external_account
  Stripe:: Card.list | Stripe::Customer.list_sources | Stripe::Customer.list_external_accounts
* [#1425](https://github.com/stripe/stripe-ruby/pull/1425) Update generated code <!-- .hark/changes/2024-07-05_stripe-openapi_update-generated-code.change.md -->
  * Add support for `add_lines`, `remove_lines`, and `update_lines` methods on resource `Invoice`

## <a id="12-0-0"></a>12.0.0 - 2024-06-24
This release changes the pinned API version to `2024-06-20`.

* [#1418](https://github.com/stripe/stripe-ruby/pull/1418) Add missing static method for verify on BankAccount <!-- .hark/changes/2024-06-18_ramya_add-missing-static.change.md -->
* [#1419](https://github.com/stripe/stripe-ruby/pull/1419) Please read the [API Changelog](https://docs.stripe.com/changelog/2024-06-20) and carefully review the API changes before upgrading. <!-- .hark/changes/2024-06-24_stripe-openapi_please-read-api.change.md -->

  ### Additions

  * Add support for `finalize_amount` test helper method on resource `Issuing.Authorization`

## <a id="11-7-0"></a>11.7.0 - 2024-06-13
* [#1415](https://github.com/stripe/stripe-ruby/pull/1415) Deprecate StripeClient#request <!-- .hark/changes/2024-06-12_anniel_deprecate-stripeclient-request.change.md -->
  * Add deprecation warning for `StripeClient#request`. This helper method will be removed in a future major version. To access response objects, use the `last_response` property on the returned resource instead. Refer to [Accessing a response object](https://github.com/stripe/stripe-ruby?tab=readme-ov-file#accessing-a-response-object) in the README for usage details.

## <a id="11-6-0"></a>11.6.0 - 2024-05-30
* [#1404](https://github.com/stripe/stripe-ruby/pull/1404) Add method to list invoice line items <!-- .hark/changes/2024-05-24_ramya_add-method-list.change.md -->
  * Add methods `list_lines()` on the class `Invoice` to list the invoice line items

## <a id="11-5-0"></a>11.5.0 - 2024-05-23
* This release has no changes. <!-- .hark/changes/2024-05-23_unknown_release-changes.change.md -->

## <a id="11-4-0"></a>11.4.0 - 2024-05-09
* [#1396](https://github.com/stripe/stripe-ruby/pull/1396) Start tracking `StripeClient#request` usage <!-- .hark/changes/2024-05-03_anniel_start-tracking-stripeclient.change.md -->
* [#1389](https://github.com/stripe/stripe-ruby/pull/1389) Removed jaro_winkler as a dependency <!-- .hark/changes/2024-05-06_prathmesh_removed-jarowinkler-dependency.change.md -->
* [#1399](https://github.com/stripe/stripe-ruby/pull/1399) Pass params to transfer reversal <!-- .hark/changes/2024-05-08_prathmesh_pass-params-transfer.change.md -->
  * Allow `Stripe::Transfer.retrieve_reversal()` to accept a params hash as the third argument, followed by opts. No changes to existing calls are necessary, but in a future major version this method will be updated to only accept params as the first argument. Fixes [#1393](https://github.com/stripe/stripe-ruby/issues/1393)
* [#1397](https://github.com/stripe/stripe-ruby/pull/1397) Update generated code <!-- .hark/changes/2024-05-09_stripe-openapi_update-generated-code.change.md -->
  * Add support for `update` test helper method on resources `Treasury.OutboundPayment` and `Treasury.OutboundTransfer`

## <a id="11-3-0"></a>11.3.0 - 2024-05-02
* [#1391](https://github.com/stripe/stripe-ruby/pull/1391) Add Ruby 3.3 to CI test matrix <!-- .hark/changes/2024-05-01_helenye_add-ruby-3.change.md -->
* [#1392](https://github.com/stripe/stripe-ruby/pull/1392) Deprecate Ruby methods based on OpenAPI spec <!-- .hark/changes/2024-05-02_prathmesh_deprecate-ruby-methods.change.md -->
  - Mark as deprecated the `approve` and `decline` methods in `lib/stripe/resources/issuing/authorization.rb`. Instead, [respond directly to the webhook request to approve an authorization](https://stripe.com/docs/issuing/controls/real-time-authorizations#authorization-handling).
* [#1387](https://github.com/stripe/stripe-ruby/pull/1387) Update generated code <!-- .hark/changes/2024-05-02_stripe-openapi_update-generated-code.change.md -->

## <a id="11-2-0"></a>11.2.0 - 2024-04-18
* [#1385](https://github.com/stripe/stripe-ruby/pull/1385) Update generated code <!-- .hark/changes/2024-04-18_stripe-openapi_update-generated-code.change.md -->
  * Add support for `create_preview` method on resource `Invoice`

## <a id="11-1-0"></a>11.1.0 - 2024-04-16
* [#1379](https://github.com/stripe/stripe-ruby/pull/1379) Update generated code <!-- .hark/changes/2024-04-16_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `Entitlements.ActiveEntitlementSummary`

## <a id="11-0-0"></a>11.0.0 - 2024-04-10
This release changes the pinned API version to `2024-04-10`.

* [#1374](https://github.com/stripe/stripe-ruby/pull/1374) Change retry logic <!-- .hark/changes/2024-04-10_ramya_change-retry-logic.change.md -->
  * This release changes the pinned API version to `2024-04-10`. Please read the [API Changelog](https://docs.stripe.com/changelog/2024-04-10) and carefully review the API changes before upgrading.

  ### ⚠️ Breaking changes

  * When no `x-stripe-should-retry` header is set in the response, the library now retries all requests with `status >= 500`, not just non-POST methods.

## <a id="10-15-0"></a>10.15.0 - 2024-04-09
* [#1366](https://github.com/stripe/stripe-ruby/pull/1366) Move executables to `exe` folder <!-- .hark/changes/2024-04-05_helenye_move-executables-exe.change.md -->
* [#1377](https://github.com/stripe/stripe-ruby/pull/1377) Add last_response to StripeObject <!-- .hark/changes/2024-04-09_helenye_add-lastresponse-stripeobject.change.md -->
  * Users can now retrieve raw response from the returned resource, using the `last_response` property. See [README](https://github.com/stripe/stripe-ruby/blob/master/README.md) for an example.
* [#1372](https://github.com/stripe/stripe-ruby/pull/1372) Update generated code <!-- .hark/changes/2024-04-09_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Entitlements.ActiveEntitlement` and `Entitlements.Feature`
  * Add support for `list` and `retrieve` methods on resource `ActiveEntitlement`
  * Add support for `create`, `list`, `retrieve`, and `update` methods on resource `Feature`

## <a id="10-14-0"></a>10.14.0 - 2024-03-28
* [#1369](https://github.com/stripe/stripe-ruby/pull/1369) Update generated code <!-- .hark/changes/2024-03-28_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Billing.MeterEventAdjustment`, `Billing.MeterEvent`, and `Billing.Meter`
  * Add support for `create`, `deactivate`, `list`, `reactivate`, `retrieve`, and `update` methods on resource `Meter`
  * Add support for `create` method on resources `MeterEventAdjustment` and `MeterEvent`

## <a id="10-13-0"></a>10.13.0 - 2024-03-21
* [#1362](https://github.com/stripe/stripe-ruby/pull/1362) Exclude sorbet directory and tapioca script when packing gem <!-- .hark/changes/2024-03-15_helenye_exclude-sorbet-directory.change.md -->
* [#1367](https://github.com/stripe/stripe-ruby/pull/1367) Update generated code <!-- .hark/changes/2024-03-21_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `ConfirmationToken` and `Forwarding.Request`
  * Add support for `retrieve` method on resource `ConfirmationToken`
  * Add support for `create`, `list`, and `retrieve` methods on resource `Request`

## <a id="10-12-0"></a>10.12.0 - 2024-03-14
* [#1351](https://github.com/stripe/stripe-ruby/pull/1351) Update CHANGELOG.md <!-- .hark/changes/2024-02-29_anniel_update-changelog-md.change.md -->
* [#1355](https://github.com/stripe/stripe-ruby/pull/1355) Disable Metrics/ClassLength <!-- .hark/changes/2024-03-01_anniel_disable-metrics-classlength.change.md -->
* [#1347](https://github.com/stripe/stripe-ruby/pull/1347) Reorder methods with lexographical sort <!-- .hark/changes/2024-03-07_helenye_reorder-methods-lexographica.change.md -->
* [#1354](https://github.com/stripe/stripe-ruby/pull/1354) Refactor after SDK based generation pattern <!-- .hark/changes/2024-03-11_helenye_refactor-after-sdk.change.md -->
* [#1359](https://github.com/stripe/stripe-ruby/pull/1359) Update generated code <!-- .hark/changes/2024-03-14_ramya_update-generated-code.change.md -->
  * Add support for new resources `Issuing.PersonalizationDesign` and `Issuing.PhysicalBundle`
  * Add support for `create`, `list`, `retrieve`, and `update` methods on resource `PersonalizationDesign`
  * Add support for `list` and `retrieve` methods on resource `PhysicalBundle`

## <a id="10-11-0"></a>10.11.0 - 2024-02-29
* [#1345](https://github.com/stripe/stripe-ruby/pull/1345) Update README to use add_beta_version <!-- .hark/changes/2024-02-28_helenye_update-readme-use.change.md -->
* [#1348](https://github.com/stripe/stripe-ruby/pull/1348) Use sorbet gem instead of sorbet-static <!-- .hark/changes/2024-02-29_helenye_use-sorbet-gem.change.md -->
* [#1342](https://github.com/stripe/stripe-ruby/pull/1342) Update generated code <!-- .hark/changes/2024-02-29_stripe-openapi_update-generated-code.change.md -->
  * Add `list_refunds` and `retrieve_refund` methods on resource `Charge`.

## <a id="10-10-0"></a>10.10.0 - 2024-02-22
* [#1334](https://github.com/stripe/stripe-ruby/pull/1334) Add TaxIds API <!-- .hark/changes/2024-02-22_anniel_add-taxids-api.change.md -->
  * Add support for `all`, `create`, and `retrieve` methods on resource `TaxId`
  * The `delete` method now sends a DELETE request to `/v1/tax_ids/{id}` instead of `/v1/customers/{customer}/tax_ids/{id}`. The endpoints are functionally the same when operating on a Customer Tax ID.
  * The `resource_url` method on `TaxId` now returns the top-level `/v1/tax_ids/{id}` path instead of the `/v1/customers/{customer}/tax_ids/{id}` path.
* [#1336](https://github.com/stripe/stripe-ruby/pull/1336) Update generated code <!-- .hark/changes/2024-02-22_stripe-openapi_update-generated-code.change.md -->
  - Add `InvoiceLineItem.update` method.

## <a id="10-9-0"></a>10.9.0 - 2024-02-15
* [#1327](https://github.com/stripe/stripe-ruby/pull/1327) Add methods for dynamically referenced constants <!-- .hark/changes/2024-02-10_helenye_add-methods-dynamically.change.md -->
* [#1324](https://github.com/stripe/stripe-ruby/pull/1324) Start running Sorbet in CI <!-- .hark/changes/2024-02-12_helenye_start-running-sorbet.change.md -->
* [#1329](https://github.com/stripe/stripe-ruby/pull/1329) Update generated code <!-- .hark/changes/2024-02-15_stripe-openapi_update-generated-code.change.md -->
  * Fixed bug where `TaxId` resource `delete` method sent request to wrong URL (https://github.com/stripe/stripe-ruby/issues/1333)

## <a id="10-8-0"></a>10.8.0 - 2024-02-08
* [#1314](https://github.com/stripe/stripe-ruby/pull/1314) Update mocha gem to 1.16 <!-- .hark/changes/2024-02-05_helenye_update-mocha-gem.change.md -->
* [#1323](https://github.com/stripe/stripe-ruby/pull/1323) Extract other CRUDL api operations from mixins <!-- .hark/changes/2024-02-06_helenye_extract-other-crudl.change.md -->
  * Extract more CRUDL operations, namely `create`, `delete`, `update`, and `list` into the resources. These methods will no longer rely on the APIOperation mixins.
* [#1322](https://github.com/stripe/stripe-ruby/pull/1322) Update generated code <!-- .hark/changes/2024-02-08_stripe-openapi_update-generated-code.change.md -->

## <a id="10-7-1"></a>10.7.1 - 2024-02-05
* [#1320](https://github.com/stripe/stripe-ruby/pull/1320) Remove spurious _search deprecation messages (https://github.com/stripe/stripe-ruby/issues/1319) <!-- .hark/changes/2024-02-05_anniel_remove-spurious-search.change.md -->

## <a id="10-7-0"></a>10.7.0 - 2024-02-01
* [#1311](https://github.com/stripe/stripe-ruby/pull/1311) Use the deprecation gem in search and clean up usage of the gem <!-- .hark/changes/2024-01-19_helenye_use-deprecation-gem.change.md -->
* [#1317](https://github.com/stripe/stripe-ruby/pull/1317) Remove list method in child resources <!-- .hark/changes/2024-01-30_helenye_remove-list-method.change.md -->
  * Removes list method mixin from child resources, as these methods always return `InvalidRequestError` and never succeed

## <a id="10-6-0"></a>10.6.0 - 2024-01-12
* [#1310](https://github.com/stripe/stripe-ruby/pull/1310) Update generated code <!-- .hark/changes/2024-01-12_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `CustomerSession`
  * Add support for `create` method on resource `CustomerSession`

## <a id="10-5-0"></a>10.5.0 - 2024-01-04
* [#1306](https://github.com/stripe/stripe-ruby/pull/1306) Update generated code <!-- .hark/changes/2024-01-04_stripe-openapi_update-generated-code.change.md -->
  * Add support for `retrieve` method on resource `Tax.Registration`

## <a id="10-4-0"></a>10.4.0 - 2023-12-22
* [#1304](https://github.com/stripe/stripe-ruby/pull/1304) Add support for updatable singleton resources <!-- .hark/changes/2023-12-21_pakrym_add-support-updatable.change.md -->
* [#1303](https://github.com/stripe/stripe-ruby/pull/1303) Update generated code <!-- .hark/changes/2023-12-21_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `FinancialConnections.Transaction`
  * Add support for `list` and `retrieve` methods on resource `Transaction`
  * Add support for `subscribe` and `unsubscribe` methods on resource `FinancialConnections.Account`

## <a id="10-3-0"></a>10.3.0 - 2023-12-14
* [#1294](https://github.com/stripe/stripe-ruby/pull/1294) Support sending parameters inside singleton retrieve <!-- .hark/changes/2023-12-11_richardm_support-sending-parameters.change.md -->

## <a id="10-2-0"></a>10.2.0 - 2023-11-30
* [#1295](https://github.com/stripe/stripe-ruby/pull/1295) Upgrade rubocop <!-- .hark/changes/2023-11-28_richardm_upgrade-rubocop.change.md -->
* [#1290](https://github.com/stripe/stripe-ruby/pull/1290) Update generated code <!-- .hark/changes/2023-11-16_stripe-openapi_update-generated-code.change.md -->
* [#1288](https://github.com/stripe/stripe-ruby/pull/1288) Update generated code <!-- .hark/changes/2023-11-16_stripe-openapi_update-generated-code2.change.md -->
* [#1291](https://github.com/stripe/stripe-ruby/pull/1291) Update generated code <!-- .hark/changes/2023-11-21_stripe-openapi_update-generated-code.change.md -->
* [#1292](https://github.com/stripe/stripe-ruby/pull/1292) Update generated code <!-- .hark/changes/2023-11-30_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Climate.Order`, `Climate.Product`, and `Climate.Supplier`
  * Add support for `cancel`, `create`, `list`, `retrieve`, and `update` methods on resource `Order`
  * Add support for `list` and `retrieve` methods on resources `Product` and `Supplier`

## <a id="10-1-0"></a>10.1.0 - 2023-11-02
* [#1286](https://github.com/stripe/stripe-ruby/pull/1286) Update generated code <!-- .hark/changes/2023-11-02_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `Tax.Registration`
  * Add support for `create`, `list`, and `update` methods on resource `Registration`

## <a id="10-0-0"></a>10.0.0 - 2023-10-16
This release changes the pinned API version to `2023-10-16`.

* Please read the [API Changelog](https://docs.stripe.com/changelog/2023-10-16) and carefully review the API changes before upgrading `stripe-ruby`. <!-- .hark/changes/2023-10-16_unknown_please-read-api.change.md -->
* [#1283](https://github.com/stripe/stripe-ruby/pull/1283) Update generated code <!-- .hark/changes/2023-10-16_stripe-openapi_update-generated-code.change.md -->
  - Updated pinned API version
* [#1281](https://github.com/stripe/stripe-ruby/pull/1281) Update generated code <!-- .hark/changes/2023-10-16_stripe-openapi_update-generated-code2.change.md -->
  * Documentation only changes

## <a id="9-4-0"></a>9.4.0 - 2023-10-05
* [#1277](https://github.com/stripe/stripe-ruby/pull/1277) Update generated code <!-- .hark/changes/2023-10-05_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resources `Issuing.Token`
  * Add support for `list`, `retrieve`, and `update` methods on resource `Token`

## <a id="9-3-0"></a>9.3.0 - 2023-09-14
* [#1271](https://github.com/stripe/stripe-ruby/pull/1271) Update generated code <!-- .hark/changes/2023-09-14_stripe-openapi_update-generated-code.change.md -->
  * Add support for `capture`, `create`, `expire`, `increment`, and `reverse` test helper methods on resource `Issuing.Authorization`
  * Add support for `create_force_capture`, `create_unlinked_refund`, and `refund` test helper methods on resource `Issuing.Transaction`
* [#1272](https://github.com/stripe/stripe-ruby/pull/1272) Update generated code <!-- .hark/changes/2023-09-15_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `PaymentMethodConfiguration`
  * Add support for `create`, `list`, `retrieve`, and `update` methods on resource `PaymentMethodConfiguration`

## <a id="9-2-0"></a>9.2.0 - 2023-09-07
* [#1267](https://github.com/stripe/stripe-ruby/pull/1267) Update generated code <!-- .hark/changes/2023-09-07_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `PaymentMethodDomain`
  * Add support for `create`, `list`, `retrieve`, `update`, and `validate` methods on resource `PaymentMethodDomain`

## <a id="9-1-0"></a>9.1.0 - 2023-08-31
* [#1262](https://github.com/stripe/stripe-ruby/pull/1262) Explicitly format timestamp in SignatureVerificationError message <!-- .hark/changes/2023-08-22_anniel_explicitly-format-timestamp.change.md -->
* [#1266](https://github.com/stripe/stripe-ruby/pull/1266) Update generated code <!-- .hark/changes/2023-08-31_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `AccountSession`
  * Add support for `create` method on resource `AccountSession`

## <a id="9-0-0"></a>9.0.0 - 2023-08-16
This release changes the pinned API version to `2023-08-16`.

**⚠️ ACTION REQUIRED: the breaking change in this release likely affects you ⚠️**

* [#1253](https://github.com/stripe/stripe-ruby/pull/1253) [#1260](https://github.com/stripe/stripe-ruby/pull/1260) Pin latest API version as the default <!-- .hark/changes/2023-08-16_anniel_1260-pin-latest.change.md -->

  In this release, Stripe API Version `2023-08-16` (the latest at time of release) will be sent by default on all requests. This is a significant change with wide ramifications. The API version affects the properties you see on responses, the parameters you are allowed to send on requests, and so on. The previous default was to use your [Stripe account's default API version](https://stripe.com/docs/development/dashboard/request-logs#view-your-default-api-version).

  To successfully upgrade to stripe-ruby v9, you must either

  1. **(Recommended) Upgrade your integration to be compatible with API Version `2023-08-16`.**

     Please read the API Changelog carefully for each API Version from `2023-08-16` back to your [Stripe account's default API version](https://stripe.com/docs/development/dashboard/request-logs#view-your-default-api-version). Determine if you are using any of the APIs that have changed in a breaking way, and adjust your integration accordingly. Carefully test your changes with Stripe [Test Mode](https://stripe.com/docs/keys#test-live-modes) before deploying them to production.

     You can read the [v9 migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v9) for more detailed instructions.
  2. **(Alternative option) Specify a version other than `2023-08-16` when initializing `stripe-ruby`.**

     If you were previously initializing stripe-ruby without an explicit API Version, you can postpone modifying your integration by specifying a version equal to your [Stripe account's default API version](https://stripe.com/docs/development/dashboard/request-logs#view-your-default-api-version). For example:

     ```diff
       require 'stripe'
       Stripe.api_key = "sk_test_..."
     + Stripe.api_version = '2020-08-27'
     ```

     If you were already initializing stripe-ruby with an explicit API Version, upgrading to v9 will not affect your integration.

     Read the [v9 migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v9) for more details.

  Going forward, each major release of this library will be *pinned* by default to the latest Stripe API Version at the time of release.

  That is, instead of upgrading stripe-ruby and separately upgrading your Stripe API Version through the Stripe Dashboard. whenever you upgrade major versions of stripe-ruby, you should also upgrade your integration to be compatible with the latest Stripe API version.

## <a id="8-7-0"></a>8.7.0 - 2023-08-10
* [#1256](https://github.com/stripe/stripe-ruby/pull/1256) Update generated code <!-- .hark/changes/2023-08-10_stripe-openapi_update-generated-code.change.md -->

  Add resources `Tax::CalculationLineItem`, `Tax::TransactionLineItem`, and `Treasury::FinancialAccountFeatures`. These resources have no methods on them, but do represent the return type of methods elsewhere.

## <a id="8-6-0"></a>8.6.0 - 2023-07-13
* [#1209](https://github.com/stripe/stripe-ruby/pull/1209) Update shoulda-context version <!-- .hark/changes/2023-04-13_pakrym_update-shoulda-context.change.md -->
* [#1225](https://github.com/stripe/stripe-ruby/pull/1225) Downgrade jaro_winkler <!-- .hark/changes/2023-05-23_pakrym_downgrade-jarowinkler.change.md -->
* [#1231](https://github.com/stripe/stripe-ruby/pull/1231) fix: variable typo in README for instrumentation <!-- .hark/changes/2023-06-20_anniel_fix-variable-typo.change.md -->
* [#1235](https://github.com/stripe/stripe-ruby/pull/1235) Allow "error" string as log level <!-- .hark/changes/2023-06-23_anniel_allow-error-string.change.md -->
* [#1238](https://github.com/stripe/stripe-ruby/pull/1238) Update log level error message to include `error` <!-- .hark/changes/2023-06-23_anniel_update-log-level.change.md -->
* [#1204](https://github.com/stripe/stripe-ruby/pull/1204) Update generated code <!-- .hark/changes/2023-04-06_richardm_update-generated-code.change.md -->
* [#1208](https://github.com/stripe/stripe-ruby/pull/1208) Update generated code <!-- .hark/changes/2023-04-13_stripe-openapi_update-generated-code.change.md -->
* [#1215](https://github.com/stripe/stripe-ruby/pull/1215) Update generated code <!-- .hark/changes/2023-04-27_stripe-openapi_update-generated-code.change.md -->
* [#1219](https://github.com/stripe/stripe-ruby/pull/1219) Update generated code <!-- .hark/changes/2023-05-19_stripe-openapi_update-generated-code.change.md -->

  Documentation updates.
* [#1223](https://github.com/stripe/stripe-ruby/pull/1223) Update generated code <!-- .hark/changes/2023-05-25_stripe-openapi_update-generated-code.change.md -->
* [#1226](https://github.com/stripe/stripe-ruby/pull/1226) Update generated code <!-- .hark/changes/2023-06-08_stripe-openapi_update-generated-code.change.md -->
* [#1230](https://github.com/stripe/stripe-ruby/pull/1230) Update generated code <!-- .hark/changes/2023-06-13_stripe-openapi_update-generated-code.change.md -->
  * Release specs are identical.
* [#1234](https://github.com/stripe/stripe-ruby/pull/1234) Update generated code <!-- .hark/changes/2023-06-15_stripe-openapi_update-generated-code.change.md -->
* [#1241](https://github.com/stripe/stripe-ruby/pull/1241) Update generated code <!-- .hark/changes/2023-07-06_stripe-openapi_update-generated-code.change.md -->
* [#1244](https://github.com/stripe/stripe-ruby/pull/1244) Update generated code <!-- .hark/changes/2023-07-13_stripe-openapi_update-generated-code.change.md -->
  * Add support for new resource `Tax.Settings`
  * Add support for `retrieve` and `update` methods on resource `Settings`

## <a id="8-5-0"></a>8.5.0 - 2023-03-30
* [#1201](https://github.com/stripe/stripe-ruby/pull/1201) Update save deprecation message <!-- .hark/changes/2023-03-29_anniel_update-save-deprecation.change.md -->
* [#1203](https://github.com/stripe/stripe-ruby/pull/1203) Update generated code <!-- .hark/changes/2023-03-30_anniel_update-generated-code.change.md -->
  * Remove support for `create` method on resource `Tax.Transaction`
    * This is not a breaking change, as this method was deprecated before the Tax Transactions API was released in favor of the `create_from_calculation` method.

## <a id="8-4-0"></a>8.4.0 - 2023-03-23
* [#1152](https://github.com/stripe/stripe-ruby/pull/1152) Symbolize hash keys inside `convert_to_stripe_object_with_params` <!-- .hark/changes/2023-02-21_pakrym_symbolize-hash-keys.change.md -->
* [#1197](https://github.com/stripe/stripe-ruby/pull/1197) Update generated code (new) <!-- .hark/changes/2023-03-23_pakrym_update-generated-code.change.md -->
  * Add support for new resources `Tax.CalculationLineItem`, `Tax.Calculation`, `Tax.TransactionLineItem`, and `Tax.Transaction`
  * Add support for `create` and `list_line_items` methods on resource `Calculation`
  * Add support for `create_from_calculation`, `create_reversal`, `create`, `list_line_items`, and `retrieve` methods on resource `Transaction`

## <a id="8-3-0"></a>8.3.0 - 2023-02-16
* [#1175](https://github.com/stripe/stripe-ruby/pull/1175) API Updates <!-- .hark/changes/2023-02-16_anniel_api-updates.change.md -->
  * Add support for `refund_payment` method on resource `Terminal.Reader`

## <a id="8-2-0"></a>8.2.0 - 2023-02-02
* [#1171](https://github.com/stripe/stripe-ruby/pull/1171) Remove unused `partial` param from `initialize_from` <!-- .hark/changes/2023-01-23_richardm_remove-unused-partial.change.md -->
* [#1173](https://github.com/stripe/stripe-ruby/pull/1173) API Updates <!-- .hark/changes/2023-02-02_richardm_api-updates.change.md -->
  * Add support for `resume` method on resource `Subscription`

## <a id="8-1-0"></a>8.1.0 - 2023-01-12
* [#1162](https://github.com/stripe/stripe-ruby/pull/1162) Improve request events instrumentation <!-- .hark/changes/2023-01-11_anniel_improve-request-events.change.md -->

## <a id="8-0-0"></a>8.0.0 - 2022-11-16
This release changes the pinned API version to `2022-11-15`.

Breaking changes that arose during code generation of the library that we postponed for the next major version. For changes to the Stripe products, read more at https://docs.stripe.com/changelog/2022-11-15.

"⚠️" symbol highlights breaking changes.

* [#1144](https://github.com/stripe/stripe-ruby/pull/1144) Next major release changes <!-- .hark/changes/2022-11-16_richardm_next-major-release.change.md -->

### Deprecated
* The `save` method is deprecated. Prefer the static `update` method that doesn't require retrieval of the resource to update it. <!-- .hark/changes/2022-11-16_unknown_save-method-deprecated.change.md -->

  ``` ruby
  # before
  refund = Stripe::Refund.retrieve("re_123")
  refund.description = "Refund description"
  refund.save

  # after
  Stripe::Refund.update("re_123", description: "Refund description")
  ```

### ⚠️ Removed
* ⚠️ Removed deprecated `delete` method on `Subscription` resource. Please use `cancel` method instead. <!-- .hark/changes/2022-11-16_unknown_removed-deprecated-delete.change.md -->

  ```ruby
  # before
  Stripe::Subscription::delete("sub_12345")

  # after
  Stripe::Subscription::cancel("sub_12345")
  ```
* ⚠️ Removed deprecated `Orders` resource. <!-- .hark/changes/2022-11-16_unknown_removed-deprecated-orders.change.md -->
* ⚠️ Removed deprecated `Sku` resource. <!-- .hark/changes/2022-11-16_unknown_removed-deprecated-sku.change.md -->

## <a id="7-1-0"></a>7.1.0 - 2022-08-19
* [#1115](https://github.com/stripe/stripe-ruby/pull/1115) Add a support section to the readme <!-- .hark/changes/2022-08-17_ramya_add-support-section.change.md -->
* [#1117](https://github.com/stripe/stripe-ruby/pull/1117) Refresh rubocop config. <!-- .hark/changes/2022-08-18_dcr_refresh-rubocop-config.change.md -->
* [#1118](https://github.com/stripe/stripe-ruby/pull/1118) Update AllowedChars in rubocop config <!-- .hark/changes/2022-08-19_anniel_update-allowedchars-rubocop.change.md -->
* [#1116](https://github.com/stripe/stripe-ruby/pull/1116) API Updates <!-- .hark/changes/2022-08-19_kamil_api-updates.change.md -->
  * Add support for new resource `CustomerCashBalanceTransaction`

## <a id="7-0-0"></a>7.0.0 - 2022-08-02
This release changes the pinned API version to `2022-08-01`.

Breaking changes that arose during code generation of the library that we postponed for the next major version. For changes to the SDK, read more detailed description at https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v7. For changes to the Stripe products, read more at https://docs.stripe.com/changelog/2022-08-01.

"⚠️" symbol highlights breaking changes.

* [#1090](https://github.com/stripe/stripe-ruby/pull/1090) Use auto-generation for `Invoice` methods <!-- .hark/changes/2022-07-06_pakrym_use-auto-generation.change.md -->
* [#1092](https://github.com/stripe/stripe-ruby/pull/1092) API Updates <!-- .hark/changes/2022-07-07_pakrym_api-updates.change.md -->
* [#1103](https://github.com/stripe/stripe-ruby/pull/1103) Next major release changes <!-- .hark/changes/2022-08-01_kamil_next-major-release.change.md -->
* [#1106](https://github.com/stripe/stripe-ruby/pull/1106) API Updates <!-- .hark/changes/2022-08-02_pakrym_api-updates.change.md -->

### ⚠️ Changed
* ⚠️ `retrieve_cash_balance` and `update_cash_balance` methods on `Customer` resource no longer requires the second argument to always be `nil`. The methods now now take in `customer_id`, `params`, and `opts` parameters. <!-- .hark/changes/2022-08-02_unknown_retrievecash-updatecashba-methods.change.md -->
* ⚠️ Update default bundle of CA certificates to April 26, 2022. <!-- .hark/changes/2022-08-02_unknown_update-default-bundle.change.md -->

### Deprecated
* Deprecate `delete` method on `Subscription` resource. Please use `cancel` method instead. <!-- .hark/changes/2022-08-02_unknown_deprecate-delete-method.change.md -->

### ⚠️ Removed
* ⚠️ Remove ability to list `Card` resource for a `Recipient`. <!-- .hark/changes/2022-08-02_unknown_remove-ability-list.change.md -->
* ⚠️ Remove `AlipayAccount`, `BitcoinReceiver`, `BitcoinTransaction`, `Issuing::CardDetails`, `Recipient`, ` RecipientTransfer`, and `ThreeDSecure` resources. The resources were deprecated or no longer in use. <!-- .hark/changes/2022-08-02_unknown_remove-alipayaccoun-bitcoinrecei.change.md -->
* ⚠️ Remove `cancel` method from `Transfer` resource. The method was deprecated. <!-- .hark/changes/2022-08-02_unknown_remove-cancel-method.change.md -->
* ⚠️ Remove `create` method from `ReportType` resource. The method was not supported. <!-- .hark/changes/2022-08-02_unknown_remove-create-method.change.md -->
* ⚠️ Remove `details` method from `Issuing.Card` resource. The method was not supported. <!-- .hark/changes/2022-08-02_unknown_remove-details-method.change.md -->
* ⚠️ Remove `Issuing.CardDetails` resource. Read more at https://stripe.com/docs/issuing/cards/virtual. <!-- .hark/changes/2022-08-02_unknown_remove-issuing-carddetails.change.md -->
* ⚠️ Remove `usage_record_summaries` method from `SubscriptionItem` resource. Please use `list_usage_record_summaries` method instead. <!-- .hark/changes/2022-08-02_unknown_remove-usagerecords-method.change.md -->

## <a id="6-5-0"></a>6.5.0 - 2022-06-29
* [#1076](https://github.com/stripe/stripe-ruby/pull/1076) fix: Update logging to coerce ASCII-8BIT into UTF-8. <!-- .hark/changes/2022-06-21_dcr_fix-update-logging.change.md -->
* [#1084](https://github.com/stripe/stripe-ruby/pull/1084) API Updates <!-- .hark/changes/2022-06-29_dcr_api-updates.change.md -->
  * Add support for `deliver_card`, `fail_card`, `return_card`, and `ship_card` test helper methods on resource `Issuing.Card`

## <a id="6-4-0"></a>6.4.0 - 2022-06-17
* [#1069](https://github.com/stripe/stripe-ruby/pull/1069) chore: Stop special implementation of Account.persons method. <!-- .hark/changes/2022-06-08_dcr_chore-stop-special.change.md -->
* [#1071](https://github.com/stripe/stripe-ruby/pull/1071) Use request_stripe_object for all requests <!-- .hark/changes/2022-06-13_pakrym_use-requeststrip-all.change.md -->
* [#1074](https://github.com/stripe/stripe-ruby/pull/1074) Support updating pre-release versions <!-- .hark/changes/2022-06-15_pakrym_support-updating-pre.change.md -->
* [#1072](https://github.com/stripe/stripe-ruby/pull/1072) Trigger workflows on beta branches <!-- .hark/changes/2022-06-15_pakrym_trigger-workflows-beta.change.md -->
* [#1070](https://github.com/stripe/stripe-ruby/pull/1070) API Updates <!-- .hark/changes/2022-06-09_pakrym_api-updates.change.md -->

  Switch from using meta-programing to generating explicit methods for custom methods.
* [#1073](https://github.com/stripe/stripe-ruby/pull/1073) API Updates <!-- .hark/changes/2022-06-17_kamil_api-updates.change.md -->
  * Add support for `fund_cash_balance` test helper method on resource `Customer`

## <a id="6-3-0"></a>6.3.0 - 2022-06-08
* [#1063](https://github.com/stripe/stripe-ruby/pull/1063) fix: Update cash balance methods to no longer require nested ID. <!-- .hark/changes/2022-06-08_dcr_fix-update-cash.change.md -->

## <a id="6-2-0"></a>6.2.0 - 2022-05-23
* [#1060](https://github.com/stripe/stripe-ruby/pull/1060) API Updates <!-- .hark/changes/2022-05-23_pakrym_api-updates.change.md -->
  * Add support for new resource `Apps.Secret`

## <a id="6-1-0"></a>6.1.0 - 2022-05-19
* [#1057](https://github.com/stripe/stripe-ruby/pull/1057) API Updates <!-- .hark/changes/2022-05-20_richardm_api-updates.change.md -->
  * Add support for new resources `Treasury.CreditReversal`, `Treasury.DebitReversal`, `Treasury.FinancialAccountFeatures`, `Treasury.FinancialAccount`, `Treasury.FlowDetails`, `Treasury.InboundTransfer`, `Treasury.OutboundPayment`, `Treasury.OutboundTransfer`, `Treasury.ReceivedCredit`, `Treasury.ReceivedDebit`, `Treasury.TransactionEntry`, and `Treasury.Transaction`
  * Add support for `retrieve_payment_method` method on resource `Customer`
  * Add support for `list_owners` and `list` methods on resource `FinancialConnections.Account`

## <a id="6-0-0"></a>6.0.0 - 2022-05-09
* ⚠️ [#1056](https://github.com/stripe/stripe-ruby/pull/1056) API Updates <!-- .hark/changes/2022-05-09_richardm_api-updates.change.md -->

  Major version release. The [migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-Guide-for-v6) contains more information.

  (⚠️ = breaking changes):
  * ⚠️ Replace the legacy `Order` API with the new `Order` API.
    * New methods: `cancel`, `list_line_items`, `reopen`, and `submit`
    * Removed methods: `pay` and `return_order`
    * Removed resources: `OrderItem` and `OrderReturn`
  * ⚠️ Rename `FinancialConnections::Account.refresh` to `FinancialConnections::Account.refresh_account

## <a id="5-55-0"></a>5.55.0 - 2022-05-05
* [#1055](https://github.com/stripe/stripe-ruby/pull/1055) API Updates <!-- .hark/changes/2022-05-05_dcr_api-updates.change.md -->
  * Add support for new resources `FinancialConnections.AccountOwner`, `FinancialConnections.AccountOwnership`, `FinancialConnections.Account`, and `FinancialConnections.Session`

## <a id="5-54-0"></a>5.54.0 - 2022-05-03
* [#1053](https://github.com/stripe/stripe-ruby/pull/1053) API Updates <!-- .hark/changes/2022-05-03_dcr_api-updates.change.md -->
  * Add support for new resource `CashBalance`

## <a id="5-53-0"></a>5.53.0 - 2022-04-21
* [#1050](https://github.com/stripe/stripe-ruby/pull/1050) API Updates <!-- .hark/changes/2022-04-21_richardm_api-updates.change.md -->
  * Add support for `expire` test helper method on resource `Refund`

## <a id="5-52-0"></a>5.52.0 - 2022-04-18
* [#1046](https://github.com/stripe/stripe-ruby/pull/1046) [#1047](https://github.com/stripe/stripe-ruby/pull/1047) API Updates <!-- .hark/changes/2022-04-15_richardm_1047-api-updates.change.md -->
  * Add support for new resources `FundingInstructions` and `Terminal.Configuration`

## <a id="5-51-0"></a>5.51.0 - 2022-04-15
* [#1046](https://github.com/stripe/stripe-ruby/pull/1046) This release was incomplete and was yanked from RubyGems immediately after it was published. <!-- .hark/changes/2022-04-15_richardm_release-incomplete-yanked.change.md -->

## <a id="5-50-0"></a>5.50.0 - 2022-04-13
* [#1045](https://github.com/stripe/stripe-ruby/pull/1045) API Updates <!-- .hark/changes/2022-04-13_richardm_api-updates.change.md -->
  * Add support for `increment_authorization` method on resource `PaymentIntent`

## <a id="5-49-0"></a>5.49.0 - 2022-04-08
* [#1043](https://github.com/stripe/stripe-ruby/pull/1043) API Updates <!-- .hark/changes/2022-04-08_kamil_api-updates.change.md -->
  * Add support for `apply_customer_balance` method on resource `PaymentIntent`

## <a id="5-48-0"></a>5.48.0 - 2022-03-30
* [#1041](https://github.com/stripe/stripe-ruby/pull/1041) API Updates <!-- .hark/changes/2022-03-29_pakrym_api-updates.change.md -->
  * Add support for `cancel_action`, `process_payment_intent`, `process_setup_intent`, and `set_reader_display` methods on resource `Terminal.Reader`

## <a id="5-47-0"></a>5.47.0 - 2022-03-29
* [#1034](https://github.com/stripe/stripe-ruby/pull/1034) Add supporting classes for test helper generation <!-- .hark/changes/2022-03-28_pakrym_add-supporting-classes.change.md -->
* [#1040](https://github.com/stripe/stripe-ruby/pull/1040) API Updates <!-- .hark/changes/2022-03-28_pakrym_api-updates.change.md -->
  * Add support for Search API
    * Add support for `search` method on resources `Charge`, `Customer`, `Invoice`, `PaymentIntent`, `Price`, `Product`, and `Subscription`

## <a id="5-46-0"></a>5.46.0 - 2022-03-23
* [#992](https://github.com/stripe/stripe-ruby/pull/992) Add support for Search API <!-- .hark/changes/2022-03-17_pakrym_add-support-search.change.md -->
* [#1039](https://github.com/stripe/stripe-ruby/pull/1039) API Updates <!-- .hark/changes/2022-03-23_dcr_api-updates.change.md -->
  * Add support for `cancel` method on resource `Refund`

## <a id="5-45-0"></a>5.45.0 - 2022-03-01
* [#1035](https://github.com/stripe/stripe-ruby/pull/1035) API Updates <!-- .hark/changes/2022-03-01_richardm_api-updates.change.md -->
  * Add support for new resource `TestHelpers.TestClock`

## <a id="5-44-0"></a>5.44.0 - 2022-02-16
* [#1032](https://github.com/stripe/stripe-ruby/pull/1032) API Updates <!-- .hark/changes/2022-02-15_richardm_api-updates.change.md -->
  * Add support for `verify_microdeposits` method on resources `PaymentIntent` and `SetupIntent`

## <a id="5-43-0"></a>5.43.0 - 2022-01-20
* [#1031](https://github.com/stripe/stripe-ruby/pull/1031) API Updates <!-- .hark/changes/2022-01-20_richardm_api-updates.change.md -->
  * Add support for new resource `PaymentLink`

## <a id="5-42-0"></a>5.42.0 - 2021-12-13
* [#1022](https://github.com/stripe/stripe-ruby/pull/1022) Add connection manager logging and include object IDs in logging. <!-- .hark/changes/2021-12-13_dcr_add-connection-manager.change.md -->

## <a id="5-41-0"></a>5.41.0 - 2021-11-16
* [#1017](https://github.com/stripe/stripe-ruby/pull/1017) API Updates <!-- .hark/changes/2021-11-16_dcr_api-updates.change.md -->
  * Add support for new resource `ShippingRate`

## <a id="5-40-0"></a>5.40.0 - 2021-11-11
* [#1012](https://github.com/stripe/stripe-ruby/pull/1012) Add tests for namespaced resources. <!-- .hark/changes/2021-10-12_dcr_add-tests-namespaced.change.md -->
* [#1011](https://github.com/stripe/stripe-ruby/pull/1011) codegen: 3 more files <!-- .hark/changes/2021-10-12_richardm_codegen-3-more.change.md -->
* [#1013](https://github.com/stripe/stripe-ruby/pull/1013) Add tests for child resources. <!-- .hark/changes/2021-10-13_dcr_add-tests-child.change.md -->
* [#1015](https://github.com/stripe/stripe-ruby/pull/1015) API Updates <!-- .hark/changes/2021-11-11_richardm_api-updates.change.md -->
  * Add support for `expire` method on resource `Checkout.Session`

## <a id="5-39-0"></a>5.39.0 - 2021-10-11
* [#1010](https://github.com/stripe/stripe-ruby/pull/1010) API Updates <!-- .hark/changes/2021-10-11_dcr_api-updates.change.md -->
  * Add support for `list_payment_methods` method on resource `Customer`

## <a id="5-38-0"></a>5.38.0 - 2021-08-10
* [#989](https://github.com/stripe/stripe-ruby/pull/989) Remove unused API error types from docs. <!-- .hark/changes/2021-07-15_dcr_remove-unused-api.change.md -->
* [#991](https://github.com/stripe/stripe-ruby/pull/991) Codegen more files <!-- .hark/changes/2021-07-27_richardm_codegen-more-files.change.md -->
* [#993](https://github.com/stripe/stripe-ruby/pull/993) Add `request_id` to RequestEndEvent <!-- .hark/changes/2021-08-09_richardm_add-requestid-requestendev.change.md -->

## <a id="5-37-0"></a>5.37.0 - 2021-07-14
* [#988](https://github.com/stripe/stripe-ruby/pull/988) API Updates <!-- .hark/changes/2021-07-14_dcr_api-updates.change.md -->
  * Add support for `list_computed_upfront_line_items` method on resource `Quote`

## <a id="5-36-0"></a>5.36.0 - 2021-07-09
* [#987](https://github.com/stripe/stripe-ruby/pull/987) Add support for `Quote` API <!-- .hark/changes/2021-07-09_richardm_add-support-quote.change.md -->

## <a id="5-35-0"></a>5.35.0 - 2021-06-30
* [#983](https://github.com/stripe/stripe-ruby/pull/983) Add support for making a request and receiving the response as a stream. <!-- .hark/changes/2021-06-24_dcr_add-support-making.change.md -->
* [#982](https://github.com/stripe/stripe-ruby/pull/982) Deprecate travis <!-- .hark/changes/2021-06-24_richardm_deprecate-travis.change.md -->
* [#985](https://github.com/stripe/stripe-ruby/pull/985) Update normalize_opts to use dup instead of clone. <!-- .hark/changes/2021-06-29_dcr_update-normalizeopt-use.change.md -->

## <a id="5-34-0"></a>5.34.0 - 2021-06-04
* [#981](https://github.com/stripe/stripe-ruby/pull/981) API Updates <!-- .hark/changes/2021-06-04_richardm_api-updates.change.md -->
  * Add support for `TaxCode` API.

## <a id="5-33-0"></a>5.33.0 - 2021-05-19
* [#979](https://github.com/stripe/stripe-ruby/pull/979) Add support for the Identify VerificationSession and VerificationReport APIs <!-- .hark/changes/2021-05-19_richardm_add-support-identify.change.md -->

## <a id="5-32-1"></a>5.32.1 - 2021-04-05
* Correct use of regexp `match` in gemspec for old versions of Ruby <!-- .hark/changes/2021-04-05_unknown_correct-use-regexp.change.md -->

## <a id="5-32-0"></a>5.32.0 - 2021-04-05
* [#973](https://github.com/stripe/stripe-ruby/pull/973) Reduce packed gem size <!-- .hark/changes/2021-04-05_brandur_reduce-packed-gem.change.md -->

## <a id="5-31-0"></a>5.31.0 - 2021-04-02
* [#967](https://github.com/stripe/stripe-ruby/pull/967) CI: github actions <!-- .hark/changes/2021-03-10_richardm_ci-github-actions.change.md -->
* [#968](https://github.com/stripe/stripe-ruby/pull/968) Allow StripeClient to be configured per instance <!-- .hark/changes/2021-04-01_brandur_allow-stripeclient-configured.change.md -->
* [#971](https://github.com/stripe/stripe-ruby/pull/971) On config change, only clear connection managers for changed config <!-- .hark/changes/2021-04-02_brandur_config-change-only.change.md -->
* [#972](https://github.com/stripe/stripe-ruby/pull/972) Rename `Stripe.configuration` to `Stripe.config` <!-- .hark/changes/2021-04-02_brandur_rename-stripe-configuratio.change.md -->
* [#970](https://github.com/stripe/stripe-ruby/pull/970) Reserve some critical field names when adding `StripeObject` accessors <!-- .hark/changes/2021-04-02_brandur_reserve-some-critical.change.md -->

## <a id="5-30-0"></a>5.30.0 - 2021-02-22
* [#965](https://github.com/stripe/stripe-ruby/pull/965) Add support for the Billing Portal Configuration API <!-- .hark/changes/2021-02-20_richardm_add-support-billing.change.md -->

## <a id="5-29-1"></a>5.29.1 - 2021-02-09
* [#964](https://github.com/stripe/stripe-ruby/pull/964) Fix return value of `Customer#delete_discount` <!-- .hark/changes/2021-02-09_brandur_fix-return-value.change.md -->

## <a id="5-29-0"></a>5.29.0 - 2021-01-05
* [#952](https://github.com/stripe/stripe-ruby/pull/952) Allow client_id configuration on instance config <!-- .hark/changes/2021-01-05_brandur_allow-clientid-configuratio.change.md -->

## <a id="5-28-0"></a>5.28.0 - 2020-10-14
* [#950](https://github.com/stripe/stripe-ruby/pull/950) Add configuration option for `write_timeout` for connections on Ruby 2.6+ <!-- .hark/changes/2020-10-14_brandur_add-configuratio-option.change.md -->

## <a id="5-27-0"></a>5.27.0 - 2020-10-14
* [#951](https://github.com/stripe/stripe-ruby/pull/951) Add support for the Payout Reverse API <!-- .hark/changes/2020-10-14_remi_add-support-payout.change.md -->

## <a id="5-26-0"></a>5.26.0 - 2020-09-29
* [#949](https://github.com/stripe/stripe-ruby/pull/949) Add support for the `SetupAttempt` resource and List API <!-- .hark/changes/2020-09-30_remi_add-support-setupattempt.change.md -->

## <a id="5-25-0"></a>5.25.0 - 2020-09-02
This release changes the pinned API version to `2020-08-27`.

* [#944](https://github.com/stripe/stripe-ruby/pull/944) Add support for the Issuing Dispute Submit API <!-- .hark/changes/2020-09-02_remi_add-support-issuing.change.md -->

## <a id="5-24-0"></a>5.24.0 - 2020-08-26
* [#940](https://github.com/stripe/stripe-ruby/pull/940) Fix typo in documentation of `stripe_object.rb` <!-- .hark/changes/2020-08-16_remi_fix-typo-documentatio.change.md -->
* [#939](https://github.com/stripe/stripe-ruby/pull/939) Extract configurations into separate object <!-- .hark/changes/2020-08-26_brandur_extract-configuratio-separate.change.md -->

## <a id="5-23-1"></a>5.23.1 - 2020-08-05
* [#936](https://github.com/stripe/stripe-ruby/pull/936) Rename API resource's `request` method <!-- .hark/changes/2020-08-05_brandur_rename-api-resource.change.md -->

## <a id="5-23-0"></a>5.23.0 - 2020-08-05
* [#937](https://github.com/stripe/stripe-ruby/pull/937) Add support for the `PromotionCode` resource and APIs <!-- .hark/changes/2020-08-05_remi_add-support-promotioncod.change.md -->

## <a id="5-22-0"></a>5.22.0 - 2020-05-11
* [#918](https://github.com/stripe/stripe-ruby/pull/918) Add support for the `LineItem` resource and APIs <!-- .hark/changes/2020-05-12_remi_add-support-lineitem.change.md -->

## <a id="5-21-0"></a>5.21.0 - 2020-04-29
* [#917](https://github.com/stripe/stripe-ruby/pull/917) Add support for the `Price` resource and APIs <!-- .hark/changes/2020-04-29_remi_add-support-price.change.md -->

## <a id="5-20-0"></a>5.20.0 - 2020-04-27
* [#916](https://github.com/stripe/stripe-ruby/pull/916) Add new `.generate_header` method for webhooks <!-- .hark/changes/2020-04-27_brandur_add-new-generatehead.change.md -->

## <a id="5-19-0"></a>5.19.0 - 2020-04-24
* [#915](https://github.com/stripe/stripe-ruby/pull/915) Expose `Stripe::Webhook.compute_signature` publicly <!-- .hark/changes/2020-04-24_brandur_expose-stripe-webhook.change.md -->

## <a id="5-18-0"></a>5.18.0 - 2020-04-22
* [#911](https://github.com/stripe/stripe-ruby/pull/911) Add support for `BillingPortal` namespace and `Session` resource and APIs <!-- .hark/changes/2020-04-22_remi_add-support-billingporta.change.md -->

## <a id="5-17-0"></a>5.17.0 - 2020-02-26
* [#907](https://github.com/stripe/stripe-ruby/pull/907) Add `StripeError#idempotent_replayed?` <!-- .hark/changes/2020-02-27_brandur_add-stripeerror-idempotentre.change.md -->

## <a id="5-16-0"></a>5.16.0 - 2020-02-26
* [#903](https://github.com/stripe/stripe-ruby/pull/903) Upgrade to Rubocop 0.80 <!-- .hark/changes/2020-02-18_brandur_upgrade-rubocop-0.change.md -->
* [#906](https://github.com/stripe/stripe-ruby/pull/906) Add support for listing Checkout sessions <!-- .hark/changes/2020-02-26_ob_add-support-listing.change.md -->

## <a id="5-15-0"></a>5.15.0 - 2020-02-10
* [#902](https://github.com/stripe/stripe-ruby/pull/902) Add `request_begin` instrumentation callback <!-- .hark/changes/2020-02-10_brandur_add-requestbegin-instrumentat.change.md -->

## <a id="5-14-0"></a>5.14.0 - 2020-01-14
* [#893](https://github.com/stripe/stripe-ruby/pull/893) Upgrade Rubocop to 0.79 <!-- .hark/changes/2020-01-09_brandur_upgrade-rubocop-0.change.md -->
* [#894](https://github.com/stripe/stripe-ruby/pull/894) Clean up test output by capturing `$stderr` when we expect warnings <!-- .hark/changes/2020-01-10_brandur_clean-up-test.change.md -->
* [#892](https://github.com/stripe/stripe-ruby/pull/892) Explicitly pass a parameter as hash to be more ruby 2.7 friendly <!-- .hark/changes/2020-01-10_brandur_explicitly-pass-parameter.change.md -->
* [#896](https://github.com/stripe/stripe-ruby/pull/896) Add support for `CreditNoteLineItem` <!-- .hark/changes/2020-01-14_remi_add-support-creditnoteli.change.md -->

## <a id="5-13-0"></a>5.13.0 - 2020-01-08
* [#891](https://github.com/stripe/stripe-ruby/pull/891) Fix most Ruby 2.7 warnings <!-- .hark/changes/2020-01-08_brandur_fix-most-ruby.change.md -->

## <a id="5-12-1"></a>5.12.1 - 2020-01-06
* [#890](https://github.com/stripe/stripe-ruby/pull/890) Override API key with `client_secret` in `OAuth.token` <!-- .hark/changes/2020-01-06_ob_override-api-key.change.md -->

## <a id="5-12-0"></a>5.12.0 - 2020-01-02
* [#889](https://github.com/stripe/stripe-ruby/pull/889) Add support for retrieve source transaction API method <!-- .hark/changes/2020-01-02_ob_add-support-retrieve.change.md -->

## <a id="5-11-0"></a>5.11.0 - 2019-11-26
* [#885](https://github.com/stripe/stripe-ruby/pull/885) Add support for `CreditNote` preview <!-- .hark/changes/2019-11-26_ob_add-support-creditnote.change.md -->

## <a id="5-10-0"></a>5.10.0 - 2019-11-08
* [#882](https://github.com/stripe/stripe-ruby/pull/882) Add list_usage_record_summaries and list_source_transactions <!-- .hark/changes/2019-11-09_rattrayalex_add-listusagerec-listsourcetr.change.md -->

## <a id="5-9-0"></a>5.9.0 - 2019-11-07
* [#870](https://github.com/stripe/stripe-ruby/pull/870) Add request instrumentation callback (see `README.md` for usage example) <!-- .hark/changes/2019-11-07_brandur_add-request-instrumentat.change.md -->

## <a id="5-8-0"></a>5.8.0 - 2019-11-05
* [#873](https://github.com/stripe/stripe-ruby/pull/873) Contributor Covenant <!-- .hark/changes/2019-10-24_ob_contributor-covenant.change.md -->
* [#874](https://github.com/stripe/stripe-ruby/pull/874) Raise an error when requests params are invalid <!-- .hark/changes/2019-10-31_ob_raise-error-requests.change.md -->
* [#876](https://github.com/stripe/stripe-ruby/pull/876) Add additional per-request configuration documentation <!-- .hark/changes/2019-11-01_ob_add-additional-per.change.md -->
* [#879](https://github.com/stripe/stripe-ruby/pull/879) Add support for `Mandate` <!-- .hark/changes/2019-11-06_remi_add-support-mandate.change.md -->

## <a id="5-7-1"></a>5.7.1 - 2019-10-15
* [#869](https://github.com/stripe/stripe-ruby/pull/869) Fixes the misnamed `connection_base=` setter to be named `connect_base=` <!-- .hark/changes/2019-10-16_ob_fixes-misnamed-connectionba.change.md -->

## <a id="5-7-0"></a>5.7.0 - 2019-10-10
* [#865](https://github.com/stripe/stripe-ruby/pull/865) Support backwards pagination with list's `#auto_paging_each` <!-- .hark/changes/2019-10-10_brandur_support-backwards-pagination.change.md -->

## <a id="5-6-0"></a>5.6.0 - 2019-10-04
* [#861](https://github.com/stripe/stripe-ruby/pull/861) Nicer error when specifying non-nil non-string opt value <!-- .hark/changes/2019-10-04_brandur_nicer-error-specifying.change.md -->

## <a id="5-5-0"></a>5.5.0 - 2019-10-03
* [#859](https://github.com/stripe/stripe-ruby/pull/859) User-friendly messages and retries for `EOFError`, `Errno::ECONNRESET`, `Errno::ETIMEDOUT`, and `Errno::EHOSTUNREACH` network errors <!-- .hark/changes/2019-10-03_brandur_user-friendly-messages.change.md -->

## <a id="5-4-1"></a>5.4.1 - 2019-10-01
* [#858](https://github.com/stripe/stripe-ruby/pull/858) Drop Timecop dependency <!-- .hark/changes/2019-10-01_brandur_drop-timecop-dependency.change.md -->

## <a id="5-4-0"></a>5.4.0 - 2019-10-01
* [#857](https://github.com/stripe/stripe-ruby/pull/857) Move to monotonic time for duration calculations <!-- .hark/changes/2019-10-01_brandur_move-monotonic-time.change.md -->

## <a id="5-3-0"></a>5.3.0 - 2019-10-01
* [#853](https://github.com/stripe/stripe-ruby/pull/853) Support `Stripe-Should-Retry` header <!-- .hark/changes/2019-10-01_brandur_support-stripe-should.change.md -->

## <a id="5-2-0"></a>5.2.0 - 2019-09-19
* [#851](https://github.com/stripe/stripe-ruby/pull/851) Introduce system for garbage collecting connection managers <!-- .hark/changes/2019-09-20_brandur_introduce-system-garbage.change.md -->

## <a id="5-1-1"></a>5.1.1 - 2019-09-04
* [#845](https://github.com/stripe/stripe-ruby/pull/845) Transfer the request_id from the http_headers to error. <!-- .hark/changes/2019-09-04_brandur_transfer-requestid-httpheaders.change.md -->

## <a id="5-1-0"></a>5.1.0 - 2019-08-27
* [#841](https://github.com/stripe/stripe-ruby/pull/841) Retry requests on a 429 that's a lock timeout <!-- .hark/changes/2019-08-27_brandur_retry-requests-429.change.md -->

## <a id="5-0-1"></a>5.0.1 - 2019-08-20
* [#836](https://github.com/stripe/stripe-ruby/pull/836) Increase connection keep alive timeout to 30 seconds <!-- .hark/changes/2019-08-20_brandur_increase-connection-keep.change.md -->

## <a id="5-0-0"></a>5.0.0 - 2019-08-20
Major version release. The [migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v5) contains a detailed list of backwards-incompatible changes with upgrade instructions.

Pull requests included in this release (cf. [#815](https://github.com/stripe/stripe-ruby/pull/815)) (⚠️ = breaking changes):

* ⚠️ [#813](https://github.com/stripe/stripe-ruby/pull/813) Convert library to use built-in `Net::HTTP` <!-- .hark/changes/2019-07-29_brandur_convert-library-use.change.md -->
* ⚠️ [#817](https://github.com/stripe/stripe-ruby/pull/817) Drop support for very old Ruby versions. <!-- .hark/changes/2019-07-29_brandur_drop-support-very.change.md -->
* [#818](https://github.com/stripe/stripe-ruby/pull/818) Bump Rubocop to latest version <!-- .hark/changes/2019-07-30_ob_bump-rubocop-latest.change.md -->
* ⚠️ [#816](https://github.com/stripe/stripe-ruby/pull/816) Make `code` argument in `CardError` named instead of positional. <!-- .hark/changes/2019-07-30_ob_make-code-argument.change.md -->
* [#819](https://github.com/stripe/stripe-ruby/pull/819) Ruby minimum version increase followup <!-- .hark/changes/2019-07-30_ob_ruby-minimum-version.change.md -->
* ⚠️ [#823](https://github.com/stripe/stripe-ruby/pull/823) Remove all alias for list methods <!-- .hark/changes/2019-08-07_ob_remove-all-alias.change.md -->
* ⚠️ [#820](https://github.com/stripe/stripe-ruby/pull/820) Remove old deprecated methods <!-- .hark/changes/2019-08-07_ob_remove-old-deprecated.change.md -->
* ⚠️ [#826](https://github.com/stripe/stripe-ruby/pull/826) Remove `UsageRecord.create` method <!-- .hark/changes/2019-08-13_ob_remove-usagerecord-create.change.md -->
* ⚠️ [#827](https://github.com/stripe/stripe-ruby/pull/827) Remove `IssuerFraudRecord` <!-- .hark/changes/2019-08-15_ob_remove-issuerfraudr.change.md -->
* [#828](https://github.com/stripe/stripe-ruby/pull/828) Tweak retry logic to be a little more like stripe-node <!-- .hark/changes/2019-08-16_brandur_tweak-retry-logic.change.md -->
* [#811](https://github.com/stripe/stripe-ruby/pull/811) Add `ErrorObject` to `StripeError` exceptions <!-- .hark/changes/2019-08-16_ob_add-errorobject-stripeerror.change.md -->
* [#830](https://github.com/stripe/stripe-ruby/pull/830) Fix inverted sign for 500 retries <!-- .hark/changes/2019-08-17_brandur_fix-inverted-sign.change.md -->
* ⚠️ [#831](https://github.com/stripe/stripe-ruby/pull/831) Remove a few more very old deprecated methods <!-- .hark/changes/2019-08-17_brandur_remove-few-more.change.md -->
* [#832](https://github.com/stripe/stripe-ruby/pull/832) Minor cleanup in `StripeClient` <!-- .hark/changes/2019-08-19_brandur_minor-cleanup-stripeclient.change.md -->
* [#829](https://github.com/stripe/stripe-ruby/pull/829) Reset connections when connection-changing configuration changes (optional) <!-- .hark/changes/2019-08-19_brandur_reset-connections-connection.change.md -->
* [#833](https://github.com/stripe/stripe-ruby/pull/833) Do better bookkeeping when tracking state in `Thread.current` <!-- .hark/changes/2019-08-20_brandur_do-better-bookkeeping.change.md -->
* [#834](https://github.com/stripe/stripe-ruby/pull/834) Add `Invoice.list_upcoming_line_items` method <!-- .hark/changes/2019-08-20_ob_add-invoice-listupcoming.change.md -->

## <a id="4-24-0"></a>4.24.0 - 2019-08-12
* [#825](https://github.com/stripe/stripe-ruby/pull/825) Add `SubscriptionItem.create_usage_record` method <!-- .hark/changes/2019-08-13_ob_add-subscription-createusager.change.md -->
  - This release also removed the `SubscriptionSchedule.revisions` method. This should have been included in the previous release (4.23.0)

## <a id="4-23-0"></a>4.23.0 - 2019-08-09
* [#824](https://github.com/stripe/stripe-ruby/pull/824) Remove SubscriptionScheduleRevision <!-- .hark/changes/2019-08-09_rattrayalex_remove-subscription.change.md -->
  - This is technically a breaking change. We've chosen to release it as a minor vesion bump because the associated API is unused.

## <a id="4-22-1"></a>4.22.1 - 2019-08-09
* [#808](https://github.com/stripe/stripe-ruby/pull/808) Unify request/response handling <!-- .hark/changes/2019-08-08_rattrayalex_unify-request-response.change.md -->

## <a id="4-22-0"></a>4.22.0 - 2019-07-30
* [#821](https://github.com/stripe/stripe-ruby/pull/821) Listing `BalanceTransaction` objects now uses `/v1/balance_transactions` instead of `/v1/balance/history` <!-- .hark/changes/2019-07-30_remi_listing-balancetrans-objects.change.md -->

## <a id="4-21-3"></a>4.21.3 - 2019-07-15
* [#810](https://github.com/stripe/stripe-ruby/pull/810) Better error message when passing non-string to custom method <!-- .hark/changes/2019-07-16_brandur_better-error-message.change.md -->

## <a id="4-21-2"></a>4.21.2 - 2019-07-05
* [#806](https://github.com/stripe/stripe-ruby/pull/806) Revert back to `initialize_from` from `Util.convert_to_stripe_object` <!-- .hark/changes/2019-07-05_brandur_revert-back-initializefr.change.md -->

## <a id="4-21-1"></a>4.21.1 - 2019-07-04
* [#807](https://github.com/stripe/stripe-ruby/pull/807) Add gem metadata <!-- .hark/changes/2019-07-04_ob_add-gem-metadata.change.md -->

## <a id="4-21-0"></a>4.21.0 - 2019-06-28
* [#803](https://github.com/stripe/stripe-ruby/pull/803) Add support for the `SetupIntent` resource and APIs <!-- .hark/changes/2019-06-28_remi_add-support-setupintent.change.md -->

## <a id="4-20-1"></a>4.20.1 - 2019-06-28
* [#805](https://github.com/stripe/stripe-ruby/pull/805) Fix formatting in `ConnectionFailed` error message <!-- .hark/changes/2019-06-28_brandur_fix-formatting-connectionfa.change.md -->

## <a id="4-20-0"></a>4.20.0 - 2019-06-24
* [#800](https://github.com/stripe/stripe-ruby/pull/800) Enable request latency telemetry by default <!-- .hark/changes/2019-06-25_ob_enable-request-latency.change.md -->

## <a id="4-19-0"></a>4.19.0 - 2019-06-17
* [#770](https://github.com/stripe/stripe-ruby/pull/770) Add support for `CustomerBalanceTransaction` resource and APIs <!-- .hark/changes/2019-06-17_remi_add-support-customerbala.change.md -->

## <a id="4-18-1"></a>4.18.1 - 2019-05-27
* [#789](https://github.com/stripe/stripe-ruby/pull/789) Allow `Order#pay` to be called without arguments <!-- .hark/changes/2019-05-28_ob_allow-order-pay.change.md -->

## <a id="4-18-0"></a>4.18.0 - 2019-05-23
* [#783](https://github.com/stripe/stripe-ruby/pull/783) Add support for `radar.early_fraud_warning` resource <!-- .hark/changes/2019-05-24_ob_add-support-radar.change.md -->

## <a id="4-17-0"></a>4.17.0 - 2019-05-14
* [#779](https://github.com/stripe/stripe-ruby/pull/779) Add support for the Capability resource and APIs <!-- .hark/changes/2019-05-14_ob_add-support-capability.change.md -->

## <a id="4-16-0"></a>4.16.0 - 2019-04-24
* [#760](https://github.com/stripe/stripe-ruby/pull/760) Add support for the `TaxRate` resource and APIs <!-- .hark/changes/2019-04-24_remi_add-support-taxrate.change.md -->

## <a id="4-15-0"></a>4.15.0 - 2019-04-22
* [#762](https://github.com/stripe/stripe-ruby/pull/762) Add support for the `TaxId` resource and APIs <!-- .hark/changes/2019-04-22_remi_add-support-taxid.change.md -->

## <a id="4-14-0"></a>4.14.0 - 2019-04-18
* [#758](https://github.com/stripe/stripe-ruby/pull/758) Add support for the `CreditNote` resource and APIs <!-- .hark/changes/2019-04-18_remi_add-support-creditnote.change.md -->

## <a id="4-13-0"></a>4.13.0 - 2019-04-16
* [#766](https://github.com/stripe/stripe-ruby/pull/766) Relax constraints on objects that we'll accept as a file (now they just need to respond to `#read`) <!-- .hark/changes/2019-04-16_brandur_relax-constraints-objects.change.md -->

## <a id="4-12-0"></a>4.12.0 - 2019-04-02
* [#754](https://github.com/stripe/stripe-ruby/pull/754) Add class methods for all custom API requests (e.g. `Charge.capture`) <!-- .hark/changes/2019-04-02_ob_add-class-methods.change.md -->
* [#752](https://github.com/stripe/stripe-ruby/pull/752) Add `.delete` class method on deletable API resources <!-- .hark/changes/2019-04-02_ob_add-delete-class.change.md -->

## <a id="4-11-0"></a>4.11.0 - 2019-03-26
* [#753](https://github.com/stripe/stripe-ruby/pull/753) Add a global proxy configuration parameter <!-- .hark/changes/2019-03-26_ob_add-global-proxy.change.md -->

## <a id="4-10-0"></a>4.10.0 - 2019-03-18
* [#748](https://github.com/stripe/stripe-ruby/pull/748) Add support for deleting a Terminal `Location` and `Reader` <!-- .hark/changes/2019-03-18_remi_add-support-deleting.change.md -->
* [#745](https://github.com/stripe/stripe-ruby/pull/745) Add support for the `PaymentMethod` resource and APIs <!-- .hark/changes/2019-03-18_remi_add-support-paymentmetho.change.md -->
* [#747](https://github.com/stripe/stripe-ruby/pull/747) Add support for retrieving a Checkout `Session` <!-- .hark/changes/2019-03-18_remi_add-support-retrieving.change.md -->

## <a id="4-9-1"></a>4.9.1 - 2019-03-18
* [#750](https://github.com/stripe/stripe-ruby/pull/750) Catch error and warn if unable to remove a method <!-- .hark/changes/2019-03-18_brandur_catch-error-warn.change.md -->

## <a id="4-9-0"></a>4.9.0 - 2019-02-12
* [#739](https://github.com/stripe/stripe-ruby/pull/739) Add support for `SubscriptionSchedule` and `SubscriptionScheduleRevision` <!-- .hark/changes/2019-02-12_remi_add-support-subscription.change.md -->

## <a id="4-8-1"></a>4.8.1 - 2019-02-11
* [#743](https://github.com/stripe/stripe-ruby/pull/743) Fix bug in file uploading introduced in #741 <!-- .hark/changes/2019-02-11_brandur_fix-bug-file.change.md -->

## <a id="4-8-0"></a>4.8.0 - 2019-02-03
* [#741](https://github.com/stripe/stripe-ruby/pull/741) Use `FaradayStripeEncoder` to encode all parameter styles <!-- .hark/changes/2019-02-03_brandur_use-faradaystrip-encode.change.md -->

## <a id="4-7-1"></a>4.7.1 - 2019-02-01
* [#740](https://github.com/stripe/stripe-ruby/pull/740) Fix query encoding for integer-indexed maps <!-- .hark/changes/2019-02-01_brandur_fix-query-encoding.change.md -->

## <a id="4-7-0"></a>4.7.0 - 2019-01-23
* [#735](https://github.com/stripe/stripe-ruby/pull/735) Rename `CheckoutSession` to `Session` and move it under the `Checkout` namespace. This is a breaking change, but we've reached out to affected merchants and all new merchants would use the new approach. <!-- .hark/changes/2019-01-23_remi_rename-checkoutsess-session.change.md -->

## <a id="4-6-0"></a>4.6.0 - 2019-01-21
* [#736](https://github.com/stripe/stripe-ruby/pull/736) Properly serialize `individual` on `Account` objects <!-- .hark/changes/2019-01-21_ob_properly-serialize-individual.change.md -->

## <a id="4-5-0"></a>4.5.0 - 2019-01-02
* [#719](https://github.com/stripe/stripe-ruby/pull/719) Generate OAuth authorize URLs for Express accounts as well as standard <!-- .hark/changes/2019-01-02_brandur_generate-oauth-authorize.change.md -->

## <a id="4-4-1"></a>4.4.1 - 2018-12-31
* [#718](https://github.com/stripe/stripe-ruby/pull/718) Fix an error message typo <!-- .hark/changes/2018-12-31_brandur_fix-error-message.change.md -->

## <a id="4-4-0"></a>4.4.0 - 2018-12-21
* [#716](https://github.com/stripe/stripe-ruby/pull/716) Add support for the `CheckoutSession` resource <!-- .hark/changes/2018-12-21_remi_add-support-checkoutsess.change.md -->

## <a id="4-3-0"></a>4.3.0 - 2018-12-10
* [#711](https://github.com/stripe/stripe-ruby/pull/711) Add support for account links <!-- .hark/changes/2018-12-11_ob_add-support-account.change.md -->

## <a id="4-2-0"></a>4.2.0 - 2018-11-28
* [#705](https://github.com/stripe/stripe-ruby/pull/705) Add support for the `Review` APIs <!-- .hark/changes/2018-11-28_remi_add-support-review.change.md -->

## <a id="4-1-0"></a>4.1.0 - 2018-11-27
* [#695](https://github.com/stripe/stripe-ruby/pull/695) Add support for `ValueList` and `ValueListItem` for Radar <!-- .hark/changes/2018-11-27_ob_add-support-valuelist.change.md -->

## <a id="4-0-3"></a>4.0.3 - 2018-11-19
* [#703](https://github.com/stripe/stripe-ruby/pull/703) Don't use `Net::HTTP::Persistent` on Windows where it's not well supported <!-- .hark/changes/2018-11-19_brandur_don-t-use.change.md -->

## <a id="4-0-2"></a>4.0.2 - 2018-11-16
* [#701](https://github.com/stripe/stripe-ruby/pull/701) Require minimum Faraday 0.13 for proper support of persistent connections <!-- .hark/changes/2018-11-16_ob_require-minimum-faraday.change.md -->

## <a id="4-0-1"></a>4.0.1 - 2018-11-15
* [#699](https://github.com/stripe/stripe-ruby/pull/699) Only send telemetry if `Request-Id` was present in the response <!-- .hark/changes/2018-11-15_brandur_only-send-telemetry.change.md -->

## <a id="4-0-0"></a>4.0.0 - 2018-11-15
* [#698](https://github.com/stripe/stripe-ruby/pull/698) Drop support for Ruby 2.0 (which we consider a breaking change here) <!-- .hark/changes/2018-11-15_brandur_drop-support-ruby.change.md -->
* [#698](https://github.com/stripe/stripe-ruby/pull/698) Use persistent connections by default through `Net::HTTP::Persistent` <!-- .hark/changes/2018-11-15_brandur_use-persistent-connections.change.md -->

## <a id="3-31-1"></a>3.31.1 - 2018-11-12
* [#697](https://github.com/stripe/stripe-ruby/pull/697) Send telemetry in milliseconds specifically <!-- .hark/changes/2018-11-13_brandur_send-telemetry-milliseconds.change.md -->

## <a id="3-31-0"></a>3.31.0 - 2018-11-12
* [#696](https://github.com/stripe/stripe-ruby/pull/696) Add configurable telemetry to gather information on client-side request latency <!-- .hark/changes/2018-11-12_brandur_add-configurable-telemetry.change.md -->

## <a id="3-30-0"></a>3.30.0 - 2018-11-08
* [#693](https://github.com/stripe/stripe-ruby/pull/693) Add new API endpoints for the `Invoice` resource. <!-- .hark/changes/2018-11-09_remi_add-new-api.change.md -->

## <a id="3-29-0"></a>3.29.0 - 2018-10-30
* [#692](https://github.com/stripe/stripe-ruby/pull/692) Add support for the `Person` resource <!-- .hark/changes/2018-10-30_remi_add-support-person.change.md -->
* [#694](https://github.com/stripe/stripe-ruby/pull/694) Add support for the `WebhookEndpoint` resource <!-- .hark/changes/2018-10-30_remi_add-support-webhookendpo.change.md -->

## <a id="3-28-0"></a>3.28.0 - 2018-09-24
* [#690](https://github.com/stripe/stripe-ruby/pull/690) Add support for Stripe Terminal <!-- .hark/changes/2018-09-24_brandur_add-support-stripe.change.md -->

## <a id="3-27-0"></a>3.27.0 - 2018-09-24
* [#689](https://github.com/stripe/stripe-ruby/pull/689) Rename `FileUpload` to `File` <!-- .hark/changes/2018-09-24_ob_rename-fileupload-file.change.md -->

## <a id="3-26-1"></a>3.26.1 - 2018-09-14
* [#688](https://github.com/stripe/stripe-ruby/pull/688) Fix hash equality on `StripeObject` <!-- .hark/changes/2018-09-14_ob_fix-hash-equality.change.md -->

## <a id="3-26-0"></a>3.26.0 - 2018-09-05
* [#681](https://github.com/stripe/stripe-ruby/pull/681) Add support for reporting resources <!-- .hark/changes/2018-09-05_brandur_add-support-reporting.change.md -->

## <a id="3-25-0"></a>3.25.0 - 2018-08-28
* [#678](https://github.com/stripe/stripe-ruby/pull/678) Allow payment intent `#cancel`, `#capture`, and `#confirm` to take their own parameters <!-- .hark/changes/2018-08-28_brandur_allow-payment-intent.change.md -->

## <a id="3-24-0"></a>3.24.0 - 2018-08-27
* [#675](https://github.com/stripe/stripe-ruby/pull/675) Remove support for `BitcoinReceiver` write-actions <!-- .hark/changes/2018-08-27_tomer_remove-support-bitcoinrecei.change.md -->

## <a id="3-23-0"></a>3.23.0 - 2018-08-23
* [#676](https://github.com/stripe/stripe-ruby/pull/676) Add support for usage record summaries <!-- .hark/changes/2018-08-23_ob_add-support-usage.change.md -->

## <a id="3-22-0"></a>3.22.0 - 2018-08-15
* [#674](https://github.com/stripe/stripe-ruby/pull/674) Use integer-indexed encoding for all arrays <!-- .hark/changes/2018-08-15_brandur_use-integer-indexed.change.md -->

## <a id="3-21-0"></a>3.21.0 - 2018-08-03
* [#671](https://github.com/stripe/stripe-ruby/pull/671) Add cancel support for topups <!-- .hark/changes/2018-08-03_ob_add-cancel-support.change.md -->

## <a id="3-20-0"></a>3.20.0 - 2018-08-03
* [#669](https://github.com/stripe/stripe-ruby/pull/669) Add support for file links <!-- .hark/changes/2018-08-03_ob_add-support-file.change.md -->

## <a id="3-19-0"></a>3.19.0 - 2018-07-27
* [#666](https://github.com/stripe/stripe-ruby/pull/666) Add support for scheduled query runs (`Stripe::Sigma::ScheduledQueryRun`) for Sigma <!-- .hark/changes/2018-07-28_brandur_add-support-scheduled.change.md -->

## <a id="3-18-0"></a>3.18.0 - 2018-07-26
* [#665](https://github.com/stripe/stripe-ruby/pull/665) Add support for Stripe Issuing <!-- .hark/changes/2018-07-26_brandur_add-support-stripe.change.md -->

## <a id="3-17-2"></a>3.17.2 - 2018-07-19
* [#664](https://github.com/stripe/stripe-ruby/pull/664) Don't colorize log output being sent to a configured logger <!-- .hark/changes/2018-07-19_brandur_don-t-colorize.change.md -->

## <a id="3-17-1"></a>3.17.1 - 2018-07-19
* [#663](https://github.com/stripe/stripe-ruby/pull/663) Internal improvements to `ApiResource.class_url` <!-- .hark/changes/2018-07-19_ob_internal-improvements-apiresource.change.md -->

## <a id="3-17-0"></a>3.17.0 - 2018-06-28
* [#658](https://github.com/stripe/stripe-ruby/pull/658) Add support for `partner_id` from `Stripe.set_app_info` <!-- .hark/changes/2018-06-28_brandur_add-support-partnerid.change.md -->

## <a id="3-16-0"></a>3.16.0 - 2018-06-28
* [#657](https://github.com/stripe/stripe-ruby/pull/657) Add support for payment intents <!-- .hark/changes/2018-06-28_ob_add-support-payment.change.md -->

## <a id="3-15-0"></a>3.15.0 - 2018-05-10
* [#649](https://github.com/stripe/stripe-ruby/pull/649) Freeze all string literals <!-- .hark/changes/2018-05-10_brandur_freeze-all-string.change.md -->

## <a id="3-14-0"></a>3.14.0 - 2018-05-09
* [#645](https://github.com/stripe/stripe-ruby/pull/645) Add support for issuer fraud records <!-- .hark/changes/2018-05-09_brandur_add-support-issuer.change.md -->

## <a id="3-13-1"></a>3.13.1 - 2018-05-07
* [#647](https://github.com/stripe/stripe-ruby/pull/647) Merge query parameters coming from path with `params` argument <!-- .hark/changes/2018-05-07_brandur_merge-query-parameters.change.md -->

## <a id="3-13-0"></a>3.13.0 - 2018-04-11
* [#498](https://github.com/stripe/stripe-ruby/pull/498) Add support for flexible billing primitives <!-- .hark/changes/2018-04-11_unknown_add-support-flexible.change.md -->

## <a id="3-12-1"></a>3.12.1 - 2018-04-05
* [#636](https://github.com/stripe/stripe-ruby/pull/636) Fix a warning for uninitialized instance variable `@additive_params` <!-- .hark/changes/2018-04-05_brandur_fix-warning-uninitialize.change.md -->

## <a id="3-12-0"></a>3.12.0 - 2018-04-05
* [#632](https://github.com/stripe/stripe-ruby/pull/632) Introduce `additive_object_param` so that non-`metadata` subobjects don't zero their keys as they're being replaced <!-- .hark/changes/2018-04-05_brandur_introduce-additiveobje-non.change.md -->

## <a id="3-11-0"></a>3.11.0 - 2018-02-26
* [#628](https://github.com/stripe/stripe-ruby/pull/628) Add support for `code` attribute on all Stripe exceptions <!-- .hark/changes/2018-02-26_ob_add-support-code.change.md -->

## <a id="3-10-0"></a>3.10.0 - 2018-02-21
* [#627](https://github.com/stripe/stripe-ruby/pull/627) Add support for topups <!-- .hark/changes/2018-02-21_brandur_add-support-topups.change.md -->

## <a id="3-9-2"></a>3.9.2 - 2018-02-12
* [#625](https://github.com/stripe/stripe-ruby/pull/625) Skip calling `to_hash` for `nil` <!-- .hark/changes/2018-02-12_ob_skip-calling-tohash.change.md -->

## <a id="3-9-1"></a>3.9.1 - 2017-12-15
* [#616](https://github.com/stripe/stripe-ruby/pull/616) Support all file-like objects for uploads with duck typed checks on `path` and `read` (we previously whitelisted only certain classes) <!-- .hark/changes/2017-12-14_brandur_support-all-file.change.md -->

## <a id="3-9-0"></a>3.9.0 - 2017-12-08
* [#613](https://github.com/stripe/stripe-ruby/pull/613) Introduce new `IdempotencyError` type for idempotency-specific failures <!-- .hark/changes/2017-12-08_brandur_introduce-new-idempotencye.change.md -->

## <a id="3-8-2"></a>3.8.2 - 2017-12-07
* [#612](https://github.com/stripe/stripe-ruby/pull/612) Fix integer-indexed array encoding when sent as query parameter (subscription items can now be used when fetching an upcoming invoice) <!-- .hark/changes/2017-12-07_brandur_fix-integer-indexed.change.md -->

## <a id="3-8-1"></a>3.8.1 - 2017-12-06
* [#611](https://github.com/stripe/stripe-ruby/pull/611) Support `Tempfile` (as well as `File`) in file uploads <!-- .hark/changes/2017-12-06_brandur_support-tempfile-well.change.md -->

## <a id="3-8-0"></a>3.8.0 - 2017-10-31
* [#606](https://github.com/stripe/stripe-ruby/pull/606) Support for exchange rates APIs <!-- .hark/changes/2017-10-31_brandur_support-exchange-rates.change.md -->

## <a id="3-7-0"></a>3.7.0 - 2017-10-26
* [#603](https://github.com/stripe/stripe-ruby/pull/603) Support for listing source transactions <!-- .hark/changes/2017-10-26_brandur_support-listing-source.change.md -->

## <a id="3-6-0"></a>3.6.0 - 2017-10-17
* [#597](https://github.com/stripe/stripe-ruby/pull/597) Add static methods to manipulate resources from parent <!-- .hark/changes/2017-10-18_brandur_add-static-methods.change.md -->
  * `Account` gains methods for external accounts and login links (e.g. `.create_account`, `create_login_link`)
  * `ApplicationFee` gains methods for refunds
  * `Customer` gains methods for sources
  * `Transfer` gains methods for reversals

## <a id="3-5-3"></a>3.5.3 - 2017-10-16
* [#595](https://github.com/stripe/stripe-ruby/pull/595) Allow `Object#method` to be called on `StripeObject` even if it conflicts with an accessor <!-- .hark/changes/2017-10-16_brandur_allow-object-method.change.md -->
* [#596](https://github.com/stripe/stripe-ruby/pull/596) Encode arrays as integer-indexed hashes where appropriate <!-- .hark/changes/2017-10-16_brandur_encode-arrays-integer.change.md -->
* [#594](https://github.com/stripe/stripe-ruby/pull/594) Make sure that `StripeObject`'s `#deep_copy` maintains original class <!-- .hark/changes/2017-10-16_brandur_make-sure-stripeobject.change.md -->
* [#598](https://github.com/stripe/stripe-ruby/pull/598) Don't persist `idempotency_key` opt between requests <!-- .hark/changes/2017-10-16_unknown_don-t-persist.change.md -->

## <a id="3-5-2"></a>3.5.2 - 2017-10-13
* [#592](https://github.com/stripe/stripe-ruby/pull/592) Bring back `Marshal.dump/load` support with custom marshal encoder/decoder <!-- .hark/changes/2017-10-13_brandur_bring-back-marshal.change.md -->

## <a id="3-5-1"></a>3.5.1 - 2017-10-12
* [#591](https://github.com/stripe/stripe-ruby/pull/591) Use thread-local `StripeClient` instances for thread safety <!-- .hark/changes/2017-10-12_brandur_use-thread-local.change.md -->

## <a id="3-5-0"></a>3.5.0 - 2017-10-11
* [#589](https://github.com/stripe/stripe-ruby/pull/589) Rename source `delete` to `detach` (and deprecate the former) <!-- .hark/changes/2017-10-11_brandur_rename-source-delete.change.md -->

## <a id="3-4-1"></a>3.4.1 - 2017-10-05
* [#586](https://github.com/stripe/stripe-ruby/pull/586) Log query strings as well as form bodies with STRIPE_LOG <!-- .hark/changes/2017-09-29_brandur_log-query-strings.change.md -->
* [#588](https://github.com/stripe/stripe-ruby/pull/588) Require minimum Faraday 0.10 for bug fix in parameter encoding <!-- .hark/changes/2017-10-05_brandur_require-minimum-faraday.change.md -->

## <a id="3-4-0"></a>3.4.0 - 2017-09-20
* Mark legacy Bitcoin API as deprecated, and remove corresponding tests <!-- .hark/changes/2017-09-20_unknown_mark-legacy-bitcoin.change.md -->
* Mark recipients API as deprecated, and remove recipient card tests <!-- .hark/changes/2017-09-20_unknown_mark-recipients-api.change.md -->

## <a id="3-3-2"></a>3.3.2 - 2017-09-20
* Correct minimum required Ruby version in gemspec (it's 2.0.0) <!-- .hark/changes/2017-09-20_unknown_correct-minimum-required.change.md -->

## <a id="3-3-1"></a>3.3.1 - 2017-08-18
* Only parse webhook payload after verification to decrease likelihood of <!-- .hark/changes/2017-08-18_unknown_only-parse-webhook.change.md -->

  attack

## <a id="3-3-0"></a>3.3.0 - 2017-08-11
* Add support for standard library logger interface with `Stripe.logger` <!-- .hark/changes/2017-08-11_unknown_add-support-standard.change.md -->
* Error logs now go to stderr if using `Stripe.log_level`/`STRIPE_LOG` <!-- .hark/changes/2017-08-11_unknown_error-logs-now.change.md -->
* `Stripe.log_level`/`STRIPE_LOG` now support `Stipe::LEVEL_ERROR` <!-- .hark/changes/2017-08-11_unknown_stripe-loglevel-stripelog.change.md -->

## <a id="3-2-0"></a>3.2.0 - 2017-08-03
* Add logging for request retry account and `Stripe-Account` header <!-- .hark/changes/2017-08-03_unknown_add-logging-request.change.md -->

## <a id="3-1-0"></a>3.1.0 - 2017-08-03
* Implement request logging with `Stripe.log_level` and `STRIPE_LOG` <!-- .hark/changes/2017-08-03_unknown_implement-request-logging.change.md -->

## <a id="3-0-3"></a>3.0.3 - 2017-07-28
* Handle `invalid_client` OAuth error code <!-- .hark/changes/2017-07-28_unknown_handle-invalidclien-oauth.change.md -->
* Improve safety of error handling logic safer for unrecognized OAuth error codes <!-- .hark/changes/2017-07-28_unknown_improve-safety-error.change.md -->
* Revert `nil` to empty string coercion from 3.0.2 <!-- .hark/changes/2017-07-28_unknown_revert-nil-empty.change.md -->

## <a id="3-0-2"></a>3.0.2 - 2017-07-12
**Important:** This version is non-functional and has been yanked in favor of 3.0.3.

* Convert `nil` to empty string when serializing parameters (instead of opaquely dropping it) -- NOTE: this change has since been reverted <!-- .hark/changes/2017-07-12_unknown_convert-nil-empty.change.md -->

## <a id="3-0-1"></a>3.0.1 - 2017-07-11
* API resources will throw an ArgumentError on save if a property has been with an API resource that cannot be serialized <!-- .hark/changes/2017-07-11_unknown_api-resources-will.change.md -->
* Properties set with an API resource will now serialize that resource's ID if possible <!-- .hark/changes/2017-07-11_unknown_properties-set-api.change.md -->

## <a id="3-0-0"></a>3.0.0 - 2017-06-27
* `#pay` on invoice now takes params as well as opts <!-- .hark/changes/2017-06-27_unknown_pay-invoice-now.change.md -->

## <a id="2-12-0"></a>2.12.0 - 2017-06-20
* Add support for ephemeral keys <!-- .hark/changes/2017-06-20_unknown_add-support-ephemeral.change.md -->

## <a id="2-11-0"></a>2.11.0 - 2017-05-26
* Warn when keys that look like opts are included as parameters <!-- .hark/changes/2017-05-26_unknown_warn-keys-look.change.md -->

## <a id="2-10-0"></a>2.10.0 - 2017-05-25
* Add support for account login links <!-- .hark/changes/2017-05-25_unknown_add-support-account.change.md -->

## <a id="2-9-0"></a>2.9.0 - 2017-05-18
* Support for OAuth operations in `Stripe::OAuth` <!-- .hark/changes/2017-05-18_unknown_support-oauth-operations.change.md -->

## <a id="2-8-0"></a>2.8.0 - 2017-04-28
* Support for checking webhook signatures <!-- .hark/changes/2017-04-28_unknown_support-checking-webhook.change.md -->

## <a id="2-7-0"></a>2.7.0 - 2017-04-26
* Add model `InvoiceLineItem` <!-- .hark/changes/2017-04-26_unknown_add-model-invoicelinei.change.md -->

## <a id="2-6-0"></a>2.6.0 - 2017-04-26
* Add `OBJECT_NAME` constants to all API resources <!-- .hark/changes/2017-04-26_unknown_add-objectname-constants.change.md -->

## <a id="2-5-0"></a>2.5.0 - 2017-04-24
* Make `opts` argument in `Util.convert_to_stripe_object` optional <!-- .hark/changes/2017-04-24_unknown_make-opts-argument.change.md -->

## <a id="2-4-0"></a>2.4.0 - 2017-04-18
* Add `Stripe.set_app_info` for use by plugin creators <!-- .hark/changes/2017-04-18_unknown_add-stripe-setappinfo.change.md -->

## <a id="2-3-0"></a>2.3.0 - 2017-04-14
* Add question mark accessor when assigning boolean value to undefined field <!-- .hark/changes/2017-04-14_unknown_add-question-mark.change.md -->

## <a id="2-2-1"></a>2.2.1 - 2017-04-07
* Declare minimum required Faraday as 0.9 <!-- .hark/changes/2017-04-07_unknown_declare-minimum-required.change.md -->

## <a id="2-2-0"></a>2.2.0 - 2017-04-06
* Add support for payouts and recipient transfers <!-- .hark/changes/2017-04-06_unknown_add-support-payouts.change.md -->

## <a id="2-1-0"></a>2.1.0 - 2017-03-17
* Support for detaching sources from customers <!-- .hark/changes/2017-03-17_unknown_support-detaching-sources.change.md -->

## <a id="2-0-3"></a>2.0.3 - 2017-03-16
* Fix marshalling of `StripeObjects` that have an embedded client <!-- .hark/changes/2017-03-16_unknown_fix-marshalling-stripeobject.change.md -->

## <a id="2-0-2"></a>2.0.2 - 2017-03-16
* Fix bad field reference when recovering from a JSON parsing problem <!-- .hark/changes/2017-03-16_unknown_fix-bad-field.change.md -->

## <a id="2-0-1"></a>2.0.1 - 2017-02-22
* Fix multipart parameter encoding to repair broken file uploads <!-- .hark/changes/2017-02-22_unknown_fix-multipart-parameter.change.md -->

## <a id="2-0-0"></a>2.0.0 - 2017-02-14
* Allow HTTP client that makes Stripe calls to be configured via Faraday <!-- .hark/changes/2017-02-14_unknown_allow-http-client.change.md -->
* Drop RestClient <!-- .hark/changes/2017-02-14_unknown_drop-restclient.change.md -->
* Drop support for Ruby 1.9 <!-- .hark/changes/2017-02-14_unknown_drop-support-ruby.change.md -->
* Switch to OpenAPI 2.0 spec and generated fixtures in test suite <!-- .hark/changes/2017-02-14_unknown_switch-openapi-2.change.md -->
* Switch to Webmock in test suite <!-- .hark/changes/2017-02-14_unknown_switch-webmock-test.change.md -->

## <a id="1-58-0"></a>1.58.0 - 2017-01-19
* Remove erroneously added list methods for `Source` model <!-- .hark/changes/2017-01-19_unknown_remove-erroneously-added.change.md -->

## <a id="1-57-1"></a>1.57.1 - 2016-11-28
* Disallow sending protected fields along with API resource `.update` <!-- .hark/changes/2016-11-28_unknown_disallow-sending-protected.change.md -->

## <a id="1-57-0"></a>1.57.0 - 2016-11-21
* Add retrieve method for 3-D Secure resources <!-- .hark/changes/2016-11-21_unknown_add-retrieve-method.change.md -->

## <a id="1-56-2"></a>1.56.2 - 2016-11-17
* Improve `StripeObject`'s `#to_s` to better handle how embedded objects are displayed <!-- .hark/changes/2016-11-17_unknown_improve-stripeobject-s.change.md -->

## <a id="1-56-1"></a>1.56.1 - 2016-11-09
* Fix (fairly serious) memory like in `StripeObject` <!-- .hark/changes/2016-11-09_unknown_fix-fairly-serious.change.md -->

## <a id="1-56-0"></a>1.56.0 - 2016-10-24
* Add accessors for new fields added in `#update_attributes` <!-- .hark/changes/2016-10-24_unknown_add-accessors-new.change.md -->
* Handle 403 status codes from the API <!-- .hark/changes/2016-10-24_unknown_handle-403-status.change.md -->
* Handle multi-plan subscriptions through new subscription items <!-- .hark/changes/2016-10-24_unknown_handle-multi-plan.change.md -->

## <a id="1-55-1"></a>1.55.1 - 2016-10-24
Identical to 1.56.0 above. I incorrectly cut a patch-level release.

## <a id="1-55-0"></a>1.55.0 - 2016-09-15
* Add support for Apple Pay domains <!-- .hark/changes/2016-09-15_unknown_add-support-apple.change.md -->

## <a id="1-54-0"></a>1.54.0 - 2016-09-01
* Whitelist errors that should be retried; scope to known socket and HTTP errors <!-- .hark/changes/2016-09-01_unknown_whitelist-errors-should.change.md -->

## <a id="1-53-0"></a>1.53.0 - 2016-08-31
* Relax version constraint on rest-client (and by extension mime-types) for users on Ruby 2+ <!-- .hark/changes/2016-08-31_unknown_relax-version-constraint.change.md -->

## <a id="1-52-0"></a>1.52.0 - 2016-08-30
* Make sure `Subscription`'s `source` is saved with its parent <!-- .hark/changes/2016-08-30_unknown_make-sure-subscription.change.md -->

## <a id="1-51-1"></a>1.51.1 - 2016-08-30
* Make sure `Account`'s `external_account` is saved with its parent <!-- .hark/changes/2016-08-30_unknown_make-sure-account.change.md -->

## <a id="1-51-0"></a>1.51.0 - 2016-08-26
* Error when an array of maps is detected that cannot be accurately encoded <!-- .hark/changes/2016-08-26_unknown_error-array-maps.change.md -->
* Start using strings for header names instead of symbols for better clarity <!-- .hark/changes/2016-08-26_unknown_start-using-strings.change.md -->

## <a id="1-50-1"></a>1.50.1 - 2016-08-25
* Fix encoding of arrays of maps where maps unequal sets of keys <!-- .hark/changes/2016-08-25_unknown_fix-encoding-arrays.change.md -->

## <a id="1-50-0"></a>1.50.0 - 2016-08-15
* Allow sources to be created <!-- .hark/changes/2016-08-15_unknown_allow-sources-created.change.md -->

## <a id="1-49-0"></a>1.49.0 - 2016-07-28
* Add top-level `Source` model <!-- .hark/changes/2016-07-28_unknown_add-top-level.change.md -->

## <a id="1-48-0"></a>1.48.0 - 2016-07-12
* Add `ThreeDSecure` model for 3-D secure payments <!-- .hark/changes/2016-07-12_unknown_add-threedsecure-model.change.md -->

## <a id="1-47-0"></a>1.47.0 - 2016-07-11
* Allow rest-client version 2.0+ to be used with the gem <!-- .hark/changes/2016-07-11_unknown_allow-rest-client.change.md -->

## <a id="1-46-0"></a>1.46.0 - 2016-07-07
* Allow retry when a 409 conflict is encountered <!-- .hark/changes/2016-07-07_unknown_allow-retry-409.change.md -->

## <a id="1-45-0"></a>1.45.0 - 2016-07-07
* Do not send subresources when updating except when explicitly told to do so (see #433) <!-- .hark/changes/2016-07-07_unknown_do-send-subresources.change.md -->

## <a id="1-44-0"></a>1.44.0 - 2016-06-29
* Add `update` class method to all resources that can be updated <!-- .hark/changes/2016-06-29_unknown_add-update-class.change.md -->

## <a id="1-43-1"></a>1.43.1 - 2016-06-17
* Fix type of resource returned from `Order#return_order` <!-- .hark/changes/2016-06-17_unknown_fix-type-resource.change.md -->

## <a id="1-43-0"></a>1.43.0 - 2016-05-20
* Allow Relay orders to be returned and add associated types <!-- .hark/changes/2016-05-20_unknown_allow-relay-orders.change.md -->
* Support Alipay account retrieval and deletion <!-- .hark/changes/2016-05-20_unknown_support-alipay-account.change.md -->

## <a id="1-42-0"></a>1.42.0 - 2016-05-04
* Add support for the new /v1/subscriptions endpoint (retrieve, list, create, update, and delete) <!-- .hark/changes/2016-05-04_unknown_add-support-new.change.md -->

## <a id="1-41-0"></a>1.41.0 - 2016-04-13
* Add global `stripe_account` option that adds a `Stripe-Account` header to all requests <!-- .hark/changes/2016-04-13_unknown_add-global-stripeaccoun.change.md -->

## <a id="1-40-0"></a>1.40.0 - 2016-04-06
* Fix bug that omitted subresources from serialization <!-- .hark/changes/2016-04-06_unknown_fix-bug-omitted.change.md -->

## <a id="1-39-0"></a>1.39.0 - 2016-03-31
* Update CA cert bundle for compatibility with OpenSSL versions below 1.0.1 <!-- .hark/changes/2016-03-31_unknown_update-ca-cert.change.md -->

## <a id="1-38-0"></a>1.38.0 - 2016-03-18
* Allow `opts` to be passed to an API resource's `#save` method <!-- .hark/changes/2016-03-18_unknown_allow-opts-passed.change.md -->

## <a id="1-37-0"></a>1.37.0 - 2016-03-14
* Add `Account#reject` to support the new API feature <!-- .hark/changes/2016-03-14_unknown_add-account-reject.change.md -->

## <a id="1-36-2"></a>1.36.2 - 2016-03-14
* Fix reference to non-existent `#url` in `ListObject` <!-- .hark/changes/2016-03-14_unknown_fix-reference-non.change.md -->

## <a id="1-36-1"></a>1.36.1 - 2016-03-04
* Fix serialization when subhash given to `#save` or `#update_attributes` <!-- .hark/changes/2016-03-04_unknown_fix-serializatio-subhash.change.md -->

## <a id="1-36-0"></a>1.36.0 - 2016-02-08
* Add `CountrySpec` model for looking up country payment information <!-- .hark/changes/2016-02-08_unknown_add-countryspec-model.change.md -->

## <a id="1-35-1"></a>1.35.1 - 2016-02-03
* Add compatibility layer for old API versions on `Charge#refund` <!-- .hark/changes/2016-02-03_unknown_add-compatibilit-layer.change.md -->

## <a id="1-35-0"></a>1.35.0 - 2016-02-01
* Allow CA cert bundle location to be configured <!-- .hark/changes/2016-02-01_unknown_allow-ca-cert.change.md -->
* Updated bundled CA certs <!-- .hark/changes/2016-02-01_unknown_updated-bundled-ca.change.md -->

## <a id="1-34-0"></a>1.34.0 - 2016-01-25
* Add support for deleting products and SKUs <!-- .hark/changes/2016-01-25_unknown_add-support-deleting.change.md -->

## <a id="1-33-1"></a>1.33.1 - 2016-01-21
* Pass through arguments of `Charge#refund` <!-- .hark/changes/2016-01-21_unknown_pass-through-arguments.change.md -->

## <a id="1-33-0"></a>1.33.0 - 2016-01-19
* Re-implement `Charge#refund` helper to use the modern endpoint suggested by docs <!-- .hark/changes/2016-01-19_unknown_re-implement-charge.change.md -->

## <a id="1-32-1"></a>1.32.1 - 2016-01-07
* Fix bug where ivar left uninitialized in StripeObject could error on serialization <!-- .hark/changes/2016-01-07_unknown_fix-bug-where.change.md -->
* Fix bug where a nil customer from API could error Bitcoin model on refresh <!-- .hark/changes/2016-01-07_unknown_fix-bug-where2.change.md -->

## <a id="1-32-0"></a>1.32.0 - 2016-01-05
* Add configuration to optionally retry network failures <!-- .hark/changes/2016-01-05_unknown_add-configuratio-optionally.change.md -->
* Use modern API endpoint for producing application fee refunds <!-- .hark/changes/2016-01-05_unknown_use-modern-api.change.md -->

## <a id="1-31-0"></a>1.31.0 - 2015-10-29
* Add BankAccount#verify convenience method <!-- .hark/changes/2015-10-29_unknown_add-bankaccount-verify.change.md -->

## <a id="1-30-3"></a>1.30.3 - 2015-10-28
* Fix bug where arrays that were not `additional_owners` were not properly encoded for requests <!-- .hark/changes/2015-10-28_unknown_fix-bug-where.change.md -->

## <a id="1-30-2"></a>1.30.2 - 2015-10-12
* Fix bug where `opts` didn't properly propagate to descendant `StripeObjects` <!-- .hark/changes/2015-10-12_unknown_fix-bug-where.change.md -->

## <a id="1-30-1"></a>1.30.1 - 2015-10-10
* Fix bug that prevent lists of hashes from being URI-encoded properly <!-- .hark/changes/2015-10-10_unknown_fix-bug-prevent.change.md -->
* Fix bug where filter conditions were not making it past the first instantiated `ListObject` <!-- .hark/changes/2015-10-10_unknown_fix-bug-where.change.md -->

## <a id="1-30-0"></a>1.30.0 - 2015-10-09
* Add `StripeObject#deleted?` for a reliable way to check whether an object is alive <!-- .hark/changes/2015-10-09_unknown_add-stripeobject-deleted.change.md -->
* Deprecate `StripeObject#refresh_from` <!-- .hark/changes/2015-10-09_unknown_deprecate-stripeobject-refreshfrom.change.md -->
* New parameter encoding scheme that doesn't use `URI.escape` <!-- .hark/changes/2015-10-09_unknown_new-parameter-encoding.change.md -->

## <a id="1-29-1"></a>1.29.1 - 2015-10-06
* Fix bug where ampersands were not being properly encoded <!-- .hark/changes/2015-10-06_unknown_fix-bug-where.change.md -->

## <a id="1-29-0"></a>1.29.0 - 2015-10-05
* Add pagination helpers `#auto_paging_each`, `#previous_page`, and `#next_page` <!-- .hark/changes/2015-10-05_unknown_add-pagination-helpers.change.md -->

## <a id="1-28-1"></a>1.28.1 - 2015-10-05
* Fix URI being referenced by file upload resources <!-- .hark/changes/2015-10-05_unknown_fix-uri-being.change.md -->

## <a id="1-28-0"></a>1.28.0 - 2015-10-05
* Add question mark helpers for boolean fields (e.g. #paid? as well as old #paid) <!-- .hark/changes/2015-10-05_unknown_add-question-mark.change.md -->
* Add #update_attributes to StripeObject for safe mass assignment <!-- .hark/changes/2015-10-05_unknown_add-updateattrib-stripeobject.change.md -->
* Fix a bug that broke the API for StripeObject initialization <!-- .hark/changes/2015-10-05_unknown_fix-bug-broke.change.md -->
* Make StripeObject's #save "upsert"-like; creates an object if new <!-- .hark/changes/2015-10-05_unknown_make-stripeobject-s.change.md -->
* Properly mass assign attributes on calls to #save <!-- .hark/changes/2015-10-05_unknown_properly-mass-assign.change.md -->
* Remove use of deprecated URI.escape <!-- .hark/changes/2015-10-05_unknown_remove-use-deprecated.change.md -->

## <a id="1-27-2"></a>1.27.2 - 2015-09-25
* Correct the URLs used to fetch Bitcoin transactions. <!-- .hark/changes/2015-09-25_unknown_correct-urls-used.change.md -->

## <a id="1-27-1"></a>1.27.1 - 2015-09-20
* Use hash rockets for backwards compatibility. <!-- .hark/changes/2015-09-20_unknown_use-hash-rockets.change.md -->

## <a id="1-27-0"></a>1.27.0 - 2015-09-14
* Add Orders, Products, and SKUs for Relay <!-- .hark/changes/2015-09-14_unknown_add-orders-products.change.md -->

## <a id="1-26-0"></a>1.26.0 - 2015-09-11
* Add support for 429 Rate Limited response <!-- .hark/changes/2015-09-11_unknown_add-support-429.change.md -->

## <a id="1-25-0"></a>1.25.0 - 2015-08-17
* Added support for refund listing and retrieval without an associated charge <!-- .hark/changes/2015-08-17_unknown_added-support-refund.change.md -->

## <a id="1-24-0"></a>1.24.0 - 2015-08-03
* Added support for deleting managed accounts <!-- .hark/changes/2015-08-03_unknown_added-support-deleting.change.md -->
* Added support for dispute listing and retrieval <!-- .hark/changes/2015-08-03_unknown_added-support-dispute.change.md -->
* Bugfix: token objects now are the correct class <!-- .hark/changes/2015-08-03_unknown_bugfix-token-objects.change.md -->

## <a id="1-23-0"></a>1.23.0 - 2015-07-06
* Added request IDs and HTTP headers to errors <!-- .hark/changes/2015-07-06_unknown_added-request-ids.change.md -->

## <a id="1-22-0"></a>1.22.0 - 2015-06-10
* Added support for bank accounts and debit cards in managed accounts (via the `external_accounts` param) <!-- .hark/changes/2015-06-10_unknown_added-support-bank.change.md -->

## <a id="1-21-0"></a>1.21.0 - 2015-04-14
* Bugfix: don't unset keys when they don't exist on StripeObject <!-- .hark/changes/2015-04-14_unknown_bugfix-don-t.change.md -->
* Remove TLS cert revocation check (all pre-heartbleed certs have expired) <!-- .hark/changes/2015-04-14_unknown_remove-tls-cert.change.md -->

## <a id="1-20-4"></a>1.20.4 - 2015-03-26
* Fix error when passing an API key to Balance.retrieve (github issue #232) <!-- .hark/changes/2015-03-26_unknown_fix-error-passing.change.md -->
* Raise an error when explicitly passing nil as the API key on resource methods <!-- .hark/changes/2015-03-26_unknown_raise-error-explicitly.change.md -->

## <a id="1-20-3"></a>1.20.3 - 2015-03-13
* Fixed error when updating certain resources (github issue #224) <!-- .hark/changes/2015-03-13_unknown_fixed-error-updating.change.md -->

## <a id="1-20-2"></a>1.20.2 - 2015-03-10
* Added support for updating nested hashes besides `metadata` (which was already supported) <!-- .hark/changes/2015-03-10_unknown_added-support-updating.change.md -->
* Fixed bug in balance retrieval <!-- .hark/changes/2015-03-10_unknown_fixed-bug-balance.change.md -->

## <a id="1-20-1"></a>1.20.1 - 2015-02-26
* Updated Card to point to customer sources endpoint when customer property is set <!-- .hark/changes/2015-02-26_unknown_updated-card-point.change.md -->

## <a id="1-20-0"></a>1.20.0 - 2015-02-19
* Added Update & Delete operations to Bitcoin Receivers <!-- .hark/changes/2015-02-19_unknown_added-update-delete.change.md -->

## <a id="1-19-1"></a>1.19.1 - 2015-02-18
* Fixed fetching upcoming invoice/paying invoice methods <!-- .hark/changes/2015-02-18_unknown_fixed-fetching-upcoming.change.md -->

## <a id="1-19-0"></a>1.19.0 - 2015-02-15
* Account retrieval now optionally accepts an account ID <!-- .hark/changes/2015-02-15_unknown_account-retrieval-now.change.md -->
* Better support for passing custom headers, like Stripe-Account, through requests <!-- .hark/changes/2015-02-15_unknown_better-support-passing.change.md -->
* Support for new Transfers /reversals endpoint <!-- .hark/changes/2015-02-15_unknown_support-new-transfers.change.md -->

## <a id="1-18-0"></a>1.18.0 - 2015-01-21
* Added support for making bitcoin charges through BitcoinReceiver source object <!-- .hark/changes/2015-01-21_unknown_added-support-making.change.md -->

## <a id="1-17-3"></a>1.17.3 - 2015-01-12
* Fixed API key propagation for ApplicationFee#refund <!-- .hark/changes/2015-01-12_unknown_fixed-api-key.change.md -->

## <a id="1-17-2"></a>1.17.2 - 2015-01-08
* Fixed API key propagation for child resources <!-- .hark/changes/2015-01-08_unknown_fixed-api-key.change.md -->

## <a id="1-17-1"></a>1.17.1 - 2015-01-07
* Added deauthorize method to Account object <!-- .hark/changes/2015-01-07_unknown_added-deauthorize-method.change.md -->
* Fixed dependencies for Ruby versions less than 1.9.3 <!-- .hark/changes/2015-01-07_unknown_fixed-dependencies-ruby.change.md -->

## <a id="1-17-0"></a>1.17.0 - 2014-12-23
* File uploads resource was added (for uploading pdf or image documents for disputes) <!-- .hark/changes/2014-12-23_unknown_file-uploads-resource.change.md -->

## <a id="1-16-1"></a>1.16.1 - 2014-12-19
* Ability to send idempotent requests <!-- .hark/changes/2014-12-19_unknown_ability-send-idempotent.change.md -->
* Ability to specify stripe account as a header <!-- .hark/changes/2014-12-19_unknown_ability-specify-stripe.change.md -->

## <a id="1-16-0"></a>1.16.0 - 2014-10-08
* Coupons now support update operations - useful for manipulating metadata <!-- .hark/changes/2014-10-08_unknown_coupons-now-support.change.md -->

## <a id="1-15-0"></a>1.15.0 - 2014-07-29
* Application Fee refunds now a list instead of array <!-- .hark/changes/2014-07-29_unknown_application-fee-refunds.change.md -->

## <a id="1-14-0"></a>1.14.0 - 2014-06-17
* Add metadata for refunds and disputes <!-- .hark/changes/2014-06-17_unknown_add-metadata-refunds.change.md -->

## <a id="1-13-0"></a>1.13.0 - 2014-05-28
* Support for canceling transfers <!-- .hark/changes/2014-05-28_unknown_support-canceling-transfers.change.md -->

## <a id="1-12-0"></a>1.12.0 - 2014-05-21
* Support for cards for recipients <!-- .hark/changes/2014-05-21_unknown_support-cards-recipients.change.md -->

## <a id="1-11-0"></a>1.11.0 - 2014-04-09
* Implement certificate blacklisting <!-- .hark/changes/2014-04-09_unknown_implement-certificate-blacklisting.change.md -->
* Update included ca bundles <!-- .hark/changes/2014-04-09_unknown_update-included-ca.change.md -->

## <a id="1-10-2"></a>1.10.2 - 2014-02-18
* Add create_subscription on Customer resources, so you can create <!-- .hark/changes/2014-02-18_unknown_add-createsubscr-customer.change.md -->

  subscriptions without needing to retrieve the customer first (github
  issue #120)

## <a id="1-10-1"></a>1.10.1 - 2014-02-03
* Fix marshaling of StripeObjects <!-- .hark/changes/2014-02-03_unknown_fix-marshaling-stripeobject.change.md -->

## <a id="1-10-0"></a>1.10.0 - 2014-01-29
* Allow #save to take opts (for :expand) <!-- .hark/changes/2014-01-29_unknown_allow-save-take.change.md -->
* Fix #try and #respond_to? on StripeObjects <!-- .hark/changes/2014-01-29_unknown_fix-try-respondto.change.md -->
* Replace multi_json with json <!-- .hark/changes/2014-01-29_unknown_replace-multijson-json.change.md -->
* Support for multiple subscriptions per customer <!-- .hark/changes/2014-01-29_unknown_support-multiple-subscription.change.md -->
* Testing ruby 2.1.0 <!-- .hark/changes/2014-01-29_unknown_testing-ruby-2.change.md -->

## <a id="1-9-9"></a>1.9.9 - 2013-12-04
* Add ApplicationFee resource <!-- .hark/changes/2013-12-04_unknown_add-applicationf-resource.change.md -->

## <a id="1-8-9"></a>1.8.9 - 2013-11-14
* Fix api_resource_test to not use returns as a way of testing rescue behavior <!-- .hark/changes/2013-11-14_unknown_fix-apiresourcet-use.change.md -->
* Fix gemspec dependencies so the gem doesn't break for Ruby 1.8 users <!-- .hark/changes/2013-11-14_unknown_fix-gemspec-dependencies.change.md -->

## <a id="1-8-8"></a>1.8.8 - 2013-10-17
* Add support for metadata on resources <!-- .hark/changes/2013-10-17_unknown_add-support-metadata.change.md -->

## <a id="1-8-7"></a>1.8.7 - 2013-09-19
* Add support for closing disputes. <!-- .hark/changes/2013-09-19_unknown_add-support-closing.change.md -->

## <a id="1-8-6"></a>1.8.6 - 2013-08-20
* Add Balance and BalanceTransaction resources <!-- .hark/changes/2013-08-20_unknown_add-balance-balancetrans.change.md -->

## <a id="1-8-5"></a>1.8.5 - 2013-08-12
* Add support for unsetting attributes by setting to nil. This permits unsetting email and description on customers and description on charges. Setting properties to a blank string is now an error. <!-- .hark/changes/2013-08-12_unknown_add-support-unsetting.change.md -->
* Attempting to set an object's id is now an error <!-- .hark/changes/2013-08-12_unknown_attempting-set-object.change.md -->

## <a id="1-8-4"></a>1.8.4 - 2013-07-11
* Add support for new cards API (Stripe API version - 2013-07-05) <!-- .hark/changes/2013-07-11_unknown_add-support-new.change.md -->

## <a id="1-8-3"></a>1.8.3 - 2013-05-06
* Fix handling of per-call API keys (github issue #67) <!-- .hark/changes/2013-05-06_unknown_fix-handling-per.change.md -->

## <a id="1-8-2"></a>1.8.2 - 2013-05-01
* Add an Customer#upcoming_invoice convenience method (github issue #65) <!-- .hark/changes/2013-05-01_unknown_add-customer-upcominginvo.change.md -->
* Allow updating resources without first retrieving them (github issue #60) <!-- .hark/changes/2013-05-01_unknown_allow-updating-resources.change.md -->
* Handle low-memory situations without throwing an exception (github issue #61) <!-- .hark/changes/2013-05-01_unknown_handle-low-memory.change.md -->
* Use to_sym instead of type checking for minor performance improvement (github issue #59) <!-- .hark/changes/2013-05-01_unknown_use-tosym-instead.change.md -->

## <a id="1-8-1"></a>1.8.1 - 2013-04-19
* Add support for specifying an API key when retrieving an upcoming invoice <!-- .hark/changes/2013-04-19_unknown_add-support-specifying.change.md -->

## <a id="1-8-0"></a>1.8.0 - 2013-04-11
* Add new Recipient resource <!-- .hark/changes/2013-04-11_unknown_add-new-recipient.change.md -->
* Allow Transfers to be createable <!-- .hark/changes/2013-04-11_unknown_allow-transfers-createable.change.md -->

## <a id="1-7-11"></a>1.7.11 - 2013-02-21
* Add 'id' to the list of permanent attributes <!-- .hark/changes/2013-02-21_unknown_add-id-list.change.md -->

## <a id="1-7-10"></a>1.7.10 - 2013-02-04
* Add support for passing options when retrieving Stripe objects e.g., Stripe::Charge.retrieve({id:"foo", expand:["customer"]}) Stripe::Charge("foo") is still supported as well <!-- .hark/changes/2013-02-04_unknown_add-support-passing.change.md -->

## <a id="1-7-9"></a>1.7.9 - 2013-01-15
* Add support for setting a Stripe API version override. <!-- .hark/changes/2013-01-15_unknown_add-support-setting.change.md -->

## <a id="1-7-8"></a>1.7.8 - 2012-11-21
* Relax the version constraint on multi_json (github issue #44) <!-- .hark/changes/2012-11-21_unknown_relax-version-constraint.change.md -->

## <a id="1-7-7"></a>1.7.7 - 2012-11-08
* Add support for updating charge disputes <!-- .hark/changes/2012-11-08_unknown_add-support-updating.change.md -->
* Fix Account API resource bug <!-- .hark/changes/2012-11-08_unknown_fix-account-api.change.md -->

## <a id="1-7-6"></a>1.7.6 - 2012-10-30
* Add support for creating invoices <!-- .hark/changes/2012-10-30_unknown_add-support-creating.change.md -->

## <a id="1-7-5"></a>1.7.5 - 2012-10-25
* Add support for new API lists <!-- .hark/changes/2012-10-25_unknown_add-support-new.change.md -->

## <a id="1-7-4"></a>1.7.4 - 2012-10-08
* Fix bug introduced in 1.7.3 calling API methods that take no <!-- .hark/changes/2012-10-08_unknown_fix-bug-introduced.change.md -->

  arguments, like Stripe::Invoice#pay (github issue #42)

## <a id="1-7-3"></a>1.7.3 - 2012-09-14
* Make sure that both keys and values of GET params are URL-encoded. NOTE: If you were previously URL-encoding values yourself, you may need to adjust your code. <!-- .hark/changes/2012-09-14_unknown_make-sure-both.change.md -->
* URL-encode POST params directly, instead of allowing rest-client to do it to work around an unfortunate interaction with the hashery gem (github issue #38) <!-- .hark/changes/2012-09-14_unknown_url-encode-post.change.md -->

## <a id="1-7-2"></a>1.7.2 - 2012-08-31
* Add support for new pay and update methods for Invoice objects <!-- .hark/changes/2012-08-31_unknown_add-support-new.change.md -->

## <a id="1-7-1"></a>1.7.1 - 2012-08-17
* Add new Account API resource <!-- .hark/changes/2012-08-17_unknown_add-new-account.change.md -->

## <a id="1-7-0"></a>1.7.0 - 2012-05-17
* Add new delete_discount method to Customer objects <!-- .hark/changes/2012-05-17_unknown_add-new-deletediscou.change.md -->
* Add new Transfer API resource <!-- .hark/changes/2012-05-17_unknown_add-new-transfer.change.md -->
* Numerous test suite improvements <!-- .hark/changes/2012-05-17_unknown_numerous-test-suite.change.md -->
* Switch from HTTP Basic auth to Bearer auth (Note: Stripe will support Basic auth for the indefinite future, but recommends Bearer auth when possible going forward) <!-- .hark/changes/2012-05-17_unknown_switch-http-basic.change.md -->
* Switch from vendored stripe-json to multi_json for all JSON parsing and rendering. This should not impact programmatic usage of the library, but may cause small rendering differences from, e.g., StripeObject#inspect (github issue #22) <!-- .hark/changes/2012-05-17_unknown_switch-vendored-stripe.change.md -->

## <a id="1-6-3"></a>1.6.3 - 2012-03-22
* Encode GET query strings ourselves instead of using rest-client to work around a bug <!-- .hark/changes/2012-03-22_unknown_encode-get-query.change.md -->

## <a id="1-6-2"></a>1.6.2 - 2012-02-24
* Correct argument handling in StripeObject#as_json <!-- .hark/changes/2012-02-24_unknown_correct-argument-handling.change.md -->

## <a id="1-6-1"></a>1.6.1 - 2012-02-22
* Fix StripeObject#inspect when ActiveSupport 3.0 is loaded <!-- .hark/changes/2012-02-22_unknown_fix-stripeobject-inspect.change.md -->

## <a id="1-6-0"></a>1.6.0 - 2012-01-27
* 1.6.0 also contains a new inspect/to_string implementation <!-- .hark/changes/2012-01-27_unknown_1-6-0.change.md -->
* A whole bunch of releases between 1.5.0 and 1.6.0, but few changes, mainly the addition of plans, coupons, events, and tokens <!-- .hark/changes/2012-01-27_unknown_whole-bunch-releases.change.md -->

## <a id="1-5-26"></a>1.5.26 - 2012-01-26

## <a id="1-5-25"></a>1.5.25 - 2011-12-06

## <a id="1-5-24"></a>1.5.24 - 2011-11-25

## <a id="1-5-21"></a>1.5.21 - 2011-10-21

## <a id="1-5-20"></a>1.5.20 - 2011-10-05

## <a id="1-5-19"></a>1.5.19 - 2011-10-05

## <a id="1-5-18"></a>1.5.18 - 2011-10-03

## <a id="1-5-17"></a>1.5.17 - 2011-09-25

## <a id="1-5-16"></a>1.5.16 - 2011-09-08

## <a id="1-5-15"></a>1.5.15 - 2011-09-05

## <a id="1-5-14"></a>1.5.14 - 2011-08-08

## <a id="1-5-13"></a>1.5.13 - 2011-07-29

## <a id="1-5-12"></a>1.5.12 - 2011-07-27

## <a id="1-5-11"></a>1.5.11 - 2011-07-12

## <a id="1-5-10"></a>1.5.10 - 2011-07-12

## <a id="1-5-9"></a>1.5.9 - 2011-07-08

## <a id="1-5-8"></a>1.5.8 - 2011-07-04

## <a id="1-5-7"></a>1.5.7 - 2011-06-29

## <a id="1-5-6"></a>1.5.6 - 2011-06-27

## <a id="1-5-5"></a>1.5.5 - 2011-06-26

## <a id="1-5-4"></a>1.5.4 - 2011-06-26

## <a id="1-5-3"></a>1.5.3 - 2011-06-20

## <a id="1-5-2"></a>1.5.2 - 2011-06-19

## <a id="1-5-1"></a>1.5.1 - 2011-06-02

## <a id="1-5-0"></a>1.5.0 - 2011-05-26
* Update for new RESTful API <!-- .hark/changes/2011-05-26_unknown_update-new-restful.change.md -->

## <a id="1-3-4"></a>1.3.4 - 2011-01-07
* Rename to Stripe <!-- .hark/changes/2011-01-07_unknown_rename-stripe.change.md -->

## <a id="1-2-0"></a>1.2.0 - 2010-06-06
* Support for the set_customer_subscription and delete_customer API methods <!-- .hark/changes/2010-06-06_unknown_support-setcustomers-deletecustom.change.md -->

## <a id="1-1-0"></a>1.1.0 - 2010-03-14
* Support for recurring billing <!-- .hark/changes/2010-03-14_unknown_support-recurring-billing.change.md -->

## <a id="1-0-0"></a>1.0.0 - 2010-01-05
* Initial release <!-- .hark/changes/2010-01-05_unknown_initial-release.change.md -->
