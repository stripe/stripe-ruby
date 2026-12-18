# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Data
      # The `QueryRun` resource represents an execution of ad-hoc SQL. Once created, Stripe
      # processes the query. When the query has finished running, the object
      # provides a reference to the results. A `QueryRun` and its results are retained for 90 days
      # after the run completes. After that, Stripe deletes them and retrieving the `QueryRun`
      # returns a `404` error.
      class QueryRun < APIResource
        OBJECT_NAME = "v2.data.query_run"
        def self.object_name
          "v2.data.query_run"
        end

        class Query < ::Stripe::StripeObject
          # Ad-hoc SQL to execute. The maximum length is 100,000 characters.
          attr_reader :sql

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Result < ::Stripe::StripeObject
          class File < ::Stripe::StripeObject
            class Column < ::Stripe::StripeObject
              # The name of the column.
              attr_reader :name
              # The data type of the column.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class DownloadUrl < ::Stripe::StripeObject
              # The time that the URL expires.
              attr_reader :expires_at
              # The URL that can be used for accessing the file.
              attr_reader :url

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The schema of the result data.
            attr_reader :columns
            # The content type of the file.
            attr_reader :content_type
            # A pre-signed URL that allows secure, time-limited access to download the file.
            attr_reader :download_url
            # The total size of the file in bytes.
            attr_reader :size

            def self.inner_class_types
              @inner_class_types = { columns: Column, download_url: DownloadUrl }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = { size: :int64_string }
            end
          end

          class Inline < ::Stripe::StripeObject
            class Column < ::Stripe::StripeObject
              # The name of the column.
              attr_reader :name
              # The data type of the column.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Row < ::Stripe::StripeObject
              # The column data in this row, keyed by column name.
              attr_reader :data

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The schema of the result data.
            attr_reader :columns
            # Token for the next page of rows.
            attr_reader :next_page_url
            # Token for the previous page of rows.
            attr_reader :previous_page_url
            # The result rows, each represented as a map of column name to value.
            attr_reader :rows

            def self.inner_class_types
              @inner_class_types = { columns: Column, rows: Row }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The total number of columns in the result.
          attr_reader :col_count
          # File result with a download URL. This is the default result type.
          attr_reader :file
          # Inline result with data returned directly. Only present when requested via
          # `include[0]=result.inline`.
          attr_reader :inline
          # The total number of data rows in the result, excluding any header row.
          attr_reader :row_count

          def self.inner_class_types
            @inner_class_types = { file: File, inline: Inline }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              col_count: :int64_string,
              file: { kind: :object, fields: { size: :int64_string } },
              row_count: :int64_string,
            }
          end
        end

        class ResultOptions < ::Stripe::StripeObject
          # The compression applied to the generated result file. Defaults to `none`. This applies
          # only to downloadable file results.
          attr_reader :compression

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class StatusDetails < ::Stripe::StripeObject
          class QueryError < ::Stripe::StripeObject
            # A human-readable description of the error.
            attr_reader :message
            # A short identifier categorizing the type of error.
            attr_reader :type

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Time at which the run was canceled. Populated when the run is in the `canceled` state.
          attr_reader :canceled_at
          # Error code categorizing the reason the run failed.
          attr_reader :code
          # Error message with additional details about the failure.
          attr_reader :message
          # Errors found in the submitted SQL. Populated when the failure was caused by invalid SQL.
          attr_reader :query_errors

          def self.inner_class_types
            @inner_class_types = { query_errors: QueryError }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class StatusTransitions < ::Stripe::StripeObject
          # Time at which the run was canceled.
          attr_reader :canceled_at
          # Time at which the run failed.
          attr_reader :failed_at
          # Time at which the run succeeded.
          attr_reader :succeeded_at

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Usage < ::Stripe::StripeObject
          # The number of usage units the run consumed. This is a non-negative integer. It is 0 for a run that
          # failed or was canceled, and for a run that did no billable work, such as one served from the query
          # engine's cache or one that returned no rows. It is independent of credits, trials, and rates.
          attr_reader :units

          def self.inner_class_types
            @inner_class_types = {}
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = { units: :int64_string }
          end
        end
        # Time at which the `QueryRun` was created.
        attr_reader :created
        # Execution duration, rounded to the nearest second, including engine queuing and result streaming.
        # Excludes time queued before submission to the query engine and subsequent result-file preparation.
        # Null while running or when execution timing is unavailable.
        attr_reader :execution_seconds
        # The file format of the result. Only applicable when the result is a file.
        attr_reader :format
        # The unique identifier of the `QueryRun`.
        attr_reader :id
        # Whether the `QueryRun` was executed in live mode.
        attr_reader :livemode
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # The query that was submitted for execution.
        attr_reader :query
        # Time at which the data used by this query was last refreshed.
        attr_reader :refreshed_at
        # The result of the `QueryRun`, populated when it has completed.
        attr_reader :result
        # Settings applied to the generated result file.
        attr_reader :result_options
        # The current status of the `QueryRun`.
        attr_reader :status
        # Additional details about the current state of the `QueryRun`.
        attr_reader :status_details
        # Timestamps of when the `QueryRun` entered each terminal status.
        attr_reader :status_transitions
        # The usage the `QueryRun` consumed, for example `{"units": "2"}`. Populated only when you request
        # `usage` with `include` on retrieve or list. Null when you omit the include, always null on create,
        # and null while the run is queued or running. Also null, permanently, when usage is unavailable for
        # the run, such as a run that finished before usage charging was active for your account. Units are
        # independent of credits, trials, and rates.
        attr_reader :usage

        def self.inner_class_types
          @inner_class_types = {
            query: Query,
            result: Result,
            result_options: ResultOptions,
            status_details: StatusDetails,
            status_transitions: StatusTransitions,
            usage: Usage,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            result: {
              kind: :object,
              fields: {
                col_count: :int64_string,
                file: { kind: :object, fields: { size: :int64_string } },
                row_count: :int64_string,
              },
            },
            usage: { kind: :object, fields: { units: :int64_string } },
          }
        end
      end
    end
  end
end
