# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module V2
    module Billing
      class ContractCancelParams < ::Stripe::RequestParams
        class EffectiveAt < ::Stripe::RequestParams
          # The cancellation timestamp. Required only when `type` is `timestamp`.
          sig { returns(T.nilable(String)) }
          def timestamp; end
          sig { params(_timestamp: T.nilable(String)).returns(T.nilable(String)) }
          def timestamp=(_timestamp); end
          # How to determine the cancellation timestamp.
          sig { returns(String) }
          def type; end
          sig { params(_type: String).returns(String) }
          def type=(_type); end
          sig { params(timestamp: T.nilable(String), type: String).void }
          def initialize(timestamp: nil, type: nil); end
        end
        class Term < ::Stripe::RequestParams
          class Term < ::Stripe::RequestParams
            # The ID of the term, for example `ctrm_123`. Required when `type` is `id`.
            sig { returns(T.nilable(String)) }
            def id; end
            sig { params(_id: T.nilable(String)).returns(T.nilable(String)) }
            def id=(_id); end
            # The `lookup_key` of the term, for example `seats`. Required when `type` is `lookup_key`.
            sig { returns(T.nilable(String)) }
            def lookup_key; end
            sig { params(_lookup_key: T.nilable(String)).returns(T.nilable(String)) }
            def lookup_key=(_lookup_key); end
            # How you identify the term: `id` or `lookup_key`.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig { params(id: T.nilable(String), lookup_key: T.nilable(String), type: String).void }
            def initialize(id: nil, lookup_key: nil, type: nil); end
          end
          # Whether Stripe prorates charges for partial service periods of this term: `prorated` or `none`. If you omit it,
          # Stripe uses the top-level `proration_behavior` of the request.
          sig { returns(T.nilable(String)) }
          def proration_behavior; end
          sig { params(_proration_behavior: T.nilable(String)).returns(T.nilable(String)) }
          def proration_behavior=(_proration_behavior); end
          # The term that this setting applies to, by ID or `lookup_key`.
          sig { returns(::Stripe::V2::Billing::ContractCancelParams::Term::Term) }
          def term; end
          sig {
            params(_term: ::Stripe::V2::Billing::ContractCancelParams::Term::Term).returns(::Stripe::V2::Billing::ContractCancelParams::Term::Term)
           }
          def term=(_term); end
          sig {
            params(proration_behavior: T.nilable(String), term: ::Stripe::V2::Billing::ContractCancelParams::Term::Term).void
           }
          def initialize(proration_behavior: nil, term: nil); end
        end
        # Optional cancellation comment.
        sig { returns(T.nilable(String)) }
        def comment; end
        sig { params(_comment: T.nilable(String)).returns(T.nilable(String)) }
        def comment=(_comment); end
        # When cancellation takes effect. Requests immediate cancellation if omitted.
        sig { returns(T.nilable(::Stripe::V2::Billing::ContractCancelParams::EffectiveAt)) }
        def effective_at; end
        sig {
          params(_effective_at: T.nilable(::Stripe::V2::Billing::ContractCancelParams::EffectiveAt)).returns(T.nilable(::Stripe::V2::Billing::ContractCancelParams::EffectiveAt))
         }
        def effective_at=(_effective_at); end
        # Optional cancellation feedback.
        sig { returns(T.nilable(String)) }
        def feedback; end
        sig { params(_feedback: T.nilable(String)).returns(T.nilable(String)) }
        def feedback=(_feedback); end
        # Extra data to add to the response. The response doesn't contain the contract's terms or billing settings unless you
        # include them. For example, pass `include: ["terms"]` to get the terms.
        sig { returns(T.nilable(T::Array[String])) }
        def include; end
        sig { params(_include: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
        def include=(_include); end
        # Whether Stripe prorates charges for partial service periods when the cancellation takes effect. With `prorated`,
        # Stripe credits the unused part of a period that the customer already paid for. With `none`, Stripe doesn't create
        # debits or credits. Defaults to `prorated`. To specify per-term proration behavior, use `terms`.
        sig { returns(T.nilable(String)) }
        def proration_behavior; end
        sig { params(_proration_behavior: T.nilable(String)).returns(T.nilable(String)) }
        def proration_behavior=(_proration_behavior); end
        # Proration settings for specific terms. Each entry overrides the top-level `proration_behavior` for one term. For
        # example, set `proration_behavior: "none"` for a term to not give a credit for that term only.
        sig { returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCancelParams::Term])) }
        def terms; end
        sig {
          params(_terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCancelParams::Term])).returns(T.nilable(T::Array[::Stripe::V2::Billing::ContractCancelParams::Term]))
         }
        def terms=(_terms); end
        sig {
          params(comment: T.nilable(String), effective_at: T.nilable(::Stripe::V2::Billing::ContractCancelParams::EffectiveAt), feedback: T.nilable(String), include: T.nilable(T::Array[String]), proration_behavior: T.nilable(String), terms: T.nilable(T::Array[::Stripe::V2::Billing::ContractCancelParams::Term])).void
         }
        def initialize(
          comment: nil,
          effective_at: nil,
          feedback: nil,
          include: nil,
          proration_behavior: nil,
          terms: nil
        ); end
      end
    end
  end
end