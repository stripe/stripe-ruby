# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module MoneyManagement
      class FinancialAccountUpdateParams < ::Stripe::RequestParams
        class FlowSettings < ::Stripe::RequestParams
          class ReceivedDebits < ::Stripe::RequestParams
            class Ach < ::Stripe::RequestParams
              # Whether ACH received debits are enabled. Omit to preserve the current setting, which defaults to true.
              attr_accessor :enabled
              # Whether ACH debits need a matching active SpendingMandate.
              # If `required`, every non-micro deposit ACH debit without an active SpendingMandate is rejected.
              # If `optional`, ACH debits are allowed with or without one.
              attr_accessor :mandate_behavior
              # Account-level per-debit limit. Set to null to clear the limit.
              attr_accessor :transaction_limit

              def initialize(enabled: nil, mandate_behavior: nil, transaction_limit: nil)
                @enabled = enabled
                @mandate_behavior = mandate_behavior
                @transaction_limit = transaction_limit
              end
            end
            # Settings for ACH received debits.
            attr_accessor :ach

            def initialize(ach: nil)
              @ach = ach
            end
          end
          # Settings for received debit flows.
          attr_accessor :received_debits

          def initialize(received_debits: nil)
            @received_debits = received_debits
          end
        end
        # A descriptive name for the FinancialAccount, up to 50 characters long. This name appears in the Stripe Dashboard and embedded components.
        attr_accessor :display_name
        # Sparse flow setting updates. Omitting a field leaves its current value unchanged.
        attr_accessor :flow_settings
        # Set of key-value pairs that you can attach to the FinancialAccount. Individual keys can be unset by posting
        # null to them.
        attr_accessor :metadata

        def initialize(display_name: nil, flow_settings: nil, metadata: nil)
          @display_name = display_name
          @flow_settings = flow_settings
          @metadata = metadata
        end
      end
    end
  end
end
