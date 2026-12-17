# frozen_string_literal: true

module Stripe
  module EventTypes
    def self.v2_event_types_to_classes
      {
        # v2 event types: The beginning of the section generated from our OpenAPI spec
        Events::V1AccountApplicationAuthorizedEvent.lookup_type =>
        Events::V1AccountApplicationAuthorizedEvent,
        Events::V1AccountApplicationDeauthorizedEvent.lookup_type =>
        Events::V1AccountApplicationDeauthorizedEvent,
        Events::V1AccountBusinessTypeChangedEvent.lookup_type => Events::V1AccountBusinessTypeChangedEvent,
        Events::V1AccountDetailsSubmittedEvent.lookup_type => Events::V1AccountDetailsSubmittedEvent,
        Events::V1AccountExternalAccountCreatedEvent.lookup_type =>
        Events::V1AccountExternalAccountCreatedEvent,
        Events::V1AccountExternalAccountDefaultForCurrencyChangedEvent.lookup_type =>
        Events::V1AccountExternalAccountDefaultForCurrencyChangedEvent,
        Events::V1AccountExternalAccountDeletedEvent.lookup_type =>
        Events::V1AccountExternalAccountDeletedEvent,
        Events::V1AccountExternalAccountErroredEvent.lookup_type =>
        Events::V1AccountExternalAccountErroredEvent,
        Events::V1AccountExternalAccountPayoutMethodAddedEvent.lookup_type =>
        Events::V1AccountExternalAccountPayoutMethodAddedEvent,
        Events::V1AccountExternalAccountPayoutMethodRemovedEvent.lookup_type =>
        Events::V1AccountExternalAccountPayoutMethodRemovedEvent,
        Events::V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent.lookup_type =>
        Events::V1AccountExternalAccountTokenizedAccountNumberDeactivatedEvent,
        Events::V1AccountExternalAccountUpdatedEvent.lookup_type =>
        Events::V1AccountExternalAccountUpdatedEvent,
        Events::V1AccountExternalAccountVerificationFailedEvent.lookup_type =>
        Events::V1AccountExternalAccountVerificationFailedEvent,
        Events::V1AccountRequirementsChangedEvent.lookup_type => Events::V1AccountRequirementsChangedEvent,
        Events::V1AccountSignalsIncludingDelinquencyCreatedEvent.lookup_type =>
        Events::V1AccountSignalsIncludingDelinquencyCreatedEvent,
        Events::V1AccountTosAcceptanceChangedEvent.lookup_type =>
        Events::V1AccountTosAcceptanceChangedEvent,
        Events::V1AccountUpdatedEvent.lookup_type => Events::V1AccountUpdatedEvent,
        Events::V1ApplicationFeeCreatedEvent.lookup_type => Events::V1ApplicationFeeCreatedEvent,
        Events::V1ApplicationFeeRefundUpdatedEvent.lookup_type =>
        Events::V1ApplicationFeeRefundUpdatedEvent,
        Events::V1ApplicationFeeRefundedEvent.lookup_type => Events::V1ApplicationFeeRefundedEvent,
        Events::V1BalanceAvailableEvent.lookup_type => Events::V1BalanceAvailableEvent,
        Events::V1BalanceSettingsUpdatedEvent.lookup_type => Events::V1BalanceSettingsUpdatedEvent,
        Events::V1BillingAlertTriggeredEvent.lookup_type => Events::V1BillingAlertTriggeredEvent,
        Events::V1BillingCreditBalanceTransactionCreatedEvent.lookup_type =>
        Events::V1BillingCreditBalanceTransactionCreatedEvent,
        Events::V1BillingCreditGrantCreatedEvent.lookup_type => Events::V1BillingCreditGrantCreatedEvent,
        Events::V1BillingCreditGrantExpiresAtChangedEvent.lookup_type =>
        Events::V1BillingCreditGrantExpiresAtChangedEvent,
        Events::V1BillingCreditGrantUpdatedEvent.lookup_type => Events::V1BillingCreditGrantUpdatedEvent,
        Events::V1BillingCreditGrantVoidedEvent.lookup_type => Events::V1BillingCreditGrantVoidedEvent,
        Events::V1BillingMeterCreatedEvent.lookup_type => Events::V1BillingMeterCreatedEvent,
        Events::V1BillingMeterDeactivatedEvent.lookup_type => Events::V1BillingMeterDeactivatedEvent,
        Events::V1BillingMeterErrorReportTriggeredEvent.lookup_type =>
        Events::V1BillingMeterErrorReportTriggeredEvent,
        Events::V1BillingMeterNoMeterFoundEvent.lookup_type => Events::V1BillingMeterNoMeterFoundEvent,
        Events::V1BillingMeterReactivatedEvent.lookup_type => Events::V1BillingMeterReactivatedEvent,
        Events::V1BillingMeterUpdatedEvent.lookup_type => Events::V1BillingMeterUpdatedEvent,
        Events::V1BillingPortalConfigurationCreatedEvent.lookup_type =>
        Events::V1BillingPortalConfigurationCreatedEvent,
        Events::V1BillingPortalConfigurationDeactivatedEvent.lookup_type =>
        Events::V1BillingPortalConfigurationDeactivatedEvent,
        Events::V1BillingPortalConfigurationFeaturesChangedEvent.lookup_type =>
        Events::V1BillingPortalConfigurationFeaturesChangedEvent,
        Events::V1BillingPortalConfigurationReactivatedEvent.lookup_type =>
        Events::V1BillingPortalConfigurationReactivatedEvent,
        Events::V1BillingPortalConfigurationUpdatedEvent.lookup_type =>
        Events::V1BillingPortalConfigurationUpdatedEvent,
        Events::V1BillingPortalSessionCreatedEvent.lookup_type =>
        Events::V1BillingPortalSessionCreatedEvent,
        Events::V1CapabilityActiveEvent.lookup_type => Events::V1CapabilityActiveEvent,
        Events::V1CapabilityInactiveEvent.lookup_type => Events::V1CapabilityInactiveEvent,
        Events::V1CapabilityRequirementsChangedEvent.lookup_type =>
        Events::V1CapabilityRequirementsChangedEvent,
        Events::V1CapabilityUnrequestedEvent.lookup_type => Events::V1CapabilityUnrequestedEvent,
        Events::V1CapabilityUpdatedEvent.lookup_type => Events::V1CapabilityUpdatedEvent,
        Events::V1CashBalanceFundsAvailableEvent.lookup_type => Events::V1CashBalanceFundsAvailableEvent,
        Events::V1ChargeBalanceTransactionCreatedEvent.lookup_type =>
        Events::V1ChargeBalanceTransactionCreatedEvent,
        Events::V1ChargeCapturedEvent.lookup_type => Events::V1ChargeCapturedEvent,
        Events::V1ChargeDisputeAppealNeedsResponseEvent.lookup_type =>
        Events::V1ChargeDisputeAppealNeedsResponseEvent,
        Events::V1ChargeDisputeAppealUnderReviewEvent.lookup_type =>
        Events::V1ChargeDisputeAppealUnderReviewEvent,
        Events::V1ChargeDisputeClosedEvent.lookup_type => Events::V1ChargeDisputeClosedEvent,
        Events::V1ChargeDisputeCreatedEvent.lookup_type => Events::V1ChargeDisputeCreatedEvent,
        Events::V1ChargeDisputeEnhancedEligibilityChangedEvent.lookup_type =>
        Events::V1ChargeDisputeEnhancedEligibilityChangedEvent,
        Events::V1ChargeDisputeEvidenceDueByChangedEvent.lookup_type =>
        Events::V1ChargeDisputeEvidenceDueByChangedEvent,
        Events::V1ChargeDisputeFundsReinstatedEvent.lookup_type =>
        Events::V1ChargeDisputeFundsReinstatedEvent,
        Events::V1ChargeDisputeFundsWithdrawnEvent.lookup_type =>
        Events::V1ChargeDisputeFundsWithdrawnEvent,
        Events::V1ChargeDisputeLostEvent.lookup_type => Events::V1ChargeDisputeLostEvent,
        Events::V1ChargeDisputeNeedsResponseEvent.lookup_type => Events::V1ChargeDisputeNeedsResponseEvent,
        Events::V1ChargeDisputePreventedEvent.lookup_type => Events::V1ChargeDisputePreventedEvent,
        Events::V1ChargeDisputeSmartDisputesAvailableEvent.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesAvailableEvent,
        Events::V1ChargeDisputeSmartDisputesRequiresEvidenceEvent.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesRequiresEvidenceEvent,
        Events::V1ChargeDisputeSmartDisputesUnavailableEvent.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesUnavailableEvent,
        Events::V1ChargeDisputeUnderReviewEvent.lookup_type => Events::V1ChargeDisputeUnderReviewEvent,
        Events::V1ChargeDisputeUpdatedEvent.lookup_type => Events::V1ChargeDisputeUpdatedEvent,
        Events::V1ChargeDisputeWarningClosedEvent.lookup_type => Events::V1ChargeDisputeWarningClosedEvent,
        Events::V1ChargeDisputeWarningNeedsResponseEvent.lookup_type =>
        Events::V1ChargeDisputeWarningNeedsResponseEvent,
        Events::V1ChargeDisputeWarningUnderReviewEvent.lookup_type =>
        Events::V1ChargeDisputeWarningUnderReviewEvent,
        Events::V1ChargeDisputeWonEvent.lookup_type => Events::V1ChargeDisputeWonEvent,
        Events::V1ChargeDisputedEvent.lookup_type => Events::V1ChargeDisputedEvent,
        Events::V1ChargeExpiredEvent.lookup_type => Events::V1ChargeExpiredEvent,
        Events::V1ChargeFailedEvent.lookup_type => Events::V1ChargeFailedEvent,
        Events::V1ChargeFraudDetailsUpdatedEvent.lookup_type => Events::V1ChargeFraudDetailsUpdatedEvent,
        Events::V1ChargePendingEvent.lookup_type => Events::V1ChargePendingEvent,
        Events::V1ChargeReauthorizationFailedEvent.lookup_type =>
        Events::V1ChargeReauthorizationFailedEvent,
        Events::V1ChargeReauthorizationSucceededEvent.lookup_type =>
        Events::V1ChargeReauthorizationSucceededEvent,
        Events::V1ChargeRefundUpdatedEvent.lookup_type => Events::V1ChargeRefundUpdatedEvent,
        Events::V1ChargeRefundedEvent.lookup_type => Events::V1ChargeRefundedEvent,
        Events::V1ChargeSucceededEvent.lookup_type => Events::V1ChargeSucceededEvent,
        Events::V1ChargeUpdatedEvent.lookup_type => Events::V1ChargeUpdatedEvent,
        Events::V1CheckoutSessionAsyncPaymentFailedEvent.lookup_type =>
        Events::V1CheckoutSessionAsyncPaymentFailedEvent,
        Events::V1CheckoutSessionAsyncPaymentSucceededEvent.lookup_type =>
        Events::V1CheckoutSessionAsyncPaymentSucceededEvent,
        Events::V1CheckoutSessionCompletedEvent.lookup_type => Events::V1CheckoutSessionCompletedEvent,
        Events::V1CheckoutSessionCreatedEvent.lookup_type => Events::V1CheckoutSessionCreatedEvent,
        Events::V1CheckoutSessionExpiredEvent.lookup_type => Events::V1CheckoutSessionExpiredEvent,
        Events::V1ClimateOrderCanceledEvent.lookup_type => Events::V1ClimateOrderCanceledEvent,
        Events::V1ClimateOrderCreatedEvent.lookup_type => Events::V1ClimateOrderCreatedEvent,
        Events::V1ClimateOrderDelayedEvent.lookup_type => Events::V1ClimateOrderDelayedEvent,
        Events::V1ClimateOrderDeliveredEvent.lookup_type => Events::V1ClimateOrderDeliveredEvent,
        Events::V1ClimateOrderProductSubstitutedEvent.lookup_type =>
        Events::V1ClimateOrderProductSubstitutedEvent,
        Events::V1ClimateProductCreatedEvent.lookup_type => Events::V1ClimateProductCreatedEvent,
        Events::V1ClimateProductPricingUpdatedEvent.lookup_type =>
        Events::V1ClimateProductPricingUpdatedEvent,
        Events::V1CouponCreatedEvent.lookup_type => Events::V1CouponCreatedEvent,
        Events::V1CouponDeletedEvent.lookup_type => Events::V1CouponDeletedEvent,
        Events::V1CouponUpdatedEvent.lookup_type => Events::V1CouponUpdatedEvent,
        Events::V1CreditNoteCreatedEvent.lookup_type => Events::V1CreditNoteCreatedEvent,
        Events::V1CreditNoteUpdatedEvent.lookup_type => Events::V1CreditNoteUpdatedEvent,
        Events::V1CreditNoteVoidedEvent.lookup_type => Events::V1CreditNoteVoidedEvent,
        Events::V1CustomerAddressChangedEvent.lookup_type => Events::V1CustomerAddressChangedEvent,
        Events::V1CustomerCashBalanceTransactionCreatedEvent.lookup_type =>
        Events::V1CustomerCashBalanceTransactionCreatedEvent,
        Events::V1CustomerCreatedEvent.lookup_type => Events::V1CustomerCreatedEvent,
        Events::V1CustomerDefaultSourceChangedEvent.lookup_type =>
        Events::V1CustomerDefaultSourceChangedEvent,
        Events::V1CustomerDeletedEvent.lookup_type => Events::V1CustomerDeletedEvent,
        Events::V1CustomerDelinquentEvent.lookup_type => Events::V1CustomerDelinquentEvent,
        Events::V1CustomerDiscountSourceChangedEvent.lookup_type =>
        Events::V1CustomerDiscountSourceChangedEvent,
        Events::V1CustomerInvoiceSettingsChangedEvent.lookup_type =>
        Events::V1CustomerInvoiceSettingsChangedEvent,
        Events::V1CustomerNoLongerDelinquentEvent.lookup_type => Events::V1CustomerNoLongerDelinquentEvent,
        Events::V1CustomerNoLongerTaxExemptEvent.lookup_type => Events::V1CustomerNoLongerTaxExemptEvent,
        Events::V1CustomerSourceErroredEvent.lookup_type => Events::V1CustomerSourceErroredEvent,
        Events::V1CustomerSourceExpirationChangedEvent.lookup_type =>
        Events::V1CustomerSourceExpirationChangedEvent,
        Events::V1CustomerSourceTokenizedAccountNumberDeactivatedEvent.lookup_type =>
        Events::V1CustomerSourceTokenizedAccountNumberDeactivatedEvent,
        Events::V1CustomerSourceValidatedEvent.lookup_type => Events::V1CustomerSourceValidatedEvent,
        Events::V1CustomerSourceVerificationFailedEvent.lookup_type =>
        Events::V1CustomerSourceVerificationFailedEvent,
        Events::V1CustomerSourceVerifiedEvent.lookup_type => Events::V1CustomerSourceVerifiedEvent,
        Events::V1CustomerSubscriptionActiveEvent.lookup_type => Events::V1CustomerSubscriptionActiveEvent,
        Events::V1CustomerSubscriptionCancelAtChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionCancelAtChangedEvent,
        Events::V1CustomerSubscriptionCreatedEvent.lookup_type =>
        Events::V1CustomerSubscriptionCreatedEvent,
        Events::V1CustomerSubscriptionDefaultPaymentMethodChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionDefaultPaymentMethodChangedEvent,
        Events::V1CustomerSubscriptionDeletedEvent.lookup_type =>
        Events::V1CustomerSubscriptionDeletedEvent,
        Events::V1CustomerSubscriptionIncompleteEvent.lookup_type =>
        Events::V1CustomerSubscriptionIncompleteEvent,
        Events::V1CustomerSubscriptionIncompleteExpiredEvent.lookup_type =>
        Events::V1CustomerSubscriptionIncompleteExpiredEvent,
        Events::V1CustomerSubscriptionItemAddedEvent.lookup_type =>
        Events::V1CustomerSubscriptionItemAddedEvent,
        Events::V1CustomerSubscriptionItemPriceChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionItemPriceChangedEvent,
        Events::V1CustomerSubscriptionItemQuantityChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionItemQuantityChangedEvent,
        Events::V1CustomerSubscriptionItemRemovedEvent.lookup_type =>
        Events::V1CustomerSubscriptionItemRemovedEvent,
        Events::V1CustomerSubscriptionItemTaxRatesChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionItemTaxRatesChangedEvent,
        Events::V1CustomerSubscriptionPastDueEvent.lookup_type =>
        Events::V1CustomerSubscriptionPastDueEvent,
        Events::V1CustomerSubscriptionPausedEvent.lookup_type => Events::V1CustomerSubscriptionPausedEvent,
        Events::V1CustomerSubscriptionPendingUpdateAppliedEvent.lookup_type =>
        Events::V1CustomerSubscriptionPendingUpdateAppliedEvent,
        Events::V1CustomerSubscriptionPendingUpdateExpiredEvent.lookup_type =>
        Events::V1CustomerSubscriptionPendingUpdateExpiredEvent,
        Events::V1CustomerSubscriptionResumedEvent.lookup_type =>
        Events::V1CustomerSubscriptionResumedEvent,
        Events::V1CustomerSubscriptionTrialEndChangedEvent.lookup_type =>
        Events::V1CustomerSubscriptionTrialEndChangedEvent,
        Events::V1CustomerSubscriptionTrialWillEndEvent.lookup_type =>
        Events::V1CustomerSubscriptionTrialWillEndEvent,
        Events::V1CustomerSubscriptionTrialingEvent.lookup_type =>
        Events::V1CustomerSubscriptionTrialingEvent,
        Events::V1CustomerSubscriptionUnpaidEvent.lookup_type => Events::V1CustomerSubscriptionUnpaidEvent,
        Events::V1CustomerSubscriptionUpdatedEvent.lookup_type =>
        Events::V1CustomerSubscriptionUpdatedEvent,
        Events::V1CustomerTaxExemptEvent.lookup_type => Events::V1CustomerTaxExemptEvent,
        Events::V1CustomerTaxExemptReverseEvent.lookup_type => Events::V1CustomerTaxExemptReverseEvent,
        Events::V1CustomerTaxIdCreatedEvent.lookup_type => Events::V1CustomerTaxIdCreatedEvent,
        Events::V1CustomerTaxIdDeletedEvent.lookup_type => Events::V1CustomerTaxIdDeletedEvent,
        Events::V1CustomerTaxIdUnavailableEvent.lookup_type => Events::V1CustomerTaxIdUnavailableEvent,
        Events::V1CustomerTaxIdUnverifiedEvent.lookup_type => Events::V1CustomerTaxIdUnverifiedEvent,
        Events::V1CustomerTaxIdUpdatedEvent.lookup_type => Events::V1CustomerTaxIdUpdatedEvent,
        Events::V1CustomerTaxIdVerifiedEvent.lookup_type => Events::V1CustomerTaxIdVerifiedEvent,
        Events::V1CustomerUpdatedEvent.lookup_type => Events::V1CustomerUpdatedEvent,
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementAddedEvent.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementAddedEvent,
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEvent.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEvent,
        Events::V1EntitlementsActiveEntitlementSummaryUpdatedEvent.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryUpdatedEvent,
        Events::V1FileCreatedEvent.lookup_type => Events::V1FileCreatedEvent,
        Events::V1FinancialConnectionsAccountAccountNumbersUpdatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountAccountNumbersUpdatedEvent,
        Events::V1FinancialConnectionsAccountBalanceRefreshFailedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountBalanceRefreshFailedEvent,
        Events::V1FinancialConnectionsAccountBalanceRefreshSucceededEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountBalanceRefreshSucceededEvent,
        Events::V1FinancialConnectionsAccountCreatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountCreatedEvent,
        Events::V1FinancialConnectionsAccountDeactivatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountDeactivatedEvent,
        Events::V1FinancialConnectionsAccountDisconnectedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountDisconnectedEvent,
        Events::V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEvent,
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshFailedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshFailedEvent,
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEvent,
        Events::V1FinancialConnectionsAccountOwnershipRefreshFailedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountOwnershipRefreshFailedEvent,
        Events::V1FinancialConnectionsAccountOwnershipRefreshSucceededEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountOwnershipRefreshSucceededEvent,
        Events::V1FinancialConnectionsAccountReactivatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountReactivatedEvent,
        Events::V1FinancialConnectionsAccountRefreshedBalanceEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedBalanceEvent,
        Events::V1FinancialConnectionsAccountRefreshedOwnershipEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedOwnershipEvent,
        Events::V1FinancialConnectionsAccountRefreshedTransactionsEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedTransactionsEvent,
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEvent,
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEvent,
        Events::V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEvent,
        Events::V1FinancialConnectionsAccountTransactionsRefreshFailedEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountTransactionsRefreshFailedEvent,
        Events::V1FinancialConnectionsAccountTransactionsRefreshSucceededEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountTransactionsRefreshSucceededEvent,
        Events::V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEvent,
        Events::V1FinancialConnectionsAccountUpcomingDeactivationEvent.lookup_type =>
        Events::V1FinancialConnectionsAccountUpcomingDeactivationEvent,
        Events::V1IdentityVerificationSessionCanceledEvent.lookup_type =>
        Events::V1IdentityVerificationSessionCanceledEvent,
        Events::V1IdentityVerificationSessionCreatedEvent.lookup_type =>
        Events::V1IdentityVerificationSessionCreatedEvent,
        Events::V1IdentityVerificationSessionProcessingEvent.lookup_type =>
        Events::V1IdentityVerificationSessionProcessingEvent,
        Events::V1IdentityVerificationSessionRedactedEvent.lookup_type =>
        Events::V1IdentityVerificationSessionRedactedEvent,
        Events::V1IdentityVerificationSessionRequiresInputEvent.lookup_type =>
        Events::V1IdentityVerificationSessionRequiresInputEvent,
        Events::V1IdentityVerificationSessionVerifiedEvent.lookup_type =>
        Events::V1IdentityVerificationSessionVerifiedEvent,
        Events::V1InvoiceCreatedEvent.lookup_type => Events::V1InvoiceCreatedEvent,
        Events::V1InvoiceDeletedEvent.lookup_type => Events::V1InvoiceDeletedEvent,
        Events::V1InvoiceDiscountAddedEvent.lookup_type => Events::V1InvoiceDiscountAddedEvent,
        Events::V1InvoiceDiscountRemovedEvent.lookup_type => Events::V1InvoiceDiscountRemovedEvent,
        Events::V1InvoiceFinalizationFailedEvent.lookup_type => Events::V1InvoiceFinalizationFailedEvent,
        Events::V1InvoiceFinalizedEvent.lookup_type => Events::V1InvoiceFinalizedEvent,
        Events::V1InvoiceLineItemAddedEvent.lookup_type => Events::V1InvoiceLineItemAddedEvent,
        Events::V1InvoiceLineItemPricingChangedEvent.lookup_type =>
        Events::V1InvoiceLineItemPricingChangedEvent,
        Events::V1InvoiceLineItemQuantityChangedEvent.lookup_type =>
        Events::V1InvoiceLineItemQuantityChangedEvent,
        Events::V1InvoiceLineItemRemovedEvent.lookup_type => Events::V1InvoiceLineItemRemovedEvent,
        Events::V1InvoiceMarkedUncollectibleEvent.lookup_type => Events::V1InvoiceMarkedUncollectibleEvent,
        Events::V1InvoiceOverdueEvent.lookup_type => Events::V1InvoiceOverdueEvent,
        Events::V1InvoiceOverpaidEvent.lookup_type => Events::V1InvoiceOverpaidEvent,
        Events::V1InvoicePaidEvent.lookup_type => Events::V1InvoicePaidEvent,
        Events::V1InvoicePaymentActionRequiredEvent.lookup_type =>
        Events::V1InvoicePaymentActionRequiredEvent,
        Events::V1InvoicePaymentAttemptRequiredEvent.lookup_type =>
        Events::V1InvoicePaymentAttemptRequiredEvent,
        Events::V1InvoicePaymentCanceledEvent.lookup_type => Events::V1InvoicePaymentCanceledEvent,
        Events::V1InvoicePaymentFailedEvent.lookup_type => Events::V1InvoicePaymentFailedEvent,
        Events::V1InvoicePaymentOpenEvent.lookup_type => Events::V1InvoicePaymentOpenEvent,
        Events::V1InvoicePaymentPaidEvent.lookup_type => Events::V1InvoicePaymentPaidEvent,
        Events::V1InvoicePaymentSucceededEvent.lookup_type => Events::V1InvoicePaymentSucceededEvent,
        Events::V1InvoiceSentEvent.lookup_type => Events::V1InvoiceSentEvent,
        Events::V1InvoiceUpcomingEvent.lookup_type => Events::V1InvoiceUpcomingEvent,
        Events::V1InvoiceUpdatedEvent.lookup_type => Events::V1InvoiceUpdatedEvent,
        Events::V1InvoiceVoidedEvent.lookup_type => Events::V1InvoiceVoidedEvent,
        Events::V1InvoiceWillBeDueEvent.lookup_type => Events::V1InvoiceWillBeDueEvent,
        Events::V1InvoiceitemAmountChangedEvent.lookup_type => Events::V1InvoiceitemAmountChangedEvent,
        Events::V1InvoiceitemCreatedEvent.lookup_type => Events::V1InvoiceitemCreatedEvent,
        Events::V1InvoiceitemDeletedEvent.lookup_type => Events::V1InvoiceitemDeletedEvent,
        Events::V1InvoiceitemDiscountAddedEvent.lookup_type => Events::V1InvoiceitemDiscountAddedEvent,
        Events::V1InvoiceitemDiscountRemovedEvent.lookup_type => Events::V1InvoiceitemDiscountRemovedEvent,
        Events::V1IssuingAuthorizationClosedEvent.lookup_type => Events::V1IssuingAuthorizationClosedEvent,
        Events::V1IssuingAuthorizationCreatedEvent.lookup_type =>
        Events::V1IssuingAuthorizationCreatedEvent,
        Events::V1IssuingAuthorizationExpiredEvent.lookup_type =>
        Events::V1IssuingAuthorizationExpiredEvent,
        Events::V1IssuingAuthorizationRequestEvent.lookup_type =>
        Events::V1IssuingAuthorizationRequestEvent,
        Events::V1IssuingAuthorizationReversedEvent.lookup_type =>
        Events::V1IssuingAuthorizationReversedEvent,
        Events::V1IssuingAuthorizationUpdatedEvent.lookup_type =>
        Events::V1IssuingAuthorizationUpdatedEvent,
        Events::V1IssuingCardActivatedEvent.lookup_type => Events::V1IssuingCardActivatedEvent,
        Events::V1IssuingCardCanceledEvent.lookup_type => Events::V1IssuingCardCanceledEvent,
        Events::V1IssuingCardCardDeliveredEvent.lookup_type => Events::V1IssuingCardCardDeliveredEvent,
        Events::V1IssuingCardCardDeliveryFailedEvent.lookup_type =>
        Events::V1IssuingCardCardDeliveryFailedEvent,
        Events::V1IssuingCardCardReturnedEvent.lookup_type => Events::V1IssuingCardCardReturnedEvent,
        Events::V1IssuingCardCardShippedEvent.lookup_type => Events::V1IssuingCardCardShippedEvent,
        Events::V1IssuingCardCreatedEvent.lookup_type => Events::V1IssuingCardCreatedEvent,
        Events::V1IssuingCardDeactivatedEvent.lookup_type => Events::V1IssuingCardDeactivatedEvent,
        Events::V1IssuingCardOfflinePinActiveEvent.lookup_type =>
        Events::V1IssuingCardOfflinePinActiveEvent,
        Events::V1IssuingCardOfflinePinBlockedEvent.lookup_type =>
        Events::V1IssuingCardOfflinePinBlockedEvent,
        Events::V1IssuingCardOfflinePinUpdatingEvent.lookup_type =>
        Events::V1IssuingCardOfflinePinUpdatingEvent,
        Events::V1IssuingCardOnlinePinActiveEvent.lookup_type => Events::V1IssuingCardOnlinePinActiveEvent,
        Events::V1IssuingCardOnlinePinBlockedEvent.lookup_type =>
        Events::V1IssuingCardOnlinePinBlockedEvent,
        Events::V1IssuingCardReplacedEvent.lookup_type => Events::V1IssuingCardReplacedEvent,
        Events::V1IssuingCardUpdatedEvent.lookup_type => Events::V1IssuingCardUpdatedEvent,
        Events::V1IssuingCardholderActivatedEvent.lookup_type => Events::V1IssuingCardholderActivatedEvent,
        Events::V1IssuingCardholderBillingAddressChangedEvent.lookup_type =>
        Events::V1IssuingCardholderBillingAddressChangedEvent,
        Events::V1IssuingCardholderBlockedEvent.lookup_type => Events::V1IssuingCardholderBlockedEvent,
        Events::V1IssuingCardholderCreatedEvent.lookup_type => Events::V1IssuingCardholderCreatedEvent,
        Events::V1IssuingCardholderDeactivatedEvent.lookup_type =>
        Events::V1IssuingCardholderDeactivatedEvent,
        Events::V1IssuingCardholderRequirementsChangedEvent.lookup_type =>
        Events::V1IssuingCardholderRequirementsChangedEvent,
        Events::V1IssuingCardholderSpendingControlsChangedEvent.lookup_type =>
        Events::V1IssuingCardholderSpendingControlsChangedEvent,
        Events::V1IssuingCardholderUpdatedEvent.lookup_type => Events::V1IssuingCardholderUpdatedEvent,
        Events::V1IssuingDisputeClosedEvent.lookup_type => Events::V1IssuingDisputeClosedEvent,
        Events::V1IssuingDisputeCreatedEvent.lookup_type => Events::V1IssuingDisputeCreatedEvent,
        Events::V1IssuingDisputeExpiredEvent.lookup_type => Events::V1IssuingDisputeExpiredEvent,
        Events::V1IssuingDisputeFundsReinstatedEvent.lookup_type =>
        Events::V1IssuingDisputeFundsReinstatedEvent,
        Events::V1IssuingDisputeFundsRescindedEvent.lookup_type =>
        Events::V1IssuingDisputeFundsRescindedEvent,
        Events::V1IssuingDisputeLostEvent.lookup_type => Events::V1IssuingDisputeLostEvent,
        Events::V1IssuingDisputeSubmittedEvent.lookup_type => Events::V1IssuingDisputeSubmittedEvent,
        Events::V1IssuingDisputeUpdatedEvent.lookup_type => Events::V1IssuingDisputeUpdatedEvent,
        Events::V1IssuingDisputeWonEvent.lookup_type => Events::V1IssuingDisputeWonEvent,
        Events::V1IssuingPersonalizationDesignActivatedEvent.lookup_type =>
        Events::V1IssuingPersonalizationDesignActivatedEvent,
        Events::V1IssuingPersonalizationDesignCreatedEvent.lookup_type =>
        Events::V1IssuingPersonalizationDesignCreatedEvent,
        Events::V1IssuingPersonalizationDesignDeactivatedEvent.lookup_type =>
        Events::V1IssuingPersonalizationDesignDeactivatedEvent,
        Events::V1IssuingPersonalizationDesignRejectedEvent.lookup_type =>
        Events::V1IssuingPersonalizationDesignRejectedEvent,
        Events::V1IssuingPersonalizationDesignUpdatedEvent.lookup_type =>
        Events::V1IssuingPersonalizationDesignUpdatedEvent,
        Events::V1IssuingTokenActivatedEvent.lookup_type => Events::V1IssuingTokenActivatedEvent,
        Events::V1IssuingTokenCreatedEvent.lookup_type => Events::V1IssuingTokenCreatedEvent,
        Events::V1IssuingTokenDeletedEvent.lookup_type => Events::V1IssuingTokenDeletedEvent,
        Events::V1IssuingTokenMigratedEvent.lookup_type => Events::V1IssuingTokenMigratedEvent,
        Events::V1IssuingTokenSuspendedEvent.lookup_type => Events::V1IssuingTokenSuspendedEvent,
        Events::V1IssuingTokenUpdatedEvent.lookup_type => Events::V1IssuingTokenUpdatedEvent,
        Events::V1IssuingTransactionCreatedEvent.lookup_type => Events::V1IssuingTransactionCreatedEvent,
        Events::V1IssuingTransactionDisputeLinkedEvent.lookup_type =>
        Events::V1IssuingTransactionDisputeLinkedEvent,
        Events::V1IssuingTransactionPurchaseDetailsReceiptUpdatedEvent.lookup_type =>
        Events::V1IssuingTransactionPurchaseDetailsReceiptUpdatedEvent,
        Events::V1IssuingTransactionUpdatedEvent.lookup_type => Events::V1IssuingTransactionUpdatedEvent,
        Events::V1MandateActiveEvent.lookup_type => Events::V1MandateActiveEvent,
        Events::V1MandateInactiveEvent.lookup_type => Events::V1MandateInactiveEvent,
        Events::V1MandatePendingEvent.lookup_type => Events::V1MandatePendingEvent,
        Events::V1MandateUpdatedEvent.lookup_type => Events::V1MandateUpdatedEvent,
        Events::V1PaymentAttemptRecordEntryAnomalousGuaranteedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAnomalousGuaranteedEvent,
        Events::V1PaymentAttemptRecordEntryAuthenticatedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAuthenticatedEvent,
        Events::V1PaymentAttemptRecordEntryAuthorizedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAuthorizedEvent,
        Events::V1PaymentAttemptRecordEntryCanceledEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCanceledEvent,
        Events::V1PaymentAttemptRecordEntryCaptureInitiatedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCaptureInitiatedEvent,
        Events::V1PaymentAttemptRecordEntryCaptureSettledEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCaptureSettledEvent,
        Events::V1PaymentAttemptRecordEntryFailedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryFailedEvent,
        Events::V1PaymentAttemptRecordEntryGuaranteedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryGuaranteedEvent,
        Events::V1PaymentAttemptRecordEntryInitiatedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryInitiatedEvent,
        Events::V1PaymentAttemptRecordEntryRefundFailedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundFailedEvent,
        Events::V1PaymentAttemptRecordEntryRefundInitiatedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundInitiatedEvent,
        Events::V1PaymentAttemptRecordEntryRefundedEvent.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundedEvent,
        Events::V1PaymentIntentAmountCapturableUpdatedEvent.lookup_type =>
        Events::V1PaymentIntentAmountCapturableUpdatedEvent,
        Events::V1PaymentIntentCanceledEvent.lookup_type => Events::V1PaymentIntentCanceledEvent,
        Events::V1PaymentIntentCreatedEvent.lookup_type => Events::V1PaymentIntentCreatedEvent,
        Events::V1PaymentIntentPartiallyFundedEvent.lookup_type =>
        Events::V1PaymentIntentPartiallyFundedEvent,
        Events::V1PaymentIntentPaymentFailedEvent.lookup_type => Events::V1PaymentIntentPaymentFailedEvent,
        Events::V1PaymentIntentProcessingEvent.lookup_type => Events::V1PaymentIntentProcessingEvent,
        Events::V1PaymentIntentRequiresActionEvent.lookup_type =>
        Events::V1PaymentIntentRequiresActionEvent,
        Events::V1PaymentIntentRequiresCaptureEvent.lookup_type =>
        Events::V1PaymentIntentRequiresCaptureEvent,
        Events::V1PaymentIntentRequiresReauthorizationEvent.lookup_type =>
        Events::V1PaymentIntentRequiresReauthorizationEvent,
        Events::V1PaymentIntentSucceededEvent.lookup_type => Events::V1PaymentIntentSucceededEvent,
        Events::V1PaymentLinkActivatedEvent.lookup_type => Events::V1PaymentLinkActivatedEvent,
        Events::V1PaymentLinkCreatedEvent.lookup_type => Events::V1PaymentLinkCreatedEvent,
        Events::V1PaymentLinkDeactivatedEvent.lookup_type => Events::V1PaymentLinkDeactivatedEvent,
        Events::V1PaymentLinkUpdatedEvent.lookup_type => Events::V1PaymentLinkUpdatedEvent,
        Events::V1PaymentMethodAllowRedisplayChangedEvent.lookup_type =>
        Events::V1PaymentMethodAllowRedisplayChangedEvent,
        Events::V1PaymentMethodAttachedEvent.lookup_type => Events::V1PaymentMethodAttachedEvent,
        Events::V1PaymentMethodAutomaticallyUpdatedEvent.lookup_type =>
        Events::V1PaymentMethodAutomaticallyUpdatedEvent,
        Events::V1PaymentMethodCreatedEvent.lookup_type => Events::V1PaymentMethodCreatedEvent,
        Events::V1PaymentMethodDetachedEvent.lookup_type => Events::V1PaymentMethodDetachedEvent,
        Events::V1PaymentMethodUpdatedEvent.lookup_type => Events::V1PaymentMethodUpdatedEvent,
        Events::V1PayoutCanceledEvent.lookup_type => Events::V1PayoutCanceledEvent,
        Events::V1PayoutCreatedEvent.lookup_type => Events::V1PayoutCreatedEvent,
        Events::V1PayoutFailedEvent.lookup_type => Events::V1PayoutFailedEvent,
        Events::V1PayoutInTransitEvent.lookup_type => Events::V1PayoutInTransitEvent,
        Events::V1PayoutPaidEvent.lookup_type => Events::V1PayoutPaidEvent,
        Events::V1PayoutReconciliationCompletedEvent.lookup_type =>
        Events::V1PayoutReconciliationCompletedEvent,
        Events::V1PayoutUpdatedEvent.lookup_type => Events::V1PayoutUpdatedEvent,
        Events::V1PersonAddressChangedEvent.lookup_type => Events::V1PersonAddressChangedEvent,
        Events::V1PersonCreatedEvent.lookup_type => Events::V1PersonCreatedEvent,
        Events::V1PersonDeletedEvent.lookup_type => Events::V1PersonDeletedEvent,
        Events::V1PersonIdNumberChangedEvent.lookup_type => Events::V1PersonIdNumberChangedEvent,
        Events::V1PersonRelationshipChangedEvent.lookup_type => Events::V1PersonRelationshipChangedEvent,
        Events::V1PersonRequirementsChangedEvent.lookup_type => Events::V1PersonRequirementsChangedEvent,
        Events::V1PersonUpdatedEvent.lookup_type => Events::V1PersonUpdatedEvent,
        Events::V1PlanCreatedEvent.lookup_type => Events::V1PlanCreatedEvent,
        Events::V1PlanDeletedEvent.lookup_type => Events::V1PlanDeletedEvent,
        Events::V1PlanUpdatedEvent.lookup_type => Events::V1PlanUpdatedEvent,
        Events::V1PriceActivatedEvent.lookup_type => Events::V1PriceActivatedEvent,
        Events::V1PriceCreatedEvent.lookup_type => Events::V1PriceCreatedEvent,
        Events::V1PriceDeactivatedEvent.lookup_type => Events::V1PriceDeactivatedEvent,
        Events::V1PriceDeletedEvent.lookup_type => Events::V1PriceDeletedEvent,
        Events::V1PriceLookupKeyChangedEvent.lookup_type => Events::V1PriceLookupKeyChangedEvent,
        Events::V1PriceTaxBehaviorChangedEvent.lookup_type => Events::V1PriceTaxBehaviorChangedEvent,
        Events::V1PriceUpdatedEvent.lookup_type => Events::V1PriceUpdatedEvent,
        Events::V1ProductActivatedEvent.lookup_type => Events::V1ProductActivatedEvent,
        Events::V1ProductCreatedEvent.lookup_type => Events::V1ProductCreatedEvent,
        Events::V1ProductDeactivatedEvent.lookup_type => Events::V1ProductDeactivatedEvent,
        Events::V1ProductDefaultPriceChangedEvent.lookup_type => Events::V1ProductDefaultPriceChangedEvent,
        Events::V1ProductDeletedEvent.lookup_type => Events::V1ProductDeletedEvent,
        Events::V1ProductTaxCodeChangedEvent.lookup_type => Events::V1ProductTaxCodeChangedEvent,
        Events::V1ProductUpdatedEvent.lookup_type => Events::V1ProductUpdatedEvent,
        Events::V1PromotionCodeCreatedEvent.lookup_type => Events::V1PromotionCodeCreatedEvent,
        Events::V1PromotionCodeFullyRedeemedEvent.lookup_type => Events::V1PromotionCodeFullyRedeemedEvent,
        Events::V1PromotionCodeUpdatedEvent.lookup_type => Events::V1PromotionCodeUpdatedEvent,
        Events::V1QuoteAcceptedEvent.lookup_type => Events::V1QuoteAcceptedEvent,
        Events::V1QuoteCanceledEvent.lookup_type => Events::V1QuoteCanceledEvent,
        Events::V1QuoteCreatedEvent.lookup_type => Events::V1QuoteCreatedEvent,
        Events::V1QuoteFinalizedEvent.lookup_type => Events::V1QuoteFinalizedEvent,
        Events::V1RadarEarlyFraudWarningActionableChangedEvent.lookup_type =>
        Events::V1RadarEarlyFraudWarningActionableChangedEvent,
        Events::V1RadarEarlyFraudWarningCreatedEvent.lookup_type =>
        Events::V1RadarEarlyFraudWarningCreatedEvent,
        Events::V1RadarEarlyFraudWarningUpdatedEvent.lookup_type =>
        Events::V1RadarEarlyFraudWarningUpdatedEvent,
        Events::V1RefundCanceledEvent.lookup_type => Events::V1RefundCanceledEvent,
        Events::V1RefundCreatedEvent.lookup_type => Events::V1RefundCreatedEvent,
        Events::V1RefundFailedEvent.lookup_type => Events::V1RefundFailedEvent,
        Events::V1RefundPendingEvent.lookup_type => Events::V1RefundPendingEvent,
        Events::V1RefundRequiresActionEvent.lookup_type => Events::V1RefundRequiresActionEvent,
        Events::V1RefundSucceededEvent.lookup_type => Events::V1RefundSucceededEvent,
        Events::V1RefundUpdatedEvent.lookup_type => Events::V1RefundUpdatedEvent,
        Events::V1ReportingReportTypeDataAvailableEvent.lookup_type =>
        Events::V1ReportingReportTypeDataAvailableEvent,
        Events::V1ReserveHoldReleaseScheduleChangedEvent.lookup_type =>
        Events::V1ReserveHoldReleaseScheduleChangedEvent,
        Events::V1ReservePlanPercentChangedEvent.lookup_type => Events::V1ReservePlanPercentChangedEvent,
        Events::V1ReviewApprovedEvent.lookup_type => Events::V1ReviewApprovedEvent,
        Events::V1ReviewClosedEvent.lookup_type => Events::V1ReviewClosedEvent,
        Events::V1ReviewOpenedEvent.lookup_type => Events::V1ReviewOpenedEvent,
        Events::V1SetupIntentCanceledEvent.lookup_type => Events::V1SetupIntentCanceledEvent,
        Events::V1SetupIntentCreatedEvent.lookup_type => Events::V1SetupIntentCreatedEvent,
        Events::V1SetupIntentProcessingEvent.lookup_type => Events::V1SetupIntentProcessingEvent,
        Events::V1SetupIntentRequiresActionEvent.lookup_type => Events::V1SetupIntentRequiresActionEvent,
        Events::V1SetupIntentRequiresConfirmationEvent.lookup_type =>
        Events::V1SetupIntentRequiresConfirmationEvent,
        Events::V1SetupIntentRequiresPaymentMethodEvent.lookup_type =>
        Events::V1SetupIntentRequiresPaymentMethodEvent,
        Events::V1SetupIntentSetupFailedEvent.lookup_type => Events::V1SetupIntentSetupFailedEvent,
        Events::V1SetupIntentSucceededEvent.lookup_type => Events::V1SetupIntentSucceededEvent,
        Events::V1SigmaScheduledQueryRunCreatedEvent.lookup_type =>
        Events::V1SigmaScheduledQueryRunCreatedEvent,
        Events::V1SourceCanceledEvent.lookup_type => Events::V1SourceCanceledEvent,
        Events::V1SourceChargeableEvent.lookup_type => Events::V1SourceChargeableEvent,
        Events::V1SourceConsumedEvent.lookup_type => Events::V1SourceConsumedEvent,
        Events::V1SourceFailedEvent.lookup_type => Events::V1SourceFailedEvent,
        Events::V1SourceMandateNotificationPendingEvent.lookup_type =>
        Events::V1SourceMandateNotificationPendingEvent,
        Events::V1SourceMandateNotificationSubmittedEvent.lookup_type =>
        Events::V1SourceMandateNotificationSubmittedEvent,
        Events::V1SourceMandateRevokedEvent.lookup_type => Events::V1SourceMandateRevokedEvent,
        Events::V1SourcePendingEvent.lookup_type => Events::V1SourcePendingEvent,
        Events::V1SourceRefundAttributesRequiredEvent.lookup_type =>
        Events::V1SourceRefundAttributesRequiredEvent,
        Events::V1SourceTransactionFailedEvent.lookup_type => Events::V1SourceTransactionFailedEvent,
        Events::V1SourceTransactionPendingEvent.lookup_type => Events::V1SourceTransactionPendingEvent,
        Events::V1SourceTransactionSucceededEvent.lookup_type => Events::V1SourceTransactionSucceededEvent,
        Events::V1SubscriptionScheduleAbortedEvent.lookup_type =>
        Events::V1SubscriptionScheduleAbortedEvent,
        Events::V1SubscriptionScheduleCanceledEvent.lookup_type =>
        Events::V1SubscriptionScheduleCanceledEvent,
        Events::V1SubscriptionScheduleCompletedEvent.lookup_type =>
        Events::V1SubscriptionScheduleCompletedEvent,
        Events::V1SubscriptionScheduleCreatedEvent.lookup_type =>
        Events::V1SubscriptionScheduleCreatedEvent,
        Events::V1SubscriptionScheduleExpiringEvent.lookup_type =>
        Events::V1SubscriptionScheduleExpiringEvent,
        Events::V1SubscriptionSchedulePhaseAddedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseAddedEvent,
        Events::V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEvent,
        Events::V1SubscriptionSchedulePhaseEndDateChangedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseEndDateChangedEvent,
        Events::V1SubscriptionSchedulePhaseRemovedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseRemovedEvent,
        Events::V1SubscriptionSchedulePhaseStartedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseStartedEvent,
        Events::V1SubscriptionSchedulePhaseTrialEndChangedEvent.lookup_type =>
        Events::V1SubscriptionSchedulePhaseTrialEndChangedEvent,
        Events::V1SubscriptionScheduleReleasedEvent.lookup_type =>
        Events::V1SubscriptionScheduleReleasedEvent,
        Events::V1SubscriptionScheduleUpdatedEvent.lookup_type =>
        Events::V1SubscriptionScheduleUpdatedEvent,
        Events::V1TaxRateActivatedEvent.lookup_type => Events::V1TaxRateActivatedEvent,
        Events::V1TaxRateCreatedEvent.lookup_type => Events::V1TaxRateCreatedEvent,
        Events::V1TaxRateDeactivatedEvent.lookup_type => Events::V1TaxRateDeactivatedEvent,
        Events::V1TaxRateUpdatedEvent.lookup_type => Events::V1TaxRateUpdatedEvent,
        Events::V1TaxSettingsActiveEvent.lookup_type => Events::V1TaxSettingsActiveEvent,
        Events::V1TaxSettingsPendingEvent.lookup_type => Events::V1TaxSettingsPendingEvent,
        Events::V1TaxSettingsUpdatedEvent.lookup_type => Events::V1TaxSettingsUpdatedEvent,
        Events::V1TerminalReaderActionFailedEvent.lookup_type => Events::V1TerminalReaderActionFailedEvent,
        Events::V1TerminalReaderActionSucceededEvent.lookup_type =>
        Events::V1TerminalReaderActionSucceededEvent,
        Events::V1TerminalReaderActionUpdatedEvent.lookup_type =>
        Events::V1TerminalReaderActionUpdatedEvent,
        Events::V1TestHelpersTestClockAdvancingEvent.lookup_type =>
        Events::V1TestHelpersTestClockAdvancingEvent,
        Events::V1TestHelpersTestClockCreatedEvent.lookup_type =>
        Events::V1TestHelpersTestClockCreatedEvent,
        Events::V1TestHelpersTestClockDeletedEvent.lookup_type =>
        Events::V1TestHelpersTestClockDeletedEvent,
        Events::V1TestHelpersTestClockInternalFailureEvent.lookup_type =>
        Events::V1TestHelpersTestClockInternalFailureEvent,
        Events::V1TestHelpersTestClockReadyEvent.lookup_type => Events::V1TestHelpersTestClockReadyEvent,
        Events::V1TopupCanceledEvent.lookup_type => Events::V1TopupCanceledEvent,
        Events::V1TopupCreatedEvent.lookup_type => Events::V1TopupCreatedEvent,
        Events::V1TopupFailedEvent.lookup_type => Events::V1TopupFailedEvent,
        Events::V1TopupReversedEvent.lookup_type => Events::V1TopupReversedEvent,
        Events::V1TopupSucceededEvent.lookup_type => Events::V1TopupSucceededEvent,
        Events::V1TransferCreatedEvent.lookup_type => Events::V1TransferCreatedEvent,
        Events::V1TransferReversedEvent.lookup_type => Events::V1TransferReversedEvent,
        Events::V1TransferUpdatedEvent.lookup_type => Events::V1TransferUpdatedEvent,
        Events::V1TreasuryReceivedDebitFailedEvent.lookup_type =>
        Events::V1TreasuryReceivedDebitFailedEvent,
        Events::V1TreasuryReceivedDebitSucceededEvent.lookup_type =>
        Events::V1TreasuryReceivedDebitSucceededEvent,
        Events::V2BillingContractActivatedEvent.lookup_type => Events::V2BillingContractActivatedEvent,
        Events::V2BillingContractCanceledEvent.lookup_type => Events::V2BillingContractCanceledEvent,
        Events::V2BillingContractCollectionBlockedEvent.lookup_type =>
        Events::V2BillingContractCollectionBlockedEvent,
        Events::V2BillingContractCollectionCurrentEvent.lookup_type =>
        Events::V2BillingContractCollectionCurrentEvent,
        Events::V2BillingContractCollectionPastDueEvent.lookup_type =>
        Events::V2BillingContractCollectionPastDueEvent,
        Events::V2BillingContractCollectionUnpaidEvent.lookup_type =>
        Events::V2BillingContractCollectionUnpaidEvent,
        Events::V2BillingContractCreatedEvent.lookup_type => Events::V2BillingContractCreatedEvent,
        Events::V2BillingContractEndedEvent.lookup_type => Events::V2BillingContractEndedEvent,
        Events::V2BillingContractTermCreatedEvent.lookup_type => Events::V2BillingContractTermCreatedEvent,
        Events::V2BillingContractTermDeletedEvent.lookup_type => Events::V2BillingContractTermDeletedEvent,
        Events::V2BillingContractTermPricingOverrideEndedEvent.lookup_type =>
        Events::V2BillingContractTermPricingOverrideEndedEvent,
        Events::V2BillingContractTermPricingOverrideStartedEvent.lookup_type =>
        Events::V2BillingContractTermPricingOverrideStartedEvent,
        Events::V2BillingContractTermRecurringPriceEndedEvent.lookup_type =>
        Events::V2BillingContractTermRecurringPriceEndedEvent,
        Events::V2BillingContractTermRecurringPriceStartedEvent.lookup_type =>
        Events::V2BillingContractTermRecurringPriceStartedEvent,
        Events::V2BillingContractTermScheduledFeeServicePeriodEndedEvent.lookup_type =>
        Events::V2BillingContractTermScheduledFeeServicePeriodEndedEvent,
        Events::V2BillingContractTermScheduledFeeServicePeriodStartedEvent.lookup_type =>
        Events::V2BillingContractTermScheduledFeeServicePeriodStartedEvent,
        Events::V2BillingContractTermUpdatedEvent.lookup_type => Events::V2BillingContractTermUpdatedEvent,
        Events::V2BillingContractUpdatedEvent.lookup_type => Events::V2BillingContractUpdatedEvent,
        Events::V2BillingLicenseFeeCreatedEvent.lookup_type => Events::V2BillingLicenseFeeCreatedEvent,
        Events::V2BillingLicenseFeeUpdatedEvent.lookup_type => Events::V2BillingLicenseFeeUpdatedEvent,
        Events::V2BillingLicenseFeeVersionCreatedEvent.lookup_type =>
        Events::V2BillingLicenseFeeVersionCreatedEvent,
        Events::V2BillingLicensedItemCreatedEvent.lookup_type => Events::V2BillingLicensedItemCreatedEvent,
        Events::V2BillingLicensedItemUpdatedEvent.lookup_type => Events::V2BillingLicensedItemUpdatedEvent,
        Events::V2BillingMeteredItemCreatedEvent.lookup_type => Events::V2BillingMeteredItemCreatedEvent,
        Events::V2BillingMeteredItemUpdatedEvent.lookup_type => Events::V2BillingMeteredItemUpdatedEvent,
        Events::V2BillingPricingPlanComponentCreatedEvent.lookup_type =>
        Events::V2BillingPricingPlanComponentCreatedEvent,
        Events::V2BillingPricingPlanComponentUpdatedEvent.lookup_type =>
        Events::V2BillingPricingPlanComponentUpdatedEvent,
        Events::V2BillingPricingPlanCreatedEvent.lookup_type => Events::V2BillingPricingPlanCreatedEvent,
        Events::V2BillingPricingPlanSubscriptionCollectionAwaitingCustomerActionEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionAwaitingCustomerActionEvent,
        Events::V2BillingPricingPlanSubscriptionCollectionCurrentEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionCurrentEvent,
        Events::V2BillingPricingPlanSubscriptionCollectionPastDueEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionPastDueEvent,
        Events::V2BillingPricingPlanSubscriptionCollectionPausedEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionPausedEvent,
        Events::V2BillingPricingPlanSubscriptionCollectionUnpaidEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionUnpaidEvent,
        Events::V2BillingPricingPlanSubscriptionServicingActivatedEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingActivatedEvent,
        Events::V2BillingPricingPlanSubscriptionServicingCanceledEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingCanceledEvent,
        Events::V2BillingPricingPlanSubscriptionServicingPausedEvent.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingPausedEvent,
        Events::V2BillingPricingPlanUpdatedEvent.lookup_type => Events::V2BillingPricingPlanUpdatedEvent,
        Events::V2BillingPricingPlanVersionCreatedEvent.lookup_type =>
        Events::V2BillingPricingPlanVersionCreatedEvent,
        Events::V2BillingRateCardCreatedEvent.lookup_type => Events::V2BillingRateCardCreatedEvent,
        Events::V2BillingRateCardCustomPricingUnitOverageRateCreatedEvent.lookup_type =>
        Events::V2BillingRateCardCustomPricingUnitOverageRateCreatedEvent,
        Events::V2BillingRateCardRateCreatedEvent.lookup_type => Events::V2BillingRateCardRateCreatedEvent,
        Events::V2BillingRateCardSubscriptionActivatedEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionActivatedEvent,
        Events::V2BillingRateCardSubscriptionCanceledEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCanceledEvent,
        Events::V2BillingRateCardSubscriptionCollectionAwaitingCustomerActionEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionAwaitingCustomerActionEvent,
        Events::V2BillingRateCardSubscriptionCollectionCurrentEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionCurrentEvent,
        Events::V2BillingRateCardSubscriptionCollectionPastDueEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionPastDueEvent,
        Events::V2BillingRateCardSubscriptionCollectionPausedEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionPausedEvent,
        Events::V2BillingRateCardSubscriptionCollectionUnpaidEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionUnpaidEvent,
        Events::V2BillingRateCardSubscriptionServicingActivatedEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingActivatedEvent,
        Events::V2BillingRateCardSubscriptionServicingCanceledEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingCanceledEvent,
        Events::V2BillingRateCardSubscriptionServicingPausedEvent.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingPausedEvent,
        Events::V2BillingRateCardUpdatedEvent.lookup_type => Events::V2BillingRateCardUpdatedEvent,
        Events::V2BillingRateCardVersionCreatedEvent.lookup_type =>
        Events::V2BillingRateCardVersionCreatedEvent,
        Events::V2CommerceProductCatalogImportsFailedEvent.lookup_type =>
        Events::V2CommerceProductCatalogImportsFailedEvent,
        Events::V2CommerceProductCatalogImportsProcessingEvent.lookup_type =>
        Events::V2CommerceProductCatalogImportsProcessingEvent,
        Events::V2CommerceProductCatalogImportsSucceededEvent.lookup_type =>
        Events::V2CommerceProductCatalogImportsSucceededEvent,
        Events::V2CommerceProductCatalogImportsSucceededWithErrorsEvent.lookup_type =>
        Events::V2CommerceProductCatalogImportsSucceededWithErrorsEvent,
        Events::V2CoreAccountClosedEvent.lookup_type => Events::V2CoreAccountClosedEvent,
        Events::V2CoreAccountConnectedEvent.lookup_type => Events::V2CoreAccountConnectedEvent,
        Events::V2CoreAccountCreatedEvent.lookup_type => Events::V2CoreAccountCreatedEvent,
        Events::V2CoreAccountDisconnectedEvent.lookup_type => Events::V2CoreAccountDisconnectedEvent,
        Events::V2CoreAccountIncludingConfigurationCardCreatorCapabilityStatusUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCardCreatorCapabilityStatusUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationCardCreatorUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCardCreatorUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationCustomerUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCustomerUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationMerchantUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMerchantUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationMoneyManagerCapabilityStatusUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMoneyManagerCapabilityStatusUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationMoneyManagerUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMoneyManagerUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEvent,
        Events::V2CoreAccountIncludingConfigurationRecipientUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationRecipientUpdatedEvent,
        Events::V2CoreAccountIncludingDefaultsUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingDefaultsUpdatedEvent,
        Events::V2CoreAccountIncludingFutureRequirementsUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingFutureRequirementsUpdatedEvent,
        Events::V2CoreAccountIncludingIdentityUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingIdentityUpdatedEvent,
        Events::V2CoreAccountIncludingRequirementsUpdatedEvent.lookup_type =>
        Events::V2CoreAccountIncludingRequirementsUpdatedEvent,
        Events::V2CoreAccountLinkReturnedEvent.lookup_type => Events::V2CoreAccountLinkReturnedEvent,
        Events::V2CoreAccountMergeCreatedEvent.lookup_type => Events::V2CoreAccountMergeCreatedEvent,
        Events::V2CoreAccountMergeFailedEvent.lookup_type => Events::V2CoreAccountMergeFailedEvent,
        Events::V2CoreAccountMergePendingEvent.lookup_type => Events::V2CoreAccountMergePendingEvent,
        Events::V2CoreAccountMergeRevertedEvent.lookup_type => Events::V2CoreAccountMergeRevertedEvent,
        Events::V2CoreAccountMergeSucceededEvent.lookup_type => Events::V2CoreAccountMergeSucceededEvent,
        Events::V2CoreAccountMergeUpdatedEvent.lookup_type => Events::V2CoreAccountMergeUpdatedEvent,
        Events::V2CoreAccountPersonCreatedEvent.lookup_type => Events::V2CoreAccountPersonCreatedEvent,
        Events::V2CoreAccountPersonDeletedEvent.lookup_type => Events::V2CoreAccountPersonDeletedEvent,
        Events::V2CoreAccountPersonUpdatedEvent.lookup_type => Events::V2CoreAccountPersonUpdatedEvent,
        Events::V2CoreAccountSignalsFraudulentWebsiteReadyEvent.lookup_type =>
        Events::V2CoreAccountSignalsFraudulentWebsiteReadyEvent,
        Events::V2CoreAccountUpdatedEvent.lookup_type => Events::V2CoreAccountUpdatedEvent,
        Events::V2CoreApprovalRequestApprovedEvent.lookup_type =>
        Events::V2CoreApprovalRequestApprovedEvent,
        Events::V2CoreApprovalRequestCanceledEvent.lookup_type =>
        Events::V2CoreApprovalRequestCanceledEvent,
        Events::V2CoreApprovalRequestCreatedEvent.lookup_type => Events::V2CoreApprovalRequestCreatedEvent,
        Events::V2CoreApprovalRequestExpiredEvent.lookup_type => Events::V2CoreApprovalRequestExpiredEvent,
        Events::V2CoreApprovalRequestFailedEvent.lookup_type => Events::V2CoreApprovalRequestFailedEvent,
        Events::V2CoreApprovalRequestRejectedEvent.lookup_type =>
        Events::V2CoreApprovalRequestRejectedEvent,
        Events::V2CoreApprovalRequestSucceededEvent.lookup_type =>
        Events::V2CoreApprovalRequestSucceededEvent,
        Events::V2CoreBatchJobBatchFailedEvent.lookup_type => Events::V2CoreBatchJobBatchFailedEvent,
        Events::V2CoreBatchJobCanceledEvent.lookup_type => Events::V2CoreBatchJobCanceledEvent,
        Events::V2CoreBatchJobCompletedEvent.lookup_type => Events::V2CoreBatchJobCompletedEvent,
        Events::V2CoreBatchJobCreatedEvent.lookup_type => Events::V2CoreBatchJobCreatedEvent,
        Events::V2CoreBatchJobReadyForUploadEvent.lookup_type => Events::V2CoreBatchJobReadyForUploadEvent,
        Events::V2CoreBatchJobTimeoutEvent.lookup_type => Events::V2CoreBatchJobTimeoutEvent,
        Events::V2CoreBatchJobUpdatedEvent.lookup_type => Events::V2CoreBatchJobUpdatedEvent,
        Events::V2CoreBatchJobUploadTimeoutEvent.lookup_type => Events::V2CoreBatchJobUploadTimeoutEvent,
        Events::V2CoreBatchJobValidatingEvent.lookup_type => Events::V2CoreBatchJobValidatingEvent,
        Events::V2CoreBatchJobValidationFailedEvent.lookup_type =>
        Events::V2CoreBatchJobValidationFailedEvent,
        Events::V2CoreClaimableSandboxClaimedEvent.lookup_type =>
        Events::V2CoreClaimableSandboxClaimedEvent,
        Events::V2CoreClaimableSandboxCreatedEvent.lookup_type =>
        Events::V2CoreClaimableSandboxCreatedEvent,
        Events::V2CoreClaimableSandboxExpiredEvent.lookup_type =>
        Events::V2CoreClaimableSandboxExpiredEvent,
        Events::V2CoreClaimableSandboxExpiringEvent.lookup_type =>
        Events::V2CoreClaimableSandboxExpiringEvent,
        Events::V2CoreClaimableSandboxUpdatedEvent.lookup_type =>
        Events::V2CoreClaimableSandboxUpdatedEvent,
        Events::V2CoreEventDestinationPingEvent.lookup_type => Events::V2CoreEventDestinationPingEvent,
        Events::V2CoreHealthApiErrorFiringEvent.lookup_type => Events::V2CoreHealthApiErrorFiringEvent,
        Events::V2CoreHealthApiErrorResolvedEvent.lookup_type => Events::V2CoreHealthApiErrorResolvedEvent,
        Events::V2CoreHealthApiLatencyFiringEvent.lookup_type => Events::V2CoreHealthApiLatencyFiringEvent,
        Events::V2CoreHealthApiLatencyResolvedEvent.lookup_type =>
        Events::V2CoreHealthApiLatencyResolvedEvent,
        Events::V2CoreHealthAuthorizationRateDropFiringEvent.lookup_type =>
        Events::V2CoreHealthAuthorizationRateDropFiringEvent,
        Events::V2CoreHealthAuthorizationRateDropResolvedEvent.lookup_type =>
        Events::V2CoreHealthAuthorizationRateDropResolvedEvent,
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedFiringEvent.lookup_type =>
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedFiringEvent,
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedResolvedEvent.lookup_type =>
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedResolvedEvent,
        Events::V2CoreHealthElementsErrorFiringEvent.lookup_type =>
        Events::V2CoreHealthElementsErrorFiringEvent,
        Events::V2CoreHealthElementsErrorResolvedEvent.lookup_type =>
        Events::V2CoreHealthElementsErrorResolvedEvent,
        Events::V2CoreHealthEventGenerationFailureResolvedEvent.lookup_type =>
        Events::V2CoreHealthEventGenerationFailureResolvedEvent,
        Events::V2CoreHealthFraudRateIncreasedEvent.lookup_type =>
        Events::V2CoreHealthFraudRateIncreasedEvent,
        Events::V2CoreHealthInvoiceCountDroppedFiringEvent.lookup_type =>
        Events::V2CoreHealthInvoiceCountDroppedFiringEvent,
        Events::V2CoreHealthInvoiceCountDroppedResolvedEvent.lookup_type =>
        Events::V2CoreHealthInvoiceCountDroppedResolvedEvent,
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsFiringEvent.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsFiringEvent,
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsResolvedEvent.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsResolvedEvent,
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutFiringEvent.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutFiringEvent,
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutResolvedEvent.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutResolvedEvent,
        Events::V2CoreHealthMeterEventSummariesDelayedFiringEvent.lookup_type =>
        Events::V2CoreHealthMeterEventSummariesDelayedFiringEvent,
        Events::V2CoreHealthMeterEventSummariesDelayedResolvedEvent.lookup_type =>
        Events::V2CoreHealthMeterEventSummariesDelayedResolvedEvent,
        Events::V2CoreHealthMetronomeNotificationLatencyFiringEvent.lookup_type =>
        Events::V2CoreHealthMetronomeNotificationLatencyFiringEvent,
        Events::V2CoreHealthMetronomeNotificationLatencyResolvedEvent.lookup_type =>
        Events::V2CoreHealthMetronomeNotificationLatencyResolvedEvent,
        Events::V2CoreHealthPaymentMethodErrorFiringEvent.lookup_type =>
        Events::V2CoreHealthPaymentMethodErrorFiringEvent,
        Events::V2CoreHealthPaymentMethodErrorResolvedEvent.lookup_type =>
        Events::V2CoreHealthPaymentMethodErrorResolvedEvent,
        Events::V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEvent.lookup_type =>
        Events::V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEvent,
        Events::V2CoreHealthPaymentMethodMaintenanceWindowScheduledEvent.lookup_type =>
        Events::V2CoreHealthPaymentMethodMaintenanceWindowScheduledEvent,
        Events::V2CoreHealthSepaDebitDelayedFiringEvent.lookup_type =>
        Events::V2CoreHealthSepaDebitDelayedFiringEvent,
        Events::V2CoreHealthSepaDebitDelayedResolvedEvent.lookup_type =>
        Events::V2CoreHealthSepaDebitDelayedResolvedEvent,
        Events::V2CoreHealthTrafficVolumeDropFiringEvent.lookup_type =>
        Events::V2CoreHealthTrafficVolumeDropFiringEvent,
        Events::V2CoreHealthTrafficVolumeDropResolvedEvent.lookup_type =>
        Events::V2CoreHealthTrafficVolumeDropResolvedEvent,
        Events::V2CoreHealthWebhookLatencyFiringEvent.lookup_type =>
        Events::V2CoreHealthWebhookLatencyFiringEvent,
        Events::V2CoreHealthWebhookLatencyResolvedEvent.lookup_type =>
        Events::V2CoreHealthWebhookLatencyResolvedEvent,
        Events::V2CoreVaultNetworkTokenActivatedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenActivatedEvent,
        Events::V2CoreVaultNetworkTokenAuthorizationRequirementsChangedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenAuthorizationRequirementsChangedEvent,
        Events::V2CoreVaultNetworkTokenDeactivatedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenDeactivatedEvent,
        Events::V2CoreVaultNetworkTokenDetailsUpdatedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenDetailsUpdatedEvent,
        Events::V2CoreVaultNetworkTokenSuspendedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenSuspendedEvent,
        Events::V2CoreVaultNetworkTokenUnderlyingCardUpdatedEvent.lookup_type =>
        Events::V2CoreVaultNetworkTokenUnderlyingCardUpdatedEvent,
        Events::V2CoreVaultOutboundRouteCreatedEvent.lookup_type =>
        Events::V2CoreVaultOutboundRouteCreatedEvent,
        Events::V2CoreVaultOutboundRouteDeletedEvent.lookup_type =>
        Events::V2CoreVaultOutboundRouteDeletedEvent,
        Events::V2CoreVaultOutboundRouteUpdatedEvent.lookup_type =>
        Events::V2CoreVaultOutboundRouteUpdatedEvent,
        Events::V2DataQueryRunCreatedEvent.lookup_type => Events::V2DataQueryRunCreatedEvent,
        Events::V2DataQueryRunFailedEvent.lookup_type => Events::V2DataQueryRunFailedEvent,
        Events::V2DataQueryRunSucceededEvent.lookup_type => Events::V2DataQueryRunSucceededEvent,
        Events::V2DataQueryRunUpdatedEvent.lookup_type => Events::V2DataQueryRunUpdatedEvent,
        Events::V2DataReportRunCreatedEvent.lookup_type => Events::V2DataReportRunCreatedEvent,
        Events::V2DataReportRunFailedEvent.lookup_type => Events::V2DataReportRunFailedEvent,
        Events::V2DataReportRunSucceededEvent.lookup_type => Events::V2DataReportRunSucceededEvent,
        Events::V2DataReportRunUpdatedEvent.lookup_type => Events::V2DataReportRunUpdatedEvent,
        Events::V2DataReportingQueryRunCreatedEvent.lookup_type =>
        Events::V2DataReportingQueryRunCreatedEvent,
        Events::V2DataReportingQueryRunFailedEvent.lookup_type =>
        Events::V2DataReportingQueryRunFailedEvent,
        Events::V2DataReportingQueryRunSucceededEvent.lookup_type =>
        Events::V2DataReportingQueryRunSucceededEvent,
        Events::V2DataReportingQueryRunUpdatedEvent.lookup_type =>
        Events::V2DataReportingQueryRunUpdatedEvent,
        Events::V2ExtendExtensionRunFailedEvent.lookup_type => Events::V2ExtendExtensionRunFailedEvent,
        Events::V2ExtendObjectDefinitionCreatedEvent.lookup_type =>
        Events::V2ExtendObjectDefinitionCreatedEvent,
        Events::V2ExtendObjectDefinitionVersionCreatedEvent.lookup_type =>
        Events::V2ExtendObjectDefinitionVersionCreatedEvent,
        Events::V2ExtendWorkflowRunFailedEvent.lookup_type => Events::V2ExtendWorkflowRunFailedEvent,
        Events::V2ExtendWorkflowRunStartedEvent.lookup_type => Events::V2ExtendWorkflowRunStartedEvent,
        Events::V2ExtendWorkflowRunSucceededEvent.lookup_type => Events::V2ExtendWorkflowRunSucceededEvent,
        Events::V2IamApiKeyCreatedEvent.lookup_type => Events::V2IamApiKeyCreatedEvent,
        Events::V2IamApiKeyDefaultSecretRevealedEvent.lookup_type =>
        Events::V2IamApiKeyDefaultSecretRevealedEvent,
        Events::V2IamApiKeyExpiredEvent.lookup_type => Events::V2IamApiKeyExpiredEvent,
        Events::V2IamApiKeyPermissionsUpdatedEvent.lookup_type =>
        Events::V2IamApiKeyPermissionsUpdatedEvent,
        Events::V2IamApiKeyRotatedEvent.lookup_type => Events::V2IamApiKeyRotatedEvent,
        Events::V2IamApiKeyUpdatedEvent.lookup_type => Events::V2IamApiKeyUpdatedEvent,
        Events::V2IamStripeAccessGrantApprovedEvent.lookup_type =>
        Events::V2IamStripeAccessGrantApprovedEvent,
        Events::V2IamStripeAccessGrantCanceledEvent.lookup_type =>
        Events::V2IamStripeAccessGrantCanceledEvent,
        Events::V2IamStripeAccessGrantDeniedEvent.lookup_type => Events::V2IamStripeAccessGrantDeniedEvent,
        Events::V2IamStripeAccessGrantRemovedEvent.lookup_type =>
        Events::V2IamStripeAccessGrantRemovedEvent,
        Events::V2IamStripeAccessGrantRequestedEvent.lookup_type =>
        Events::V2IamStripeAccessGrantRequestedEvent,
        Events::V2IamStripeAccessGrantUpdatedEvent.lookup_type =>
        Events::V2IamStripeAccessGrantUpdatedEvent,
        Events::V2MoneyManagementAdjustmentCreatedEvent.lookup_type =>
        Events::V2MoneyManagementAdjustmentCreatedEvent,
        Events::V2MoneyManagementDebitDisputeFailedEvent.lookup_type =>
        Events::V2MoneyManagementDebitDisputeFailedEvent,
        Events::V2MoneyManagementDebitDisputeSubmittedEvent.lookup_type =>
        Events::V2MoneyManagementDebitDisputeSubmittedEvent,
        Events::V2MoneyManagementDebitDisputeSucceededEvent.lookup_type =>
        Events::V2MoneyManagementDebitDisputeSucceededEvent,
        Events::V2MoneyManagementDisputeAdjustmentCreatedEvent.lookup_type =>
        Events::V2MoneyManagementDisputeAdjustmentCreatedEvent,
        Events::V2MoneyManagementDisputeCreatedEvent.lookup_type =>
        Events::V2MoneyManagementDisputeCreatedEvent,
        Events::V2MoneyManagementDisputeLostEvent.lookup_type => Events::V2MoneyManagementDisputeLostEvent,
        Events::V2MoneyManagementDisputeUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementDisputeUpdatedEvent,
        Events::V2MoneyManagementDisputeWonEvent.lookup_type => Events::V2MoneyManagementDisputeWonEvent,
        Events::V2MoneyManagementEarnedCreditSucceededEvent.lookup_type =>
        Events::V2MoneyManagementEarnedCreditSucceededEvent,
        Events::V2MoneyManagementFinancialAccountCreatedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountCreatedEvent,
        Events::V2MoneyManagementFinancialAccountStatementCreatedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountStatementCreatedEvent,
        Events::V2MoneyManagementFinancialAccountStatementRestatedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountStatementRestatedEvent,
        Events::V2MoneyManagementFinancialAccountUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountUpdatedEvent,
        Events::V2MoneyManagementFinancialAccountWalletExportCompletedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportCompletedEvent,
        Events::V2MoneyManagementFinancialAccountWalletExportPendingEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportPendingEvent,
        Events::V2MoneyManagementFinancialAccountWalletExportReadyEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportReadyEvent,
        Events::V2MoneyManagementFinancialAddressActivatedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAddressActivatedEvent,
        Events::V2MoneyManagementFinancialAddressFailedEvent.lookup_type =>
        Events::V2MoneyManagementFinancialAddressFailedEvent,
        Events::V2MoneyManagementFundingIntentCanceledEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentCanceledEvent,
        Events::V2MoneyManagementFundingIntentCreatedEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentCreatedEvent,
        Events::V2MoneyManagementFundingIntentProcessingEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentProcessingEvent,
        Events::V2MoneyManagementFundingIntentRequiresActionEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentRequiresActionEvent,
        Events::V2MoneyManagementFundingIntentRequiresConfirmationEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentRequiresConfirmationEvent,
        Events::V2MoneyManagementFundingIntentSucceededEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentSucceededEvent,
        Events::V2MoneyManagementFundingIntentUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentUpdatedEvent,
        Events::V2MoneyManagementFundingIntentValidatingEvent.lookup_type =>
        Events::V2MoneyManagementFundingIntentValidatingEvent,
        Events::V2MoneyManagementInboundFundingAvailableEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingAvailableEvent,
        Events::V2MoneyManagementInboundFundingCheckFailedEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckFailedEvent,
        Events::V2MoneyManagementInboundFundingCheckProcessingEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckProcessingEvent,
        Events::V2MoneyManagementInboundFundingCheckQueuedEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckQueuedEvent,
        Events::V2MoneyManagementInboundFundingCheckReturnedEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckReturnedEvent,
        Events::V2MoneyManagementInboundFundingCheckSucceededEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckSucceededEvent,
        Events::V2MoneyManagementInboundFundingCreatedEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingCreatedEvent,
        Events::V2MoneyManagementInboundFundingUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementInboundFundingUpdatedEvent,
        Events::V2MoneyManagementInboundTransferAvailableEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferAvailableEvent,
        Events::V2MoneyManagementInboundTransferBankDebitFailedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitFailedEvent,
        Events::V2MoneyManagementInboundTransferBankDebitProcessingEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitProcessingEvent,
        Events::V2MoneyManagementInboundTransferBankDebitQueuedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitQueuedEvent,
        Events::V2MoneyManagementInboundTransferBankDebitReturnedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitReturnedEvent,
        Events::V2MoneyManagementInboundTransferBankDebitSucceededEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitSucceededEvent,
        Events::V2MoneyManagementInboundTransferMandateActivatedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateActivatedEvent,
        Events::V2MoneyManagementInboundTransferMandateCreatedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateCreatedEvent,
        Events::V2MoneyManagementInboundTransferMandateExpiredEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateExpiredEvent,
        Events::V2MoneyManagementInboundTransferMandateRefusedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateRefusedEvent,
        Events::V2MoneyManagementInboundTransferMandateRevokedEvent.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateRevokedEvent,
        Events::V2MoneyManagementOutboundPaymentCanceledEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentCanceledEvent,
        Events::V2MoneyManagementOutboundPaymentCreatedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentCreatedEvent,
        Events::V2MoneyManagementOutboundPaymentFailedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentFailedEvent,
        Events::V2MoneyManagementOutboundPaymentPostedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentPostedEvent,
        Events::V2MoneyManagementOutboundPaymentReturnedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentReturnedEvent,
        Events::V2MoneyManagementOutboundPaymentUnderReviewEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentUnderReviewEvent,
        Events::V2MoneyManagementOutboundPaymentUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentUpdatedEvent,
        Events::V2MoneyManagementOutboundTransferCanceledEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferCanceledEvent,
        Events::V2MoneyManagementOutboundTransferCreatedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferCreatedEvent,
        Events::V2MoneyManagementOutboundTransferFailedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferFailedEvent,
        Events::V2MoneyManagementOutboundTransferPostedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferPostedEvent,
        Events::V2MoneyManagementOutboundTransferReturnedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferReturnedEvent,
        Events::V2MoneyManagementOutboundTransferUnderReviewEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferUnderReviewEvent,
        Events::V2MoneyManagementOutboundTransferUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementOutboundTransferUpdatedEvent,
        Events::V2MoneyManagementPayoutIntentCanceledEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentCanceledEvent,
        Events::V2MoneyManagementPayoutIntentCreatedEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentCreatedEvent,
        Events::V2MoneyManagementPayoutIntentPendingEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentPendingEvent,
        Events::V2MoneyManagementPayoutIntentPostedEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentPostedEvent,
        Events::V2MoneyManagementPayoutIntentProcessingEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentProcessingEvent,
        Events::V2MoneyManagementPayoutIntentRequiresActionEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentRequiresActionEvent,
        Events::V2MoneyManagementPayoutIntentUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementPayoutIntentUpdatedEvent,
        Events::V2MoneyManagementPayoutMethodCreatedEvent.lookup_type =>
        Events::V2MoneyManagementPayoutMethodCreatedEvent,
        Events::V2MoneyManagementPayoutMethodUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementPayoutMethodUpdatedEvent,
        Events::V2MoneyManagementReceivedCreditAvailableEvent.lookup_type =>
        Events::V2MoneyManagementReceivedCreditAvailableEvent,
        Events::V2MoneyManagementReceivedCreditFailedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedCreditFailedEvent,
        Events::V2MoneyManagementReceivedCreditReturnedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedCreditReturnedEvent,
        Events::V2MoneyManagementReceivedCreditSucceededEvent.lookup_type =>
        Events::V2MoneyManagementReceivedCreditSucceededEvent,
        Events::V2MoneyManagementReceivedDebitCanceledEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitCanceledEvent,
        Events::V2MoneyManagementReceivedDebitCreatedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitCreatedEvent,
        Events::V2MoneyManagementReceivedDebitFailedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitFailedEvent,
        Events::V2MoneyManagementReceivedDebitMandateCanceledEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateCanceledEvent,
        Events::V2MoneyManagementReceivedDebitMandateCreatedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateCreatedEvent,
        Events::V2MoneyManagementReceivedDebitMandateExpiredEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateExpiredEvent,
        Events::V2MoneyManagementReceivedDebitMandatePendingCancellationEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandatePendingCancellationEvent,
        Events::V2MoneyManagementReceivedDebitMandateUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateUpdatedEvent,
        Events::V2MoneyManagementReceivedDebitPendingEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitPendingEvent,
        Events::V2MoneyManagementReceivedDebitScheduledEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitScheduledEvent,
        Events::V2MoneyManagementReceivedDebitSucceededEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitSucceededEvent,
        Events::V2MoneyManagementReceivedDebitUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementReceivedDebitUpdatedEvent,
        Events::V2MoneyManagementRecipientVerificationCreatedEvent.lookup_type =>
        Events::V2MoneyManagementRecipientVerificationCreatedEvent,
        Events::V2MoneyManagementRecipientVerificationUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementRecipientVerificationUpdatedEvent,
        Events::V2MoneyManagementRewardProgramRewardEarnedEvent.lookup_type =>
        Events::V2MoneyManagementRewardProgramRewardEarnedEvent,
        Events::V2MoneyManagementRewardProgramRewardReversedEvent.lookup_type =>
        Events::V2MoneyManagementRewardProgramRewardReversedEvent,
        Events::V2MoneyManagementSpendingMandateCanceledEvent.lookup_type =>
        Events::V2MoneyManagementSpendingMandateCanceledEvent,
        Events::V2MoneyManagementSpendingMandateCreatedEvent.lookup_type =>
        Events::V2MoneyManagementSpendingMandateCreatedEvent,
        Events::V2MoneyManagementSpendingMandateExpiredEvent.lookup_type =>
        Events::V2MoneyManagementSpendingMandateExpiredEvent,
        Events::V2MoneyManagementSpendingMandatePendingCancellationEvent.lookup_type =>
        Events::V2MoneyManagementSpendingMandatePendingCancellationEvent,
        Events::V2MoneyManagementSpendingMandateUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementSpendingMandateUpdatedEvent,
        Events::V2MoneyManagementTransactionCreatedEvent.lookup_type =>
        Events::V2MoneyManagementTransactionCreatedEvent,
        Events::V2MoneyManagementTransactionUpdatedEvent.lookup_type =>
        Events::V2MoneyManagementTransactionUpdatedEvent,
        Events::V2OrchestratedCommerceAgreementConfirmedEvent.lookup_type =>
        Events::V2OrchestratedCommerceAgreementConfirmedEvent,
        Events::V2OrchestratedCommerceAgreementCreatedEvent.lookup_type =>
        Events::V2OrchestratedCommerceAgreementCreatedEvent,
        Events::V2OrchestratedCommerceAgreementPartiallyConfirmedEvent.lookup_type =>
        Events::V2OrchestratedCommerceAgreementPartiallyConfirmedEvent,
        Events::V2OrchestratedCommerceAgreementTerminatedEvent.lookup_type =>
        Events::V2OrchestratedCommerceAgreementTerminatedEvent,
        Events::V2PaymentsOffSessionPaymentAttemptFailedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentAttemptFailedEvent,
        Events::V2PaymentsOffSessionPaymentAttemptStartedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentAttemptStartedEvent,
        Events::V2PaymentsOffSessionPaymentCanceledEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentCanceledEvent,
        Events::V2PaymentsOffSessionPaymentCreatedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentCreatedEvent,
        Events::V2PaymentsOffSessionPaymentFailedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentFailedEvent,
        Events::V2PaymentsOffSessionPaymentPausedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentPausedEvent,
        Events::V2PaymentsOffSessionPaymentResumedEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentResumedEvent,
        Events::V2PaymentsOffSessionPaymentSucceededEvent.lookup_type =>
        Events::V2PaymentsOffSessionPaymentSucceededEvent,
        Events::V2PaymentsSettlementAllocationIntentCanceledEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentCanceledEvent,
        Events::V2PaymentsSettlementAllocationIntentCreatedEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentCreatedEvent,
        Events::V2PaymentsSettlementAllocationIntentErroredEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentErroredEvent,
        Events::V2PaymentsSettlementAllocationIntentFundsNotReceivedEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentFundsNotReceivedEvent,
        Events::V2PaymentsSettlementAllocationIntentMatchedEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentMatchedEvent,
        Events::V2PaymentsSettlementAllocationIntentNotFoundEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentNotFoundEvent,
        Events::V2PaymentsSettlementAllocationIntentSettledEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSettledEvent,
        Events::V2PaymentsSettlementAllocationIntentSplitCanceledEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitCanceledEvent,
        Events::V2PaymentsSettlementAllocationIntentSplitCreatedEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitCreatedEvent,
        Events::V2PaymentsSettlementAllocationIntentSplitSettledEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitSettledEvent,
        Events::V2PaymentsSettlementAllocationIntentSubmittedEvent.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSubmittedEvent,
        Events::V2ReportingReportRunCreatedEvent.lookup_type => Events::V2ReportingReportRunCreatedEvent,
        Events::V2ReportingReportRunFailedEvent.lookup_type => Events::V2ReportingReportRunFailedEvent,
        Events::V2ReportingReportRunSucceededEvent.lookup_type =>
        Events::V2ReportingReportRunSucceededEvent,
        Events::V2ReportingReportRunUpdatedEvent.lookup_type => Events::V2ReportingReportRunUpdatedEvent,
        Events::V2RiskEvaluationOutcomeDelinquencyReadyEvent.lookup_type =>
        Events::V2RiskEvaluationOutcomeDelinquencyReadyEvent,
        Events::V2SignalsAccountEvaluationCompleteEvent.lookup_type =>
        Events::V2SignalsAccountEvaluationCompleteEvent,
        Events::V2SignalsAccountSignalCustomerRiskReadyEvent.lookup_type =>
        Events::V2SignalsAccountSignalCustomerRiskReadyEvent,
        Events::V2SignalsAccountSignalFraudulentMerchantReadyEvent.lookup_type =>
        Events::V2SignalsAccountSignalFraudulentMerchantReadyEvent,
        Events::V2SignalsAccountSignalFraudulentWebsiteReadyEvent.lookup_type =>
        Events::V2SignalsAccountSignalFraudulentWebsiteReadyEvent,
        Events::V2SignalsAccountSignalMerchantDelinquencyReadyEvent.lookup_type =>
        Events::V2SignalsAccountSignalMerchantDelinquencyReadyEvent,
        Events::V2SignalsAccountSignalPaymentDelinquencyExposureReadyEvent.lookup_type =>
        Events::V2SignalsAccountSignalPaymentDelinquencyExposureReadyEvent,
        Events::V2SignalsPaymentRetryEvaluationCanceledEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCanceledEvent,
        Events::V2SignalsPaymentRetryEvaluationCompletedEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCompletedEvent,
        Events::V2SignalsPaymentRetryEvaluationCreatedEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCreatedEvent,
        Events::V2SignalsPaymentRetryEvaluationExpiredEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationExpiredEvent,
        Events::V2SignalsPaymentRetryEvaluationUpdatedEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationUpdatedEvent,
        Events::V2SignalsPaymentRetryEvaluationsRetryRecommendedEvent.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationsRetryRecommendedEvent,
        # v2 event types: The end of the section generated from our OpenAPI spec
      }
    end

    def self.event_notification_types_to_classes
      {
        # event notification types: The beginning of the section generated from our OpenAPI spec
        Events::V1AccountApplicationAuthorizedEventNotification.lookup_type =>
        Events::V1AccountApplicationAuthorizedEventNotification,
        Events::V1AccountApplicationDeauthorizedEventNotification.lookup_type =>
        Events::V1AccountApplicationDeauthorizedEventNotification,
        Events::V1AccountBusinessTypeChangedEventNotification.lookup_type =>
        Events::V1AccountBusinessTypeChangedEventNotification,
        Events::V1AccountDetailsSubmittedEventNotification.lookup_type =>
        Events::V1AccountDetailsSubmittedEventNotification,
        Events::V1AccountExternalAccountCreatedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountCreatedEventNotification,
        Events::V1AccountExternalAccountDefaultForCurrencyChangedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountDefaultForCurrencyChangedEventNotification,
        Events::V1AccountExternalAccountDeletedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountDeletedEventNotification,
        Events::V1AccountExternalAccountErroredEventNotification.lookup_type =>
        Events::V1AccountExternalAccountErroredEventNotification,
        Events::V1AccountExternalAccountPayoutMethodAddedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountPayoutMethodAddedEventNotification,
        Events::V1AccountExternalAccountPayoutMethodRemovedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountPayoutMethodRemovedEventNotification,
        Events::V1AccountExternalAccountTokenizedAccountNumberDeactivatedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountTokenizedAccountNumberDeactivatedEventNotification,
        Events::V1AccountExternalAccountUpdatedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountUpdatedEventNotification,
        Events::V1AccountExternalAccountVerificationFailedEventNotification.lookup_type =>
        Events::V1AccountExternalAccountVerificationFailedEventNotification,
        Events::V1AccountRequirementsChangedEventNotification.lookup_type =>
        Events::V1AccountRequirementsChangedEventNotification,
        Events::V1AccountSignalsIncludingDelinquencyCreatedEventNotification.lookup_type =>
        Events::V1AccountSignalsIncludingDelinquencyCreatedEventNotification,
        Events::V1AccountTosAcceptanceChangedEventNotification.lookup_type =>
        Events::V1AccountTosAcceptanceChangedEventNotification,
        Events::V1AccountUpdatedEventNotification.lookup_type => Events::V1AccountUpdatedEventNotification,
        Events::V1ApplicationFeeCreatedEventNotification.lookup_type =>
        Events::V1ApplicationFeeCreatedEventNotification,
        Events::V1ApplicationFeeRefundUpdatedEventNotification.lookup_type =>
        Events::V1ApplicationFeeRefundUpdatedEventNotification,
        Events::V1ApplicationFeeRefundedEventNotification.lookup_type =>
        Events::V1ApplicationFeeRefundedEventNotification,
        Events::V1BalanceAvailableEventNotification.lookup_type =>
        Events::V1BalanceAvailableEventNotification,
        Events::V1BalanceSettingsUpdatedEventNotification.lookup_type =>
        Events::V1BalanceSettingsUpdatedEventNotification,
        Events::V1BillingAlertTriggeredEventNotification.lookup_type =>
        Events::V1BillingAlertTriggeredEventNotification,
        Events::V1BillingCreditBalanceTransactionCreatedEventNotification.lookup_type =>
        Events::V1BillingCreditBalanceTransactionCreatedEventNotification,
        Events::V1BillingCreditGrantCreatedEventNotification.lookup_type =>
        Events::V1BillingCreditGrantCreatedEventNotification,
        Events::V1BillingCreditGrantExpiresAtChangedEventNotification.lookup_type =>
        Events::V1BillingCreditGrantExpiresAtChangedEventNotification,
        Events::V1BillingCreditGrantUpdatedEventNotification.lookup_type =>
        Events::V1BillingCreditGrantUpdatedEventNotification,
        Events::V1BillingCreditGrantVoidedEventNotification.lookup_type =>
        Events::V1BillingCreditGrantVoidedEventNotification,
        Events::V1BillingMeterCreatedEventNotification.lookup_type =>
        Events::V1BillingMeterCreatedEventNotification,
        Events::V1BillingMeterDeactivatedEventNotification.lookup_type =>
        Events::V1BillingMeterDeactivatedEventNotification,
        Events::V1BillingMeterErrorReportTriggeredEventNotification.lookup_type =>
        Events::V1BillingMeterErrorReportTriggeredEventNotification,
        Events::V1BillingMeterNoMeterFoundEventNotification.lookup_type =>
        Events::V1BillingMeterNoMeterFoundEventNotification,
        Events::V1BillingMeterReactivatedEventNotification.lookup_type =>
        Events::V1BillingMeterReactivatedEventNotification,
        Events::V1BillingMeterUpdatedEventNotification.lookup_type =>
        Events::V1BillingMeterUpdatedEventNotification,
        Events::V1BillingPortalConfigurationCreatedEventNotification.lookup_type =>
        Events::V1BillingPortalConfigurationCreatedEventNotification,
        Events::V1BillingPortalConfigurationDeactivatedEventNotification.lookup_type =>
        Events::V1BillingPortalConfigurationDeactivatedEventNotification,
        Events::V1BillingPortalConfigurationFeaturesChangedEventNotification.lookup_type =>
        Events::V1BillingPortalConfigurationFeaturesChangedEventNotification,
        Events::V1BillingPortalConfigurationReactivatedEventNotification.lookup_type =>
        Events::V1BillingPortalConfigurationReactivatedEventNotification,
        Events::V1BillingPortalConfigurationUpdatedEventNotification.lookup_type =>
        Events::V1BillingPortalConfigurationUpdatedEventNotification,
        Events::V1BillingPortalSessionCreatedEventNotification.lookup_type =>
        Events::V1BillingPortalSessionCreatedEventNotification,
        Events::V1CapabilityActiveEventNotification.lookup_type =>
        Events::V1CapabilityActiveEventNotification,
        Events::V1CapabilityInactiveEventNotification.lookup_type =>
        Events::V1CapabilityInactiveEventNotification,
        Events::V1CapabilityRequirementsChangedEventNotification.lookup_type =>
        Events::V1CapabilityRequirementsChangedEventNotification,
        Events::V1CapabilityUnrequestedEventNotification.lookup_type =>
        Events::V1CapabilityUnrequestedEventNotification,
        Events::V1CapabilityUpdatedEventNotification.lookup_type =>
        Events::V1CapabilityUpdatedEventNotification,
        Events::V1CashBalanceFundsAvailableEventNotification.lookup_type =>
        Events::V1CashBalanceFundsAvailableEventNotification,
        Events::V1ChargeBalanceTransactionCreatedEventNotification.lookup_type =>
        Events::V1ChargeBalanceTransactionCreatedEventNotification,
        Events::V1ChargeCapturedEventNotification.lookup_type => Events::V1ChargeCapturedEventNotification,
        Events::V1ChargeDisputeAppealNeedsResponseEventNotification.lookup_type =>
        Events::V1ChargeDisputeAppealNeedsResponseEventNotification,
        Events::V1ChargeDisputeAppealUnderReviewEventNotification.lookup_type =>
        Events::V1ChargeDisputeAppealUnderReviewEventNotification,
        Events::V1ChargeDisputeClosedEventNotification.lookup_type =>
        Events::V1ChargeDisputeClosedEventNotification,
        Events::V1ChargeDisputeCreatedEventNotification.lookup_type =>
        Events::V1ChargeDisputeCreatedEventNotification,
        Events::V1ChargeDisputeEnhancedEligibilityChangedEventNotification.lookup_type =>
        Events::V1ChargeDisputeEnhancedEligibilityChangedEventNotification,
        Events::V1ChargeDisputeEvidenceDueByChangedEventNotification.lookup_type =>
        Events::V1ChargeDisputeEvidenceDueByChangedEventNotification,
        Events::V1ChargeDisputeFundsReinstatedEventNotification.lookup_type =>
        Events::V1ChargeDisputeFundsReinstatedEventNotification,
        Events::V1ChargeDisputeFundsWithdrawnEventNotification.lookup_type =>
        Events::V1ChargeDisputeFundsWithdrawnEventNotification,
        Events::V1ChargeDisputeLostEventNotification.lookup_type =>
        Events::V1ChargeDisputeLostEventNotification,
        Events::V1ChargeDisputeNeedsResponseEventNotification.lookup_type =>
        Events::V1ChargeDisputeNeedsResponseEventNotification,
        Events::V1ChargeDisputePreventedEventNotification.lookup_type =>
        Events::V1ChargeDisputePreventedEventNotification,
        Events::V1ChargeDisputeSmartDisputesAvailableEventNotification.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesAvailableEventNotification,
        Events::V1ChargeDisputeSmartDisputesRequiresEvidenceEventNotification.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesRequiresEvidenceEventNotification,
        Events::V1ChargeDisputeSmartDisputesUnavailableEventNotification.lookup_type =>
        Events::V1ChargeDisputeSmartDisputesUnavailableEventNotification,
        Events::V1ChargeDisputeUnderReviewEventNotification.lookup_type =>
        Events::V1ChargeDisputeUnderReviewEventNotification,
        Events::V1ChargeDisputeUpdatedEventNotification.lookup_type =>
        Events::V1ChargeDisputeUpdatedEventNotification,
        Events::V1ChargeDisputeWarningClosedEventNotification.lookup_type =>
        Events::V1ChargeDisputeWarningClosedEventNotification,
        Events::V1ChargeDisputeWarningNeedsResponseEventNotification.lookup_type =>
        Events::V1ChargeDisputeWarningNeedsResponseEventNotification,
        Events::V1ChargeDisputeWarningUnderReviewEventNotification.lookup_type =>
        Events::V1ChargeDisputeWarningUnderReviewEventNotification,
        Events::V1ChargeDisputeWonEventNotification.lookup_type =>
        Events::V1ChargeDisputeWonEventNotification,
        Events::V1ChargeDisputedEventNotification.lookup_type => Events::V1ChargeDisputedEventNotification,
        Events::V1ChargeExpiredEventNotification.lookup_type => Events::V1ChargeExpiredEventNotification,
        Events::V1ChargeFailedEventNotification.lookup_type => Events::V1ChargeFailedEventNotification,
        Events::V1ChargeFraudDetailsUpdatedEventNotification.lookup_type =>
        Events::V1ChargeFraudDetailsUpdatedEventNotification,
        Events::V1ChargePendingEventNotification.lookup_type => Events::V1ChargePendingEventNotification,
        Events::V1ChargeReauthorizationFailedEventNotification.lookup_type =>
        Events::V1ChargeReauthorizationFailedEventNotification,
        Events::V1ChargeReauthorizationSucceededEventNotification.lookup_type =>
        Events::V1ChargeReauthorizationSucceededEventNotification,
        Events::V1ChargeRefundUpdatedEventNotification.lookup_type =>
        Events::V1ChargeRefundUpdatedEventNotification,
        Events::V1ChargeRefundedEventNotification.lookup_type => Events::V1ChargeRefundedEventNotification,
        Events::V1ChargeSucceededEventNotification.lookup_type =>
        Events::V1ChargeSucceededEventNotification,
        Events::V1ChargeUpdatedEventNotification.lookup_type => Events::V1ChargeUpdatedEventNotification,
        Events::V1CheckoutSessionAsyncPaymentFailedEventNotification.lookup_type =>
        Events::V1CheckoutSessionAsyncPaymentFailedEventNotification,
        Events::V1CheckoutSessionAsyncPaymentSucceededEventNotification.lookup_type =>
        Events::V1CheckoutSessionAsyncPaymentSucceededEventNotification,
        Events::V1CheckoutSessionCompletedEventNotification.lookup_type =>
        Events::V1CheckoutSessionCompletedEventNotification,
        Events::V1CheckoutSessionCreatedEventNotification.lookup_type =>
        Events::V1CheckoutSessionCreatedEventNotification,
        Events::V1CheckoutSessionExpiredEventNotification.lookup_type =>
        Events::V1CheckoutSessionExpiredEventNotification,
        Events::V1ClimateOrderCanceledEventNotification.lookup_type =>
        Events::V1ClimateOrderCanceledEventNotification,
        Events::V1ClimateOrderCreatedEventNotification.lookup_type =>
        Events::V1ClimateOrderCreatedEventNotification,
        Events::V1ClimateOrderDelayedEventNotification.lookup_type =>
        Events::V1ClimateOrderDelayedEventNotification,
        Events::V1ClimateOrderDeliveredEventNotification.lookup_type =>
        Events::V1ClimateOrderDeliveredEventNotification,
        Events::V1ClimateOrderProductSubstitutedEventNotification.lookup_type =>
        Events::V1ClimateOrderProductSubstitutedEventNotification,
        Events::V1ClimateProductCreatedEventNotification.lookup_type =>
        Events::V1ClimateProductCreatedEventNotification,
        Events::V1ClimateProductPricingUpdatedEventNotification.lookup_type =>
        Events::V1ClimateProductPricingUpdatedEventNotification,
        Events::V1CouponCreatedEventNotification.lookup_type => Events::V1CouponCreatedEventNotification,
        Events::V1CouponDeletedEventNotification.lookup_type => Events::V1CouponDeletedEventNotification,
        Events::V1CouponUpdatedEventNotification.lookup_type => Events::V1CouponUpdatedEventNotification,
        Events::V1CreditNoteCreatedEventNotification.lookup_type =>
        Events::V1CreditNoteCreatedEventNotification,
        Events::V1CreditNoteUpdatedEventNotification.lookup_type =>
        Events::V1CreditNoteUpdatedEventNotification,
        Events::V1CreditNoteVoidedEventNotification.lookup_type =>
        Events::V1CreditNoteVoidedEventNotification,
        Events::V1CustomerAddressChangedEventNotification.lookup_type =>
        Events::V1CustomerAddressChangedEventNotification,
        Events::V1CustomerCashBalanceTransactionCreatedEventNotification.lookup_type =>
        Events::V1CustomerCashBalanceTransactionCreatedEventNotification,
        Events::V1CustomerCreatedEventNotification.lookup_type =>
        Events::V1CustomerCreatedEventNotification,
        Events::V1CustomerDefaultSourceChangedEventNotification.lookup_type =>
        Events::V1CustomerDefaultSourceChangedEventNotification,
        Events::V1CustomerDeletedEventNotification.lookup_type =>
        Events::V1CustomerDeletedEventNotification,
        Events::V1CustomerDelinquentEventNotification.lookup_type =>
        Events::V1CustomerDelinquentEventNotification,
        Events::V1CustomerDiscountSourceChangedEventNotification.lookup_type =>
        Events::V1CustomerDiscountSourceChangedEventNotification,
        Events::V1CustomerInvoiceSettingsChangedEventNotification.lookup_type =>
        Events::V1CustomerInvoiceSettingsChangedEventNotification,
        Events::V1CustomerNoLongerDelinquentEventNotification.lookup_type =>
        Events::V1CustomerNoLongerDelinquentEventNotification,
        Events::V1CustomerNoLongerTaxExemptEventNotification.lookup_type =>
        Events::V1CustomerNoLongerTaxExemptEventNotification,
        Events::V1CustomerSourceErroredEventNotification.lookup_type =>
        Events::V1CustomerSourceErroredEventNotification,
        Events::V1CustomerSourceExpirationChangedEventNotification.lookup_type =>
        Events::V1CustomerSourceExpirationChangedEventNotification,
        Events::V1CustomerSourceTokenizedAccountNumberDeactivatedEventNotification.lookup_type =>
        Events::V1CustomerSourceTokenizedAccountNumberDeactivatedEventNotification,
        Events::V1CustomerSourceValidatedEventNotification.lookup_type =>
        Events::V1CustomerSourceValidatedEventNotification,
        Events::V1CustomerSourceVerificationFailedEventNotification.lookup_type =>
        Events::V1CustomerSourceVerificationFailedEventNotification,
        Events::V1CustomerSourceVerifiedEventNotification.lookup_type =>
        Events::V1CustomerSourceVerifiedEventNotification,
        Events::V1CustomerSubscriptionActiveEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionActiveEventNotification,
        Events::V1CustomerSubscriptionCancelAtChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionCancelAtChangedEventNotification,
        Events::V1CustomerSubscriptionCreatedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionCreatedEventNotification,
        Events::V1CustomerSubscriptionDefaultPaymentMethodChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionDefaultPaymentMethodChangedEventNotification,
        Events::V1CustomerSubscriptionDeletedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionDeletedEventNotification,
        Events::V1CustomerSubscriptionIncompleteEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionIncompleteEventNotification,
        Events::V1CustomerSubscriptionIncompleteExpiredEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionIncompleteExpiredEventNotification,
        Events::V1CustomerSubscriptionItemAddedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionItemAddedEventNotification,
        Events::V1CustomerSubscriptionItemPriceChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionItemPriceChangedEventNotification,
        Events::V1CustomerSubscriptionItemQuantityChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionItemQuantityChangedEventNotification,
        Events::V1CustomerSubscriptionItemRemovedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionItemRemovedEventNotification,
        Events::V1CustomerSubscriptionItemTaxRatesChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionItemTaxRatesChangedEventNotification,
        Events::V1CustomerSubscriptionPastDueEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionPastDueEventNotification,
        Events::V1CustomerSubscriptionPausedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionPausedEventNotification,
        Events::V1CustomerSubscriptionPendingUpdateAppliedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionPendingUpdateAppliedEventNotification,
        Events::V1CustomerSubscriptionPendingUpdateExpiredEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionPendingUpdateExpiredEventNotification,
        Events::V1CustomerSubscriptionResumedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionResumedEventNotification,
        Events::V1CustomerSubscriptionTrialEndChangedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionTrialEndChangedEventNotification,
        Events::V1CustomerSubscriptionTrialWillEndEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionTrialWillEndEventNotification,
        Events::V1CustomerSubscriptionTrialingEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionTrialingEventNotification,
        Events::V1CustomerSubscriptionUnpaidEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionUnpaidEventNotification,
        Events::V1CustomerSubscriptionUpdatedEventNotification.lookup_type =>
        Events::V1CustomerSubscriptionUpdatedEventNotification,
        Events::V1CustomerTaxExemptEventNotification.lookup_type =>
        Events::V1CustomerTaxExemptEventNotification,
        Events::V1CustomerTaxExemptReverseEventNotification.lookup_type =>
        Events::V1CustomerTaxExemptReverseEventNotification,
        Events::V1CustomerTaxIdCreatedEventNotification.lookup_type =>
        Events::V1CustomerTaxIdCreatedEventNotification,
        Events::V1CustomerTaxIdDeletedEventNotification.lookup_type =>
        Events::V1CustomerTaxIdDeletedEventNotification,
        Events::V1CustomerTaxIdUnavailableEventNotification.lookup_type =>
        Events::V1CustomerTaxIdUnavailableEventNotification,
        Events::V1CustomerTaxIdUnverifiedEventNotification.lookup_type =>
        Events::V1CustomerTaxIdUnverifiedEventNotification,
        Events::V1CustomerTaxIdUpdatedEventNotification.lookup_type =>
        Events::V1CustomerTaxIdUpdatedEventNotification,
        Events::V1CustomerTaxIdVerifiedEventNotification.lookup_type =>
        Events::V1CustomerTaxIdVerifiedEventNotification,
        Events::V1CustomerUpdatedEventNotification.lookup_type =>
        Events::V1CustomerUpdatedEventNotification,
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementAddedEventNotification.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementAddedEventNotification,
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEventNotification.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEventNotification,
        Events::V1EntitlementsActiveEntitlementSummaryUpdatedEventNotification.lookup_type =>
        Events::V1EntitlementsActiveEntitlementSummaryUpdatedEventNotification,
        Events::V1FileCreatedEventNotification.lookup_type => Events::V1FileCreatedEventNotification,
        Events::V1FinancialConnectionsAccountAccountNumbersUpdatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountAccountNumbersUpdatedEventNotification,
        Events::V1FinancialConnectionsAccountBalanceRefreshFailedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountBalanceRefreshFailedEventNotification,
        Events::V1FinancialConnectionsAccountBalanceRefreshSucceededEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountBalanceRefreshSucceededEventNotification,
        Events::V1FinancialConnectionsAccountCreatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountCreatedEventNotification,
        Events::V1FinancialConnectionsAccountDeactivatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountDeactivatedEventNotification,
        Events::V1FinancialConnectionsAccountDisconnectedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountDisconnectedEventNotification,
        Events::V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEventNotification,
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshFailedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshFailedEventNotification,
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEventNotification,
        Events::V1FinancialConnectionsAccountOwnershipRefreshFailedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountOwnershipRefreshFailedEventNotification,
        Events::V1FinancialConnectionsAccountOwnershipRefreshSucceededEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountOwnershipRefreshSucceededEventNotification,
        Events::V1FinancialConnectionsAccountReactivatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountReactivatedEventNotification,
        Events::V1FinancialConnectionsAccountRefreshedBalanceEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedBalanceEventNotification,
        Events::V1FinancialConnectionsAccountRefreshedOwnershipEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedOwnershipEventNotification,
        Events::V1FinancialConnectionsAccountRefreshedTransactionsEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountRefreshedTransactionsEventNotification,
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEventNotification,
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEventNotification,
        Events::V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEventNotification,
        Events::V1FinancialConnectionsAccountTransactionsRefreshFailedEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountTransactionsRefreshFailedEventNotification,
        Events::V1FinancialConnectionsAccountTransactionsRefreshSucceededEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountTransactionsRefreshSucceededEventNotification,
        Events::V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEventNotification,
        Events::V1FinancialConnectionsAccountUpcomingDeactivationEventNotification.lookup_type =>
        Events::V1FinancialConnectionsAccountUpcomingDeactivationEventNotification,
        Events::V1IdentityVerificationSessionCanceledEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionCanceledEventNotification,
        Events::V1IdentityVerificationSessionCreatedEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionCreatedEventNotification,
        Events::V1IdentityVerificationSessionProcessingEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionProcessingEventNotification,
        Events::V1IdentityVerificationSessionRedactedEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionRedactedEventNotification,
        Events::V1IdentityVerificationSessionRequiresInputEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionRequiresInputEventNotification,
        Events::V1IdentityVerificationSessionVerifiedEventNotification.lookup_type =>
        Events::V1IdentityVerificationSessionVerifiedEventNotification,
        Events::V1InvoiceCreatedEventNotification.lookup_type => Events::V1InvoiceCreatedEventNotification,
        Events::V1InvoiceDeletedEventNotification.lookup_type => Events::V1InvoiceDeletedEventNotification,
        Events::V1InvoiceDiscountAddedEventNotification.lookup_type =>
        Events::V1InvoiceDiscountAddedEventNotification,
        Events::V1InvoiceDiscountRemovedEventNotification.lookup_type =>
        Events::V1InvoiceDiscountRemovedEventNotification,
        Events::V1InvoiceFinalizationFailedEventNotification.lookup_type =>
        Events::V1InvoiceFinalizationFailedEventNotification,
        Events::V1InvoiceFinalizedEventNotification.lookup_type =>
        Events::V1InvoiceFinalizedEventNotification,
        Events::V1InvoiceLineItemAddedEventNotification.lookup_type =>
        Events::V1InvoiceLineItemAddedEventNotification,
        Events::V1InvoiceLineItemPricingChangedEventNotification.lookup_type =>
        Events::V1InvoiceLineItemPricingChangedEventNotification,
        Events::V1InvoiceLineItemQuantityChangedEventNotification.lookup_type =>
        Events::V1InvoiceLineItemQuantityChangedEventNotification,
        Events::V1InvoiceLineItemRemovedEventNotification.lookup_type =>
        Events::V1InvoiceLineItemRemovedEventNotification,
        Events::V1InvoiceMarkedUncollectibleEventNotification.lookup_type =>
        Events::V1InvoiceMarkedUncollectibleEventNotification,
        Events::V1InvoiceOverdueEventNotification.lookup_type => Events::V1InvoiceOverdueEventNotification,
        Events::V1InvoiceOverpaidEventNotification.lookup_type =>
        Events::V1InvoiceOverpaidEventNotification,
        Events::V1InvoicePaidEventNotification.lookup_type => Events::V1InvoicePaidEventNotification,
        Events::V1InvoicePaymentActionRequiredEventNotification.lookup_type =>
        Events::V1InvoicePaymentActionRequiredEventNotification,
        Events::V1InvoicePaymentAttemptRequiredEventNotification.lookup_type =>
        Events::V1InvoicePaymentAttemptRequiredEventNotification,
        Events::V1InvoicePaymentCanceledEventNotification.lookup_type =>
        Events::V1InvoicePaymentCanceledEventNotification,
        Events::V1InvoicePaymentFailedEventNotification.lookup_type =>
        Events::V1InvoicePaymentFailedEventNotification,
        Events::V1InvoicePaymentOpenEventNotification.lookup_type =>
        Events::V1InvoicePaymentOpenEventNotification,
        Events::V1InvoicePaymentPaidEventNotification.lookup_type =>
        Events::V1InvoicePaymentPaidEventNotification,
        Events::V1InvoicePaymentSucceededEventNotification.lookup_type =>
        Events::V1InvoicePaymentSucceededEventNotification,
        Events::V1InvoiceSentEventNotification.lookup_type => Events::V1InvoiceSentEventNotification,
        Events::V1InvoiceUpcomingEventNotification.lookup_type =>
        Events::V1InvoiceUpcomingEventNotification,
        Events::V1InvoiceUpdatedEventNotification.lookup_type => Events::V1InvoiceUpdatedEventNotification,
        Events::V1InvoiceVoidedEventNotification.lookup_type => Events::V1InvoiceVoidedEventNotification,
        Events::V1InvoiceWillBeDueEventNotification.lookup_type =>
        Events::V1InvoiceWillBeDueEventNotification,
        Events::V1InvoiceitemAmountChangedEventNotification.lookup_type =>
        Events::V1InvoiceitemAmountChangedEventNotification,
        Events::V1InvoiceitemCreatedEventNotification.lookup_type =>
        Events::V1InvoiceitemCreatedEventNotification,
        Events::V1InvoiceitemDeletedEventNotification.lookup_type =>
        Events::V1InvoiceitemDeletedEventNotification,
        Events::V1InvoiceitemDiscountAddedEventNotification.lookup_type =>
        Events::V1InvoiceitemDiscountAddedEventNotification,
        Events::V1InvoiceitemDiscountRemovedEventNotification.lookup_type =>
        Events::V1InvoiceitemDiscountRemovedEventNotification,
        Events::V1IssuingAuthorizationClosedEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationClosedEventNotification,
        Events::V1IssuingAuthorizationCreatedEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationCreatedEventNotification,
        Events::V1IssuingAuthorizationExpiredEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationExpiredEventNotification,
        Events::V1IssuingAuthorizationRequestEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationRequestEventNotification,
        Events::V1IssuingAuthorizationReversedEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationReversedEventNotification,
        Events::V1IssuingAuthorizationUpdatedEventNotification.lookup_type =>
        Events::V1IssuingAuthorizationUpdatedEventNotification,
        Events::V1IssuingCardActivatedEventNotification.lookup_type =>
        Events::V1IssuingCardActivatedEventNotification,
        Events::V1IssuingCardCanceledEventNotification.lookup_type =>
        Events::V1IssuingCardCanceledEventNotification,
        Events::V1IssuingCardCardDeliveredEventNotification.lookup_type =>
        Events::V1IssuingCardCardDeliveredEventNotification,
        Events::V1IssuingCardCardDeliveryFailedEventNotification.lookup_type =>
        Events::V1IssuingCardCardDeliveryFailedEventNotification,
        Events::V1IssuingCardCardReturnedEventNotification.lookup_type =>
        Events::V1IssuingCardCardReturnedEventNotification,
        Events::V1IssuingCardCardShippedEventNotification.lookup_type =>
        Events::V1IssuingCardCardShippedEventNotification,
        Events::V1IssuingCardCreatedEventNotification.lookup_type =>
        Events::V1IssuingCardCreatedEventNotification,
        Events::V1IssuingCardDeactivatedEventNotification.lookup_type =>
        Events::V1IssuingCardDeactivatedEventNotification,
        Events::V1IssuingCardOfflinePinActiveEventNotification.lookup_type =>
        Events::V1IssuingCardOfflinePinActiveEventNotification,
        Events::V1IssuingCardOfflinePinBlockedEventNotification.lookup_type =>
        Events::V1IssuingCardOfflinePinBlockedEventNotification,
        Events::V1IssuingCardOfflinePinUpdatingEventNotification.lookup_type =>
        Events::V1IssuingCardOfflinePinUpdatingEventNotification,
        Events::V1IssuingCardOnlinePinActiveEventNotification.lookup_type =>
        Events::V1IssuingCardOnlinePinActiveEventNotification,
        Events::V1IssuingCardOnlinePinBlockedEventNotification.lookup_type =>
        Events::V1IssuingCardOnlinePinBlockedEventNotification,
        Events::V1IssuingCardReplacedEventNotification.lookup_type =>
        Events::V1IssuingCardReplacedEventNotification,
        Events::V1IssuingCardUpdatedEventNotification.lookup_type =>
        Events::V1IssuingCardUpdatedEventNotification,
        Events::V1IssuingCardholderActivatedEventNotification.lookup_type =>
        Events::V1IssuingCardholderActivatedEventNotification,
        Events::V1IssuingCardholderBillingAddressChangedEventNotification.lookup_type =>
        Events::V1IssuingCardholderBillingAddressChangedEventNotification,
        Events::V1IssuingCardholderBlockedEventNotification.lookup_type =>
        Events::V1IssuingCardholderBlockedEventNotification,
        Events::V1IssuingCardholderCreatedEventNotification.lookup_type =>
        Events::V1IssuingCardholderCreatedEventNotification,
        Events::V1IssuingCardholderDeactivatedEventNotification.lookup_type =>
        Events::V1IssuingCardholderDeactivatedEventNotification,
        Events::V1IssuingCardholderRequirementsChangedEventNotification.lookup_type =>
        Events::V1IssuingCardholderRequirementsChangedEventNotification,
        Events::V1IssuingCardholderSpendingControlsChangedEventNotification.lookup_type =>
        Events::V1IssuingCardholderSpendingControlsChangedEventNotification,
        Events::V1IssuingCardholderUpdatedEventNotification.lookup_type =>
        Events::V1IssuingCardholderUpdatedEventNotification,
        Events::V1IssuingDisputeClosedEventNotification.lookup_type =>
        Events::V1IssuingDisputeClosedEventNotification,
        Events::V1IssuingDisputeCreatedEventNotification.lookup_type =>
        Events::V1IssuingDisputeCreatedEventNotification,
        Events::V1IssuingDisputeExpiredEventNotification.lookup_type =>
        Events::V1IssuingDisputeExpiredEventNotification,
        Events::V1IssuingDisputeFundsReinstatedEventNotification.lookup_type =>
        Events::V1IssuingDisputeFundsReinstatedEventNotification,
        Events::V1IssuingDisputeFundsRescindedEventNotification.lookup_type =>
        Events::V1IssuingDisputeFundsRescindedEventNotification,
        Events::V1IssuingDisputeLostEventNotification.lookup_type =>
        Events::V1IssuingDisputeLostEventNotification,
        Events::V1IssuingDisputeSubmittedEventNotification.lookup_type =>
        Events::V1IssuingDisputeSubmittedEventNotification,
        Events::V1IssuingDisputeUpdatedEventNotification.lookup_type =>
        Events::V1IssuingDisputeUpdatedEventNotification,
        Events::V1IssuingDisputeWonEventNotification.lookup_type =>
        Events::V1IssuingDisputeWonEventNotification,
        Events::V1IssuingPersonalizationDesignActivatedEventNotification.lookup_type =>
        Events::V1IssuingPersonalizationDesignActivatedEventNotification,
        Events::V1IssuingPersonalizationDesignCreatedEventNotification.lookup_type =>
        Events::V1IssuingPersonalizationDesignCreatedEventNotification,
        Events::V1IssuingPersonalizationDesignDeactivatedEventNotification.lookup_type =>
        Events::V1IssuingPersonalizationDesignDeactivatedEventNotification,
        Events::V1IssuingPersonalizationDesignRejectedEventNotification.lookup_type =>
        Events::V1IssuingPersonalizationDesignRejectedEventNotification,
        Events::V1IssuingPersonalizationDesignUpdatedEventNotification.lookup_type =>
        Events::V1IssuingPersonalizationDesignUpdatedEventNotification,
        Events::V1IssuingTokenActivatedEventNotification.lookup_type =>
        Events::V1IssuingTokenActivatedEventNotification,
        Events::V1IssuingTokenCreatedEventNotification.lookup_type =>
        Events::V1IssuingTokenCreatedEventNotification,
        Events::V1IssuingTokenDeletedEventNotification.lookup_type =>
        Events::V1IssuingTokenDeletedEventNotification,
        Events::V1IssuingTokenMigratedEventNotification.lookup_type =>
        Events::V1IssuingTokenMigratedEventNotification,
        Events::V1IssuingTokenSuspendedEventNotification.lookup_type =>
        Events::V1IssuingTokenSuspendedEventNotification,
        Events::V1IssuingTokenUpdatedEventNotification.lookup_type =>
        Events::V1IssuingTokenUpdatedEventNotification,
        Events::V1IssuingTransactionCreatedEventNotification.lookup_type =>
        Events::V1IssuingTransactionCreatedEventNotification,
        Events::V1IssuingTransactionDisputeLinkedEventNotification.lookup_type =>
        Events::V1IssuingTransactionDisputeLinkedEventNotification,
        Events::V1IssuingTransactionPurchaseDetailsReceiptUpdatedEventNotification.lookup_type =>
        Events::V1IssuingTransactionPurchaseDetailsReceiptUpdatedEventNotification,
        Events::V1IssuingTransactionUpdatedEventNotification.lookup_type =>
        Events::V1IssuingTransactionUpdatedEventNotification,
        Events::V1MandateActiveEventNotification.lookup_type => Events::V1MandateActiveEventNotification,
        Events::V1MandateInactiveEventNotification.lookup_type =>
        Events::V1MandateInactiveEventNotification,
        Events::V1MandatePendingEventNotification.lookup_type => Events::V1MandatePendingEventNotification,
        Events::V1MandateUpdatedEventNotification.lookup_type => Events::V1MandateUpdatedEventNotification,
        Events::V1PaymentAttemptRecordEntryAnomalousGuaranteedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAnomalousGuaranteedEventNotification,
        Events::V1PaymentAttemptRecordEntryAuthenticatedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAuthenticatedEventNotification,
        Events::V1PaymentAttemptRecordEntryAuthorizedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryAuthorizedEventNotification,
        Events::V1PaymentAttemptRecordEntryCanceledEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCanceledEventNotification,
        Events::V1PaymentAttemptRecordEntryCaptureInitiatedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCaptureInitiatedEventNotification,
        Events::V1PaymentAttemptRecordEntryCaptureSettledEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryCaptureSettledEventNotification,
        Events::V1PaymentAttemptRecordEntryFailedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryFailedEventNotification,
        Events::V1PaymentAttemptRecordEntryGuaranteedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryGuaranteedEventNotification,
        Events::V1PaymentAttemptRecordEntryInitiatedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryInitiatedEventNotification,
        Events::V1PaymentAttemptRecordEntryRefundFailedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundFailedEventNotification,
        Events::V1PaymentAttemptRecordEntryRefundInitiatedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundInitiatedEventNotification,
        Events::V1PaymentAttemptRecordEntryRefundedEventNotification.lookup_type =>
        Events::V1PaymentAttemptRecordEntryRefundedEventNotification,
        Events::V1PaymentIntentAmountCapturableUpdatedEventNotification.lookup_type =>
        Events::V1PaymentIntentAmountCapturableUpdatedEventNotification,
        Events::V1PaymentIntentCanceledEventNotification.lookup_type =>
        Events::V1PaymentIntentCanceledEventNotification,
        Events::V1PaymentIntentCreatedEventNotification.lookup_type =>
        Events::V1PaymentIntentCreatedEventNotification,
        Events::V1PaymentIntentPartiallyFundedEventNotification.lookup_type =>
        Events::V1PaymentIntentPartiallyFundedEventNotification,
        Events::V1PaymentIntentPaymentFailedEventNotification.lookup_type =>
        Events::V1PaymentIntentPaymentFailedEventNotification,
        Events::V1PaymentIntentProcessingEventNotification.lookup_type =>
        Events::V1PaymentIntentProcessingEventNotification,
        Events::V1PaymentIntentRequiresActionEventNotification.lookup_type =>
        Events::V1PaymentIntentRequiresActionEventNotification,
        Events::V1PaymentIntentRequiresCaptureEventNotification.lookup_type =>
        Events::V1PaymentIntentRequiresCaptureEventNotification,
        Events::V1PaymentIntentRequiresReauthorizationEventNotification.lookup_type =>
        Events::V1PaymentIntentRequiresReauthorizationEventNotification,
        Events::V1PaymentIntentSucceededEventNotification.lookup_type =>
        Events::V1PaymentIntentSucceededEventNotification,
        Events::V1PaymentLinkActivatedEventNotification.lookup_type =>
        Events::V1PaymentLinkActivatedEventNotification,
        Events::V1PaymentLinkCreatedEventNotification.lookup_type =>
        Events::V1PaymentLinkCreatedEventNotification,
        Events::V1PaymentLinkDeactivatedEventNotification.lookup_type =>
        Events::V1PaymentLinkDeactivatedEventNotification,
        Events::V1PaymentLinkUpdatedEventNotification.lookup_type =>
        Events::V1PaymentLinkUpdatedEventNotification,
        Events::V1PaymentMethodAllowRedisplayChangedEventNotification.lookup_type =>
        Events::V1PaymentMethodAllowRedisplayChangedEventNotification,
        Events::V1PaymentMethodAttachedEventNotification.lookup_type =>
        Events::V1PaymentMethodAttachedEventNotification,
        Events::V1PaymentMethodAutomaticallyUpdatedEventNotification.lookup_type =>
        Events::V1PaymentMethodAutomaticallyUpdatedEventNotification,
        Events::V1PaymentMethodCreatedEventNotification.lookup_type =>
        Events::V1PaymentMethodCreatedEventNotification,
        Events::V1PaymentMethodDetachedEventNotification.lookup_type =>
        Events::V1PaymentMethodDetachedEventNotification,
        Events::V1PaymentMethodUpdatedEventNotification.lookup_type =>
        Events::V1PaymentMethodUpdatedEventNotification,
        Events::V1PayoutCanceledEventNotification.lookup_type => Events::V1PayoutCanceledEventNotification,
        Events::V1PayoutCreatedEventNotification.lookup_type => Events::V1PayoutCreatedEventNotification,
        Events::V1PayoutFailedEventNotification.lookup_type => Events::V1PayoutFailedEventNotification,
        Events::V1PayoutInTransitEventNotification.lookup_type =>
        Events::V1PayoutInTransitEventNotification,
        Events::V1PayoutPaidEventNotification.lookup_type => Events::V1PayoutPaidEventNotification,
        Events::V1PayoutReconciliationCompletedEventNotification.lookup_type =>
        Events::V1PayoutReconciliationCompletedEventNotification,
        Events::V1PayoutUpdatedEventNotification.lookup_type => Events::V1PayoutUpdatedEventNotification,
        Events::V1PersonAddressChangedEventNotification.lookup_type =>
        Events::V1PersonAddressChangedEventNotification,
        Events::V1PersonCreatedEventNotification.lookup_type => Events::V1PersonCreatedEventNotification,
        Events::V1PersonDeletedEventNotification.lookup_type => Events::V1PersonDeletedEventNotification,
        Events::V1PersonIdNumberChangedEventNotification.lookup_type =>
        Events::V1PersonIdNumberChangedEventNotification,
        Events::V1PersonRelationshipChangedEventNotification.lookup_type =>
        Events::V1PersonRelationshipChangedEventNotification,
        Events::V1PersonRequirementsChangedEventNotification.lookup_type =>
        Events::V1PersonRequirementsChangedEventNotification,
        Events::V1PersonUpdatedEventNotification.lookup_type => Events::V1PersonUpdatedEventNotification,
        Events::V1PlanCreatedEventNotification.lookup_type => Events::V1PlanCreatedEventNotification,
        Events::V1PlanDeletedEventNotification.lookup_type => Events::V1PlanDeletedEventNotification,
        Events::V1PlanUpdatedEventNotification.lookup_type => Events::V1PlanUpdatedEventNotification,
        Events::V1PriceActivatedEventNotification.lookup_type => Events::V1PriceActivatedEventNotification,
        Events::V1PriceCreatedEventNotification.lookup_type => Events::V1PriceCreatedEventNotification,
        Events::V1PriceDeactivatedEventNotification.lookup_type =>
        Events::V1PriceDeactivatedEventNotification,
        Events::V1PriceDeletedEventNotification.lookup_type => Events::V1PriceDeletedEventNotification,
        Events::V1PriceLookupKeyChangedEventNotification.lookup_type =>
        Events::V1PriceLookupKeyChangedEventNotification,
        Events::V1PriceTaxBehaviorChangedEventNotification.lookup_type =>
        Events::V1PriceTaxBehaviorChangedEventNotification,
        Events::V1PriceUpdatedEventNotification.lookup_type => Events::V1PriceUpdatedEventNotification,
        Events::V1ProductActivatedEventNotification.lookup_type =>
        Events::V1ProductActivatedEventNotification,
        Events::V1ProductCreatedEventNotification.lookup_type => Events::V1ProductCreatedEventNotification,
        Events::V1ProductDeactivatedEventNotification.lookup_type =>
        Events::V1ProductDeactivatedEventNotification,
        Events::V1ProductDefaultPriceChangedEventNotification.lookup_type =>
        Events::V1ProductDefaultPriceChangedEventNotification,
        Events::V1ProductDeletedEventNotification.lookup_type => Events::V1ProductDeletedEventNotification,
        Events::V1ProductTaxCodeChangedEventNotification.lookup_type =>
        Events::V1ProductTaxCodeChangedEventNotification,
        Events::V1ProductUpdatedEventNotification.lookup_type => Events::V1ProductUpdatedEventNotification,
        Events::V1PromotionCodeCreatedEventNotification.lookup_type =>
        Events::V1PromotionCodeCreatedEventNotification,
        Events::V1PromotionCodeFullyRedeemedEventNotification.lookup_type =>
        Events::V1PromotionCodeFullyRedeemedEventNotification,
        Events::V1PromotionCodeUpdatedEventNotification.lookup_type =>
        Events::V1PromotionCodeUpdatedEventNotification,
        Events::V1QuoteAcceptedEventNotification.lookup_type => Events::V1QuoteAcceptedEventNotification,
        Events::V1QuoteCanceledEventNotification.lookup_type => Events::V1QuoteCanceledEventNotification,
        Events::V1QuoteCreatedEventNotification.lookup_type => Events::V1QuoteCreatedEventNotification,
        Events::V1QuoteFinalizedEventNotification.lookup_type => Events::V1QuoteFinalizedEventNotification,
        Events::V1RadarEarlyFraudWarningActionableChangedEventNotification.lookup_type =>
        Events::V1RadarEarlyFraudWarningActionableChangedEventNotification,
        Events::V1RadarEarlyFraudWarningCreatedEventNotification.lookup_type =>
        Events::V1RadarEarlyFraudWarningCreatedEventNotification,
        Events::V1RadarEarlyFraudWarningUpdatedEventNotification.lookup_type =>
        Events::V1RadarEarlyFraudWarningUpdatedEventNotification,
        Events::V1RefundCanceledEventNotification.lookup_type => Events::V1RefundCanceledEventNotification,
        Events::V1RefundCreatedEventNotification.lookup_type => Events::V1RefundCreatedEventNotification,
        Events::V1RefundFailedEventNotification.lookup_type => Events::V1RefundFailedEventNotification,
        Events::V1RefundPendingEventNotification.lookup_type => Events::V1RefundPendingEventNotification,
        Events::V1RefundRequiresActionEventNotification.lookup_type =>
        Events::V1RefundRequiresActionEventNotification,
        Events::V1RefundSucceededEventNotification.lookup_type =>
        Events::V1RefundSucceededEventNotification,
        Events::V1RefundUpdatedEventNotification.lookup_type => Events::V1RefundUpdatedEventNotification,
        Events::V1ReportingReportTypeDataAvailableEventNotification.lookup_type =>
        Events::V1ReportingReportTypeDataAvailableEventNotification,
        Events::V1ReserveHoldReleaseScheduleChangedEventNotification.lookup_type =>
        Events::V1ReserveHoldReleaseScheduleChangedEventNotification,
        Events::V1ReservePlanPercentChangedEventNotification.lookup_type =>
        Events::V1ReservePlanPercentChangedEventNotification,
        Events::V1ReviewApprovedEventNotification.lookup_type => Events::V1ReviewApprovedEventNotification,
        Events::V1ReviewClosedEventNotification.lookup_type => Events::V1ReviewClosedEventNotification,
        Events::V1ReviewOpenedEventNotification.lookup_type => Events::V1ReviewOpenedEventNotification,
        Events::V1SetupIntentCanceledEventNotification.lookup_type =>
        Events::V1SetupIntentCanceledEventNotification,
        Events::V1SetupIntentCreatedEventNotification.lookup_type =>
        Events::V1SetupIntentCreatedEventNotification,
        Events::V1SetupIntentProcessingEventNotification.lookup_type =>
        Events::V1SetupIntentProcessingEventNotification,
        Events::V1SetupIntentRequiresActionEventNotification.lookup_type =>
        Events::V1SetupIntentRequiresActionEventNotification,
        Events::V1SetupIntentRequiresConfirmationEventNotification.lookup_type =>
        Events::V1SetupIntentRequiresConfirmationEventNotification,
        Events::V1SetupIntentRequiresPaymentMethodEventNotification.lookup_type =>
        Events::V1SetupIntentRequiresPaymentMethodEventNotification,
        Events::V1SetupIntentSetupFailedEventNotification.lookup_type =>
        Events::V1SetupIntentSetupFailedEventNotification,
        Events::V1SetupIntentSucceededEventNotification.lookup_type =>
        Events::V1SetupIntentSucceededEventNotification,
        Events::V1SigmaScheduledQueryRunCreatedEventNotification.lookup_type =>
        Events::V1SigmaScheduledQueryRunCreatedEventNotification,
        Events::V1SourceCanceledEventNotification.lookup_type => Events::V1SourceCanceledEventNotification,
        Events::V1SourceChargeableEventNotification.lookup_type =>
        Events::V1SourceChargeableEventNotification,
        Events::V1SourceConsumedEventNotification.lookup_type => Events::V1SourceConsumedEventNotification,
        Events::V1SourceFailedEventNotification.lookup_type => Events::V1SourceFailedEventNotification,
        Events::V1SourceMandateNotificationPendingEventNotification.lookup_type =>
        Events::V1SourceMandateNotificationPendingEventNotification,
        Events::V1SourceMandateNotificationSubmittedEventNotification.lookup_type =>
        Events::V1SourceMandateNotificationSubmittedEventNotification,
        Events::V1SourceMandateRevokedEventNotification.lookup_type =>
        Events::V1SourceMandateRevokedEventNotification,
        Events::V1SourcePendingEventNotification.lookup_type => Events::V1SourcePendingEventNotification,
        Events::V1SourceRefundAttributesRequiredEventNotification.lookup_type =>
        Events::V1SourceRefundAttributesRequiredEventNotification,
        Events::V1SourceTransactionFailedEventNotification.lookup_type =>
        Events::V1SourceTransactionFailedEventNotification,
        Events::V1SourceTransactionPendingEventNotification.lookup_type =>
        Events::V1SourceTransactionPendingEventNotification,
        Events::V1SourceTransactionSucceededEventNotification.lookup_type =>
        Events::V1SourceTransactionSucceededEventNotification,
        Events::V1SubscriptionScheduleAbortedEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleAbortedEventNotification,
        Events::V1SubscriptionScheduleCanceledEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleCanceledEventNotification,
        Events::V1SubscriptionScheduleCompletedEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleCompletedEventNotification,
        Events::V1SubscriptionScheduleCreatedEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleCreatedEventNotification,
        Events::V1SubscriptionScheduleExpiringEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleExpiringEventNotification,
        Events::V1SubscriptionSchedulePhaseAddedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseAddedEventNotification,
        Events::V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEventNotification,
        Events::V1SubscriptionSchedulePhaseEndDateChangedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseEndDateChangedEventNotification,
        Events::V1SubscriptionSchedulePhaseRemovedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseRemovedEventNotification,
        Events::V1SubscriptionSchedulePhaseStartedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseStartedEventNotification,
        Events::V1SubscriptionSchedulePhaseTrialEndChangedEventNotification.lookup_type =>
        Events::V1SubscriptionSchedulePhaseTrialEndChangedEventNotification,
        Events::V1SubscriptionScheduleReleasedEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleReleasedEventNotification,
        Events::V1SubscriptionScheduleUpdatedEventNotification.lookup_type =>
        Events::V1SubscriptionScheduleUpdatedEventNotification,
        Events::V1TaxRateActivatedEventNotification.lookup_type =>
        Events::V1TaxRateActivatedEventNotification,
        Events::V1TaxRateCreatedEventNotification.lookup_type => Events::V1TaxRateCreatedEventNotification,
        Events::V1TaxRateDeactivatedEventNotification.lookup_type =>
        Events::V1TaxRateDeactivatedEventNotification,
        Events::V1TaxRateUpdatedEventNotification.lookup_type => Events::V1TaxRateUpdatedEventNotification,
        Events::V1TaxSettingsActiveEventNotification.lookup_type =>
        Events::V1TaxSettingsActiveEventNotification,
        Events::V1TaxSettingsPendingEventNotification.lookup_type =>
        Events::V1TaxSettingsPendingEventNotification,
        Events::V1TaxSettingsUpdatedEventNotification.lookup_type =>
        Events::V1TaxSettingsUpdatedEventNotification,
        Events::V1TerminalReaderActionFailedEventNotification.lookup_type =>
        Events::V1TerminalReaderActionFailedEventNotification,
        Events::V1TerminalReaderActionSucceededEventNotification.lookup_type =>
        Events::V1TerminalReaderActionSucceededEventNotification,
        Events::V1TerminalReaderActionUpdatedEventNotification.lookup_type =>
        Events::V1TerminalReaderActionUpdatedEventNotification,
        Events::V1TestHelpersTestClockAdvancingEventNotification.lookup_type =>
        Events::V1TestHelpersTestClockAdvancingEventNotification,
        Events::V1TestHelpersTestClockCreatedEventNotification.lookup_type =>
        Events::V1TestHelpersTestClockCreatedEventNotification,
        Events::V1TestHelpersTestClockDeletedEventNotification.lookup_type =>
        Events::V1TestHelpersTestClockDeletedEventNotification,
        Events::V1TestHelpersTestClockInternalFailureEventNotification.lookup_type =>
        Events::V1TestHelpersTestClockInternalFailureEventNotification,
        Events::V1TestHelpersTestClockReadyEventNotification.lookup_type =>
        Events::V1TestHelpersTestClockReadyEventNotification,
        Events::V1TopupCanceledEventNotification.lookup_type => Events::V1TopupCanceledEventNotification,
        Events::V1TopupCreatedEventNotification.lookup_type => Events::V1TopupCreatedEventNotification,
        Events::V1TopupFailedEventNotification.lookup_type => Events::V1TopupFailedEventNotification,
        Events::V1TopupReversedEventNotification.lookup_type => Events::V1TopupReversedEventNotification,
        Events::V1TopupSucceededEventNotification.lookup_type => Events::V1TopupSucceededEventNotification,
        Events::V1TransferCreatedEventNotification.lookup_type =>
        Events::V1TransferCreatedEventNotification,
        Events::V1TransferReversedEventNotification.lookup_type =>
        Events::V1TransferReversedEventNotification,
        Events::V1TransferUpdatedEventNotification.lookup_type =>
        Events::V1TransferUpdatedEventNotification,
        Events::V1TreasuryReceivedDebitFailedEventNotification.lookup_type =>
        Events::V1TreasuryReceivedDebitFailedEventNotification,
        Events::V1TreasuryReceivedDebitSucceededEventNotification.lookup_type =>
        Events::V1TreasuryReceivedDebitSucceededEventNotification,
        Events::V2BillingContractActivatedEventNotification.lookup_type =>
        Events::V2BillingContractActivatedEventNotification,
        Events::V2BillingContractCanceledEventNotification.lookup_type =>
        Events::V2BillingContractCanceledEventNotification,
        Events::V2BillingContractCollectionBlockedEventNotification.lookup_type =>
        Events::V2BillingContractCollectionBlockedEventNotification,
        Events::V2BillingContractCollectionCurrentEventNotification.lookup_type =>
        Events::V2BillingContractCollectionCurrentEventNotification,
        Events::V2BillingContractCollectionPastDueEventNotification.lookup_type =>
        Events::V2BillingContractCollectionPastDueEventNotification,
        Events::V2BillingContractCollectionUnpaidEventNotification.lookup_type =>
        Events::V2BillingContractCollectionUnpaidEventNotification,
        Events::V2BillingContractCreatedEventNotification.lookup_type =>
        Events::V2BillingContractCreatedEventNotification,
        Events::V2BillingContractEndedEventNotification.lookup_type =>
        Events::V2BillingContractEndedEventNotification,
        Events::V2BillingContractTermCreatedEventNotification.lookup_type =>
        Events::V2BillingContractTermCreatedEventNotification,
        Events::V2BillingContractTermDeletedEventNotification.lookup_type =>
        Events::V2BillingContractTermDeletedEventNotification,
        Events::V2BillingContractTermPricingOverrideEndedEventNotification.lookup_type =>
        Events::V2BillingContractTermPricingOverrideEndedEventNotification,
        Events::V2BillingContractTermPricingOverrideStartedEventNotification.lookup_type =>
        Events::V2BillingContractTermPricingOverrideStartedEventNotification,
        Events::V2BillingContractTermRecurringPriceEndedEventNotification.lookup_type =>
        Events::V2BillingContractTermRecurringPriceEndedEventNotification,
        Events::V2BillingContractTermRecurringPriceStartedEventNotification.lookup_type =>
        Events::V2BillingContractTermRecurringPriceStartedEventNotification,
        Events::V2BillingContractTermScheduledFeeServicePeriodEndedEventNotification.lookup_type =>
        Events::V2BillingContractTermScheduledFeeServicePeriodEndedEventNotification,
        Events::V2BillingContractTermScheduledFeeServicePeriodStartedEventNotification.lookup_type =>
        Events::V2BillingContractTermScheduledFeeServicePeriodStartedEventNotification,
        Events::V2BillingContractTermUpdatedEventNotification.lookup_type =>
        Events::V2BillingContractTermUpdatedEventNotification,
        Events::V2BillingContractUpdatedEventNotification.lookup_type =>
        Events::V2BillingContractUpdatedEventNotification,
        Events::V2BillingLicenseFeeCreatedEventNotification.lookup_type =>
        Events::V2BillingLicenseFeeCreatedEventNotification,
        Events::V2BillingLicenseFeeUpdatedEventNotification.lookup_type =>
        Events::V2BillingLicenseFeeUpdatedEventNotification,
        Events::V2BillingLicenseFeeVersionCreatedEventNotification.lookup_type =>
        Events::V2BillingLicenseFeeVersionCreatedEventNotification,
        Events::V2BillingLicensedItemCreatedEventNotification.lookup_type =>
        Events::V2BillingLicensedItemCreatedEventNotification,
        Events::V2BillingLicensedItemUpdatedEventNotification.lookup_type =>
        Events::V2BillingLicensedItemUpdatedEventNotification,
        Events::V2BillingMeteredItemCreatedEventNotification.lookup_type =>
        Events::V2BillingMeteredItemCreatedEventNotification,
        Events::V2BillingMeteredItemUpdatedEventNotification.lookup_type =>
        Events::V2BillingMeteredItemUpdatedEventNotification,
        Events::V2BillingPricingPlanComponentCreatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanComponentCreatedEventNotification,
        Events::V2BillingPricingPlanComponentUpdatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanComponentUpdatedEventNotification,
        Events::V2BillingPricingPlanCreatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanCreatedEventNotification,
        Events::V2BillingPricingPlanSubscriptionCollectionAwaitingCustomerActionEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionAwaitingCustomerActionEventNotification,
        Events::V2BillingPricingPlanSubscriptionCollectionCurrentEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionCurrentEventNotification,
        Events::V2BillingPricingPlanSubscriptionCollectionPastDueEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionPastDueEventNotification,
        Events::V2BillingPricingPlanSubscriptionCollectionPausedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionPausedEventNotification,
        Events::V2BillingPricingPlanSubscriptionCollectionUnpaidEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionCollectionUnpaidEventNotification,
        Events::V2BillingPricingPlanSubscriptionServicingActivatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingActivatedEventNotification,
        Events::V2BillingPricingPlanSubscriptionServicingCanceledEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingCanceledEventNotification,
        Events::V2BillingPricingPlanSubscriptionServicingPausedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanSubscriptionServicingPausedEventNotification,
        Events::V2BillingPricingPlanUpdatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanUpdatedEventNotification,
        Events::V2BillingPricingPlanVersionCreatedEventNotification.lookup_type =>
        Events::V2BillingPricingPlanVersionCreatedEventNotification,
        Events::V2BillingRateCardCreatedEventNotification.lookup_type =>
        Events::V2BillingRateCardCreatedEventNotification,
        Events::V2BillingRateCardCustomPricingUnitOverageRateCreatedEventNotification.lookup_type =>
        Events::V2BillingRateCardCustomPricingUnitOverageRateCreatedEventNotification,
        Events::V2BillingRateCardRateCreatedEventNotification.lookup_type =>
        Events::V2BillingRateCardRateCreatedEventNotification,
        Events::V2BillingRateCardSubscriptionActivatedEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionActivatedEventNotification,
        Events::V2BillingRateCardSubscriptionCanceledEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCanceledEventNotification,
        Events::V2BillingRateCardSubscriptionCollectionAwaitingCustomerActionEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionAwaitingCustomerActionEventNotification,
        Events::V2BillingRateCardSubscriptionCollectionCurrentEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionCurrentEventNotification,
        Events::V2BillingRateCardSubscriptionCollectionPastDueEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionPastDueEventNotification,
        Events::V2BillingRateCardSubscriptionCollectionPausedEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionPausedEventNotification,
        Events::V2BillingRateCardSubscriptionCollectionUnpaidEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionCollectionUnpaidEventNotification,
        Events::V2BillingRateCardSubscriptionServicingActivatedEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingActivatedEventNotification,
        Events::V2BillingRateCardSubscriptionServicingCanceledEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingCanceledEventNotification,
        Events::V2BillingRateCardSubscriptionServicingPausedEventNotification.lookup_type =>
        Events::V2BillingRateCardSubscriptionServicingPausedEventNotification,
        Events::V2BillingRateCardUpdatedEventNotification.lookup_type =>
        Events::V2BillingRateCardUpdatedEventNotification,
        Events::V2BillingRateCardVersionCreatedEventNotification.lookup_type =>
        Events::V2BillingRateCardVersionCreatedEventNotification,
        Events::V2CommerceProductCatalogImportsFailedEventNotification.lookup_type =>
        Events::V2CommerceProductCatalogImportsFailedEventNotification,
        Events::V2CommerceProductCatalogImportsProcessingEventNotification.lookup_type =>
        Events::V2CommerceProductCatalogImportsProcessingEventNotification,
        Events::V2CommerceProductCatalogImportsSucceededEventNotification.lookup_type =>
        Events::V2CommerceProductCatalogImportsSucceededEventNotification,
        Events::V2CommerceProductCatalogImportsSucceededWithErrorsEventNotification.lookup_type =>
        Events::V2CommerceProductCatalogImportsSucceededWithErrorsEventNotification,
        Events::V2CoreAccountClosedEventNotification.lookup_type =>
        Events::V2CoreAccountClosedEventNotification,
        Events::V2CoreAccountConnectedEventNotification.lookup_type =>
        Events::V2CoreAccountConnectedEventNotification,
        Events::V2CoreAccountCreatedEventNotification.lookup_type =>
        Events::V2CoreAccountCreatedEventNotification,
        Events::V2CoreAccountDisconnectedEventNotification.lookup_type =>
        Events::V2CoreAccountDisconnectedEventNotification,
        Events::V2CoreAccountIncludingConfigurationCardCreatorCapabilityStatusUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCardCreatorCapabilityStatusUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationCardCreatorUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCardCreatorUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationCustomerUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationCustomerUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationMerchantUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMerchantUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationMoneyManagerCapabilityStatusUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMoneyManagerCapabilityStatusUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationMoneyManagerUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationMoneyManagerUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEventNotification,
        Events::V2CoreAccountIncludingConfigurationRecipientUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingConfigurationRecipientUpdatedEventNotification,
        Events::V2CoreAccountIncludingDefaultsUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingDefaultsUpdatedEventNotification,
        Events::V2CoreAccountIncludingFutureRequirementsUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingFutureRequirementsUpdatedEventNotification,
        Events::V2CoreAccountIncludingIdentityUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingIdentityUpdatedEventNotification,
        Events::V2CoreAccountIncludingRequirementsUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountIncludingRequirementsUpdatedEventNotification,
        Events::V2CoreAccountLinkReturnedEventNotification.lookup_type =>
        Events::V2CoreAccountLinkReturnedEventNotification,
        Events::V2CoreAccountMergeCreatedEventNotification.lookup_type =>
        Events::V2CoreAccountMergeCreatedEventNotification,
        Events::V2CoreAccountMergeFailedEventNotification.lookup_type =>
        Events::V2CoreAccountMergeFailedEventNotification,
        Events::V2CoreAccountMergePendingEventNotification.lookup_type =>
        Events::V2CoreAccountMergePendingEventNotification,
        Events::V2CoreAccountMergeRevertedEventNotification.lookup_type =>
        Events::V2CoreAccountMergeRevertedEventNotification,
        Events::V2CoreAccountMergeSucceededEventNotification.lookup_type =>
        Events::V2CoreAccountMergeSucceededEventNotification,
        Events::V2CoreAccountMergeUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountMergeUpdatedEventNotification,
        Events::V2CoreAccountPersonCreatedEventNotification.lookup_type =>
        Events::V2CoreAccountPersonCreatedEventNotification,
        Events::V2CoreAccountPersonDeletedEventNotification.lookup_type =>
        Events::V2CoreAccountPersonDeletedEventNotification,
        Events::V2CoreAccountPersonUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountPersonUpdatedEventNotification,
        Events::V2CoreAccountSignalsFraudulentWebsiteReadyEventNotification.lookup_type =>
        Events::V2CoreAccountSignalsFraudulentWebsiteReadyEventNotification,
        Events::V2CoreAccountUpdatedEventNotification.lookup_type =>
        Events::V2CoreAccountUpdatedEventNotification,
        Events::V2CoreApprovalRequestApprovedEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestApprovedEventNotification,
        Events::V2CoreApprovalRequestCanceledEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestCanceledEventNotification,
        Events::V2CoreApprovalRequestCreatedEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestCreatedEventNotification,
        Events::V2CoreApprovalRequestExpiredEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestExpiredEventNotification,
        Events::V2CoreApprovalRequestFailedEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestFailedEventNotification,
        Events::V2CoreApprovalRequestRejectedEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestRejectedEventNotification,
        Events::V2CoreApprovalRequestSucceededEventNotification.lookup_type =>
        Events::V2CoreApprovalRequestSucceededEventNotification,
        Events::V2CoreBatchJobBatchFailedEventNotification.lookup_type =>
        Events::V2CoreBatchJobBatchFailedEventNotification,
        Events::V2CoreBatchJobCanceledEventNotification.lookup_type =>
        Events::V2CoreBatchJobCanceledEventNotification,
        Events::V2CoreBatchJobCompletedEventNotification.lookup_type =>
        Events::V2CoreBatchJobCompletedEventNotification,
        Events::V2CoreBatchJobCreatedEventNotification.lookup_type =>
        Events::V2CoreBatchJobCreatedEventNotification,
        Events::V2CoreBatchJobReadyForUploadEventNotification.lookup_type =>
        Events::V2CoreBatchJobReadyForUploadEventNotification,
        Events::V2CoreBatchJobTimeoutEventNotification.lookup_type =>
        Events::V2CoreBatchJobTimeoutEventNotification,
        Events::V2CoreBatchJobUpdatedEventNotification.lookup_type =>
        Events::V2CoreBatchJobUpdatedEventNotification,
        Events::V2CoreBatchJobUploadTimeoutEventNotification.lookup_type =>
        Events::V2CoreBatchJobUploadTimeoutEventNotification,
        Events::V2CoreBatchJobValidatingEventNotification.lookup_type =>
        Events::V2CoreBatchJobValidatingEventNotification,
        Events::V2CoreBatchJobValidationFailedEventNotification.lookup_type =>
        Events::V2CoreBatchJobValidationFailedEventNotification,
        Events::V2CoreClaimableSandboxClaimedEventNotification.lookup_type =>
        Events::V2CoreClaimableSandboxClaimedEventNotification,
        Events::V2CoreClaimableSandboxCreatedEventNotification.lookup_type =>
        Events::V2CoreClaimableSandboxCreatedEventNotification,
        Events::V2CoreClaimableSandboxExpiredEventNotification.lookup_type =>
        Events::V2CoreClaimableSandboxExpiredEventNotification,
        Events::V2CoreClaimableSandboxExpiringEventNotification.lookup_type =>
        Events::V2CoreClaimableSandboxExpiringEventNotification,
        Events::V2CoreClaimableSandboxUpdatedEventNotification.lookup_type =>
        Events::V2CoreClaimableSandboxUpdatedEventNotification,
        Events::V2CoreEventDestinationPingEventNotification.lookup_type =>
        Events::V2CoreEventDestinationPingEventNotification,
        Events::V2CoreHealthApiErrorFiringEventNotification.lookup_type =>
        Events::V2CoreHealthApiErrorFiringEventNotification,
        Events::V2CoreHealthApiErrorResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthApiErrorResolvedEventNotification,
        Events::V2CoreHealthApiLatencyFiringEventNotification.lookup_type =>
        Events::V2CoreHealthApiLatencyFiringEventNotification,
        Events::V2CoreHealthApiLatencyResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthApiLatencyResolvedEventNotification,
        Events::V2CoreHealthAuthorizationRateDropFiringEventNotification.lookup_type =>
        Events::V2CoreHealthAuthorizationRateDropFiringEventNotification,
        Events::V2CoreHealthAuthorizationRateDropResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthAuthorizationRateDropResolvedEventNotification,
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedFiringEventNotification.lookup_type =>
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedFiringEventNotification,
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthCustomPaymentMethodAdapterDegradedResolvedEventNotification,
        Events::V2CoreHealthElementsErrorFiringEventNotification.lookup_type =>
        Events::V2CoreHealthElementsErrorFiringEventNotification,
        Events::V2CoreHealthElementsErrorResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthElementsErrorResolvedEventNotification,
        Events::V2CoreHealthEventGenerationFailureResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthEventGenerationFailureResolvedEventNotification,
        Events::V2CoreHealthFraudRateIncreasedEventNotification.lookup_type =>
        Events::V2CoreHealthFraudRateIncreasedEventNotification,
        Events::V2CoreHealthInvoiceCountDroppedFiringEventNotification.lookup_type =>
        Events::V2CoreHealthInvoiceCountDroppedFiringEventNotification,
        Events::V2CoreHealthInvoiceCountDroppedResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthInvoiceCountDroppedResolvedEventNotification,
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsFiringEventNotification.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsFiringEventNotification,
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestErrorsResolvedEventNotification,
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutFiringEventNotification.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutFiringEventNotification,
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthIssuingAuthorizationRequestTimeoutResolvedEventNotification,
        Events::V2CoreHealthMeterEventSummariesDelayedFiringEventNotification.lookup_type =>
        Events::V2CoreHealthMeterEventSummariesDelayedFiringEventNotification,
        Events::V2CoreHealthMeterEventSummariesDelayedResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthMeterEventSummariesDelayedResolvedEventNotification,
        Events::V2CoreHealthMetronomeNotificationLatencyFiringEventNotification.lookup_type =>
        Events::V2CoreHealthMetronomeNotificationLatencyFiringEventNotification,
        Events::V2CoreHealthMetronomeNotificationLatencyResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthMetronomeNotificationLatencyResolvedEventNotification,
        Events::V2CoreHealthPaymentMethodErrorFiringEventNotification.lookup_type =>
        Events::V2CoreHealthPaymentMethodErrorFiringEventNotification,
        Events::V2CoreHealthPaymentMethodErrorResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthPaymentMethodErrorResolvedEventNotification,
        Events::V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventNotification.lookup_type =>
        Events::V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventNotification,
        Events::V2CoreHealthPaymentMethodMaintenanceWindowScheduledEventNotification.lookup_type =>
        Events::V2CoreHealthPaymentMethodMaintenanceWindowScheduledEventNotification,
        Events::V2CoreHealthSepaDebitDelayedFiringEventNotification.lookup_type =>
        Events::V2CoreHealthSepaDebitDelayedFiringEventNotification,
        Events::V2CoreHealthSepaDebitDelayedResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthSepaDebitDelayedResolvedEventNotification,
        Events::V2CoreHealthTrafficVolumeDropFiringEventNotification.lookup_type =>
        Events::V2CoreHealthTrafficVolumeDropFiringEventNotification,
        Events::V2CoreHealthTrafficVolumeDropResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthTrafficVolumeDropResolvedEventNotification,
        Events::V2CoreHealthWebhookLatencyFiringEventNotification.lookup_type =>
        Events::V2CoreHealthWebhookLatencyFiringEventNotification,
        Events::V2CoreHealthWebhookLatencyResolvedEventNotification.lookup_type =>
        Events::V2CoreHealthWebhookLatencyResolvedEventNotification,
        Events::V2CoreVaultNetworkTokenActivatedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenActivatedEventNotification,
        Events::V2CoreVaultNetworkTokenAuthorizationRequirementsChangedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenAuthorizationRequirementsChangedEventNotification,
        Events::V2CoreVaultNetworkTokenDeactivatedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenDeactivatedEventNotification,
        Events::V2CoreVaultNetworkTokenDetailsUpdatedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenDetailsUpdatedEventNotification,
        Events::V2CoreVaultNetworkTokenSuspendedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenSuspendedEventNotification,
        Events::V2CoreVaultNetworkTokenUnderlyingCardUpdatedEventNotification.lookup_type =>
        Events::V2CoreVaultNetworkTokenUnderlyingCardUpdatedEventNotification,
        Events::V2CoreVaultOutboundRouteCreatedEventNotification.lookup_type =>
        Events::V2CoreVaultOutboundRouteCreatedEventNotification,
        Events::V2CoreVaultOutboundRouteDeletedEventNotification.lookup_type =>
        Events::V2CoreVaultOutboundRouteDeletedEventNotification,
        Events::V2CoreVaultOutboundRouteUpdatedEventNotification.lookup_type =>
        Events::V2CoreVaultOutboundRouteUpdatedEventNotification,
        Events::V2DataQueryRunCreatedEventNotification.lookup_type =>
        Events::V2DataQueryRunCreatedEventNotification,
        Events::V2DataQueryRunFailedEventNotification.lookup_type =>
        Events::V2DataQueryRunFailedEventNotification,
        Events::V2DataQueryRunSucceededEventNotification.lookup_type =>
        Events::V2DataQueryRunSucceededEventNotification,
        Events::V2DataQueryRunUpdatedEventNotification.lookup_type =>
        Events::V2DataQueryRunUpdatedEventNotification,
        Events::V2DataReportRunCreatedEventNotification.lookup_type =>
        Events::V2DataReportRunCreatedEventNotification,
        Events::V2DataReportRunFailedEventNotification.lookup_type =>
        Events::V2DataReportRunFailedEventNotification,
        Events::V2DataReportRunSucceededEventNotification.lookup_type =>
        Events::V2DataReportRunSucceededEventNotification,
        Events::V2DataReportRunUpdatedEventNotification.lookup_type =>
        Events::V2DataReportRunUpdatedEventNotification,
        Events::V2DataReportingQueryRunCreatedEventNotification.lookup_type =>
        Events::V2DataReportingQueryRunCreatedEventNotification,
        Events::V2DataReportingQueryRunFailedEventNotification.lookup_type =>
        Events::V2DataReportingQueryRunFailedEventNotification,
        Events::V2DataReportingQueryRunSucceededEventNotification.lookup_type =>
        Events::V2DataReportingQueryRunSucceededEventNotification,
        Events::V2DataReportingQueryRunUpdatedEventNotification.lookup_type =>
        Events::V2DataReportingQueryRunUpdatedEventNotification,
        Events::V2ExtendExtensionRunFailedEventNotification.lookup_type =>
        Events::V2ExtendExtensionRunFailedEventNotification,
        Events::V2ExtendObjectDefinitionCreatedEventNotification.lookup_type =>
        Events::V2ExtendObjectDefinitionCreatedEventNotification,
        Events::V2ExtendObjectDefinitionVersionCreatedEventNotification.lookup_type =>
        Events::V2ExtendObjectDefinitionVersionCreatedEventNotification,
        Events::V2ExtendWorkflowRunFailedEventNotification.lookup_type =>
        Events::V2ExtendWorkflowRunFailedEventNotification,
        Events::V2ExtendWorkflowRunStartedEventNotification.lookup_type =>
        Events::V2ExtendWorkflowRunStartedEventNotification,
        Events::V2ExtendWorkflowRunSucceededEventNotification.lookup_type =>
        Events::V2ExtendWorkflowRunSucceededEventNotification,
        Events::V2IamApiKeyCreatedEventNotification.lookup_type =>
        Events::V2IamApiKeyCreatedEventNotification,
        Events::V2IamApiKeyDefaultSecretRevealedEventNotification.lookup_type =>
        Events::V2IamApiKeyDefaultSecretRevealedEventNotification,
        Events::V2IamApiKeyExpiredEventNotification.lookup_type =>
        Events::V2IamApiKeyExpiredEventNotification,
        Events::V2IamApiKeyPermissionsUpdatedEventNotification.lookup_type =>
        Events::V2IamApiKeyPermissionsUpdatedEventNotification,
        Events::V2IamApiKeyRotatedEventNotification.lookup_type =>
        Events::V2IamApiKeyRotatedEventNotification,
        Events::V2IamApiKeyUpdatedEventNotification.lookup_type =>
        Events::V2IamApiKeyUpdatedEventNotification,
        Events::V2IamStripeAccessGrantApprovedEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantApprovedEventNotification,
        Events::V2IamStripeAccessGrantCanceledEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantCanceledEventNotification,
        Events::V2IamStripeAccessGrantDeniedEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantDeniedEventNotification,
        Events::V2IamStripeAccessGrantRemovedEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantRemovedEventNotification,
        Events::V2IamStripeAccessGrantRequestedEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantRequestedEventNotification,
        Events::V2IamStripeAccessGrantUpdatedEventNotification.lookup_type =>
        Events::V2IamStripeAccessGrantUpdatedEventNotification,
        Events::V2MoneyManagementAdjustmentCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementAdjustmentCreatedEventNotification,
        Events::V2MoneyManagementDebitDisputeFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementDebitDisputeFailedEventNotification,
        Events::V2MoneyManagementDebitDisputeSubmittedEventNotification.lookup_type =>
        Events::V2MoneyManagementDebitDisputeSubmittedEventNotification,
        Events::V2MoneyManagementDebitDisputeSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementDebitDisputeSucceededEventNotification,
        Events::V2MoneyManagementDisputeAdjustmentCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementDisputeAdjustmentCreatedEventNotification,
        Events::V2MoneyManagementDisputeCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementDisputeCreatedEventNotification,
        Events::V2MoneyManagementDisputeLostEventNotification.lookup_type =>
        Events::V2MoneyManagementDisputeLostEventNotification,
        Events::V2MoneyManagementDisputeUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementDisputeUpdatedEventNotification,
        Events::V2MoneyManagementDisputeWonEventNotification.lookup_type =>
        Events::V2MoneyManagementDisputeWonEventNotification,
        Events::V2MoneyManagementEarnedCreditSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementEarnedCreditSucceededEventNotification,
        Events::V2MoneyManagementFinancialAccountCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountCreatedEventNotification,
        Events::V2MoneyManagementFinancialAccountStatementCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountStatementCreatedEventNotification,
        Events::V2MoneyManagementFinancialAccountStatementRestatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountStatementRestatedEventNotification,
        Events::V2MoneyManagementFinancialAccountUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountUpdatedEventNotification,
        Events::V2MoneyManagementFinancialAccountWalletExportCompletedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportCompletedEventNotification,
        Events::V2MoneyManagementFinancialAccountWalletExportPendingEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportPendingEventNotification,
        Events::V2MoneyManagementFinancialAccountWalletExportReadyEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAccountWalletExportReadyEventNotification,
        Events::V2MoneyManagementFinancialAddressActivatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAddressActivatedEventNotification,
        Events::V2MoneyManagementFinancialAddressFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementFinancialAddressFailedEventNotification,
        Events::V2MoneyManagementFundingIntentCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentCanceledEventNotification,
        Events::V2MoneyManagementFundingIntentCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentCreatedEventNotification,
        Events::V2MoneyManagementFundingIntentProcessingEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentProcessingEventNotification,
        Events::V2MoneyManagementFundingIntentRequiresActionEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentRequiresActionEventNotification,
        Events::V2MoneyManagementFundingIntentRequiresConfirmationEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentRequiresConfirmationEventNotification,
        Events::V2MoneyManagementFundingIntentSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentSucceededEventNotification,
        Events::V2MoneyManagementFundingIntentUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentUpdatedEventNotification,
        Events::V2MoneyManagementFundingIntentValidatingEventNotification.lookup_type =>
        Events::V2MoneyManagementFundingIntentValidatingEventNotification,
        Events::V2MoneyManagementInboundFundingAvailableEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingAvailableEventNotification,
        Events::V2MoneyManagementInboundFundingCheckFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckFailedEventNotification,
        Events::V2MoneyManagementInboundFundingCheckProcessingEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckProcessingEventNotification,
        Events::V2MoneyManagementInboundFundingCheckQueuedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckQueuedEventNotification,
        Events::V2MoneyManagementInboundFundingCheckReturnedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckReturnedEventNotification,
        Events::V2MoneyManagementInboundFundingCheckSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCheckSucceededEventNotification,
        Events::V2MoneyManagementInboundFundingCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingCreatedEventNotification,
        Events::V2MoneyManagementInboundFundingUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundFundingUpdatedEventNotification,
        Events::V2MoneyManagementInboundTransferAvailableEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferAvailableEventNotification,
        Events::V2MoneyManagementInboundTransferBankDebitFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitFailedEventNotification,
        Events::V2MoneyManagementInboundTransferBankDebitProcessingEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitProcessingEventNotification,
        Events::V2MoneyManagementInboundTransferBankDebitQueuedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitQueuedEventNotification,
        Events::V2MoneyManagementInboundTransferBankDebitReturnedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitReturnedEventNotification,
        Events::V2MoneyManagementInboundTransferBankDebitSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferBankDebitSucceededEventNotification,
        Events::V2MoneyManagementInboundTransferMandateActivatedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateActivatedEventNotification,
        Events::V2MoneyManagementInboundTransferMandateCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateCreatedEventNotification,
        Events::V2MoneyManagementInboundTransferMandateExpiredEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateExpiredEventNotification,
        Events::V2MoneyManagementInboundTransferMandateRefusedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateRefusedEventNotification,
        Events::V2MoneyManagementInboundTransferMandateRevokedEventNotification.lookup_type =>
        Events::V2MoneyManagementInboundTransferMandateRevokedEventNotification,
        Events::V2MoneyManagementOutboundPaymentCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentCanceledEventNotification,
        Events::V2MoneyManagementOutboundPaymentCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentCreatedEventNotification,
        Events::V2MoneyManagementOutboundPaymentFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentFailedEventNotification,
        Events::V2MoneyManagementOutboundPaymentPostedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentPostedEventNotification,
        Events::V2MoneyManagementOutboundPaymentReturnedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentReturnedEventNotification,
        Events::V2MoneyManagementOutboundPaymentUnderReviewEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentUnderReviewEventNotification,
        Events::V2MoneyManagementOutboundPaymentUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundPaymentUpdatedEventNotification,
        Events::V2MoneyManagementOutboundTransferCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferCanceledEventNotification,
        Events::V2MoneyManagementOutboundTransferCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferCreatedEventNotification,
        Events::V2MoneyManagementOutboundTransferFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferFailedEventNotification,
        Events::V2MoneyManagementOutboundTransferPostedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferPostedEventNotification,
        Events::V2MoneyManagementOutboundTransferReturnedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferReturnedEventNotification,
        Events::V2MoneyManagementOutboundTransferUnderReviewEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferUnderReviewEventNotification,
        Events::V2MoneyManagementOutboundTransferUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementOutboundTransferUpdatedEventNotification,
        Events::V2MoneyManagementPayoutIntentCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentCanceledEventNotification,
        Events::V2MoneyManagementPayoutIntentCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentCreatedEventNotification,
        Events::V2MoneyManagementPayoutIntentPendingEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentPendingEventNotification,
        Events::V2MoneyManagementPayoutIntentPostedEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentPostedEventNotification,
        Events::V2MoneyManagementPayoutIntentProcessingEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentProcessingEventNotification,
        Events::V2MoneyManagementPayoutIntentRequiresActionEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentRequiresActionEventNotification,
        Events::V2MoneyManagementPayoutIntentUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutIntentUpdatedEventNotification,
        Events::V2MoneyManagementPayoutMethodCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutMethodCreatedEventNotification,
        Events::V2MoneyManagementPayoutMethodUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementPayoutMethodUpdatedEventNotification,
        Events::V2MoneyManagementReceivedCreditAvailableEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedCreditAvailableEventNotification,
        Events::V2MoneyManagementReceivedCreditFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedCreditFailedEventNotification,
        Events::V2MoneyManagementReceivedCreditReturnedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedCreditReturnedEventNotification,
        Events::V2MoneyManagementReceivedCreditSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedCreditSucceededEventNotification,
        Events::V2MoneyManagementReceivedDebitCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitCanceledEventNotification,
        Events::V2MoneyManagementReceivedDebitCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitCreatedEventNotification,
        Events::V2MoneyManagementReceivedDebitFailedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitFailedEventNotification,
        Events::V2MoneyManagementReceivedDebitMandateCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateCanceledEventNotification,
        Events::V2MoneyManagementReceivedDebitMandateCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateCreatedEventNotification,
        Events::V2MoneyManagementReceivedDebitMandateExpiredEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateExpiredEventNotification,
        Events::V2MoneyManagementReceivedDebitMandatePendingCancellationEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandatePendingCancellationEventNotification,
        Events::V2MoneyManagementReceivedDebitMandateUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitMandateUpdatedEventNotification,
        Events::V2MoneyManagementReceivedDebitPendingEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitPendingEventNotification,
        Events::V2MoneyManagementReceivedDebitScheduledEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitScheduledEventNotification,
        Events::V2MoneyManagementReceivedDebitSucceededEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitSucceededEventNotification,
        Events::V2MoneyManagementReceivedDebitUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementReceivedDebitUpdatedEventNotification,
        Events::V2MoneyManagementRecipientVerificationCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementRecipientVerificationCreatedEventNotification,
        Events::V2MoneyManagementRecipientVerificationUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementRecipientVerificationUpdatedEventNotification,
        Events::V2MoneyManagementRewardProgramRewardEarnedEventNotification.lookup_type =>
        Events::V2MoneyManagementRewardProgramRewardEarnedEventNotification,
        Events::V2MoneyManagementRewardProgramRewardReversedEventNotification.lookup_type =>
        Events::V2MoneyManagementRewardProgramRewardReversedEventNotification,
        Events::V2MoneyManagementSpendingMandateCanceledEventNotification.lookup_type =>
        Events::V2MoneyManagementSpendingMandateCanceledEventNotification,
        Events::V2MoneyManagementSpendingMandateCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementSpendingMandateCreatedEventNotification,
        Events::V2MoneyManagementSpendingMandateExpiredEventNotification.lookup_type =>
        Events::V2MoneyManagementSpendingMandateExpiredEventNotification,
        Events::V2MoneyManagementSpendingMandatePendingCancellationEventNotification.lookup_type =>
        Events::V2MoneyManagementSpendingMandatePendingCancellationEventNotification,
        Events::V2MoneyManagementSpendingMandateUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementSpendingMandateUpdatedEventNotification,
        Events::V2MoneyManagementTransactionCreatedEventNotification.lookup_type =>
        Events::V2MoneyManagementTransactionCreatedEventNotification,
        Events::V2MoneyManagementTransactionUpdatedEventNotification.lookup_type =>
        Events::V2MoneyManagementTransactionUpdatedEventNotification,
        Events::V2OrchestratedCommerceAgreementConfirmedEventNotification.lookup_type =>
        Events::V2OrchestratedCommerceAgreementConfirmedEventNotification,
        Events::V2OrchestratedCommerceAgreementCreatedEventNotification.lookup_type =>
        Events::V2OrchestratedCommerceAgreementCreatedEventNotification,
        Events::V2OrchestratedCommerceAgreementPartiallyConfirmedEventNotification.lookup_type =>
        Events::V2OrchestratedCommerceAgreementPartiallyConfirmedEventNotification,
        Events::V2OrchestratedCommerceAgreementTerminatedEventNotification.lookup_type =>
        Events::V2OrchestratedCommerceAgreementTerminatedEventNotification,
        Events::V2PaymentsOffSessionPaymentAttemptFailedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentAttemptFailedEventNotification,
        Events::V2PaymentsOffSessionPaymentAttemptStartedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentAttemptStartedEventNotification,
        Events::V2PaymentsOffSessionPaymentCanceledEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentCanceledEventNotification,
        Events::V2PaymentsOffSessionPaymentCreatedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentCreatedEventNotification,
        Events::V2PaymentsOffSessionPaymentFailedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentFailedEventNotification,
        Events::V2PaymentsOffSessionPaymentPausedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentPausedEventNotification,
        Events::V2PaymentsOffSessionPaymentResumedEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentResumedEventNotification,
        Events::V2PaymentsOffSessionPaymentSucceededEventNotification.lookup_type =>
        Events::V2PaymentsOffSessionPaymentSucceededEventNotification,
        Events::V2PaymentsSettlementAllocationIntentCanceledEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentCanceledEventNotification,
        Events::V2PaymentsSettlementAllocationIntentCreatedEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentCreatedEventNotification,
        Events::V2PaymentsSettlementAllocationIntentErroredEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentErroredEventNotification,
        Events::V2PaymentsSettlementAllocationIntentFundsNotReceivedEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentFundsNotReceivedEventNotification,
        Events::V2PaymentsSettlementAllocationIntentMatchedEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentMatchedEventNotification,
        Events::V2PaymentsSettlementAllocationIntentNotFoundEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentNotFoundEventNotification,
        Events::V2PaymentsSettlementAllocationIntentSettledEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSettledEventNotification,
        Events::V2PaymentsSettlementAllocationIntentSplitCanceledEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitCanceledEventNotification,
        Events::V2PaymentsSettlementAllocationIntentSplitCreatedEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitCreatedEventNotification,
        Events::V2PaymentsSettlementAllocationIntentSplitSettledEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSplitSettledEventNotification,
        Events::V2PaymentsSettlementAllocationIntentSubmittedEventNotification.lookup_type =>
        Events::V2PaymentsSettlementAllocationIntentSubmittedEventNotification,
        Events::V2ReportingReportRunCreatedEventNotification.lookup_type =>
        Events::V2ReportingReportRunCreatedEventNotification,
        Events::V2ReportingReportRunFailedEventNotification.lookup_type =>
        Events::V2ReportingReportRunFailedEventNotification,
        Events::V2ReportingReportRunSucceededEventNotification.lookup_type =>
        Events::V2ReportingReportRunSucceededEventNotification,
        Events::V2ReportingReportRunUpdatedEventNotification.lookup_type =>
        Events::V2ReportingReportRunUpdatedEventNotification,
        Events::V2RiskEvaluationOutcomeDelinquencyReadyEventNotification.lookup_type =>
        Events::V2RiskEvaluationOutcomeDelinquencyReadyEventNotification,
        Events::V2SignalsAccountEvaluationCompleteEventNotification.lookup_type =>
        Events::V2SignalsAccountEvaluationCompleteEventNotification,
        Events::V2SignalsAccountSignalCustomerRiskReadyEventNotification.lookup_type =>
        Events::V2SignalsAccountSignalCustomerRiskReadyEventNotification,
        Events::V2SignalsAccountSignalFraudulentMerchantReadyEventNotification.lookup_type =>
        Events::V2SignalsAccountSignalFraudulentMerchantReadyEventNotification,
        Events::V2SignalsAccountSignalFraudulentWebsiteReadyEventNotification.lookup_type =>
        Events::V2SignalsAccountSignalFraudulentWebsiteReadyEventNotification,
        Events::V2SignalsAccountSignalMerchantDelinquencyReadyEventNotification.lookup_type =>
        Events::V2SignalsAccountSignalMerchantDelinquencyReadyEventNotification,
        Events::V2SignalsAccountSignalPaymentDelinquencyExposureReadyEventNotification.lookup_type =>
        Events::V2SignalsAccountSignalPaymentDelinquencyExposureReadyEventNotification,
        Events::V2SignalsPaymentRetryEvaluationCanceledEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCanceledEventNotification,
        Events::V2SignalsPaymentRetryEvaluationCompletedEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCompletedEventNotification,
        Events::V2SignalsPaymentRetryEvaluationCreatedEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationCreatedEventNotification,
        Events::V2SignalsPaymentRetryEvaluationExpiredEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationExpiredEventNotification,
        Events::V2SignalsPaymentRetryEvaluationUpdatedEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationUpdatedEventNotification,
        Events::V2SignalsPaymentRetryEvaluationsRetryRecommendedEventNotification.lookup_type =>
        Events::V2SignalsPaymentRetryEvaluationsRetryRecommendedEventNotification,
        # event notification types: The end of the section generated from our OpenAPI spec
      }
    end
  end
end
