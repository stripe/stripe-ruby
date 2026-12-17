# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      # The result of an Extension Version invocation.
      class ExtensionRun < APIResource
        OBJECT_NAME = "v2.extend.extension_run"
        def self.object_name
          "v2.extend.extension_run"
        end

        class StatusDetails < ::Stripe::StripeObject
          class Failed < ::Stripe::StripeObject
            # Safe failure message without provider diagnostics or caller data.
            attr_reader :error_message

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Failure details, or null when the Run has not failed.
          attr_reader :failed

          def self.inner_class_types
            @inner_class_types = { failed: Failed }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Account in which the invocation executed.
        attr_reader :account
        # Time at which execution completed.
        attr_reader :completed_at
        # Time at which the object was created.
        attr_reader :created
        # Composite identifier of the Extension Version invoked by this Run.
        attr_reader :extension_version
        # Unique identifier of the Run.
        attr_reader :id
        # Input provided to the invocation.
        attr_reader :input
        # Whether the object belongs to live mode or test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Output returned by a successful invocation, or null when the Run has no successful output.
        attr_reader :output
        # Time at which execution started.
        attr_reader :started_at
        # Execution status of the Run.
        attr_reader :status
        # Additional status details. The failed detail is null when the Run has succeeded.
        attr_reader :status_details

        def self.inner_class_types
          @inner_class_types = { status_details: StatusDetails }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
