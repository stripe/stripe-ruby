# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module ProductCatalog
    # Trial offers let you define free or paid introductory pricing for a subscription item.
    # A TrialOffer specifies the price to charge during the trial, how many billing intervals
    # the trial lasts, and what price the subscription item transitions to when the trial ends.
    # You attach a TrialOffer to a subscription item
    # using `items[current_trial][trial_offer]` when creating or updating a subscription.
    class TrialOffer < APIResource
      class Duration < ::Stripe::StripeObject
        class Relative < ::Stripe::StripeObject
          # The number of iterations of the price's interval for this trial offer.
          sig { returns(Integer) }
          def iterations; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field relative
        sig { returns(T.nilable(Relative)) }
        def relative; end
        # The type of trial offer duration.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {relative: Relative}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class EndBehavior < ::Stripe::StripeObject
        class Transition < ::Stripe::StripeObject
          # The new price to use at the end of the trial offer period.
          sig { returns(T.any(String, ::Stripe::Price)) }
          def price; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field transition
        sig { returns(T.nilable(Transition)) }
        def transition; end
        # The type of behavior when the trial offer ends.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {transition: Transition}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Whether the trial offer is active. Set to false to archive the trial offer.
      sig { returns(T::Boolean) }
      def active; end
      # Attribute for field duration
      sig { returns(Duration) }
      def duration; end
      # Attribute for field end_behavior
      sig { returns(EndBehavior) }
      def end_behavior; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # A brief description of the trial offer, hidden from customers.
      sig { returns(T.nilable(String)) }
      def nickname; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # The price during the trial offer.
      sig { returns(T.any(String, ::Stripe::Price)) }
      def price; end
      # Creates a trial offer.
      sig {
        params(params: T.any(::Stripe::ProductCatalog::TrialOfferCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ProductCatalog::TrialOffer)
       }
      def self.create(params = {}, opts = {}); end

      # Returns a list of trial offers.
      sig {
        params(params: T.any(::Stripe::ProductCatalog::TrialOfferListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # Updates the specified trial offer by setting the values of the parameters passed. Any parameters not provided are left unchanged.
      sig {
        params(id: String, params: T.any(::Stripe::ProductCatalog::TrialOfferUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ProductCatalog::TrialOffer)
       }
      def self.update(id, params = {}, opts = {}); end
    end
  end
end