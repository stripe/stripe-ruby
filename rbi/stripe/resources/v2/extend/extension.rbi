# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Extend
      # An Extension exposes installed functionality and its available versions to an account.
      class Extension < APIResource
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
        # Time at which the object was created.
        sig { returns(String) }
        def created; end
        # Current description of the Extension.
        sig { returns(T.nilable(String)) }
        def description; end
        # Unique identifier of the Extension.
        sig { returns(String) }
        def id; end
        # Whether an existing usage in this account references the Extension.
        sig { returns(T::Boolean) }
        def in_use; end
        # Interface implemented by the Extension.
        sig { returns(String) }
        def interface_id; end
        # Composite identifier of the newest available version, or null when none is available.
        sig { returns(T.nilable(String)) }
        def latest_available_version; end
        # Whether the object belongs to live mode or test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # Current display name of the Extension.
        sig { returns(String) }
        def name; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
      end
    end
  end
end