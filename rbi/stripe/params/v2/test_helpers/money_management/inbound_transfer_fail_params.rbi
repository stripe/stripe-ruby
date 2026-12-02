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
          sig { params(failure_reason: T.nilable(String)).void }
          def initialize(failure_reason: nil); end
        end
      end
    end
  end
end