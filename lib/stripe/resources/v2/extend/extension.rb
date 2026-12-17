# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Extend
      # An Extension exposes installed functionality and its available versions to an account.
      class Extension < APIResource
        OBJECT_NAME = "v2.extend.extension"
        def self.object_name
          "v2.extend.extension"
        end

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
        # Time at which the object was created.
        attr_reader :created
        # Current description of the Extension.
        attr_reader :description
        # Unique identifier of the Extension.
        attr_reader :id
        # Whether an existing usage in this account references the Extension.
        attr_reader :in_use
        # Interface implemented by the Extension.
        attr_reader :interface_id
        # Composite identifier of the newest available version, or null when none is available.
        attr_reader :latest_available_version
        # Whether the object belongs to live mode or test mode.
        attr_reader :livemode
        # Current display name of the Extension.
        attr_reader :name
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object

        def self.inner_class_types
          @inner_class_types = { app_details: AppDetails }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
