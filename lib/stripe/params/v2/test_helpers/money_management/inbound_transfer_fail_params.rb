# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module TestHelpers
      module MoneyManagement
        class InboundTransferFailParams < ::Stripe::RequestParams
          # The failure reason to attach to the failed InboundTransfer.
          attr_accessor :failure_reason

          def initialize(failure_reason: nil)
            @failure_reason = failure_reason
          end
        end
      end
    end
  end
end
