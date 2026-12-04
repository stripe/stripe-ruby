# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Core
      # The result of an Account tax information requirements update. This does not indicate that tax information collection is complete.
      class AccountTaxInformationRequirementsUpdateResult < APIResource
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        sig { returns(T::Boolean) }
        def livemode; end
        # String representing the object's type. Objects of the same type share the same value of the object field.
        sig { returns(String) }
        def object; end
        # Whether the update completed successfully. This does not indicate that tax information collection is complete.
        sig { returns(T::Boolean) }
        def success; end
      end
    end
  end
end