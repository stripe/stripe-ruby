# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Billing
      class ContractCancelParams < ::Stripe::RequestParams
        class EffectiveAt < ::Stripe::RequestParams
          # The cancellation timestamp. Required only when `type` is `timestamp`.
          attr_accessor :timestamp
          # How to determine the cancellation timestamp.
          attr_accessor :type

          def initialize(timestamp: nil, type: nil)
            @timestamp = timestamp
            @type = type
          end
        end

        class Term < ::Stripe::RequestParams
          class Term < ::Stripe::RequestParams
            # The ID of the term, for example `ctrm_123`. Required when `type` is `id`.
            attr_accessor :id
            # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
            attr_accessor :lookup_key
            # How you identify the term: `id` or `lookup_key`.
            attr_accessor :type

            def initialize(id: nil, lookup_key: nil, type: nil)
              @id = id
              @lookup_key = lookup_key
              @type = type
            end
          end
          # Whether Stripe prorates charges for partial service periods of this term: `prorated` or `none`. If you omit it,
          # Stripe uses the top-level `proration_behavior` of the request.
          attr_accessor :proration_behavior
          # The term that this setting applies to, by ID or `lookup_key`.
          attr_accessor :term

          def initialize(proration_behavior: nil, term: nil)
            @proration_behavior = proration_behavior
            @term = term
          end
        end
        # Optional cancellation comment.
        attr_accessor :comment
        # When cancellation takes effect. Requests immediate cancellation if omitted.
        attr_accessor :effective_at
        # Optional cancellation feedback.
        attr_accessor :feedback
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        attr_accessor :include
        # Whether Stripe prorates charges for partial service periods when the cancellation takes effect. With `prorated`,
        # Stripe credits the unused part of a period that the customer already paid for. With `none`, Stripe doesn't create
        # debits or credits. Defaults to `prorated`. To specify per-term proration behavior, use `terms`.
        attr_accessor :proration_behavior
        # Proration settings for specific terms. Each entry overrides the top-level `proration_behavior` for one term. For
        # example, set `proration_behavior: "none"` for a term to not give a credit for that term only.
        attr_accessor :terms

        def initialize(
          comment: nil,
          effective_at: nil,
          feedback: nil,
          include: nil,
          proration_behavior: nil,
          terms: nil
        )
          @comment = comment
          @effective_at = effective_at
          @feedback = feedback
          @include = include
          @proration_behavior = proration_behavior
          @terms = terms
        end
      end
    end
  end
end
