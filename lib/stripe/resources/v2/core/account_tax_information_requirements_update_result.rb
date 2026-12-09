# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      # The result of an Account tax information requirements update. This does not indicate that tax information collection is complete.
      class AccountTaxInformationRequirementsUpdateResult < APIResource
        OBJECT_NAME = "v2.core.account_tax_information_requirements_update_result"
        def self.object_name
          "v2.core.account_tax_information_requirements_update_result"
        end

        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Whether the update completed successfully. This does not indicate that tax information collection is complete.
        attr_reader :success

        def self.inner_class_types
          @inner_class_types = {}
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
