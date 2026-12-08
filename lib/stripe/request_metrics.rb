# frozen_string_literal: true

require "securerandom"

module Stripe
  # StripeRequestMetrics tracks metadata to be reported to stripe for metrics
  # collection
  class StripeRequestMetrics
    # The Stripe request ID of the response, if there was one.
    attr_accessor :request_id

    # The HTTP status of the response, if one was received.
    attr_accessor :http_status

    # One of :timeout, :connection_error, :invalid_response or :api_error
    # when the request did not complete successfully.
    attr_accessor :error

    # Request start time as epoch milliseconds.
    attr_accessor :request_start_ms

    # Number of times the request was retried.
    attr_accessor :retry_count

    # A unique identifier for this metric.
    attr_accessor :request_metric_id

    # Request duration in milliseconds
    attr_accessor :request_duration_ms

    # list of names of tracked behaviors associated with this request
    attr_accessor :usage

    def initialize(request_id, request_duration_ms, usage: [], http_status: nil,
                   error: nil, request_start_ms: nil, retry_count: nil,
                   request_metric_id: nil)
      self.request_id = request_id
      self.request_duration_ms = request_duration_ms
      self.usage = usage
      self.http_status = http_status
      self.error = error
      self.request_start_ms = request_start_ms
      self.retry_count = retry_count
      self.request_metric_id = request_metric_id
    end

    def payload
      ret = {
        request_id: request_id.to_s.empty? ? nil : request_id,
        http_status: http_status,
        error: error&.to_s,
        request_start_ms: request_start_ms,
        retry_count: retry_count,
        request_duration_ms: request_duration_ms,
        request_metric_id: request_metric_id,
      }.compact
      ret[:usage] = usage if !usage.nil? && !usage.empty?
      ret
    end
  end

  # Helpers for turning the outcome of a request into telemetry that is sent
  # with the next request on the same requestor.
  module RequestMetrics
    TIMEOUT_ERRORS = [Net::OpenTimeout, Net::ReadTimeout, Errno::ETIMEDOUT].freeze

    # Builds the outcome for a request that failed terminally, or returns nil
    # for errors that are re-raised unchanged and so are not recorded.
    # `network_errors` is the list of network error classes the requestor
    # handles.
    def self.failure_outcome(error, request_id:, request_start_ms:, retry_count:, network_errors:)
      outcome = { request_start_ms: request_start_ms, retry_count: retry_count }
      case error
      when Stripe::StripeError
        outcome[:request_id] = request_id
        outcome[:http_status] = error.http_status
        outcome[:error] = error.json_body.nil? ? :invalid_response : :api_error
      when *network_errors
        outcome[:error] = timeout_error?(error) ? :timeout : :connection_error
      else
        return nil
      end
      outcome
    end

    def self.timeout_error?(error)
      TIMEOUT_ERRORS.any? { |klass| error.is_a?(klass) }
    end

    # Pushes the outcome onto `queue`. Telemetry must never change the result
    # of the API request, so any failure to record a metric is swallowed.
    def self.record(queue, outcome, request_duration, usage)
      request_duration_ms = ((request_duration || 0) * 1000).to_i
      queue << StripeRequestMetrics.new(
        outcome[:request_id], request_duration_ms,
        usage: usage,
        http_status: outcome[:http_status],
        error: outcome[:error],
        request_start_ms: outcome[:request_start_ms],
        retry_count: outcome[:retry_count],
        request_metric_id: SecureRandom.uuid
      )
    rescue StandardError
      nil
    end
  end
end
