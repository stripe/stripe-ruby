# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      # A published version of an Extension and the schemas needed to invoke it.
      class ExtensionVersion < APIResource
        OBJECT_NAME = "v2.extend.extension_version"
        def self.object_name
          "v2.extend.extension_version"
        end

        class ParentDetails < ::Stripe::StripeObject
          class AppDetails < ::Stripe::StripeObject
            # Unique identifier of the App installation in the target account.
            attr_reader :app_install
            # Public identifier of the App.
            attr_reader :app_public_id
            # Unique identifier of the App.
            attr_reader :id

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details of the App and its installation, or null when the Extension is not provided by an App.
          attr_reader :app_details
          # Current description of the parent Extension.
          attr_reader :description
          # Unique identifier of the parent Extension.
          attr_reader :id
          # Interface implemented by the parent Extension.
          attr_reader :interface_id
          # Current display name of the parent Extension.
          attr_reader :name

          def self.inner_class_types
            @inner_class_types = { app_details: AppDetails }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Schemas < ::Stripe::StripeObject
          class Configuration < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            attr_reader :json_schema
            # Format of the schema definition.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Input < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            attr_reader :json_schema
            # Format of the schema definition.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Output < ::Stripe::StripeObject
            # JSON Schema defining the accepted shape of the value.
            attr_reader :json_schema
            # Format of the schema definition.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Configuration schema for product consumers such as Billing, not API invocation.
          attr_reader :configuration
          # Schema for all caller-provided invocation arguments.
          attr_reader :input
          # Schema for the invocation result.
          attr_reader :output

          def self.inner_class_types
            @inner_class_types = { configuration: Configuration, input: Input, output: Output }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Time at which the object was created.
        attr_reader :created
        # Reason this version cannot accept a new invocation, or null when it is available.
        attr_reader :eligibility_reason
        # Unique identifier of the parent Extension.
        attr_reader :extension
        # Composite identifier formed from the Extension ID, @, and the complete semantic version.
        attr_reader :id
        # Whether an existing usage in this account references this version.
        attr_reader :in_use
        # Whether the object belongs to live mode or test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Current details of the parent Extension.
        attr_reader :parent_details
        # Schemas for configuration and method input and output.
        attr_reader :schemas
        # Lifecycle status of this version.
        attr_reader :status
        # Complete semantic version, including any prerelease and build metadata.
        attr_reader :version

        def self.inner_class_types
          @inner_class_types = { parent_details: ParentDetails, schemas: Schemas }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
