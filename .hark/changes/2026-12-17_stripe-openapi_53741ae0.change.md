---
title: Update generated code
pr_url: https://github.com/stripe/stripe-ruby/pull/2059
semver_level: major
is_stripe_api_change: true
released_in_version: 22.1.0-alpha.1
---

* Add support for new resources `V2::Extend::ExtensionRun`, `V2::Extend::ExtensionVersion`, and `V2::Extend::Extension`
* Add support for `list` and `retrieve` methods on resource `V2::Extend::Extension`
* Add support for `invoke`, `list`, and `retrieve` methods on resource `V2::Extend::ExtensionVersion`
* Add support for `create_from_token` method on resource `V2::MoneyManagement::OutboundSetupIntent`
* ⚠️ Change `V2::Billing::ContractTerm::PricingOverride.priority` to be optional
* Add support for `collection_options` on `AccountLink`
* Add support for `mandate` on `Charge::PaymentMethodDetail::Swish`
* Add support for `payment_method` on `Checkout::Session::CollectedInformation`
* Add support for `line_items` on `InvoiceRenderingTemplate::RenderingSetting`, `InvoiceRenderingTemplateCreateParams::RenderingSetting`, and `InvoiceRenderingTemplateUpdateParams::RenderingSetting`
* Add support for `atm_data` on `Issuing::AuthorizationCaptureParams`, `Issuing::TransactionCreateForceCaptureParams`, `Issuing::TransactionCreateUnlinkedRefundParams`, and `Issuing::TransactionRefundParams`
* Add support for `address` and `chain` on `Issuing::CardUpdateParams::CryptoWallet`
* Change `Issuing::CardUpdateParams::CryptoWallet.currency` to be optional
* Add support for `tracking_events` on `Issuing::Card::Shipping`
* Add support for `swish` on `Mandate::PaymentMethodDetail` and `SetupAttempt::PaymentMethodDetail`
* Add support for `vipps` on `Mandate::PaymentMethodDetail`, `SetupAttempt::PaymentMethodDetail`, `SetupIntent::PaymentMethodOption`, `SetupIntentConfirmParams::PaymentMethodOption`, `SetupIntentCreateParams::PaymentMethodOption`, and `SetupIntentUpdateParams::PaymentMethodOption`
* Add support for `mcc` on `PaymentAttemptRecord::PaymentMethodDetail::Card`, `PaymentRecord::PaymentMethodDetail::Card`, `PaymentRecordReportPaymentAttemptParams::PaymentMethodDetail::Card`, and `PaymentRecordReportPaymentParams::PaymentMethodDetail::Card`
* Add support for `mandate_options` on `PaymentIntent::PaymentMethodOption::Vipp`, `PaymentIntentConfirmParams::PaymentMethodOption::Vipp`, `PaymentIntentCreateParams::PaymentMethodOption::Vipp`, and `PaymentIntentUpdateParams::PaymentMethodOption::Vipp`
* Change type of `PaymentIntentConfirmParams::PaymentMethodOption::Vipp.setup_future_usage`, `PaymentIntentCreateParams::PaymentMethodOption::Vipp.setup_future_usage`, and `PaymentIntentUpdateParams::PaymentMethodOption::Vipp.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
* ⚠️ Remove support for `radar_options` on `PaymentIntent` and `SetupIntent`
* Add support for `swish_await_authorization` on `PaymentIntent::NextAction` and `SetupIntent::NextAction`
* ⚠️ Change type of `PaymentIntent::PaymentMethodOption::Vipp.setup_future_usage` from `literal('none')` to `enum('none'|'off_session')`
* Add support for `customer_presence` on `PaymentRecordReportPaymentAttemptParams`
* Add support for `network_advice_code`, `network_decline_code`, and `network` on `PaymentRecordReportPaymentAttemptParams::PaymentMethodDetail::Card` and `PaymentRecordReportPaymentParams::PaymentMethodDetail::Card`
* Add support for `cashapp`, `paypal`, and `type` on `Radar::PaymentEvaluation::PaymentDetail::PaymentMethodDetail` and `Radar::PaymentEvaluationCreateParams::PaymentDetail::PaymentMethodDetail`
* Add support for `dependencies`, `pending`, and `status` on `Radar::PaymentEvaluation::Rule`
* ⚠️ Change type of `Refund.payment_record` from `string` to `nullable(expandable($PaymentRecord))`
* Add support for `is_free_trial` on `SetupIntentConfirmParams::RadarOption` and `SetupIntentCreateParams::RadarOption`
* ⚠️ Remove support for `session` on `SetupIntentConfirmParams::RadarOption` and `SetupIntentCreateParams::RadarOption`
* Add support for `swish_handle_redirect_or_display_qr_code` on `SetupIntent::NextAction`
* Add support for `test_clock` on `V2::Billing::Contract`
* ⚠️ Remove support for `one_time_fees`, `pricing_lines`, and `pricing_overrides` on `V2::Billing::Contract`
* Add support for `collection_method`, `default_payment_method`, `invoice_time_until_due`, `payment_method_configuration`, and `tax` on `V2::Billing::Contract::BillingSetting`, `V2::Billing::ContractCreateParams::BillingSetting`, and `V2::Billing::ContractUpdateParams::BillingSetting`
* ⚠️ Remove support for `bill_settings_details`, `billing_profile_details`, and `collection_settings_details` on `V2::Billing::Contract::BillingSetting`, `V2::Billing::ContractCreateParams::BillingSetting`, and `V2::Billing::ContractUpdateParams::BillingSetting`
* Add support for `has_more` on `V2::Billing::Contract::Term`
* ⚠️ Change `V2::Billing::Group.next_billing_date` to be optional
* Add support for `subscription_details` on `V2::Billing::IntentAction::Subscribe` and `V2::Billing::IntentCreateParams::Action::Subscribe`
* ⚠️ Remove support for `v1_subscription_details` on `V2::Billing::IntentAction::Subscribe` and `V2::Billing::IntentCreateParams::Action::Subscribe`
* Add support for `momo_payments` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
* Add support for `event_filters_api_version` and `event_filters` on `V2::Core::EventDestinationCreateParams`, `V2::Core::EventDestinationUpdateParams`, and `V2::Core::EventDestination`
* Add support for `underlying_card` on `V2::Core::Vault::NetworkToken`
* Add support for `balance_type` on `V2::MoneyManagement::CurrencyConversionCreateParams` and `V2::MoneyManagement::CurrencyConversion`
* Add support for `base_rate` on `V2::MoneyManagement::CurrencyConversion`
* ⚠️ Remove support for `exchange_rate` on `V2::MoneyManagement::CurrencyConversion`
* Add support for `return_code` on `V2::MoneyManagement::InboundTransfer::TransferHistory::BankDebitFailed`, `V2::MoneyManagement::InboundTransfer::TransferHistory::BankDebitReturned`, and `V2::MoneyManagement::InboundTransferFailParams`
* Add support for `amount_total`, `presentment_details`, `retries`, and `total_details` on `V2::Payments::OffSessionPayment`
* Add support for `automatic_tax`, `currency`, `customer_account`, `future_payment_context`, and `items` on `V2::Payments::OffSessionPaymentCreateParams` and `V2::Payments::OffSessionPayment`
* ⚠️ Remove support for `amount_requested` and `last_authorization_attempt_error` on `V2::Payments::OffSessionPayment`
* ⚠️ Remove support for `cadence` and `retry_details` on `V2::Payments::OffSessionPaymentCreateParams` and `V2::Payments::OffSessionPayment`
* ⚠️ Change `V2::Payments::OffSessionPayment.customer` to be optional
* Add support for `raw_amount` on `V2::Payments::OffSessionPaymentCreateParams`
* ⚠️ Add support for `retries` on `V2::Payments::OffSessionPaymentCreateParams`
* ⚠️ Remove support for `amount` on `V2::Payments::OffSessionPaymentCreateParams`
* Add support for `last4` and `network_token` on `V2::Payments::OffSessionPaymentCreateParams::PaymentMethodDatum::Card`
* ⚠️ Add support for `stored_credential_usage` on `V2::Payments::OffSessionPaymentCreateParams::PaymentMethodOption::Card`
* Change `V2::Payments::OffSessionPaymentCreateParams.customer` to be optional
* ⚠️ Add support for `customer` on `V2::Billing::ContractCreateParams`
* ⚠️ Remove support for `last_attempt_error` on `EventsV2PaymentsOffSessionPaymentAttemptFailedEvent` and `EventsV2PaymentsOffSessionPaymentFailedEvent`
* Add support for event notifications `V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEvent` and `V2CoreHealthPaymentMethodMaintenanceWindowScheduledEvent`
* Add support for event notification `V2CoreVaultNetworkTokenUnderlyingCardUpdatedEvent` with related object `V2::Core::Vault::NetworkToken`
* ⚠️ Remove error type `FeatureNotEnabledError` on `V2::MoneyManagement::CurrencyConversion#create`
* ⚠️ Add error type `ServiceUnavailableError` on `V2::Core::Vault::NetworkToken#create_from_credential`, `V2::Core::Vault::NetworkToken#create`, and `V2::Core::Vault::NetworkToken#generate_cryptogram`
* ⚠️ Add error type `CannotProceedError` on `V2::Billing::Contract#activate`, `V2::Billing::Contract#cancel`, and `V2::Billing::Contract#delete`
