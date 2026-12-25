# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  class InvoiceRenderingTemplateUpdateParams < ::Stripe::RequestParams
    class LineItemPolicy < ::Stripe::RequestParams
      # A CEL expression that takes a line item and returns a boolean indicating whether to display it on the invoice.
      sig { returns(T.nilable(String)) }
      def display; end
      sig { params(_display: T.nilable(String)).returns(T.nilable(String)) }
      def display=(_display); end
      sig { params(display: T.nilable(String)).void }
      def initialize(display: nil); end
    end
    class RenderingSettings < ::Stripe::RequestParams
      class InvoicePdf < ::Stripe::RequestParams
        class Block < ::Stripe::RequestParams
          class CustomHtmlCel < ::Stripe::RequestParams
            # A CEL expression that returns an HTML string, at most 5,000 characters. Required when `type` is `code_snippet`; rejected otherwise.
            sig { returns(T.nilable(String)) }
            def code_snippet; end
            sig { params(_code_snippet: T.nilable(String)).returns(T.nilable(String)) }
            def code_snippet=(_code_snippet); end
            # ID of a File containing one CEL expression that returns an HTML string, as UTF-8 text. Required when `type` is `file`; rejected otherwise.
            sig { returns(T.nilable(String)) }
            def file; end
            sig { params(_file: T.nilable(String)).returns(T.nilable(String)) }
            def file=(_file); end
            # How the CEL expression is supplied.
            sig { returns(String) }
            def type; end
            sig { params(_type: String).returns(String) }
            def type=(_type); end
            sig {
              params(code_snippet: T.nilable(String), file: T.nilable(String), type: String).void
             }
            def initialize(code_snippet: nil, file: nil, type: nil); end
          end
          class CustomPlainText < ::Stripe::RequestParams
            # Literal text to render, preserving whitespace and newlines. Required, at most 10,000 characters; an empty string renders no text.
            sig { returns(String) }
            def plain_text; end
            sig { params(_plain_text: String).returns(String) }
            def plain_text=(_plain_text); end
            sig { params(plain_text: String).void }
            def initialize(plain_text: nil); end
          end
          class CustomPlainTextCel < ::Stripe::RequestParams
            # A CEL expression that returns text using the invoice context.
            sig { returns(String) }
            def cel_expression; end
            sig { params(_cel_expression: String).returns(String) }
            def cel_expression=(_cel_expression); end
            sig { params(cel_expression: String).void }
            def initialize(cel_expression: nil); end
          end
          # Configuration for a repeatable block whose HTML comes from a CEL expression. Omit this hash on a keyed update to retain the saved expression; supply it to replace the expression.
          sig {
            returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomHtmlCel))
           }
          def custom_html_cel; end
          sig {
            params(_custom_html_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomHtmlCel)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomHtmlCel))
           }
          def custom_html_cel=(_custom_html_cel); end
          # Configuration for a repeatable literal text block. Omit this hash on a keyed update to retain saved text; supply it to replace the text.
          sig {
            returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainText))
           }
          def custom_plain_text; end
          sig {
            params(_custom_plain_text: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainText)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainText))
           }
          def custom_plain_text=(_custom_plain_text); end
          # Configuration for a custom CEL text block.
          sig {
            returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainTextCel))
           }
          def custom_plain_text_cel; end
          sig {
            params(_custom_plain_text_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainTextCel)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainTextCel))
           }
          def custom_plain_text_cel=(_custom_plain_text_cel); end
          # A unique key within this template's blocks. Generated when omitted.
          sig { returns(T.nilable(String)) }
          def key; end
          sig { params(_key: T.nilable(String)).returns(T.nilable(String)) }
          def key=(_key); end
          # The type of content block. Required when updating a block without a key matching an existing block in the current template version. For a matching key, omit type to retain the existing type; if supplied, it must match.
          sig { returns(T.nilable(String)) }
          def type; end
          sig { params(_type: T.nilable(String)).returns(T.nilable(String)) }
          def type=(_type); end
          sig {
            params(custom_html_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomHtmlCel), custom_plain_text: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainText), custom_plain_text_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block::CustomPlainTextCel), key: T.nilable(String), type: T.nilable(String)).void
           }
          def initialize(
            custom_html_cel: nil,
            custom_plain_text: nil,
            custom_plain_text_cel: nil,
            key: nil,
            type: nil
          ); end
        end
        # The complete replacement order of at most 20 invoice PDF blocks. Keys retain saved configuration when its hash is omitted. Omitted custom blocks are removed; include every default type exactly once. Omit blocks to preserve settings, or supply an empty string to reset to defaults.
        sig {
          returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block])))
         }
        def blocks; end
        sig {
          params(_blocks: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block]))).returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block])))
         }
        def blocks=(_blocks); end
        sig {
          params(blocks: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf::Block]))).void
         }
        def initialize(blocks: nil); end
      end
      class LineItems < ::Stripe::RequestParams
        class Column < ::Stripe::RequestParams
          class CustomPlainTextCel < ::Stripe::RequestParams
            # A CEL expression that takes an invoice line item and returns a string. Maximum 1,024 characters. Required for a new custom column; omission preserves an existing column's expression.
            sig { returns(T.nilable(String)) }
            def cel_expression; end
            sig { params(_cel_expression: T.nilable(String)).returns(T.nilable(String)) }
            def cel_expression=(_cel_expression); end
            sig { params(cel_expression: T.nilable(String)).void }
            def initialize(cel_expression: nil); end
          end
          # Configuration for a custom column. Rejected for standard columns.
          sig {
            returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column::CustomPlainTextCel))
           }
          def custom_plain_text_cel; end
          sig {
            params(_custom_plain_text_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column::CustomPlainTextCel)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column::CustomPlainTextCel))
           }
          def custom_plain_text_cel=(_custom_plain_text_cel); end
          # A unique key within this template's columns. Generated when omitted. Maximum 100 ASCII letters, digits, underscores, or hyphens.
          sig { returns(T.nilable(String)) }
          def key; end
          sig { params(_key: T.nilable(String)).returns(T.nilable(String)) }
          def key=(_key); end
          # The column heading. Standard columns use the localized default heading when empty. Omission preserves an existing column's label. Custom columns require a nonempty label.
          sig { returns(T.nilable(String)) }
          def label; end
          sig { params(_label: T.nilable(String)).returns(T.nilable(String)) }
          def label=(_label); end
          # The column type. Required for a new key; immutable for an existing key. Omit to retain the existing type.
          sig { returns(T.nilable(String)) }
          def type; end
          sig { params(_type: T.nilable(String)).returns(T.nilable(String)) }
          def type=(_type); end
          # Tax defaults to auto, following invoice tax-display rules, and can be overridden with visible or hidden. Other columns default to visible and support visible or hidden. Omission preserves an existing column's visibility.
          sig { returns(T.nilable(String)) }
          def visibility; end
          sig { params(_visibility: T.nilable(String)).returns(T.nilable(String)) }
          def visibility=(_visibility); end
          sig {
            params(custom_plain_text_cel: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column::CustomPlainTextCel), key: T.nilable(String), label: T.nilable(String), type: T.nilable(String), visibility: T.nilable(String)).void
           }
          def initialize(
            custom_plain_text_cel: nil,
            key: nil,
            label: nil,
            type: nil,
            visibility: nil
          ); end
        end
        class SummaryItem < ::Stripe::RequestParams
          # Display underlying lines with all, or only the summary with none. Defaults to all. Send an empty string to clear.
          sig { returns(T.nilable(String)) }
          def display_items; end
          sig { params(_display_items: T.nilable(String)).returns(T.nilable(String)) }
          def display_items=(_display_items); end
          # A boolean CEL expression selecting eligible lines. Send an empty string to clear. Maximum 1,024 characters.
          sig { returns(T.nilable(String)) }
          def filter; end
          sig { params(_filter: T.nilable(String)).returns(T.nilable(String)) }
          def filter=(_filter); end
          # A string CEL expression defining group titles. Send an empty string to clear. Maximum 1,024 characters.
          sig { returns(T.nilable(String)) }
          def group_by; end
          sig { params(_group_by: T.nilable(String)).returns(T.nilable(String)) }
          def group_by=(_group_by); end
          sig {
            params(display_items: T.nilable(String), filter: T.nilable(String), group_by: T.nilable(String)).void
           }
          def initialize(display_items: nil, filter: nil, group_by: nil); end
        end
        # The complete ordered column list, up to ten columns including description, quantity, unit_price, tax, and amount exactly once each. Match existing columns by key; omitted custom columns are removed. Omit to preserve settings, or pass an empty string to restore the default table. Empty lists are rejected.
        sig {
          returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column])))
         }
        def columns; end
        sig {
          params(_columns: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column]))).returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column])))
         }
        def columns=(_columns); end
        # A boolean CEL expression. Hide a line when its amount is zero and the expression is true. Maximum 1,024 characters. Omit to preserve; send an empty string to clear.
        sig { returns(T.nilable(String)) }
        def hidden_if_zero; end
        sig { params(_hidden_if_zero: T.nilable(String)).returns(T.nilable(String)) }
        def hidden_if_zero=(_hidden_if_zero); end
        # Summary policies applied in order to ungrouped lines. At most ten entries. Omit to preserve; send an empty string to remove all policies.
        sig {
          returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::SummaryItem])))
         }
        def summary_items; end
        sig {
          params(_summary_items: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::SummaryItem]))).returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::SummaryItem])))
         }
        def summary_items=(_summary_items); end
        sig {
          params(columns: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::Column])), hidden_if_zero: T.nilable(String), summary_items: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems::SummaryItem]))).void
         }
        def initialize(columns: nil, hidden_if_zero: nil, summary_items: nil); end
      end
      # Rendering settings for the invoice PDF.
      sig {
        returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf))
       }
      def invoice_pdf; end
      sig {
        params(_invoice_pdf: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf))
       }
      def invoice_pdf=(_invoice_pdf); end
      # Rendering settings for invoice line items.
      sig {
        returns(T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems)))
       }
      def line_items; end
      sig {
        params(_line_items: T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems))).returns(T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems)))
       }
      def line_items=(_line_items); end
      sig {
        params(invoice_pdf: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::InvoicePdf), line_items: T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings::LineItems))).void
       }
      def initialize(invoice_pdf: nil, line_items: nil); end
    end
    class SummaryItemPolicy < ::Stripe::RequestParams
      # Controls how each summary group is rendered on the invoice. `all` displays the summary line item, its constituent line items, and a group subtotal. `none` displays only the summary line item. Defaults to `all`.
      sig { returns(T.nilable(String)) }
      def display_items; end
      sig { params(_display_items: T.nilable(String)).returns(T.nilable(String)) }
      def display_items=(_display_items); end
      # A CEL expression that takes a line item and returns a boolean indicating whether to include it in this grouping policy. If omitted, includes all ungrouped line items.
      sig { returns(T.nilable(String)) }
      def filter; end
      sig { params(_filter: T.nilable(String)).returns(T.nilable(String)) }
      def filter=(_filter); end
      # A CEL expression that takes a line item and returns a string. Line items with the same result are grouped into a summary item, using that result as its group title.
      sig { returns(T.nilable(String)) }
      def group_by; end
      sig { params(_group_by: T.nilable(String)).returns(T.nilable(String)) }
      def group_by=(_group_by); end
      sig {
        params(display_items: T.nilable(String), filter: T.nilable(String), group_by: T.nilable(String)).void
       }
      def initialize(display_items: nil, filter: nil, group_by: nil); end
    end
    # Specifies which fields in the response should be expanded.
    sig { returns(T.nilable(T::Array[String])) }
    def expand; end
    sig { params(_expand: T.nilable(T::Array[String])).returns(T.nilable(T::Array[String])) }
    def expand=(_expand); end
    # Deprecated: use rendering_settings.line_items.hidden_if_zero. Controls how individual line items are displayed on the invoice, visible to customers.
    sig {
      returns(T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::LineItemPolicy)))
     }
    def line_item_policy; end
    sig {
      params(_line_item_policy: T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::LineItemPolicy))).returns(T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::LineItemPolicy)))
     }
    def line_item_policy=(_line_item_policy); end
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
    sig { returns(T.nilable(T.any(String, T::Hash[String, String]))) }
    def metadata; end
    sig {
      params(_metadata: T.nilable(T.any(String, T::Hash[String, String]))).returns(T.nilable(T.any(String, T::Hash[String, String])))
     }
    def metadata=(_metadata); end
    # Nickname for the template that is hidden from customers
    sig { returns(T.nilable(String)) }
    def nickname; end
    sig { params(_nickname: T.nilable(String)).returns(T.nilable(String)) }
    def nickname=(_nickname); end
    # Rendering settings for invoices using this template.
    sig { returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings)) }
    def rendering_settings; end
    sig {
      params(_rendering_settings: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings)).returns(T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings))
     }
    def rendering_settings=(_rendering_settings); end
    # Deprecated: use rendering_settings.line_items.summary_items. Controls the grouping of line items into summary items which are displayed on the invoice, visible to customers. The policies are applied in order - only ungrouped line items from the previous policy are considered by the following policies.
    sig {
      returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::SummaryItemPolicy])))
     }
    def summary_item_policies; end
    sig {
      params(_summary_item_policies: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::SummaryItemPolicy]))).returns(T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::SummaryItemPolicy])))
     }
    def summary_item_policies=(_summary_item_policies); end
    sig {
      params(expand: T.nilable(T::Array[String]), line_item_policy: T.nilable(T.any(String, ::Stripe::InvoiceRenderingTemplateUpdateParams::LineItemPolicy)), metadata: T.nilable(T.any(String, T::Hash[String, String])), nickname: T.nilable(String), rendering_settings: T.nilable(::Stripe::InvoiceRenderingTemplateUpdateParams::RenderingSettings), summary_item_policies: T.nilable(T.any(String, T::Array[::Stripe::InvoiceRenderingTemplateUpdateParams::SummaryItemPolicy]))).void
     }
    def initialize(
      expand: nil,
      line_item_policy: nil,
      metadata: nil,
      nickname: nil,
      rendering_settings: nil,
      summary_item_policies: nil
    ); end
  end
end