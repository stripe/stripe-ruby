# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module Billing
    # A billing alert is a resource that notifies you when a certain usage threshold on a meter is crossed. For example, you might create a billing alert to notify you when a certain user made 100 API requests.
    class Alert < APIResource
      extend Stripe::APIOperations::Create
      extend Stripe::APIOperations::List
      extend Stripe::APIOperations::NestedResource

      OBJECT_NAME = "billing.alert"
      def self.object_name
        "billing.alert"
      end

      nested_resource_class_methods :notification, operations: %i[list]

      class CreditBalanceThreshold < ::Stripe::StripeObject
        class Filter < ::Stripe::StripeObject
          # Limit the scope of the alert to this customer ID
          attr_reader :customer
          # Attribute for field type
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Lte < ::Stripe::StripeObject
          class CustomPricingUnit < ::Stripe::StripeObject
            class CustomPricingUnitDetails < ::Stripe::StripeObject
              # Time at which the object was created. Measured in seconds since the Unix epoch.
              attr_reader :created
              # The name of the custom pricing unit.
              attr_reader :display_name
              # Unique identifier for the object.
              attr_reader :id
              # A lookup key for the custom pricing unit.
              attr_reader :lookup_key
              # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
              attr_reader :metadata
              # The status of the custom pricing unit.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The custom pricing unit object.
            attr_reader :custom_pricing_unit_details
            # Unique identifier for the object.
            attr_reader :id
            # A positive decimal string representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = { custom_pricing_unit_details: CustomPricingUnitDetails }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { value: :decimal_string }
            end
          end

          class Monetary < ::Stripe::StripeObject
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
            attr_reader :currency
            # A positive integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The type of this balance. We currently only support `monetary` amounts.
          attr_reader :balance_type
          # The custom pricing unit amount.
          attr_reader :custom_pricing_unit
          # The monetary amount.
          attr_reader :monetary

          def self.inner_class_types
            @inner_class_types = { custom_pricing_unit: CustomPricingUnit, monetary: Monetary }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              custom_pricing_unit: {
                kind: :nullable,
                inner: { kind: :object, fields: { value: :decimal_string } },
              },
            }
          end
        end
        # The filters allow limiting the scope of this credit balance alert. You must specify only a customer filter at this time.
        attr_reader :filters
        # Attribute for field lte
        attr_reader :lte

        def self.inner_class_types
          @inner_class_types = { filters: Filter, lte: Lte }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            lte: {
              kind: :object,
              fields: {
                custom_pricing_unit: {
                  kind: :nullable,
                  inner: { kind: :object, fields: { value: :decimal_string } },
                },
              },
            },
          }
        end
      end

      class SpendThreshold < ::Stripe::StripeObject
        class Filters < ::Stripe::StripeObject
          # Filter by billing group ID.
          attr_reader :billing_group
          # Filter by pricing plan ID.
          attr_reader :pricing_plan
          # Filter by pricing plan subscription ID.
          attr_reader :pricing_plan_subscription

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Gte < ::Stripe::StripeObject
          class Amount < ::Stripe::StripeObject
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
            attr_reader :currency
            # A positive integer representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class CustomPricingUnit < ::Stripe::StripeObject
            class CustomPricingUnitDetails < ::Stripe::StripeObject
              # Time at which the object was created. Measured in seconds since the Unix epoch.
              attr_reader :created
              # The name of the custom pricing unit.
              attr_reader :display_name
              # Unique identifier for the object.
              attr_reader :id
              # A lookup key for the custom pricing unit.
              attr_reader :lookup_key
              # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
              attr_reader :metadata
              # The status of the custom pricing unit.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The custom pricing unit object.
            attr_reader :custom_pricing_unit_details
            # Unique identifier for the object.
            attr_reader :id
            # A positive decimal string representing the amount.
            attr_reader :value

            def self.inner_class_types
              @inner_class_types = { custom_pricing_unit_details: CustomPricingUnitDetails }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { value: :decimal_string }
            end
          end
          # The monetary amount. Present when type is `amount`.
          attr_reader :amount
          # The custom pricing unit amount. Present when type is `custom_pricing_unit`.
          attr_reader :custom_pricing_unit
          # The type of the threshold amount.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = { amount: Amount, custom_pricing_unit: CustomPricingUnit }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              custom_pricing_unit: {
                kind: :nullable,
                inner: { kind: :object, fields: { value: :decimal_string } },
              },
            }
          end
        end
        # Defines the period over which spend is aggregated.
        attr_reader :aggregation_period
        # Filters to scope the spend calculation.
        attr_reader :filters
        # Defines the granularity of spend aggregation.
        attr_reader :group_by
        # The threshold value configuration for a spend threshold alert.
        attr_reader :gte

        def self.inner_class_types
          @inner_class_types = { filters: Filters, gte: Gte }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            gte: {
              kind: :object,
              fields: {
                custom_pricing_unit: {
                  kind: :nullable,
                  inner: { kind: :object, fields: { value: :decimal_string } },
                },
              },
            },
          }
        end
      end

      class UsageThreshold < ::Stripe::StripeObject
        class Filter < ::Stripe::StripeObject
          # Limit the scope of the alert to this customer ID
          attr_reader :customer
          # Attribute for field type
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The filters allow limiting the scope of this usage alert. You can only specify up to one filter at this time.
        attr_reader :filters
        # The value at which this alert will trigger.
        attr_reader :gte
        # The [Billing Meter](/api/billing/meter) ID whose usage is monitored.
        attr_reader :meter
        # Defines how the alert will behave.
        attr_reader :recurrence

        def self.inner_class_types
          @inner_class_types = { filters: Filter }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Defines the type of the alert.
      attr_reader :alert_type
      # Encapsulates configuration of the alert to monitor billing credit balance.
      attr_reader :credit_balance_threshold
      # Unique identifier for the object.
      attr_reader :id
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      attr_reader :livemode
      # String representing the object's type. Objects of the same type share the same value.
      attr_reader :object
      # Encapsulates the alert's configuration to monitor spend on pricing plan subscriptions.
      attr_reader :spend_threshold
      # Status of the alert. This can be active, inactive or archived.
      attr_reader :status
      # Title of the alert.
      attr_reader :title
      # Encapsulates configuration of the alert to monitor usage on a specific [Billing Meter](https://docs.stripe.com/api/billing/meter).
      attr_reader :usage_threshold

      # Reactivates this alert, allowing it to trigger again.
      def activate(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/activate", { id: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Reactivates this alert, allowing it to trigger again.
      def self.activate(id, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/activate", { id: CGI.escape(id) }),
          params: params,
          opts: opts
        )
      end

      # Archives this alert, removing it from the list view and list results. You can still retrieve an archived alert, but you can't reactivate it. This is non-reversible.
      def archive(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/archive", { id: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Archives this alert, removing it from the list view and list results. You can still retrieve an archived alert, but you can't reactivate it. This is non-reversible.
      def self.archive(id, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/archive", { id: CGI.escape(id) }),
          params: params,
          opts: opts
        )
      end

      # Creates a billing alert
      def self.create(params = {}, opts = {})
        request_stripe_object(method: :post, path: "/v1/billing/alerts", params: params, opts: opts)
      end

      # Deactivates this alert, preventing it from triggering.
      def deactivate(params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/deactivate", { id: CGI.escape(self["id"]) }),
          params: params,
          opts: opts
        )
      end

      # Deactivates this alert, preventing it from triggering.
      def self.deactivate(id, params = {}, opts = {})
        request_stripe_object(
          method: :post,
          path: format("/v1/billing/alerts/%<id>s/deactivate", { id: CGI.escape(id) }),
          params: params,
          opts: opts
        )
      end

      # Lists billing active and inactive alerts
      def self.list(params = {}, opts = {})
        request_stripe_object(method: :get, path: "/v1/billing/alerts", params: params, opts: opts)
      end

      def self.inner_class_types
        @inner_class_types = {
          credit_balance_threshold: CreditBalanceThreshold,
          spend_threshold: SpendThreshold,
          usage_threshold: UsageThreshold,
        }
      end

      def self.field_remappings
        @field_remappings = {}
      end

      def self.field_encodings
        @field_encodings = {
          credit_balance_threshold: {
            kind: :nullable,
            inner: {
              kind: :object,
              fields: {
                lte: {
                  kind: :object,
                  fields: {
                    custom_pricing_unit: {
                      kind: :nullable,
                      inner: { kind: :object, fields: { value: :decimal_string } },
                    },
                  },
                },
              },
            },
          },
          spend_threshold: {
            kind: :nullable,
            inner: {
              kind: :object,
              fields: {
                gte: {
                  kind: :object,
                  fields: {
                    custom_pricing_unit: {
                      kind: :nullable,
                      inner: { kind: :object, fields: { value: :decimal_string } },
                    },
                  },
                },
              },
            },
          },
        }
      end
    end
  end
end
