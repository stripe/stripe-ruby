# frozen_string_literal: true
# typed: true

module Stripe
  class UnhandledNotificationDetails
    sig { returns(T::Boolean) }
    def is_known_event_type; end
  end

  # Shared internal registration and dispatch machinery for the two handlers below.
  class StripeEventNotificationHandlerBase
    sig do
      params(
        client: ::Stripe::StripeClient,
        on_unhandled_handler: T.proc.params(
          event_notification: ::Stripe::V2::Core::EventNotification,
          client: ::Stripe::StripeClient,
          details: ::Stripe::UnhandledNotificationDetails).void)
        .void
    end
    def initialize(client, &on_unhandled_handler); end

    sig { returns(T::Array[String]) }
    def registered_event_types; end

    sig { params(hook: T.proc.params(event_notification: ::Stripe::V2::Core::EventNotification, client: ::Stripe::StripeClient).returns(T::Boolean)).void }
    def pre_handle(&hook); end

    # event-handler-methods: The beginning of the section generated from our OpenAPI spec
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountApplicationAuthorizedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_application_authorized(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountApplicationDeauthorizedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_application_deauthorized(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountBusinessTypeChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_business_type_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountDetailsSubmittedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_details_submitted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountDefaultForCurrencyChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_default_for_currency_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountErroredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_errored(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountPayoutMethodAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_payout_method_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountPayoutMethodRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_payout_method_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountTokenizedAccountNumberDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_tokenized_account_number_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountExternalAccountVerificationFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_external_account_verification_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountRequirementsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_requirements_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountTosAcceptanceChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_tos_acceptance_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1AccountSignalsIncludingDelinquencyCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_account_signals_including_delinquency_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ApplicationFeeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_application_fee_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ApplicationFeeRefundUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_application_fee_refund_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ApplicationFeeRefundedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_application_fee_refunded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BalanceAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_balance_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BalanceSettingsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_balance_settings_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingAlertTriggeredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_alert_triggered(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingCreditBalanceTransactionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_credit_balance_transaction_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingCreditGrantCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_credit_grant_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingCreditGrantExpiresAtChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_credit_grant_expires_at_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingCreditGrantUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_credit_grant_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingCreditGrantVoidedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_credit_grant_voided(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterErrorReportTriggeredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_error_report_triggered(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterNoMeterFoundEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_no_meter_found(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterReactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_reactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingMeterUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_meter_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalConfigurationCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_configuration_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalConfigurationDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_configuration_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalConfigurationFeaturesChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_configuration_features_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalConfigurationReactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_configuration_reactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalConfigurationUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_configuration_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1BillingPortalSessionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_billing_portal_session_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CapabilityActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_capability_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CapabilityInactiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_capability_inactive(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CapabilityRequirementsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_capability_requirements_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CapabilityUnrequestedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_capability_unrequested(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CapabilityUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_capability_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CashBalanceFundsAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_cash_balance_funds_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeBalanceTransactionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_balance_transaction_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeCapturedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_captured(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeAppealNeedsResponseEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_appeal_needs_response(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeAppealUnderReviewEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_appeal_under_review(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeEnhancedEligibilityChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_enhanced_eligibility_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeEvidenceDueByChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_evidence_due_by_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeFundsReinstatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_funds_reinstated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeFundsWithdrawnEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_funds_withdrawn(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeLostEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_lost(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeNeedsResponseEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_needs_response(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputePreventedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_prevented(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeSmartDisputesAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_smart_disputes_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeSmartDisputesRequiresEvidenceEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_smart_disputes_requires_evidence(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeSmartDisputesUnavailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_smart_disputes_unavailable(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeUnderReviewEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_under_review(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeWarningClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_warning_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeWarningNeedsResponseEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_warning_needs_response(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeWarningUnderReviewEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_warning_under_review(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputeWonEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_dispute_won(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeDisputedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_disputed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeFraudDetailsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_fraud_details_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargePendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeReauthorizationFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_reauthorization_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeReauthorizationSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_reauthorization_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeRefundUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_refund_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeRefundedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_refunded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ChargeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_charge_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CheckoutSessionAsyncPaymentFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_checkout_session_async_payment_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CheckoutSessionAsyncPaymentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_checkout_session_async_payment_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CheckoutSessionCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_checkout_session_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CheckoutSessionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_checkout_session_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CheckoutSessionExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_checkout_session_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateOrderCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_order_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateOrderCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_order_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateOrderDelayedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_order_delayed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateOrderDeliveredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_order_delivered(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateOrderProductSubstitutedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_order_product_substituted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateProductCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_product_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ClimateProductPricingUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_climate_product_pricing_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CouponCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_coupon_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CouponDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_coupon_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CouponUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_coupon_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CreditNoteCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_credit_note_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CreditNoteUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_credit_note_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CreditNoteVoidedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_credit_note_voided(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerAddressChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_address_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerDefaultSourceChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_default_source_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerDelinquentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_delinquent(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerDiscountSourceChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_discount_source_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerInvoiceSettingsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_invoice_settings_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerNoLongerDelinquentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_no_longer_delinquent(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerNoLongerTaxExemptEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_no_longer_tax_exempt(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceErroredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_errored(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceExpirationChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_expiration_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceTokenizedAccountNumberDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_tokenized_account_number_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceValidatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_validated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceVerificationFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_verification_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSourceVerifiedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_source_verified(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionCancelAtChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_cancel_at_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionDefaultPaymentMethodChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_default_payment_method_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionIncompleteEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_incomplete(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionIncompleteExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_incomplete_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionItemAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_item_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionItemPriceChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_item_price_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionItemQuantityChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_item_quantity_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionItemRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_item_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionItemTaxRatesChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_item_tax_rates_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionPastDueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_past_due(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionPendingUpdateAppliedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_pending_update_applied(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionPendingUpdateExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_pending_update_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionResumedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_resumed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionTrialEndChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_trial_end_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionTrialWillEndEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_trial_will_end(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionTrialingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_trialing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionUnpaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_unpaid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerSubscriptionUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_subscription_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxExemptEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_exempt(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxExemptReverseEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_exempt_reverse(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdUnavailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_unavailable(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdUnverifiedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_unverified(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerTaxIdVerifiedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_tax_id_verified(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1CustomerCashBalanceTransactionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_customer_cash_balance_transaction_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1EntitlementsActiveEntitlementSummaryEntitlementAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_entitlements_active_entitlement_summary_entitlement_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1EntitlementsActiveEntitlementSummaryEntitlementRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_entitlements_active_entitlement_summary_entitlement_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1EntitlementsActiveEntitlementSummaryUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_entitlements_active_entitlement_summary_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FileCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_file_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountAccountNumbersUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_account_numbers_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountBalanceRefreshFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_balance_refresh_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountBalanceRefreshSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_balance_refresh_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountDisconnectedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_disconnected(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountExpectedDeactivationDateUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_expected_deactivation_date_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountInferredBalancesRefreshFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_inferred_balances_refresh_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountInferredBalancesRefreshSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_inferred_balances_refresh_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountOwnershipRefreshFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_ownership_refresh_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountOwnershipRefreshSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_ownership_refresh_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountReactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_reactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountRefreshedBalanceEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_refreshed_balance(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountRefreshedOwnershipEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_refreshed_ownership(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountRefreshedTransactionsEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_refreshed_transactions(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_risk_intelligence_refresh_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountRiskIntelligenceRefreshSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_risk_intelligence_refresh_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountSupportedPaymentMethodTypesUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_supported_payment_method_types_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountTransactionsRefreshFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_transactions_refresh_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountTransactionsRefreshSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_transactions_refresh_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountUpcomingAccountNumberExpiryEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_upcoming_account_number_expiry(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1FinancialConnectionsAccountUpcomingDeactivationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_financial_connections_account_upcoming_deactivation(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionRedactedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_redacted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionRequiresInputEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_requires_input(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IdentityVerificationSessionVerifiedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_identity_verification_session_verified(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceDiscountAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_discount_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceDiscountRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_discount_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceFinalizationFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_finalization_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceFinalizedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_finalized(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceLineItemAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_line_item_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceLineItemPricingChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_line_item_pricing_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceLineItemQuantityChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_line_item_quantity_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceLineItemRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_line_item_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceMarkedUncollectibleEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_marked_uncollectible(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceOverdueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_overdue(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceOverpaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_overpaid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_paid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentActionRequiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_action_required(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentAttemptRequiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_attempt_required(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceSentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_sent(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceUpcomingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_upcoming(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceVoidedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_voided(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceWillBeDueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_will_be_due(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentOpenEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_open(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoicePaymentPaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoice_payment_paid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceitemAmountChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoiceitem_amount_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceitemCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoiceitem_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceitemDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoiceitem_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceitemDiscountAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoiceitem_discount_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1InvoiceitemDiscountRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_invoiceitem_discount_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationRequestEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_request(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationReversedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_reversed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingAuthorizationUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_authorization_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCardDeliveredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_card_delivered(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCardDeliveryFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_card_delivery_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCardReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_card_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCardShippedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_card_shipped(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardOfflinePinActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_offline_pin_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardOfflinePinBlockedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_offline_pin_blocked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardOfflinePinUpdatingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_offline_pin_updating(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardOnlinePinActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_online_pin_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardOnlinePinBlockedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_online_pin_blocked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardReplacedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_replaced(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_card_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderBillingAddressChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_billing_address_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderBlockedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_blocked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderRequirementsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_requirements_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderSpendingControlsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_spending_controls_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingCardholderUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_cardholder_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeFundsReinstatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_funds_reinstated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeFundsRescindedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_funds_rescinded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeLostEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_lost(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeSubmittedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_submitted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingDisputeWonEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_dispute_won(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingPersonalizationDesignActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_personalization_design_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingPersonalizationDesignCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_personalization_design_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingPersonalizationDesignDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_personalization_design_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingPersonalizationDesignRejectedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_personalization_design_rejected(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingPersonalizationDesignUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_personalization_design_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenMigratedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_migrated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenSuspendedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_suspended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTokenUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_token_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTransactionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_transaction_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTransactionDisputeLinkedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_transaction_dispute_linked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTransactionPurchaseDetailsReceiptUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_transaction_purchase_details_receipt_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1IssuingTransactionUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_issuing_transaction_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1MandateActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_mandate_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1MandateInactiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_mandate_inactive(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1MandatePendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_mandate_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1MandateUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_mandate_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryAnomalousGuaranteedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_anomalous_guaranteed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryAuthenticatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_authenticated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryAuthorizedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_authorized(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryCaptureInitiatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_capture_initiated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryCaptureSettledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_capture_settled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryGuaranteedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_guaranteed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryInitiatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_initiated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryRefundFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_refund_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryRefundInitiatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_refund_initiated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentAttemptRecordEntryRefundedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_attempt_record_entry_refunded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentAmountCapturableUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_amount_capturable_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentPartiallyFundedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_partially_funded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentPaymentFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_payment_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentRequiresActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_requires_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentRequiresCaptureEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_requires_capture(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentRequiresReauthorizationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_requires_reauthorization(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentIntentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_intent_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentLinkActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_link_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentLinkCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_link_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentLinkDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_link_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentLinkUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_link_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodAllowRedisplayChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_allow_redisplay_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodAttachedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_attached(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodAutomaticallyUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_automatically_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodDetachedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_detached(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PaymentMethodUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payment_method_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutInTransitEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_in_transit(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutPaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_paid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutReconciliationCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_reconciliation_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PayoutUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_payout_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonAddressChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_address_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonIdNumberChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_id_number_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonRelationshipChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_relationship_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonRequirementsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_requirements_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PersonUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_person_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PlanCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_plan_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PlanDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_plan_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PlanUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_plan_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceLookupKeyChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_lookup_key_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceTaxBehaviorChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_tax_behavior_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PriceUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_price_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductDefaultPriceChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_default_price_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductTaxCodeChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_tax_code_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ProductUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_product_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PromotionCodeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_promotion_code_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PromotionCodeFullyRedeemedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_promotion_code_fully_redeemed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1PromotionCodeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_promotion_code_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1QuoteAcceptedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_quote_accepted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1QuoteCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_quote_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1QuoteCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_quote_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1QuoteFinalizedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_quote_finalized(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RadarEarlyFraudWarningActionableChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_radar_early_fraud_warning_actionable_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RadarEarlyFraudWarningCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_radar_early_fraud_warning_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RadarEarlyFraudWarningUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_radar_early_fraud_warning_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundRequiresActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_requires_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1RefundUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_refund_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReportingReportTypeDataAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_reporting_report_type_data_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReserveHoldReleaseScheduleChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_reserve_hold_release_schedule_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReservePlanPercentChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_reserve_plan_percent_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReviewApprovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_review_approved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReviewClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_review_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1ReviewOpenedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_review_opened(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentRequiresActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_requires_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentRequiresConfirmationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_requires_confirmation(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentRequiresPaymentMethodEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_requires_payment_method(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentSetupFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_setup_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SetupIntentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_setup_intent_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SigmaScheduledQueryRunCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_sigma_scheduled_query_run_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceChargeableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_chargeable(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceConsumedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_consumed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceMandateNotificationPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_mandate_notification_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceMandateNotificationSubmittedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_mandate_notification_submitted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceMandateRevokedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_mandate_revoked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourcePendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceRefundAttributesRequiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_refund_attributes_required(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceTransactionFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_transaction_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceTransactionPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_transaction_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SourceTransactionSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_source_transaction_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleAbortedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_aborted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleExpiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_expiring(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseAddedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_added(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseDefaultTaxRatesChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_default_tax_rates_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseEndDateChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_end_date_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionSchedulePhaseTrialEndChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_phase_trial_end_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleReleasedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_released(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1SubscriptionScheduleUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_subscription_schedule_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxSettingsActiveEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_settings_active(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxSettingsPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_settings_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxSettingsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_settings_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxRateActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_rate_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxRateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_rate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxRateDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_rate_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TaxRateUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_tax_rate_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TerminalReaderActionFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_terminal_reader_action_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TerminalReaderActionSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_terminal_reader_action_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TerminalReaderActionUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_terminal_reader_action_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TestHelpersTestClockAdvancingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_test_helpers_test_clock_advancing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TestHelpersTestClockCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_test_helpers_test_clock_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TestHelpersTestClockDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_test_helpers_test_clock_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TestHelpersTestClockInternalFailureEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_test_helpers_test_clock_internal_failure(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TestHelpersTestClockReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_test_helpers_test_clock_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TopupCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_topup_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TopupCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_topup_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TopupFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_topup_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TopupReversedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_topup_reversed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TopupSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_topup_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TransferCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_transfer_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TransferReversedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_transfer_reversed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TransferUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_transfer_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TreasuryReceivedDebitFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_treasury_received_debit_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V1TreasuryReceivedDebitSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v1_treasury_received_debit_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCollectionBlockedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_collection_blocked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCollectionCurrentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_collection_current(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCollectionPastDueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_collection_past_due(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCollectionUnpaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_collection_unpaid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractEndedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_ended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermPricingOverrideEndedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_pricing_override_ended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermPricingOverrideStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_pricing_override_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermRecurringPriceEndedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_recurring_price_ended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermRecurringPriceStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_recurring_price_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermScheduledFeeServicePeriodEndedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_scheduled_fee_service_period_ended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermScheduledFeeServicePeriodStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_scheduled_fee_service_period_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingContractTermUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_contract_term_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingLicenseFeeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_license_fee_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingLicenseFeeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_license_fee_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingLicenseFeeVersionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_license_fee_version_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingLicensedItemCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_licensed_item_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingLicensedItemUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_licensed_item_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingMeteredItemCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_metered_item_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingMeteredItemUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_metered_item_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanComponentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_component_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanComponentUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_component_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionCollectionAwaitingCustomerActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_collection_awaiting_customer_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionCollectionCurrentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_collection_current(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionCollectionPastDueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_collection_past_due(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionCollectionPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_collection_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionCollectionUnpaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_collection_unpaid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionServicingActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_servicing_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionServicingCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_servicing_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanSubscriptionServicingPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_subscription_servicing_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingPricingPlanVersionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_pricing_plan_version_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardCustomPricingUnitOverageRateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_custom_pricing_unit_overage_rate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardRateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_rate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCollectionAwaitingCustomerActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_collection_awaiting_customer_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCollectionCurrentEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_collection_current(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCollectionPastDueEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_collection_past_due(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCollectionPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_collection_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionCollectionUnpaidEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_collection_unpaid(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionServicingActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_servicing_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionServicingCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_servicing_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardSubscriptionServicingPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_subscription_servicing_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2BillingRateCardVersionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_billing_rate_card_version_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CommerceProductCatalogImportsFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_commerce_product_catalog_imports_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CommerceProductCatalogImportsProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_commerce_product_catalog_imports_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CommerceProductCatalogImportsSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_commerce_product_catalog_imports_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CommerceProductCatalogImportsSucceededWithErrorsEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_commerce_product_catalog_imports_succeeded_with_errors(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountClosedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_closed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountConnectedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_connected(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountDisconnectedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_disconnected(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationCardCreatorCapabilityStatusUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_card_creator_capability_status_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationCardCreatorUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_card_creator_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationCustomerCapabilityStatusUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_customer_capability_status_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationCustomerUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_customer_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationMerchantCapabilityStatusUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_merchant_capability_status_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationMerchantUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_merchant_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationMoneyManagerCapabilityStatusUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_money_manager_capability_status_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationMoneyManagerUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_money_manager_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationRecipientCapabilityStatusUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_recipient_capability_status_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingConfigurationRecipientUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_configuration_recipient_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingDefaultsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_defaults_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingFutureRequirementsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_future_requirements_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingIdentityUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_identity_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountIncludingRequirementsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_including_requirements_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountLinkReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_link_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergeFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergePendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergeRevertedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_reverted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergeSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountMergeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_merge_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountPersonCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_person_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountPersonDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_person_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountPersonUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_person_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreAccountSignalsFraudulentWebsiteReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_account_signals_fraudulent_website_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestApprovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_approved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestRejectedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_rejected(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreApprovalRequestSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_approval_request_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobBatchFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_batch_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobReadyForUploadEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_ready_for_upload(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobTimeoutEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_timeout(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobUploadTimeoutEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_upload_timeout(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobValidatingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_validating(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreBatchJobValidationFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_batch_job_validation_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreClaimableSandboxClaimedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_claimable_sandbox_claimed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreClaimableSandboxCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_claimable_sandbox_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreClaimableSandboxExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_claimable_sandbox_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreClaimableSandboxExpiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_claimable_sandbox_expiring(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreClaimableSandboxUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_claimable_sandbox_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreEventDestinationPingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_event_destination_ping(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthApiErrorFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_api_error_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthApiErrorResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_api_error_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthApiLatencyFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_api_latency_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthApiLatencyResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_api_latency_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthAuthorizationRateDropFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_authorization_rate_drop_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthAuthorizationRateDropResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_authorization_rate_drop_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthCustomPaymentMethodAdapterDegradedFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_custom_payment_method_adapter_degraded_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthCustomPaymentMethodAdapterDegradedResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_custom_payment_method_adapter_degraded_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthElementsErrorFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_elements_error_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthElementsErrorResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_elements_error_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthEventGenerationFailureResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_event_generation_failure_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthFraudRateIncreasedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_fraud_rate_increased(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthInvoiceCountDroppedFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_invoice_count_dropped_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthInvoiceCountDroppedResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_invoice_count_dropped_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthIssuingAuthorizationRequestErrorsFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_issuing_authorization_request_errors_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthIssuingAuthorizationRequestErrorsResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_issuing_authorization_request_errors_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthIssuingAuthorizationRequestTimeoutFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_issuing_authorization_request_timeout_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthIssuingAuthorizationRequestTimeoutResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_issuing_authorization_request_timeout_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthMeterEventSummariesDelayedFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_meter_event_summaries_delayed_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthMeterEventSummariesDelayedResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_meter_event_summaries_delayed_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthMetronomeNotificationLatencyFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_metronome_notification_latency_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthMetronomeNotificationLatencyResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_metronome_notification_latency_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthPaymentMethodErrorFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_payment_method_error_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthPaymentMethodErrorResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_payment_method_error_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_payment_method_maintenance_window_rescheduled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthPaymentMethodMaintenanceWindowScheduledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_payment_method_maintenance_window_scheduled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthSepaDebitDelayedFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_sepa_debit_delayed_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthSepaDebitDelayedResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_sepa_debit_delayed_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthTrafficVolumeDropFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_traffic_volume_drop_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthTrafficVolumeDropResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_traffic_volume_drop_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthWebhookLatencyFiringEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_webhook_latency_firing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreHealthWebhookLatencyResolvedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_health_webhook_latency_resolved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenAuthorizationRequirementsChangedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_authorization_requirements_changed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenDeactivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_deactivated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenDetailsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_details_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenSuspendedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_suspended(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultNetworkTokenUnderlyingCardUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_network_token_underlying_card_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultOutboundRouteCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_outbound_route_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultOutboundRouteDeletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_outbound_route_deleted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2CoreVaultOutboundRouteUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_core_vault_outbound_route_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataQueryRunCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_query_run_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataQueryRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_query_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataQueryRunSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_query_run_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataQueryRunUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_query_run_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportRunCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_report_run_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_report_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportRunSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_report_run_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportRunUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_report_run_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportingQueryRunCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_reporting_query_run_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportingQueryRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_reporting_query_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportingQueryRunSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_reporting_query_run_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2DataReportingQueryRunUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_data_reporting_query_run_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendExtensionRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_extension_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendObjectDefinitionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_object_definition_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendObjectDefinitionVersionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_object_definition_version_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendWorkflowRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_workflow_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendWorkflowRunStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_workflow_run_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ExtendWorkflowRunSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_extend_workflow_run_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyDefaultSecretRevealedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_default_secret_revealed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyPermissionsUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_permissions_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyRotatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_rotated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamApiKeyUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_api_key_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantApprovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_approved(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantDeniedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_denied(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantRemovedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_removed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantRequestedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_requested(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2IamStripeAccessGrantUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_iam_stripe_access_grant_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementAdjustmentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_adjustment_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDebitDisputeFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_debit_dispute_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDebitDisputeSubmittedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_debit_dispute_submitted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDebitDisputeSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_debit_dispute_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDisputeCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_dispute_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDisputeLostEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_dispute_lost(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDisputeUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_dispute_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDisputeWonEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_dispute_won(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementDisputeAdjustmentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_dispute_adjustment_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementEarnedCreditSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_earned_credit_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountWalletExportCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_wallet_export_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountWalletExportPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_wallet_export_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountWalletExportReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_wallet_export_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountStatementCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_statement_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAccountStatementRestatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_account_statement_restated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAddressActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_address_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFinancialAddressFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_financial_address_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentRequiresActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_requires_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentRequiresConfirmationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_requires_confirmation(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementFundingIntentValidatingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_funding_intent_validating(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCheckFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_check_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCheckProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_check_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCheckQueuedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_check_queued(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCheckReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_check_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCheckSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_check_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundFundingUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_funding_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferBankDebitFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_bank_debit_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferBankDebitProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_bank_debit_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferBankDebitQueuedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_bank_debit_queued(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferBankDebitReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_bank_debit_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferBankDebitSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_bank_debit_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferMandateActivatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_mandate_activated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferMandateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_mandate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferMandateExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_mandate_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferMandateRefusedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_mandate_refused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementInboundTransferMandateRevokedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_inbound_transfer_mandate_revoked(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentPostedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_posted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentUnderReviewEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_under_review(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundPaymentUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_payment_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferPostedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_posted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferUnderReviewEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_under_review(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementOutboundTransferUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_outbound_transfer_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentPostedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_posted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentProcessingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_processing(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentRequiresActionEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_requires_action(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutIntentUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_intent_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutMethodCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_method_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementPayoutMethodUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_payout_method_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedCreditAvailableEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_credit_available(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedCreditFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_credit_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedCreditReturnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_credit_returned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedCreditSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_credit_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitPendingEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_pending(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitScheduledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_scheduled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitMandateCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_mandate_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitMandateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_mandate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitMandateExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_mandate_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitMandatePendingCancellationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_mandate_pending_cancellation(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementReceivedDebitMandateUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_received_debit_mandate_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementRecipientVerificationCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_recipient_verification_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementRecipientVerificationUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_recipient_verification_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementRewardProgramRewardEarnedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_reward_program_reward_earned(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementRewardProgramRewardReversedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_reward_program_reward_reversed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementSpendingMandateCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_spending_mandate_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementSpendingMandateCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_spending_mandate_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementSpendingMandateExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_spending_mandate_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementSpendingMandatePendingCancellationEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_spending_mandate_pending_cancellation(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementSpendingMandateUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_spending_mandate_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementTransactionCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_transaction_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2MoneyManagementTransactionUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_money_management_transaction_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2OrchestratedCommerceAgreementConfirmedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_orchestrated_commerce_agreement_confirmed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2OrchestratedCommerceAgreementCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_orchestrated_commerce_agreement_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2OrchestratedCommerceAgreementPartiallyConfirmedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_orchestrated_commerce_agreement_partially_confirmed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2OrchestratedCommerceAgreementTerminatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_orchestrated_commerce_agreement_terminated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentAttemptFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_attempt_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentAttemptStartedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_attempt_started(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentPausedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_paused(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentResumedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_resumed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsOffSessionPaymentSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_off_session_payment_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentErroredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_errored(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentFundsNotReceivedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_funds_not_received(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentMatchedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_matched(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentNotFoundEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_not_found(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentSettledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_settled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentSubmittedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_submitted(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentSplitCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_split_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentSplitCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_split_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2PaymentsSettlementAllocationIntentSplitSettledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_payments_settlement_allocation_intent_split_settled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ReportingReportRunCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_reporting_report_run_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ReportingReportRunFailedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_reporting_report_run_failed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ReportingReportRunSucceededEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_reporting_report_run_succeeded(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2ReportingReportRunUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_reporting_report_run_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2RiskEvaluationOutcomeDelinquencyReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_risk_evaluation_outcome_delinquency_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountEvaluationCompleteEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_evaluation_complete(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountSignalCustomerRiskReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_signal_customer_risk_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountSignalFraudulentMerchantReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_signal_fraudulent_merchant_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountSignalFraudulentWebsiteReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_signal_fraudulent_website_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountSignalMerchantDelinquencyReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_signal_merchant_delinquency_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsAccountSignalPaymentDelinquencyExposureReadyEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_account_signal_payment_delinquency_exposure_ready(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationCanceledEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluation_canceled(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationCompletedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluation_completed(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationCreatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluation_created(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationExpiredEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluation_expired(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationUpdatedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluation_updated(&blk);
    end
    
    sig do
      params(blk: T.proc.params(event_notification: ::Stripe::Events::V2SignalsPaymentRetryEvaluationsRetryRecommendedEventNotification, client: ::Stripe::StripeClient).void).void
    end
    def on_v2_signals_payment_retry_evaluations_retry_recommended(&blk);
    end
    
    
    # event-handler-methods: The end of the section generated from our OpenAPI spec
  end

  # Verifies incoming webhook signatures before routing events to the callbacks
  # registered on it.
  class StripeEventNotificationHandler < StripeEventNotificationHandlerBase
    sig do
      params(
        client: ::Stripe::StripeClient,
        webhook_secret: String,
        on_unhandled_handler: T.proc.params(
          event_notification: ::Stripe::V2::Core::EventNotification,
          client: ::Stripe::StripeClient,
          details: ::Stripe::UnhandledNotificationDetails).void)
        .void
    end
    def initialize(client, webhook_secret, &on_unhandled_handler); end

    sig do
      params(
        client: ::Stripe::StripeClient,
        on_unhandled_handler: T.proc.params(
          event_notification: ::Stripe::V2::Core::EventNotification,
          client: ::Stripe::StripeClient,
          details: ::Stripe::UnhandledNotificationDetails).void)
        .returns(::Stripe::StripeEventNotificationHandlerWithoutVerification)
    end
    def self.without_verification(client, &on_unhandled_handler); end

    sig do
      params(
        webhook_body: String,
        sig_header: String
      )
        .void
    end
    def handle(webhook_body, sig_header); end
  end

  # A variant of StripeEventNotificationHandler that parses events without verifying webhook signatures. Intended for pre-authenticated channels like AWS EventBridge, Azure Event Grid, or your own pre-authenticated queuing system.
  #
  # Prefer `StripeEventNotificationHandler#without_verification()` or `client.notification_handler_without_verification()` instead of constructing it directly.
  class StripeEventNotificationHandlerWithoutVerification < StripeEventNotificationHandlerBase
    sig do
      params(
        webhook_body: String
      )
        .void
    end
    def handle(webhook_body); end
  end
end
