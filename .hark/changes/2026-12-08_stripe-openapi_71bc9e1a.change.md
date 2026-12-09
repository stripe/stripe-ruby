---
title: Update generated code
pr_url: https://github.com/stripe/stripe-ruby/pull/2057
semver_level: minor
is_stripe_api_change: true
released_in_version: 21.2.0-alpha.3
---

* Add support for new resources `PricingExperimentAssignment`, `PricingExperiment`, `V2::Core::AccountMerge`, `V2::Core::AccountTaxInformationRequirementsUpdateResult`, and `V2::Core::Vault::OutboundRoute`
* Add support for `resolve` and `retrieve` methods on resource `PricingExperiment`
* Add support for `create`, `delete`, `list`, `retrieve`, and `update` methods on resource `V2::Core::Vault::OutboundRoute`
* Add support for `create` and `retrieve` methods on resource `V2::Core::AccountMerge`
* Add support for `update_tax_information_requirements` method on resource `V2::Core::Account`
* Add support for `country` on `Capital::FinancingOffer`
* Change `Charge::PaymentMethodDetail::Pix.bank_transaction_id`, `PaymentAttemptRecord::PaymentMethodDetail::Pix.bank_transaction_id`, and `PaymentRecord::PaymentMethodDetail::Pix.bank_transaction_id` to be required
* Add support for `pricing_experiment_assignment` on `Checkout::SessionCreateParams` and `Checkout::Session`
* Add support for `tax_rates` on `Checkout::Session::Item::Subscription::Item` and `Checkout::SessionCreateParams::Item::Subscription::Item`
* Add support for `payment_record` on `Dispute` and `Review`
* Add support for `ownership_verified` on `Identity::VerificationReport::Email` and `Identity::VerificationReport::Phone`
* Add support for `contract_details` on `Invoice::Parent`, `InvoiceItem::Parent`, `InvoiceLineItem::Parent`, and `QuotePreviewInvoice::Parent`
* Add support for `contract` on `InvoiceListParams`
* Add support for `atm_data` on `Issuing::AuthorizationCreateParams`
* Add support for `latest_tracking_event` on `Issuing::Card::Shipping`
* Add support for `funding_source_group` on `PaymentAttemptRecord::PaymentMethodDetail::Card::Wallet::Link` and `PaymentRecord::PaymentMethodDetail::Card::Wallet::Link`
* Add support for `funding_sources` on `PaymentAttemptRecord::PaymentMethodDetail::Link` and `PaymentRecord::PaymentMethodDetail::Link`
* Add support for `derived_transfers` on `PaymentAttemptRecord::ProcessorDetail::Stripe` and `PaymentRecord::ProcessorDetail::Stripe`
* Change `PaymentIntent::NextAction::PixDisplayQrCode.data` to be required
* Change `PaymentIntent::NextAction::PixDisplayQrCode.expires_at` to be required
* Change `PaymentIntent::NextAction::PixDisplayQrCode.hosted_instructions_url` to be required
* Change `PaymentIntent::NextAction::PixDisplayQrCode.image_url_png` to be required
* Change `PaymentIntent::NextAction::PixDisplayQrCode.image_url_svg` to be required
* Add support for `additional_details` on `Radar::CustomerEvaluation::Signal::AccountSharing`, `Radar::CustomerEvaluation::Signal::MultiAccounting`, and `Radar::PaymentEvaluation`
* Add support for `bot` on `Radar::PaymentEvaluation::Signal`
* Add support for `issuing_card` on `SharedPayment::IssuedTokenCreateParams`
* Change `SharedPayment::IssuedTokenCreateParams.payment_method` to be optional
* Add support for `payment_instruction` on `V2::Core::Account::Configuration::Merchant::Capability`, `V2::Core::AccountCreateParams::Configuration::Merchant::Capability`, and `V2::Core::AccountUpdateParams::Configuration::Merchant::Capability`
* Add support for `eur` and `gbp` on `V2::Core::Account::Configuration::MoneyManager::Capability::ConsumerStorage::Inbound`, `V2::Core::Account::Configuration::MoneyManager::Capability::ConsumerStorage::Outbound`, `V2::Core::AccountCreateParams::Configuration::MoneyManager::Capability::ConsumerStorage::Inbound`, `V2::Core::AccountCreateParams::Configuration::MoneyManager::Capability::ConsumerStorage::Outbound`, `V2::Core::AccountUpdateParams::Configuration::MoneyManager::Capability::ConsumerStorage::Inbound`, and `V2::Core::AccountUpdateParams::Configuration::MoneyManager::Capability::ConsumerStorage::Outbound`
* Add support for `metadata` on `V2::MoneyManagement::InboundTransferCreateParams` and `V2::MoneyManagement::InboundTransfer`
* Add support for event notifications `V2CoreAccountMergeCreatedEvent`, `V2CoreAccountMergeFailedEvent`, `V2CoreAccountMergePendingEvent`, `V2CoreAccountMergeRevertedEvent`, `V2CoreAccountMergeSucceededEvent`, and `V2CoreAccountMergeUpdatedEvent` with related object `V2::Core::AccountMerge`
* Add support for event notifications `V2CoreVaultOutboundRouteCreatedEvent`, `V2CoreVaultOutboundRouteDeletedEvent`, and `V2CoreVaultOutboundRouteUpdatedEvent` with related object `V2::Core::Vault::OutboundRoute`
