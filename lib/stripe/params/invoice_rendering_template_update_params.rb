# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  class InvoiceRenderingTemplateUpdateParams < ::Stripe::RequestParams
    class LineItemPolicy < ::Stripe::RequestParams
      # A CEL expression that takes a line item and returns a boolean indicating whether to display it on the invoice.
      attr_accessor :display

      def initialize(display: nil)
        @display = display
      end
    end

    class RenderingSettings < ::Stripe::RequestParams
      class InvoicePdf < ::Stripe::RequestParams
        class Block < ::Stripe::RequestParams
          class CustomHtmlCel < ::Stripe::RequestParams
            # A CEL expression that returns an HTML string, at most 5,000 characters. Required when `type` is `code_snippet`; rejected otherwise.
            attr_accessor :code_snippet
            # ID of a File containing one CEL expression that returns an HTML string, as UTF-8 text. Required when `type` is `file`; rejected otherwise.
            attr_accessor :file
            # How the CEL expression is supplied.
            attr_accessor :type

            def initialize(code_snippet: nil, file: nil, type: nil)
              @code_snippet = code_snippet
              @file = file
              @type = type
            end
          end

          class CustomPlainText < ::Stripe::RequestParams
            # Literal text to render, preserving whitespace and newlines. Required, at most 10,000 characters; an empty string renders no text.
            attr_accessor :plain_text

            def initialize(plain_text: nil)
              @plain_text = plain_text
            end
          end

          class CustomPlainTextCel < ::Stripe::RequestParams
            # A CEL expression that returns text using the invoice context.
            attr_accessor :cel_expression

            def initialize(cel_expression: nil)
              @cel_expression = cel_expression
            end
          end
          # Configuration for a repeatable block whose HTML comes from a CEL expression. Omit this hash on a keyed update to retain the saved expression; supply it to replace the expression.
          attr_accessor :custom_html_cel
          # Configuration for a repeatable literal text block. Omit this hash on a keyed update to retain saved text; supply it to replace the text.
          attr_accessor :custom_plain_text
          # Configuration for a custom CEL text block.
          attr_accessor :custom_plain_text_cel
          # A unique key within this template's blocks. Generated when omitted.
          attr_accessor :key
          # The type of content block. Required when updating a block without a key matching an existing block in the current template version. For a matching key, omit type to retain the existing type; if supplied, it must match.
          attr_accessor :type

          def initialize(
            custom_html_cel: nil,
            custom_plain_text: nil,
            custom_plain_text_cel: nil,
            key: nil,
            type: nil
          )
            @custom_html_cel = custom_html_cel
            @custom_plain_text = custom_plain_text
            @custom_plain_text_cel = custom_plain_text_cel
            @key = key
            @type = type
          end
        end
        # The complete replacement order of at most 20 invoice PDF blocks. Keys retain saved configuration when its hash is omitted. Omitted custom blocks are removed; include every default type exactly once. Omit blocks to preserve settings, or supply an empty string to reset to defaults.
        attr_accessor :blocks

        def initialize(blocks: nil)
          @blocks = blocks
        end
      end

      class LineItems < ::Stripe::RequestParams
        class Column < ::Stripe::RequestParams
          class CustomPlainTextCel < ::Stripe::RequestParams
            # A CEL expression that takes an invoice line item and returns a string. Maximum 1,024 characters. Required for a new custom column; omission preserves an existing column's expression.
            attr_accessor :cel_expression

            def initialize(cel_expression: nil)
              @cel_expression = cel_expression
            end
          end
          # Configuration for a custom column. Rejected for standard columns.
          attr_accessor :custom_plain_text_cel
          # A unique key within this template's columns. Generated when omitted. Maximum 100 ASCII letters, digits, underscores, or hyphens.
          attr_accessor :key
          # The column heading. Standard columns use the localized default heading when empty. Omission preserves an existing column's label. Custom columns require a nonempty label.
          attr_accessor :label
          # The column type. Required for a new key; immutable for an existing key. Omit to retain the existing type.
          attr_accessor :type
          # Tax defaults to auto, following invoice tax-display rules, and can be overridden with visible or hidden. Other columns default to visible and support visible or hidden. Omission preserves an existing column's visibility.
          attr_accessor :visibility

          def initialize(
            custom_plain_text_cel: nil,
            key: nil,
            label: nil,
            type: nil,
            visibility: nil
          )
            @custom_plain_text_cel = custom_plain_text_cel
            @key = key
            @label = label
            @type = type
            @visibility = visibility
          end
        end

        class SummaryItem < ::Stripe::RequestParams
          # Display underlying lines with all, or only the summary with none. Defaults to all. Send an empty string to clear.
          attr_accessor :display_items
          # A boolean CEL expression selecting eligible lines. Send an empty string to clear. Maximum 1,024 characters.
          attr_accessor :filter
          # A string CEL expression defining group titles. Send an empty string to clear. Maximum 1,024 characters.
          attr_accessor :group_by

          def initialize(display_items: nil, filter: nil, group_by: nil)
            @display_items = display_items
            @filter = filter
            @group_by = group_by
          end
        end
        # The complete ordered column list, up to ten columns including description, quantity, unit_price, tax, and amount exactly once each. Match existing columns by key; omitted custom columns are removed. Omit to preserve settings, or pass an empty string to restore the default table. Empty lists are rejected.
        attr_accessor :columns
        # A boolean CEL expression. Hide a line when its amount is zero and the expression is true. Maximum 1,024 characters. Omit to preserve; send an empty string to clear.
        attr_accessor :hidden_if_zero
        # Summary policies applied in order to ungrouped lines. At most ten entries. Omit to preserve; send an empty string to remove all policies.
        attr_accessor :summary_items

        def initialize(columns: nil, hidden_if_zero: nil, summary_items: nil)
          @columns = columns
          @hidden_if_zero = hidden_if_zero
          @summary_items = summary_items
        end
      end
      # Rendering settings for the invoice PDF.
      attr_accessor :invoice_pdf
      # Rendering settings for invoice line items.
      attr_accessor :line_items

      def initialize(invoice_pdf: nil, line_items: nil)
        @invoice_pdf = invoice_pdf
        @line_items = line_items
      end
    end

    class SummaryItemPolicy < ::Stripe::RequestParams
      # Controls how each summary group is rendered on the invoice. `all` displays the summary line item, its constituent line items, and a group subtotal. `none` displays only the summary line item. Defaults to `all`.
      attr_accessor :display_items
      # A CEL expression that takes a line item and returns a boolean indicating whether to include it in this grouping policy. If omitted, includes all ungrouped line items.
      attr_accessor :filter
      # A CEL expression that takes a line item and returns a string. Line items with the same result are grouped into a summary item, using that result as its group title.
      attr_accessor :group_by

      def initialize(display_items: nil, filter: nil, group_by: nil)
        @display_items = display_items
        @filter = filter
        @group_by = group_by
      end
    end
    # Specifies which fields in the response should be expanded.
    attr_accessor :expand
    # Deprecated: use rendering_settings.line_items.hidden_if_zero. Controls how individual line items are displayed on the invoice, visible to customers.
    attr_accessor :line_item_policy
    # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
    attr_accessor :metadata
    # Nickname for the template that is hidden from customers
    attr_accessor :nickname
    # Rendering settings for invoices using this template.
    attr_accessor :rendering_settings
    # Deprecated: use rendering_settings.line_items.summary_items. Controls the grouping of line items into summary items which are displayed on the invoice, visible to customers. The policies are applied in order - only ungrouped line items from the previous policy are considered by the following policies.
    attr_accessor :summary_item_policies

    def initialize(
      expand: nil,
      line_item_policy: nil,
      metadata: nil,
      nickname: nil,
      rendering_settings: nil,
      summary_item_policies: nil
    )
      @expand = expand
      @line_item_policy = line_item_policy
      @metadata = metadata
      @nickname = nickname
      @rendering_settings = rendering_settings
      @summary_item_policies = summary_item_policies
    end
  end
end
