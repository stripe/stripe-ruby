# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module TestHelpers
      module MoneyManagement
        class InboundTransferFailParams < ::Stripe::RequestParams
          # The failure reason to attach to the failed InboundTransfer.
          attr_accessor :failure_reason
          # The ACH return code to simulate, such as `R01`. Supported only for ACH InboundTransfers. When `failure_reason` is omitted, it's derived from this code.
          attr_accessor :return_code

          def initialize(failure_reason: nil, return_code: nil)
            @failure_reason = failure_reason
            @return_code = return_code
          end
        end
      end
    end
  end
end
