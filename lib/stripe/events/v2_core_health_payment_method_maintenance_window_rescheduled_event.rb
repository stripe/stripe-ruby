# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Events
    # Occurs when a payment method maintenance window is rescheduled.
    class V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEvent < Stripe::V2::Core::Event
      def self.lookup_type
        "v2.core.health.payment_method_maintenance_window.rescheduled"
      end

      class V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventData < ::Stripe::StripeObject
        class MaintenanceWindow < ::Stripe::StripeObject
          # The scheduled end time.
          attr_reader :ends_at
          # The payment method affected by maintenance.
          attr_reader :payment_method_type
          # The scheduled start time. Must be before ends_at.
          attr_reader :starts_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The insight ID.
        attr_reader :health_insight
        # The maintenance window.
        attr_reader :maintenance_window
        # A short description of the insight.
        attr_reader :summary

        def self.inner_class_types
          @inner_class_types = { maintenance_window: MaintenanceWindow }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end

      def self.inner_class_types
        @inner_class_types = { data: V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventData }
      end
      attr_reader :data
    end

    # Occurs when a payment method maintenance window is rescheduled.
    class V2CoreHealthPaymentMethodMaintenanceWindowRescheduledEventNotification < Stripe::V2::Core::EventNotification
      def self.lookup_type
        "v2.core.health.payment_method_maintenance_window.rescheduled"
      end
    end
  end
end
