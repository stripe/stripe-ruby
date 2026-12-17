# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module TestHelpers
      module MoneyManagement
        class InboundTransferFailParams < ::Stripe::RequestParams
          # The failure reason to attach to the failed InboundTransfer.
          sig { returns(T.nilable(String)) }
          def failure_reason; end
          sig { params(_failure_reason: T.nilable(String)).returns(T.nilable(String)) }
          def failure_reason=(_failure_reason); end
          # The ACH return code to simulate, such as `R01`. Supported only for ACH InboundTransfers. When `failure_reason` is omitted, it's derived from this code.
          sig { returns(T.nilable(String)) }
          def return_code; end
          sig { params(_return_code: T.nilable(String)).returns(T.nilable(String)) }
          def return_code=(_return_code); end
          sig { params(failure_reason: T.nilable(String), return_code: T.nilable(String)).void }
          def initialize(failure_reason: nil, return_code: nil); end
        end
      end
    end
  end
end