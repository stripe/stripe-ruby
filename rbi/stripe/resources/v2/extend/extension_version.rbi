# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      # A published version of an Extension and the schemas needed to invoke it.
      class ExtensionVersion < APIResource
        class ParentDetails < ::Stripe::StripeObject
          class AppDetails < ::Stripe::StripeObject
            # Unique identifier of the App installation in the target account.
            sig { returns(T.nilable(String)) }
            def app_install; end
            # Public identifier of the App.
            sig { returns(T.nilable(String)) }
            def app_public_id; end
            # Unique identifier of the App.
            sig { returns(T.nilable(String)) }
            def id; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details of the App and its installation, or null when the Extension is not provided by an App.
          sig { returns(T.nilable(AppDetails)) }
          def app_details; end
          # Current description of the parent Extension.
          sig { returns(T.nilable(String)) }
          def description; end
          # Unique identifier of the parent Extension.
          sig { returns(String) }
          def id; end
          # Interface implemented by the parent Extension.
          sig { returns(String) }
          def interface_id; end
          # Current display name of the parent Extension.
          sig { returns(String) }
          def name; end
          def self.inner_class_types
            @inner_class_types = {app_details: AppDetails}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Schemas < ::Stripe::StripeObject
          class Configuration < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            sig { returns(T::Hash[String, T.untyped]) }
            def json_schema; end
            # Format of the schema definition.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Input < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            sig { returns(T::Hash[String, T.untyped]) }
            def json_schema; end
            # Format of the schema definition.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Output < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            sig { returns(T::Hash[String, T.untyped]) }
            def json_schema; end
            # Format of the schema definition.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Configuration schema for product consumers such as Billing, not API invocation.
          sig { returns(Configuration) }
          def configuration; end
          # Schema for all caller-provided invocation arguments.
          sig { returns(Input) }
          def input; end
          # Schema for the invocation result.
          sig { returns(Output) }
          def output; end
          def self.inner_class_types
            @inner_class_types = {configuration: Configuration, input: Input, output: Output}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Time at which the object was created.
        sig { returns(String) }
        def created; end
        # Reason this version cannot accept a new invocation, or null when it is available.
        sig { returns(T.nilable(String)) }
        def eligibility_reason; end
        # Unique identifier of the parent Extension.
        sig { returns(String) }
        def extension; end
        # Composite identifier formed from the Extension ID, @, and the complete semantic version.
        sig { returns(String) }
        def id; end
        # Whether an existing usage in this account references this version.
        sig { returns(T::Boolean) }
        def in_use; end
        # Whether the object belongs to live mode or test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Current details of the parent Extension.
        sig { returns(ParentDetails) }
        def parent_details; end
        # Schemas for configuration and method input and output.
        sig { returns(Schemas) }
        def schemas; end
        # Lifecycle status of this version.
        sig { returns(String) }
        def status; end
        # Complete semantic version, including any prerelease and build metadata.
        sig { returns(String) }
        def version; end
      end
    end
  end
end