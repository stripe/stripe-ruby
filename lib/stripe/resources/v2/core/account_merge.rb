# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      # An Account Merge tracks an asynchronous merge of a source resource onto a target Account. It contains the source and target identifiers, the current merge status, and any recorded errors and guidance for resolving them.
      # <!-- -->
      # The merge unifies separate representations of the same person or business into a single Account v2 with multiple configurations. After the merge, the source's associated resources are available through the target Account. The merge preserves balances and transaction history and prepares eligible credentials for use on the target. The target keeps its ID, and its identity remains the primary identity of the merged Account.
      # <!-- -->
      # Stripe checks corresponding fields on the source and target for conflicts before merging. If a corresponding field is `null` on the source and set on the target, Stripe fills the source field with the target value. Stripe combines metadata from both resources.
      # <!-- -->
      # In private preview, the source can be a [Customer](https://docs.stripe.com/api/customers/object) that doesn't already exist as an Account v2. The target can be an Account v2 with a merchant, money manager, or recipient configuration.
      class AccountMerge < APIResource
        OBJECT_NAME = "v2.core.account_merge"
        def self.object_name
          "v2.core.account_merge"
        end

        class Error < ::Stripe::StripeObject
          class ImpactedFields < ::Stripe::StripeObject
            # The field path or metadata key on the source.
            attr_reader :source_field
            # The field path or metadata key on the target Account.
            attr_reader :target_field

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # A machine-readable code identifying the error. Stripe can add new codes over time.
          attr_reader :code
          # A list of Account configurations associated with the error. `null` if the error doesn't identify any impacted configurations.
          attr_reader :impacted_configurations
          # A reference to the pair of field paths or metadata keys on the source and target associated with the error. `null` if the error doesn't identify a pair.
          attr_reader :impacted_fields
          # Whether or not the user can take an action to resolve the error.
          attr_reader :resolvable

          def self.inner_class_types
            @inner_class_types = { impacted_fields: ImpactedFields }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Source < ::Stripe::StripeObject
          # ID of the [Customer](https://docs.stripe.com/api/customers/object).
          attr_reader :customer
          # The type of source resource.
          attr_reader :type

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class StatusDetails < ::Stripe::StripeObject
          # A machine-readable code that explains the current merge status.
          attr_reader :code
          # The action the user can take, if any, to proceed with the merge.
          attr_reader :resolution

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The ID of the target [Account](https://docs.stripe.com/api/v2/core/accounts) for the merge.
        attr_reader :account
        # Time at which the object was created. Represented as an RFC 3339 date and time in UTC with millisecond precision, for example, `2022-09-18T13:22:18.123Z`.
        attr_reader :created
        # Errors recorded for the latest merge submission. Stripe can compute errors during submission or asynchronously afterward.
        # To recompute the errors for a failed merge, resubmit it with the same source and target.
        # Retrieving the merge or updating the source or target doesn't recompute the errors.
        # When listing, `errors` is `null` unless requested with `include=errors`; when included and no errors are recorded, it's an empty array.
        attr_reader :errors
        # Unique identifier for the object.
        attr_reader :id
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Whether the merge uses values from the source to fill otherwise conflicting `null` fields on the target Account.
        attr_reader :populate_null_target_fields_from_source
        # Time at which the merge was reverted. Represented as an RFC 3339 date and time in UTC with millisecond precision. `null` if the merge hasn't been reverted.
        attr_reader :reverted_at
        # The source resource for the merge.
        attr_reader :source
        # The current status of the merge.
        attr_reader :status
        # Details about the current status and any action the user can take. `null` if the merge succeeded or was reverted.
        attr_reader :status_details

        def self.inner_class_types
          @inner_class_types = { errors: Error, source: Source, status_details: StatusDetails }
        end

        def self.field_remappings
          @field_remappings = {}
        end
      end
    end
  end
end
