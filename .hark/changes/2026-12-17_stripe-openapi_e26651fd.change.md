---
title: Update generated code
pr_url: https://github.com/stripe/stripe-ruby/pull/2047
semver_level: major
is_stripe_api_change: true
released_in_version: 22.1.0-beta.2
---

* Add support for new resources `V2::Billing::ContractTermQuantityChange`, `V2::Billing::ContractTerm`, `V2::Billing::Contract`, `V2::MoneyManagement::CurrencyConversion`, `V2::MoneyManagement::FinancialAddressDebitSimulation`, `V2::MoneyManagement::SpendingMandate`, and `V2::Payments::OffSessionPayment`
* ⚠️ Remove support for resources `V2::Billing::BillSettingVersion`, `V2::Billing::BillSetting`, `V2::Billing::CollectionSettingVersion`, `V2::Billing::CollectionSetting`, and `V2::Billing::Profile`
* Add support for `cancel`, `create`, `list`, `pause`, `resume`, `retrieve`, and `update` methods on resource `V2::Payments::OffSessionPayment`
* Add support for `cancel`, `create`, `list`, `retrieve`, and `update` methods on resource `V2::MoneyManagement::SpendingMandate`
* Add support for `create`, `list`, and `retrieve` methods on resource `V2::MoneyManagement::CurrencyConversion`
* Add support for `activate`, `cancel`, `create`, `delete`, `list`, `retrieve`, and `update` methods on resource `V2::Billing::Contract`
* Add support for `list_contract_terms` and `retrieve_contract_term` methods on resource `V2::Billing::ContractTerm`
* ⚠️ Remove support for `create`, `list`, `retrieve`, and `update` methods on resources `V2::Billing::BillSetting`, `V2::Billing::CollectionSetting`, and `V2::Billing::Profile`
* ⚠️ Remove support for `list` and `retrieve` methods on resources `V2::Billing::BillSettingVersion` and `V2::Billing::CollectionSettingVersion`
* Add support for `debit` method on resource `V2::MoneyManagement::FinancialAddressDebitSimulation`
* Add support for `create_from_financial_connections` method on resource `V2::MoneyManagement::OutboundSetupIntent`
* Add support for `for_currency_conversion` on `Balance::Available`
* Change `BalanceSettings::Payment.default_settlement_currency` to be required
* Change `BalanceSettings::Payment.settlement_currencies` to be required
* Add support for `vipps` on `Charge::PaymentMethodDetail`, `ConfirmationToken::PaymentMethodPreview`, `ConfirmationTokenCreateParams::PaymentMethodDatum`, `PaymentAttemptRecord::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodDatum`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodDatum`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodDatum`, `PaymentIntentUpdateParams::PaymentMethodOption`, `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, `PaymentMethodCreateParams`, `PaymentMethod`, `PaymentRecord::PaymentMethodDetail`, `SetupIntentConfirmParams::PaymentMethodDatum`, `SetupIntentCreateParams::PaymentMethodDatum`, and `SetupIntentUpdateParams::PaymentMethodDatum`
* Add support for `account_funding` on `Charge::PaymentMethodDetail::Card`
* Add support for `exp_month`, `exp_year`, and `fingerprint` on `Charge::PaymentMethodDetail::Card::NetworkToken`, `Charge::PaymentMethodDetail::Card::Wallet::Link::FundingSource::Card::NetworkToken`, and `Charge::PaymentMethodDetail::Link::FundingSource::Card::NetworkToken`
* Add support for `last4` on `Charge::PaymentMethodDetail::Card::NetworkToken`, `Charge::PaymentMethodDetail::Card::Wallet::Link::FundingSource::Card::NetworkToken`, `Charge::PaymentMethodDetail::Link::FundingSource::Card::NetworkToken`, and `PaymentMethodCreateParams::Card`
* Add support for `network_token` on `ConfirmationToken::PaymentMethodPreview::Card`, `PaymentIntentConfirmParams::PaymentMethodOption::Card`, `PaymentIntentCreateParams::PaymentMethodOption::Card`, `PaymentIntentUpdateParams::PaymentMethodOption::Card`, `PaymentMethod::Card`, `PaymentMethodCreateParams::Card`, `PaymentMethodUpdateParams::Card`, `SetupAttempt::PaymentMethodDetail::Card`, `SetupIntentConfirmParams::PaymentMethodOption::Card`, `SetupIntentCreateParams::PaymentMethodOption::Card`, and `SetupIntentUpdateParams::PaymentMethodOption::Card`
* Add support for `contract_details` on `Invoice::Parent`, `InvoiceItem::Parent`, `InvoiceLineItem::Parent`, and `QuotePreviewInvoice::Parent`
* ⚠️ Change type of `InvoiceItem::Parent.type` from `literal('subscription_details')` to `enum('contract_details'|'subscription_details')`
* Add support for `contract` on `InvoiceCreatePreviewParams` and `InvoiceListParams`
* Add support for `failure_details` on `PaymentAttemptRecord` and `PaymentRecord`
* Add support for `stripe` on `PaymentAttemptRecord::ProcessorDetail` and `PaymentRecord::ProcessorDetail`
* ⚠️ Change type of `PaymentAttemptRecord::ProcessorDetail.type` and `PaymentRecord::ProcessorDetail.type` from `literal('custom')` to `enum('custom'|'stripe')`
* Add support for `money_services` on `PaymentIntent::PaymentDetail`, `PaymentIntentConfirmParams::PaymentDetail`, `PaymentIntentCreateParams::PaymentDetail`, and `PaymentIntentUpdateParams::PaymentDetail`
* Add support for `payment_details` on `PaymentIntent::PaymentMethodOption::CardPresent`, `PaymentIntent::PaymentMethodOption::Card`, `PaymentIntentConfirmParams::PaymentMethodOption::CardPresent`, `PaymentIntentConfirmParams::PaymentMethodOption::Card`, `PaymentIntentCreateParams::PaymentMethodOption::CardPresent`, `PaymentIntentCreateParams::PaymentMethodOption::Card`, `PaymentIntentUpdateParams::PaymentMethodOption::CardPresent`, and `PaymentIntentUpdateParams::PaymentMethodOption::Card`
* Add support for `payment_record` on `RefundCreateParams`, `RefundListParams`, and `Refund`
* Add support for `collection_threshold` on `Reserve::Plan`
* Add support for `timestamp` on `SubscriptionResumeParams::BillingCycleAnchor` and `SubscriptionUpdateParams::BillingCycleAnchor`
* Add support for `device_health_details` and `device_health` on `Terminal::ReaderListParams` and `Terminal::Reader`
* Add support for `surcharge_notice` on `Terminal::Reader::Action::CollectPaymentMethod::CollectConfig` and `Terminal::ReaderCollectPaymentMethodParams::CollectConfig`
* Add support for `amount_surcharge` on `Terminal::Reader::Action::ConfirmPaymentIntent::ConfirmConfig` and `Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig`
* Add support for `surcharge` on `Terminal::Reader::Action::CollectPaymentMethod`, `Terminal::Reader::Action::ConfirmPaymentIntent::ConfirmConfig`, and `Terminal::ReaderConfirmPaymentIntentParams::ConfirmConfig`
* Add support for `currency` on `Terminal::Reader::Action::CollectPaymentMethod` and `Terminal::Reader::Action::ConfirmPaymentIntent`
* ⚠️ Remove support for `receipt_url` on `V2::MoneyManagement::Adjustment`, `V2::MoneyManagement::InboundTransfer`, `V2::MoneyManagement::OutboundPayment`, `V2::MoneyManagement::OutboundTransfer`, `V2::MoneyManagement::ReceivedCredit`, and `V2::MoneyManagement::ReceivedDebit`
* Add support for `flow_settings` on `V2::MoneyManagement::FinancialAccountUpdateParams` and `V2::MoneyManagement::FinancialAccount`
* Add support for `spending_mandate` on `V2::MoneyManagement::ReceivedDebit::BankTransfer` and `V2::MoneyManagement::ReceivedDebitListParams`
* ⚠️ Remove support for `identity` on `V2::Signals::AccountActivity::AccountDetail::Datum` and `V2::Signals::AccountActivityCreateParams::AccountDetail::Data`
* Add support for `additional_details` on `V2::Signals::AccountEvaluation::EvaluatedSignal::FraudulentWebsite` and `V2::Signals::AccountSignal::FraudulentWebsite`
* ⚠️ Remove support for `details` on `V2::Signals::AccountEvaluation::EvaluatedSignal::FraudulentWebsite` and `V2::Signals::AccountSignal::FraudulentWebsite`
* Add support for `created` and `latest_per_type` on `V2::Signals::AccountSignalListParams`
* ⚠️ Change `V2::Signals::AccountSignalListParams.account_details` to be required
* Add support for `test_clock` on `CannotProceedError`
* Add support for event notifications `V2BillingContractActivatedEvent`, `V2BillingContractCanceledEvent`, `V2BillingContractCollectionBlockedEvent`, `V2BillingContractCollectionCurrentEvent`, `V2BillingContractCollectionPastDueEvent`, `V2BillingContractCollectionUnpaidEvent`, `V2BillingContractCreatedEvent`, `V2BillingContractEndedEvent`, and `V2BillingContractUpdatedEvent` with related object `V2::Billing::Contract`
* Add support for event notifications `V2BillingContractTermCreatedEvent`, `V2BillingContractTermDeletedEvent`, `V2BillingContractTermPricingOverrideEndedEvent`, `V2BillingContractTermPricingOverrideStartedEvent`, `V2BillingContractTermRecurringPriceEndedEvent`, `V2BillingContractTermRecurringPriceStartedEvent`, `V2BillingContractTermScheduledFeeServicePeriodEndedEvent`, `V2BillingContractTermScheduledFeeServicePeriodStartedEvent`, and `V2BillingContractTermUpdatedEvent` with related object `V2::Billing::ContractTerm`
* Add support for event notifications `V2MoneyManagementSpendingMandateCanceledEvent`, `V2MoneyManagementSpendingMandateCreatedEvent`, and `V2MoneyManagementSpendingMandateUpdatedEvent` with related object `V2::MoneyManagement::SpendingMandate`
* Add support for event notifications `V2PaymentsOffSessionPaymentAttemptFailedEvent`, `V2PaymentsOffSessionPaymentAttemptStartedEvent`, `V2PaymentsOffSessionPaymentCanceledEvent`, `V2PaymentsOffSessionPaymentCreatedEvent`, `V2PaymentsOffSessionPaymentFailedEvent`, `V2PaymentsOffSessionPaymentPausedEvent`, `V2PaymentsOffSessionPaymentResumedEvent`, and `V2PaymentsOffSessionPaymentSucceededEvent` with related object `V2::Payments::OffSessionPayment`
* Add support for error type `FxQuoteExpiredError`
