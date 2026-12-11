# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module MoneyManagement
      class FinancialAccountUpdateParams < ::Stripe::RequestParams
        class FlowSettings < ::Stripe::RequestParams
          class ReceivedDebits < ::Stripe::RequestParams
            class Ach < ::Stripe::RequestParams
              # Whether ACH received debits are enabled. Omit to preserve the current setting, which defaults to true.
              sig { returns(T.nilable(T::Boolean)) }
              def enabled; end
              sig { params(_enabled: T.nilable(T::Boolean)).returns(T.nilable(T::Boolean)) }
              def enabled=(_enabled); end
              # Whether ACH debits need a matching active SpendingMandate.
              # If `required`, every non-micro deposit ACH debit without an active SpendingMandate is rejected.
              # If `optional`, ACH debits are allowed with or without one.
              sig { returns(T.nilable(String)) }
              def mandate_behavior; end
              sig { params(_mandate_behavior: T.nilable(String)).returns(T.nilable(String)) }
              def mandate_behavior=(_mandate_behavior); end
              # Account-level per-debit limit. Set to null to clear the limit.
              sig { returns(T.nilable(::Stripe::V2::Amount)) }
              def transaction_limit; end
              sig {
                params(_transaction_limit: T.nilable(::Stripe::V2::Amount)).returns(T.nilable(::Stripe::V2::Amount))
               }
              def transaction_limit=(_transaction_limit); end
              sig {
                params(enabled: T.nilable(T::Boolean), mandate_behavior: T.nilable(String), transaction_limit: T.nilable(::Stripe::V2::Amount)).void
               }
              def initialize(enabled: nil, mandate_behavior: nil, transaction_limit: nil); end
            end
            # Settings for ACH received debits.
            sig {
              returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits::Ach))
             }
            def ach; end
            sig {
              params(_ach: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits::Ach)).returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits::Ach))
             }
            def ach=(_ach); end
            sig {
              params(ach: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits::Ach)).void
             }
            def initialize(ach: nil); end
          end
          # Settings for received debit flows.
          sig {
            returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits))
           }
          def received_debits; end
          sig {
            params(_received_debits: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits)).returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits))
           }
          def received_debits=(_received_debits); end
          sig {
            params(received_debits: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings::ReceivedDebits)).void
           }
          def initialize(received_debits: nil); end
        end
        # A descriptive name for the FinancialAccount, up to 50 characters long. This name appears in the Stripe Dashboard and embedded components.
        sig { returns(T.nilable(String)) }
        def display_name; end
        sig { params(_display_name: T.nilable(String)).returns(T.nilable(String)) }
        def display_name=(_display_name); end
        # Sparse flow setting updates. Omitting a field leaves its current value unchanged.
        sig {
          returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings))
         }
        def flow_settings; end
        sig {
          params(_flow_settings: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings)).returns(T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings))
         }
        def flow_settings=(_flow_settings); end
        # Set of key-value pairs that you can attach to the FinancialAccount. Individual keys can be unset by posting
        # null to them.
        sig { returns(T.nilable(T::Hash[String, T.nilable(String)])) }
        def metadata; end
        sig {
          params(_metadata: T.nilable(T::Hash[String, T.nilable(String)])).returns(T.nilable(T::Hash[String, T.nilable(String)]))
         }
        def metadata=(_metadata); end
        sig {
          params(display_name: T.nilable(String), flow_settings: T.nilable(::Stripe::V2::MoneyManagement::FinancialAccountUpdateParams::FlowSettings), metadata: T.nilable(T::Hash[String, T.nilable(String)])).void
         }
        def initialize(display_name: nil, flow_settings: nil, metadata: nil); end
      end
    end
  end
end