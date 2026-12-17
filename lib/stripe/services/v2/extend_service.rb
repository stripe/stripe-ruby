# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    class ExtendService < StripeService
      attr_reader :extensions, :object_definitions, :workflows, :workflow_runs

      def initialize(requestor)
        super
        @extensions = Stripe::V2::Extend::ExtensionService.new(@requestor)
        @object_definitions = Stripe::V2::Extend::ObjectDefinitionService.new(@requestor)
        @workflows = Stripe::V2::Extend::WorkflowService.new(@requestor)
        @workflow_runs = Stripe::V2::Extend::WorkflowRunService.new(@requestor)
      end
    end
  end
end
