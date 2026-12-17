# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      # The result of an Extension Version invocation.
      class ExtensionRun < APIResource
        class StatusDetails < ::Stripe::StripeObject
          class Failed < ::Stripe::StripeObject
            # Safe failure message without provider diagnostics or caller data.
            sig { returns(String) }
            def error_message; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Failure details, or null when the Run has not failed.
          sig { returns(T.nilable(Failed)) }
          def failed; end
          def self.inner_class_types
            @inner_class_types = {failed: Failed}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Account in which the invocation executed.
        sig { returns(String) }
        def account; end
        # Time at which execution completed.
        sig { returns(String) }
        def completed_at; end
        # Time at which the object was created.
        sig { returns(String) }
        def created; end
        # Composite identifier of the Extension Version invoked by this Run.
        sig { returns(String) }
        def extension_version; end
        # Unique identifier of the Run.
        sig { returns(String) }
        def id; end
        # Input provided to the invocation.
        sig { returns(T::Hash[String, T.untyped]) }
        def input; end
        # Whether the object belongs to live mode or test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Output returned by a successful invocation, or null when the Run has no successful output.
        sig { returns(T.nilable(T::Hash[String, T.untyped])) }
        def output; end
        # Time at which execution started.
        sig { returns(String) }
        def started_at; end
        # Execution status of the Run.
        sig { returns(String) }
        def status; end
        # Additional status details. The failed detail is null when the Run has succeeded.
        sig { returns(StatusDetails) }
        def status_details; end
      end
    end
  end
end