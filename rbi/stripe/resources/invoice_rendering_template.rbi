# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  # Invoice Rendering Templates are used to configure how invoices are rendered on surfaces like the PDF. Invoice Rendering Templates
  # can be created from within the Dashboard, and they can be used over the API when creating invoices.
  class InvoiceRenderingTemplate < APIResource
    class LineItemPolicy < ::Stripe::StripeObject
      # A CEL expression that takes in a line item and returns a string indicating whether the line item should be 'hidden_if_zero' or 'visible'.
      #  If 'hidden_if_zero', the line item will be hidden if the line item's amount is zero on the invoice.
      #  If 'visible', the line item will be shown regardless of the line item's amount.
      sig { returns(T.nilable(String)) }
      def display; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class RenderingSettings < ::Stripe::StripeObject
      class InvoicePdf < ::Stripe::StripeObject
        class Block < ::Stripe::StripeObject
          class CustomHtmlCel < ::Stripe::StripeObject
            # The inline CEL expression for this block. Present only when `type` is `code_snippet`.
            sig { returns(T.nilable(String)) }
            def code_snippet; end
            # ID of the File that contains the CEL expression for this block. Present only when `type` is `file`.
            sig { returns(T.nilable(String)) }
            def file; end
            # Where the CEL expression for this block comes from.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class CustomPlainText < ::Stripe::StripeObject
            # Literal text to render, preserving whitespace and newlines.
            sig { returns(String) }
            def plain_text; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class CustomPlainTextCel < ::Stripe::StripeObject
            # A CEL expression that returns text using the invoice context.
            sig { returns(String) }
            def cel_expression; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field custom_html_cel
          sig { returns(T.nilable(CustomHtmlCel)) }
          def custom_html_cel; end
          # Attribute for field custom_plain_text
          sig { returns(T.nilable(CustomPlainText)) }
          def custom_plain_text; end
          # Attribute for field custom_plain_text_cel
          sig { returns(T.nilable(CustomPlainTextCel)) }
          def custom_plain_text_cel; end
          # The key of this block in the template.
          sig { returns(String) }
          def key; end
          # The type of content block
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {
              custom_html_cel: CustomHtmlCel,
              custom_plain_text: CustomPlainText,
              custom_plain_text_cel: CustomPlainTextCel,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The ordered invoice PDF blocks.
        sig { returns(T::Array[Block]) }
        def blocks; end
        def self.inner_class_types
          @inner_class_types = {blocks: Block}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class LineItems < ::Stripe::StripeObject
        class Column < ::Stripe::StripeObject
          class CustomPlainTextCel < ::Stripe::StripeObject
            # The merchant's CEL expression for this column.
            sig { returns(String) }
            def cel_expression; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field custom_plain_text_cel
          sig { returns(T.nilable(CustomPlainTextCel)) }
          def custom_plain_text_cel; end
          # The stable key of this column within the template.
          sig { returns(String) }
          def key; end
          # The merchant's column heading. Null uses the standard heading in the invoice's language.
          sig { returns(T.nilable(String)) }
          def label; end
          # The type of column.
          sig { returns(String) }
          def type; end
          # The column visibility mode. Tax defaults to auto, following invoice tax-display rules. Merchants can override it with visible or hidden; other columns use visible or hidden.
          sig { returns(String) }
          def visibility; end
          def self.inner_class_types
            @inner_class_types = {custom_plain_text_cel: CustomPlainTextCel}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class SummaryItem < ::Stripe::StripeObject
          # Either `all` or `none`. For all summary items created from this policy, if `all`, every line item will be shown under the summary item header. If `none`, the line items will be hidden and only the summary item header will be shown.
          sig { returns(T.nilable(String)) }
          def display_items; end
          # A CEL expression that takes in a line item and returns a boolean indicating whether the line item should be considered when grouping.
          sig { returns(T.nilable(String)) }
          def filter; end
          # A CEL expression that takes in a line item and returns a string. Line items with the same string results are put in the same summary items. The string result will become the description of the summary item.
          sig { returns(T.nilable(String)) }
          def group_by; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The ordered line item columns. Null uses the default columns.
        sig { returns(T.nilable(T::Array[Column])) }
        def columns; end
        # The saved boolean CEL expression for hiding zero-amount lines. Null when unset.
        sig { returns(T.nilable(String)) }
        def hidden_if_zero; end
        # The saved summary policies, applied in order. Null when unset.
        sig { returns(T.nilable(T::Array[SummaryItem])) }
        def summary_items; end
        def self.inner_class_types
          @inner_class_types = {columns: Column, summary_items: SummaryItem}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Attribute for field invoice_pdf
      sig { returns(InvoicePdf) }
      def invoice_pdf; end
      # Rendering settings for invoice line items.
      sig { returns(T.nilable(LineItems)) }
      def line_items; end
      def self.inner_class_types
        @inner_class_types = {invoice_pdf: InvoicePdf, line_items: LineItems}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    class SummaryItemPolicy < ::Stripe::StripeObject
      # Either `all` or `none`. For all summary items created from this policy, if `all`, every line item will be shown under the summary item header. If `none`, the line items will be hidden and only the summary item header will be shown.
      sig { returns(T.nilable(String)) }
      def display_items; end
      # A CEL expression that takes in a line item and returns a boolean indicating whether the line item should be considered when grouping.
      sig { returns(T.nilable(String)) }
      def filter; end
      # A CEL expression that takes in a line item and returns a string. Line items with the same string results are put in the same summary items. The string result will become the description of the summary item.
      sig { returns(T.nilable(String)) }
      def group_by; end
      def self.inner_class_types
        @inner_class_types = {}
      end
      def self.field_remappings
        @field_remappings = {}
      end
    end
    # Time at which the object was created. Measured in seconds since the Unix epoch.
    sig { returns(Integer) }
    def created; end
    # Unique identifier for the object.
    sig { returns(String) }
    def id; end
    # Deprecated: use rendering_settings.line_items.hidden_if_zero. The policy that controls how individual line items are rendered
    sig { returns(T.nilable(LineItemPolicy)) }
    def line_item_policy; end
    # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
    sig { returns(T::Boolean) }
    def livemode; end
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
    sig { returns(T.nilable(T::Hash[String, String])) }
    def metadata; end
    # A brief description of the template, hidden from customers
    sig { returns(T.nilable(String)) }
    def nickname; end
    # String representing the object's type. Objects of the same type share the same value.
    sig { returns(String) }
    def object; end
    # Attribute for field rendering_settings
    sig { returns(T.nilable(RenderingSettings)) }
    def rendering_settings; end
    # The status of the template, one of `active` or `archived`.
    sig { returns(String) }
    def status; end
    # Deprecated: use rendering_settings.line_items.summary_items. The policies that control how line items are grouped into summary items
    sig { returns(T.nilable(T::Array[SummaryItemPolicy])) }
    def summary_item_policies; end
    # Version of this template; version increases by one when an update on the template changes any field that controls invoice rendering
    sig { returns(Integer) }
    def version; end
    # Updates the status of an invoice rendering template to ‘archived' so no new Stripe objects (customers, invoices, etc.) can reference it. The template can also no longer be updated. However, if the template is already set on a Stripe object, it will continue to be applied on invoices generated by it.
    sig {
      params(params: T.any(::Stripe::InvoiceRenderingTemplateArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def archive(params = {}, opts = {}); end

    # Updates the status of an invoice rendering template to ‘archived' so no new Stripe objects (customers, invoices, etc.) can reference it. The template can also no longer be updated. However, if the template is already set on a Stripe object, it will continue to be applied on invoices generated by it.
    sig {
      params(template: String, params: T.any(::Stripe::InvoiceRenderingTemplateArchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def self.archive(template, params = {}, opts = {}); end

    # Creates an invoice rendering template.
    sig {
      params(params: T.any(::Stripe::InvoiceRenderingTemplateCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def self.create(params = {}, opts = {}); end

    # List all templates, ordered by creation date, with the most recently created template appearing first.
    sig {
      params(params: T.any(::Stripe::InvoiceRenderingTemplateListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
     }
    def self.list(params = {}, opts = {}); end

    # Unarchive an invoice rendering template so it can be used on new Stripe objects again.
    sig {
      params(params: T.any(::Stripe::InvoiceRenderingTemplateUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def unarchive(params = {}, opts = {}); end

    # Unarchive an invoice rendering template so it can be used on new Stripe objects again.
    sig {
      params(template: String, params: T.any(::Stripe::InvoiceRenderingTemplateUnarchiveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def self.unarchive(template, params = {}, opts = {}); end

    # Updates an existing invoice rendering template.
    sig {
      params(template: String, params: T.any(::Stripe::InvoiceRenderingTemplateUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::InvoiceRenderingTemplate)
     }
    def self.update(template, params = {}, opts = {}); end
  end
end