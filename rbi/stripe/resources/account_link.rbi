# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # Account Links are the means by which a Connect platform grants a connected account permission to access
  # Stripe-hosted applications, such as Connect Onboarding.
  #
  # Related guide: [Connect Onboarding](https://docs.stripe.com/connect/custom/hosted-onboarding)
  class AccountLink < APIResource
    class CollectionOptions < ::Stripe::StripeObject
      # Whether the platform asked Connect Onboarding to collect external account information from the connected account. Defaults to `true` when not specified.
      sig { returns(T::Boolean) }
      def external_account_collection; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # The collection options requested for this link. Present for `account_onboarding` and `account_update` links.
    sig { returns(T.nilable(CollectionOptions)) }
    def collection_options; end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def created; end
    # The timestamp at which this account link will expire.
    sig { returns(Integer) }
    def expires_at; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # The URL for the account link.
    sig { returns(String) }
    def url; end
    # Creates an AccountLink object that includes a single-use Stripe URL that the platform can redirect their user to in order to take them through the Connect Onboarding flow.
    sig {
      params(params: T.any(::Stripe::AccountLinkCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::AccountLink)
     }
    def self.create(params = {}, opts = {}); end
  end
end