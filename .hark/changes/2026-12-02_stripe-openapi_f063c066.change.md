---
title: Update generated code
pr_url: https://github.com/stripe/stripe-ruby/pull/2044
semver_level: major
is_stripe_api_change: true
released_in_version: 21.2.0-alpha.2
---

* Add support for new resources `V2::MoneyManagement::DisputeAdjustment`, `V2::MoneyManagement::Dispute`, and `V2::Risk::EvaluationOutcome`
* ⚠️ Remove support for `update_crypto_refund_address` method on resource `PaymentIntent`
* ⚠️ Remove support for `attach_cadence` method on resource `Subscription`
* Add support for `fail` and `succeed` methods on resource `V2::MoneyManagement::InboundTransfer`
* Add support for `list` and `retrieve` methods on resources `V2::MoneyManagement::DisputeAdjustment` and `V2::Risk::EvaluationOutcome`
* Add support for `create`, `list`, and `retrieve` methods on resource `V2::MoneyManagement::Dispute`
* Add support for `create` and `update` methods on resource `V2::MoneyManagement::SpendingMandate`
* Add support for `billing_scheme`, `tiers_mode`, and `tiers` on `V2::Billing::Contract::PricingLine::Datum::Pricing::PriceDetail::PricingOverride::Datum::OverwritePrice`, `V2::Billing::ContractCreateParams::Term::PricingOverride::Overwrite`, `V2::Billing::ContractTerm::PricingOverride::Overwrite`, and `V2::Billing::ContractUpdateParams::Action::AddTerm::PricingOverride::Overwrite`
* Add support for `quantity` on `V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom`, `V2::Billing::ContractTerm::ScheduledFee::BillSchedule::Custom`, `V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom`, and `V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom`
* Add support for `unit_amount_decimal` on `V2::Billing::ContractTerm::ScheduledFee::BillSchedule::Custom`
* ⚠️ Remove support for `amount` on `V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom`, `V2::Billing::ContractTerm::ScheduledFee::BillSchedule::Custom`, `V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom`, and `V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom`
* Change `BalanceSettings::Payment.default_settlement_currency` to be required
* Change `BalanceSettings::Payment.settlement_currencies` to be required
* Add support for `payment_method_update` on `BillingPortal::Session::Flow` and `BillingPortal::SessionCreateParams::FlowDatum`
* Add support for `benefits` on `Charge::PaymentMethodDetail::CardPresent`, `ConfirmationToken::PaymentMethodPreview::Card::GeneratedFrom::PaymentMethodDetail::CardPresent`, `ConfirmationToken::PaymentMethodPreview::CardPresent`, `PaymentAttemptRecord::PaymentMethodDetail::CardPresent`, `PaymentMethod::Card::GeneratedFrom::PaymentMethodDetail::CardPresent`, `PaymentMethod::CardPresent`, and `PaymentRecord::PaymentMethodDetail::CardPresent`
* Add support for `mandate` on `Charge::PaymentMethodDetail::TossPay`
* Add support for `template_version` on `Checkout::Session::InvoiceCreation::InvoiceDatum::RenderingOption`, `Checkout::SessionCreateParams::InvoiceCreation::InvoiceDatum::RenderingOption`, and `PaymentLink::InvoiceCreation::InvoiceDatum::RenderingOption`
* Add support for `one_time_price` on `Checkout::Session::Item` and `Checkout::SessionCreateParams::Item`
* Add support for `source_url` and `user_agent` on `Checkout::Session::MarketingAttribution::AdConversion`, `Checkout::SessionCreateParams::MarketingAttribution::AdConversion`, `Customer::MarketingAttribution::AdConversion`, `CustomerCreateParams::MarketingAttribution::AdConversion`, and `CustomerUpdateParams::MarketingAttribution::AdConversion`
* ⚠️ Change type of `Crypto::DepositAddress::SupportedToken.token_currency` from `literal('usdc')` to `enum('ousd'|'phantom_cash'|'usdc')`
* Add support for `payment_method` on `Crypto::OnrampSessionCreateParams`
* Add support for `payment_method_options` on `Crypto::OnrampSessionCheckoutParams`
* Add support for `creation_source` on `CustomerTaxExemption`
* Add support for `appeal_method` on `Dispute::EvidenceDetail`
* Add support for `dispute_id` on `Dispute::PaymentMethodDetail::Klarna`
* Add support for `suspicious_behavior` on `Identity::VerificationReport::Signal`
* Add support for `custom_plain_text` on `InvoiceRenderingTemplate::RenderingSetting::InvoicePdf::Block`, `InvoiceRenderingTemplateCreateParams::RenderingSetting::InvoicePdf::Block`, and `InvoiceRenderingTemplateUpdateParams::RenderingSetting::InvoicePdf::Block`
* ⚠️ Remove support for `applied_credit_memos` on `Invoice` and `QuotePreviewInvoice`
* Add support for `atm_data` on `Issuing::Authorization` and `Issuing::Transaction`
* Add support for `flexible_credential` on `Issuing::Card`
* Add support for `aeon_pay`, `au_pay`, `dbarai`, `merpay`, and `rakuten_pay` on `Mandate::PaymentMethodDetail`, `PaymentIntent::PaymentMethodOption`, `PaymentIntentConfirmParams::PaymentMethodOption`, `PaymentIntentCreateParams::PaymentMethodOption`, `PaymentIntentUpdateParams::PaymentMethodOption`, and `SetupAttempt::PaymentMethodDetail`
* Add support for `stripe` on `PaymentAttemptRecord::ProcessorDetail` and `PaymentRecord::ProcessorDetail`
* ⚠️ Remove support for `static_address` on `PaymentIntent::PaymentMethodOption::Crypto::DepositOption`, `PaymentIntentConfirmParams::PaymentMethodOption::Crypto::DepositOption`, `PaymentIntentCreateParams::PaymentMethodOption::Crypto::DepositOption`, and `PaymentIntentUpdateParams::PaymentMethodOption::Crypto::DepositOption`
* ⚠️ Remove support for `ethereum` and `polygon` on `PaymentIntent::NextAction::CryptoDisplayDetail::DepositAddress`
* ⚠️ Remove support for `refund_address` on `PaymentIntent::NextAction::CryptoDisplayDetail::DepositAddress::Base`, `PaymentIntent::NextAction::CryptoDisplayDetail::DepositAddress::Solana`, and `PaymentIntent::NextAction::CryptoDisplayDetail::DepositAddress::Tempo`
* Change type of `PaymentIntent::RadarOption.is_free_trial_transaction` and `SetupIntent::RadarOption.is_free_trial_transaction` from `nullable(boolean)` to `boolean`
* Add support for `carecredit` and `getflex` on `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, `PaymentMethodConfiguration`, and `SetupAttempt::PaymentMethodDetail`
* Add support for `sezzle` on `PaymentMethodConfigurationCreateParams`, `PaymentMethodConfigurationUpdateParams`, and `PaymentMethodConfiguration`
* Add support for `additional_details` on `Radar::AccountEvaluation::Signal::AccountSharing` and `Radar::AccountEvaluation::Signal::MultiAccounting`
* ⚠️ Change type of `RefundCreateParams::PaymentMethodDatum.type` from `enum` to `literal('gift_card')`
* Change `SharedPayment::IssuedTokenCreateParams.seller_details` to be optional
* Add support for `treasury_tipped_occupation_code` on `Tax::Form::Us1099K`, `Tax::Form::Us1099Misc`, and `Tax::Form::Us1099Nec`
* Add support for `gift_card` on `Terminal::Reader::Action::RefundPayment::RefundPaymentConfig` and `Terminal::ReaderRefundPaymentParams::RefundPaymentConfig`
* Add support for `tiering_mode` on `V2::Billing::Contract::PricingLine::Datum::Pricing::PriceDetail::PricingOverride::Datum::OverwritePrice`
* Add support for `chf`, `hkd`, `huf`, `jpy`, `ron`, and `zar` on `V2::Core::Account::Configuration::MoneyManager::Capability::BusinessStorage::Inbound`, `V2::Core::Account::Configuration::MoneyManager::Capability::BusinessStorage::Outbound`, `V2::Core::AccountCreateParams::Configuration::MoneyManager::Capability::BusinessStorage::Inbound`, `V2::Core::AccountCreateParams::Configuration::MoneyManager::Capability::BusinessStorage::Outbound`, `V2::Core::AccountUpdateParams::Configuration::MoneyManager::Capability::BusinessStorage::Inbound`, and `V2::Core::AccountUpdateParams::Configuration::MoneyManager::Capability::BusinessStorage::Outbound`
* Add support for `reserves_funds` on `V2::Core::Account::FutureRequirement::Entry::Impact` and `V2::Core::Account::Requirement::Entry::Impact`
* Add support for `self_custodial_wallet` on `V2::Core::Account::Identity::Attestation::TermsOfService`, `V2::Core::AccountCreateParams::Identity::Attestation::TermsOfService`, and `V2::Core::AccountUpdateParams::Identity::Attestation::TermsOfService`
* Add support for `canceled_at` on `V2::Core::FeeBatch::StatusTransition`
* Add support for `status` on `V2::Core::FeeEntry`
* Add support for `shared_payment_token_issuer` on `V2::Core::FeeEntry::ChargedBy`
* Add support for `flow_settings` on `V2::MoneyManagement::FinancialAccountUpdateParams` and `V2::MoneyManagement::FinancialAccount`
* Add support for `disputed` on `V2::MoneyManagement::ReceivedDebit`
* Add support for `iban` on `V2::MoneyManagement::ReceivedDebit::BankTransfer::OriginatingBankAccount`
* Add support for `ach` on `V2::MoneyManagement::SpendingMandate::BankTransfer`
* Add support for `dispute_adjustment` on `V2::MoneyManagement::Transaction::Flow` and `V2::MoneyManagement::TransactionEntry::TransactionDetail::Flow`
* Add support for `user_buyer_classification` on `V2::Signals::AccountEvaluation::EvaluatedSignal` and `V2::Signals::AccountSignal`
* Add support for `network_details` on `V2::MoneyManagement::FinancialAddressDebitSimulationDebitParams`
* Add support for `network` on `V2::MoneyManagement::SpendingMandateListParams`
* Add support for `statuses` on `V2::Core::FeeBatchListParams`
* ⚠️ Add support for `unit_amount_decimal` on `V2::Billing::ContractCreateParams::Term::ScheduledFee::BillSchedule::Custom`, `V2::Billing::ContractUpdateParams::Action::AddTerm::ScheduledFee::BillSchedule::Custom`, and `V2::Billing::ContractUpdateParams::Action::UpdateTerm::ScheduledFee::BillSchedule::Custom`
* Add support for event notifications `V2MoneyManagementDisputeCreatedEvent`, `V2MoneyManagementDisputeLostEvent`, `V2MoneyManagementDisputeUpdatedEvent`, and `V2MoneyManagementDisputeWonEvent` with related object `V2::MoneyManagement::Dispute`
* Add support for event notification `V2MoneyManagementDisputeAdjustmentCreatedEvent` with related object `V2::MoneyManagement::DisputeAdjustment`
* Add support for event notification `V2RiskEvaluationOutcomeDelinquencyReadyEvent` with related object `V2::Risk::EvaluationOutcome`
