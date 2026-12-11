# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      # An Account v2 object represents a company, individual, or other entity that your Stripe integration interacts with. It contains both identifying information and properties that control its behavior and functionality. An Account can have one or more configurations that enable sets of related features, such as allowing it to act as a merchant or customer.
      # The Accounts v2 API is broadly available to Connect platforms, and to other users in preview. The Accounts v2 API also supports the Global Payouts preview feature.
      class Account < APIResource
        OBJECT_NAME = "v2.core.account"
        def self.object_name
          "v2.core.account"
        end

        class Configuration < ::Stripe::StripeObject
          class Customer < ::Stripe::StripeObject
            class AutomaticIndirectTax < ::Stripe::StripeObject
              class Location < ::Stripe::StripeObject
                # The identified tax country of the customer.
                attr_reader :country
                # The identified tax state, county, province, or region of the customer.
                attr_reader :state

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The customer account's tax exemption status: `none`, `exempt`, or `reverse`. When `reverse`, invoice and receipt PDFs include "Reverse charge".
              attr_reader :exempt
              # A recent IP address of the customer used for tax reporting and tax location inference.
              attr_reader :ip_address
              # The customer account's identified tax location, derived from `location_source`. Only rendered if the `automatic_indirect_tax` feature is requested and `active`.
              attr_reader :location
              # Data source used to identify the customer account's tax location. Defaults to `identity_address`. Used for automatic indirect tax calculation.
              attr_reader :location_source

              def self.inner_class_types
                @inner_class_types = { location: Location }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Billing < ::Stripe::StripeObject
              class Invoice < ::Stripe::StripeObject
                class CustomField < ::Stripe::StripeObject
                  # The name of the custom field. This may be up to 40 characters.
                  attr_reader :name
                  # The value of the custom field. This may be up to 140 characters. When updating, pass an empty string to remove previously-defined values.
                  attr_reader :value

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Rendering < ::Stripe::StripeObject
                  # Indicates whether displayed line item prices and amounts on invoice PDFs include inclusive tax amounts. Must be either `include_inclusive_tax` or `exclude_tax`.
                  attr_reader :amount_tax_display
                  # ID of the invoice rendering template to use for future invoices.
                  attr_reader :template

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The list of up to 4 default custom fields to be displayed on invoices for this customer. When updating, pass an empty array to remove previously-defined fields.
                attr_reader :custom_fields
                # Default invoice footer.
                attr_reader :footer
                # Sequence number to use on the customer account's next invoice. Defaults to 1.
                attr_reader :next_sequence
                # Prefix used to generate unique invoice numbers. Must be 3-12 uppercase letters or numbers.
                attr_reader :prefix
                # Default invoice PDF rendering options.
                attr_reader :rendering

                def self.inner_class_types
                  @inner_class_types = { custom_fields: CustomField, rendering: Rendering }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The ID of a `PaymentMethod` attached to this Account's `customer` configuration, used as the default payment method for invoices and subscriptions.
              attr_reader :default_payment_method
              # Default invoice settings for the customer account.
              attr_reader :invoice

              def self.inner_class_types
                @inner_class_types = { invoice: Invoice }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Capabilities < ::Stripe::StripeObject
              class AutomaticIndirectTax < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Generates requirements for enabling automatic indirect tax calculation on this customer's invoices or subscriptions. Recommended to request this capability if planning to enable automatic tax calculation on this customer's invoices or subscriptions.
              attr_reader :automatic_indirect_tax

              def self.inner_class_types
                @inner_class_types = { automatic_indirect_tax: AutomaticIndirectTax }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Shipping < ::Stripe::StripeObject
              class Address < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Customer shipping address.
              attr_reader :address
              # Customer name.
              attr_reader :name
              # Customer phone (including extension).
              attr_reader :phone

              def self.inner_class_types
                @inner_class_types = { address: Address }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the customer configuration is active. You can deactivate or reactivate the customer configuration by updating this property. Deactivating the configuration by setting this value to false will unrequest all capabilities within the configuration. It will not delete any of the configuration's other properties.
            attr_reader :applied
            # Settings for automatic indirect tax calculation on the customer's invoices, subscriptions, Checkout Sessions, and Payment Links. Available when automatic tax calculation is available for the customer account's location.
            attr_reader :automatic_indirect_tax
            # Default Billing settings for the customer account, used in Invoices and Subscriptions.
            attr_reader :billing
            # Capabilities that have been requested on the Customer Configuration.
            attr_reader :capabilities
            # The customer's shipping information. Appears on invoices emailed to this customer.
            attr_reader :shipping
            # ID of the test clock to attach to the customer. Can only be set on testmode Accounts, and when the Customer Configuration is first set on an Account.
            attr_reader :test_clock

            def self.inner_class_types
              @inner_class_types = {
                automatic_indirect_tax: AutomaticIndirectTax,
                billing: Billing,
                capabilities: Capabilities,
                shipping: Shipping,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Merchant < ::Stripe::StripeObject
            class BacsDebitPayments < ::Stripe::StripeObject
              # Display name for Bacs Direct Debit payments.
              attr_reader :display_name
              # Service User Number (SUN) for Bacs Direct Debit payments.
              attr_reader :service_user_number

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Branding < ::Stripe::StripeObject
              # ID of a [file upload](https://docs.stripe.com/api/files/create): An icon for the merchant. Must be square and at least 128px x 128px.
              attr_reader :icon
              # ID of a [file upload](https://docs.stripe.com/api/files/create): A logo for the merchant that will be used in Checkout instead of the icon and without the merchant's name next to it if provided. Must be at least 128px x 128px.
              attr_reader :logo
              # A CSS hex color value representing the primary branding color for the merchant.
              attr_reader :primary_color
              # A CSS hex color value representing the secondary branding color for the merchant.
              attr_reader :secondary_color

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Capabilities < ::Stripe::StripeObject
              class AchDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AcssDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AffirmPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AfterpayClearpayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AlmaPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AmazonPayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AuBecsDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class AutomaticIndirectTax < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BacsDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BancontactPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BilliePayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BlikPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BlikRecurringPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class BoletoPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CardPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CartesBancairesPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CashappPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class EpsPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class FpxPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class GbBankTransferPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class GrabpayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class IdealPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class JcbPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class JpBankTransferPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class KakaoPayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class KlarnaPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class KonbiniPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class KrCardPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class LinkPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class MbWayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class MobilepayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class MultibancoPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class MxBankTransferPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class NaverPayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class NzBankAccountBecsDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class OxxoPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class P24Payments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PayByBankPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PaycoPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PaynowPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PaypayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PixPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PromptpayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class RevolutPayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SamsungPayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SatispayPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SepaBankTransferPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SepaDebitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SequraPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class StripeBalance < ::Stripe::StripeObject
                class Payouts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Enables this Account to complete payouts from their Stripe Balance (/v1/balance).
                attr_reader :payouts

                def self.inner_class_types
                  @inner_class_types = { payouts: Payouts }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SunbitPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SwishPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class TwintPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class UsBankTransferPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class WeroPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ZipPayments < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Allow the merchant to process ACH debit payments.
              attr_reader :ach_debit_payments
              # Allow the merchant to process ACSS debit payments.
              attr_reader :acss_debit_payments
              # Allow the merchant to process Affirm payments.
              attr_reader :affirm_payments
              # Allow the merchant to process Afterpay/Clearpay payments.
              attr_reader :afterpay_clearpay_payments
              # Allow the merchant to process Alma payments.
              attr_reader :alma_payments
              # Allow the merchant to process Amazon Pay payments.
              attr_reader :amazon_pay_payments
              # Allow the merchant to process Australian BECS Direct Debit payments.
              attr_reader :au_becs_debit_payments
              # Allow the merchant to be a "tax-only" merchant, enabling a reduced set of KYC requirements strictly focused on enabling Stripe Tax.
              attr_reader :automatic_indirect_tax
              # Allow the merchant to process BACS Direct Debit payments.
              attr_reader :bacs_debit_payments
              # Allow the merchant to process Bancontact payments.
              attr_reader :bancontact_payments
              # Allow the merchant to process Billie payments.
              attr_reader :billie_payments
              # Allow the merchant to process BLIK payments.
              attr_reader :blik_payments
              # Allow the merchant to process recurring BLIK payments.
              attr_reader :blik_recurring_payments
              # Allow the merchant to process Boleto payments.
              attr_reader :boleto_payments
              # Allow the merchant to collect card payments.
              attr_reader :card_payments
              # Allow the merchant to process Cartes Bancaires payments.
              attr_reader :cartes_bancaires_payments
              # Allow the merchant to process Cash App payments.
              attr_reader :cashapp_payments
              # Allow the merchant to process EPS payments.
              attr_reader :eps_payments
              # Allow the merchant to process FPX payments.
              attr_reader :fpx_payments
              # Allow the merchant to process UK bank transfer payments.
              attr_reader :gb_bank_transfer_payments
              # Allow the merchant to process GrabPay payments.
              attr_reader :grabpay_payments
              # Allow the merchant to process iDEAL payments.
              attr_reader :ideal_payments
              # Allow the merchant to process JCB card payments.
              attr_reader :jcb_payments
              # Allow the merchant to process Japanese bank transfer payments.
              attr_reader :jp_bank_transfer_payments
              # Allow the merchant to process Kakao Pay payments.
              attr_reader :kakao_pay_payments
              # Allow the merchant to process Klarna payments.
              attr_reader :klarna_payments
              # Allow the merchant to process Konbini convenience store payments.
              attr_reader :konbini_payments
              # Allow the merchant to process Korean card payments.
              attr_reader :kr_card_payments
              # Allow the merchant to process Link payments.
              attr_reader :link_payments
              # Allow the merchant to process MB WAY payments.
              attr_reader :mb_way_payments
              # Allow the merchant to process MobilePay payments.
              attr_reader :mobilepay_payments
              # Allow the merchant to process Multibanco payments.
              attr_reader :multibanco_payments
              # Allow the merchant to process Mexican bank transfer payments.
              attr_reader :mx_bank_transfer_payments
              # Allow the merchant to process Naver Pay payments.
              attr_reader :naver_pay_payments
              # Allow the merchant to process New Zealand BECS Direct Debit payments.
              attr_reader :nz_bank_account_becs_debit_payments
              # Allow the merchant to process OXXO payments.
              attr_reader :oxxo_payments
              # Allow the merchant to process Przelewy24 (P24) payments.
              attr_reader :p24_payments
              # Allow the merchant to process Pay by Bank payments.
              attr_reader :pay_by_bank_payments
              # Allow the merchant to process PAYCO payments.
              attr_reader :payco_payments
              # Allow the merchant to process PayNow payments.
              attr_reader :paynow_payments
              # Allow the merchant to process PayPay payments.
              attr_reader :paypay_payments
              # Allow the merchant to process Pix payments.
              attr_reader :pix_payments
              # Allow the merchant to process PromptPay payments.
              attr_reader :promptpay_payments
              # Allow the merchant to process Revolut Pay payments.
              attr_reader :revolut_pay_payments
              # Allow the merchant to process Samsung Pay payments.
              attr_reader :samsung_pay_payments
              # Allow the merchant to process Satispay payments.
              attr_reader :satispay_payments
              # Allow the merchant to process SEPA bank transfer payments.
              attr_reader :sepa_bank_transfer_payments
              # Allow the merchant to process SEPA Direct Debit payments.
              attr_reader :sepa_debit_payments
              # Allow the merchant to process SeQura payments.
              attr_reader :sequra_payments
              # Capabilities that enable the merchant to manage their Stripe Balance (/v1/balance).
              attr_reader :stripe_balance
              # Allow the merchant to process Sunbit payments.
              attr_reader :sunbit_payments
              # Allow the merchant to process Swish payments.
              attr_reader :swish_payments
              # Allow the merchant to process TWINT payments.
              attr_reader :twint_payments
              # Allow the merchant to process US bank transfer payments.
              attr_reader :us_bank_transfer_payments
              # Allow the merchant to process Wero payments.
              attr_reader :wero_payments
              # Allow the merchant to process Zip payments.
              attr_reader :zip_payments

              def self.inner_class_types
                @inner_class_types = {
                  ach_debit_payments: AchDebitPayments,
                  acss_debit_payments: AcssDebitPayments,
                  affirm_payments: AffirmPayments,
                  afterpay_clearpay_payments: AfterpayClearpayPayments,
                  alma_payments: AlmaPayments,
                  amazon_pay_payments: AmazonPayPayments,
                  au_becs_debit_payments: AuBecsDebitPayments,
                  automatic_indirect_tax: AutomaticIndirectTax,
                  bacs_debit_payments: BacsDebitPayments,
                  bancontact_payments: BancontactPayments,
                  billie_payments: BilliePayments,
                  blik_payments: BlikPayments,
                  blik_recurring_payments: BlikRecurringPayments,
                  boleto_payments: BoletoPayments,
                  card_payments: CardPayments,
                  cartes_bancaires_payments: CartesBancairesPayments,
                  cashapp_payments: CashappPayments,
                  eps_payments: EpsPayments,
                  fpx_payments: FpxPayments,
                  gb_bank_transfer_payments: GbBankTransferPayments,
                  grabpay_payments: GrabpayPayments,
                  ideal_payments: IdealPayments,
                  jcb_payments: JcbPayments,
                  jp_bank_transfer_payments: JpBankTransferPayments,
                  kakao_pay_payments: KakaoPayPayments,
                  klarna_payments: KlarnaPayments,
                  konbini_payments: KonbiniPayments,
                  kr_card_payments: KrCardPayments,
                  link_payments: LinkPayments,
                  mb_way_payments: MbWayPayments,
                  mobilepay_payments: MobilepayPayments,
                  multibanco_payments: MultibancoPayments,
                  mx_bank_transfer_payments: MxBankTransferPayments,
                  naver_pay_payments: NaverPayPayments,
                  nz_bank_account_becs_debit_payments: NzBankAccountBecsDebitPayments,
                  oxxo_payments: OxxoPayments,
                  p24_payments: P24Payments,
                  pay_by_bank_payments: PayByBankPayments,
                  payco_payments: PaycoPayments,
                  paynow_payments: PaynowPayments,
                  paypay_payments: PaypayPayments,
                  pix_payments: PixPayments,
                  promptpay_payments: PromptpayPayments,
                  revolut_pay_payments: RevolutPayPayments,
                  samsung_pay_payments: SamsungPayPayments,
                  satispay_payments: SatispayPayments,
                  sepa_bank_transfer_payments: SepaBankTransferPayments,
                  sepa_debit_payments: SepaDebitPayments,
                  sequra_payments: SequraPayments,
                  stripe_balance: StripeBalance,
                  sunbit_payments: SunbitPayments,
                  swish_payments: SwishPayments,
                  twint_payments: TwintPayments,
                  us_bank_transfer_payments: UsBankTransferPayments,
                  wero_payments: WeroPayments,
                  zip_payments: ZipPayments,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class CardPayments < ::Stripe::StripeObject
              class DeclineOn < ::Stripe::StripeObject
                # Whether Stripe automatically declines charges with an incorrect ZIP or postal code. This setting only applies when a ZIP or postal code is provided and they fail bank verification.
                attr_reader :avs_failure
                # Whether Stripe automatically declines charges with an incorrect CVC. This setting only applies when a CVC is provided and it fails bank verification.
                attr_reader :cvc_failure

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
              attr_reader :decline_on

              def self.inner_class_types
                @inner_class_types = { decline_on: DeclineOn }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class KonbiniPayments < ::Stripe::StripeObject
              class Support < ::Stripe::StripeObject
                class Hours < ::Stripe::StripeObject
                  # Support hours end time (JST time of day) for in `HH:MM` format.
                  attr_reader :end_time
                  # Support hours start time (JST time of day) for in `HH:MM` format.
                  attr_reader :start_time

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Support email address for Konbini payments.
                attr_reader :email
                # Support hours for Konbini payments.
                attr_reader :hours
                # Support phone number for Konbini payments.
                attr_reader :phone

                def self.inner_class_types
                  @inner_class_types = { hours: Hours }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Information provided to support the onboarding process for Konbini payments.
              attr_reader :additional_material
              # Support for Konbini payments.
              attr_reader :support

              def self.inner_class_types
                @inner_class_types = { support: Support }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class PaypayPayments < ::Stripe::StripeObject
              class Site < ::Stripe::StripeObject
                class Accessible < ::Stripe::StripeObject
                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class InDevelopment < ::Stripe::StripeObject
                  # Whether a password needed to access the business's website has been provided.
                  attr_reader :password_provided
                  # The username needed to access the business's website.
                  attr_reader :username

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Restricted < ::Stripe::StripeObject
                  # The file explaining the payment flow for the business.
                  attr_reader :payment_flow_file

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Additional information about the business's website when it's accessible.
                attr_reader :accessible
                # Additional information about the business's website when it's in development.
                attr_reader :in_development
                # Additional information about the business's website when it has restricted access.
                attr_reader :restricted
                # The status of the business's website.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {
                    accessible: Accessible,
                    in_development: InDevelopment,
                    restricted: Restricted,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Additional files supporting PayPay payments configuration.
              attr_reader :additional_files
              # The type of goods sold by the merchant for PayPay payments.
              attr_reader :goods_type
              # The business's website for PayPay payments.
              attr_reader :site
              # URL to the Specified Commercial Transactions Act page for PayPay payments.
              attr_reader :specified_commercial_transactions_act_url

              def self.inner_class_types
                @inner_class_types = { site: Site }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ScriptStatementDescriptor < ::Stripe::StripeObject
              class Kana < ::Stripe::StripeObject
                # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_reader :descriptor
                # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_reader :prefix

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kanji < ::Stripe::StripeObject
                # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_reader :descriptor
                # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_reader :prefix

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The Kana variation of statement_descriptor used for charges in Japan. Japanese statement descriptors have [special requirements](https://docs.stripe.com/get-started/account/statement-descriptors#set-japanese-statement-descriptors).
              attr_reader :kana
              # The Kanji variation of statement_descriptor used for charges in Japan. Japanese statement descriptors have [special requirements](https://docs.stripe.com/get-started/account/statement-descriptors#set-japanese-statement-descriptors).
              attr_reader :kanji

              def self.inner_class_types
                @inner_class_types = { kana: Kana, kanji: Kanji }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class SepaDebitPayments < ::Stripe::StripeObject
              # Creditor ID for SEPA Direct Debit payments.
              attr_reader :creditor_id

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class SmartDisputes < ::Stripe::StripeObject
              class AutoRespond < ::Stripe::StripeObject
                # The preference for automatic dispute responses.
                attr_reader :preference
                # The effective value for automatic dispute responses.
                attr_reader :value

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Settings for Smart Disputes auto_respond.
              attr_reader :auto_respond

              def self.inner_class_types
                @inner_class_types = { auto_respond: AutoRespond }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class StatementDescriptor < ::Stripe::StripeObject
              # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
              attr_reader :descriptor
              # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
              attr_reader :prefix

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Support < ::Stripe::StripeObject
              class Address < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state
                # Town or district.
                attr_reader :town

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # A publicly available mailing address for sending support issues to.
              attr_reader :address
              # A publicly available email address for sending support issues to.
              attr_reader :email
              # A publicly available phone number to call with support issues.
              attr_reader :phone
              # A publicly available website for handling support issues.
              attr_reader :url

              def self.inner_class_types
                @inner_class_types = { address: Address }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the merchant configuration is active. You can deactivate or reactivate the merchant configuration by updating this property. Deactivating the configuration by setting this value to false doesn't delete the configuration's properties.
            attr_reader :applied
            # Settings for Bacs Direct Debit payments.
            attr_reader :bacs_debit_payments
            # Settings used to apply the merchant's branding to email receipts, invoices, Checkout, and other products.
            attr_reader :branding
            # Capabilities that have been requested on the Merchant Configuration.
            attr_reader :capabilities
            # Card payments settings.
            attr_reader :card_payments
            # Settings specific to Konbini payments on the account.
            attr_reader :konbini_payments
            # The Merchant Category Code (MCC) for the merchant. MCCs classify businesses based on the goods or services they provide.
            attr_reader :mcc
            # Settings for PayPay payments.
            attr_reader :paypay_payments
            # Settings for the default text that appears on statements for language variations.
            attr_reader :script_statement_descriptor
            # Settings for SEPA Direct Debit payments.
            attr_reader :sepa_debit_payments
            # Settings for Smart Disputes automatic response feature.
            attr_reader :smart_disputes
            # Statement descriptor.
            attr_reader :statement_descriptor
            # Publicly available contact information for sending support issues to.
            attr_reader :support

            def self.inner_class_types
              @inner_class_types = {
                bacs_debit_payments: BacsDebitPayments,
                branding: Branding,
                capabilities: Capabilities,
                card_payments: CardPayments,
                konbini_payments: KonbiniPayments,
                paypay_payments: PaypayPayments,
                script_statement_descriptor: ScriptStatementDescriptor,
                sepa_debit_payments: SepaDebitPayments,
                smart_disputes: SmartDisputes,
                statement_descriptor: StatementDescriptor,
                support: Support,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class MoneyManager < ::Stripe::StripeObject
            class Capabilities < ::Stripe::StripeObject
              class BusinessStorage < ::Stripe::StripeObject
                class Inbound < ::Stripe::StripeObject
                  class Aud < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Cad < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Dkk < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Eur < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Gbp < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Usd < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # Can receive business storage-type funds on Stripe in AUD.
                  attr_reader :aud
                  # Can receive business storage-type funds on Stripe in CAD.
                  attr_reader :cad
                  # Can receive business storage-type funds on Stripe in DKK.
                  attr_reader :dkk
                  # Can receive business storage-type funds on Stripe in EUR.
                  attr_reader :eur
                  # Can receive business storage-type funds on Stripe in GBP.
                  attr_reader :gbp
                  # Can receive business storage-type funds on Stripe in USD.
                  attr_reader :usd

                  def self.inner_class_types
                    @inner_class_types = {
                      aud: Aud,
                      cad: Cad,
                      dkk: Dkk,
                      eur: Eur,
                      gbp: Gbp,
                      usd: Usd,
                    }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Outbound < ::Stripe::StripeObject
                  class Aud < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Cad < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Dkk < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Eur < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Gbp < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end

                  class Usd < ::Stripe::StripeObject
                    class StatusDetail < ::Stripe::StripeObject
                      # Machine-readable code explaining the reason for the Capability to be in its current status.
                      attr_reader :code
                      # Machine-readable code explaining how to make the Capability active.
                      attr_reader :resolution

                      def self.inner_class_types
                        @inner_class_types = {}
                      end

                      def self.field_remappings
                        @field_remappings = {}
                      end
                    end
                    # The status of the Capability.
                    attr_reader :status
                    # Additional details about the capability's status. This value is empty when `status` is `active`.
                    attr_reader :status_details

                    def self.inner_class_types
                      @inner_class_types = { status_details: StatusDetail }
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # Can send business storage-type funds on Stripe in AUD.
                  attr_reader :aud
                  # Can send business storage-type funds on Stripe in CAD.
                  attr_reader :cad
                  # Can send business storage-type funds on Stripe in DKK.
                  attr_reader :dkk
                  # Can send business storage-type funds on Stripe in EUR.
                  attr_reader :eur
                  # Can send business storage-type funds on Stripe in GBP.
                  attr_reader :gbp
                  # Can send business storage-type funds on Stripe in USD.
                  attr_reader :usd

                  def self.inner_class_types
                    @inner_class_types = {
                      aud: Aud,
                      cad: Cad,
                      dkk: Dkk,
                      eur: Eur,
                      gbp: Gbp,
                      usd: Usd,
                    }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can receive business storage-type funds on Stripe.
                attr_reader :inbound
                # Can send business storage-type funds on Stripe.
                attr_reader :outbound

                def self.inner_class_types
                  @inner_class_types = { inbound: Inbound, outbound: Outbound }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class InboundTransfers < ::Stripe::StripeObject
                class BankAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can pull funds into a FinancialAccount from an external bank account owned by the user.
                attr_reader :bank_accounts

                def self.inner_class_types
                  @inner_class_types = { bank_accounts: BankAccounts }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class OutboundPayments < ::Stripe::StripeObject
                class BankAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Cards < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class FinancialAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can send funds from a FinancialAccount to a bank account owned by a different entity.
                attr_reader :bank_accounts
                # Can send funds from a FinancialAccount to a debit card owned by a different entity.
                attr_reader :cards
                # Can send funds from a FinancialAccount to a FinancialAccount owned by a different entity.
                attr_reader :financial_accounts

                def self.inner_class_types
                  @inner_class_types = {
                    bank_accounts: BankAccounts,
                    cards: Cards,
                    financial_accounts: FinancialAccounts,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class OutboundTransfers < ::Stripe::StripeObject
                class BankAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class FinancialAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can send funds from a FinancialAccount to a bank account belonging to the same user.
                attr_reader :bank_accounts
                # Can send funds from a FinancialAccount to another FinancialAccount belonging to the same user.
                attr_reader :financial_accounts

                def self.inner_class_types
                  @inner_class_types = {
                    bank_accounts: BankAccounts,
                    financial_accounts: FinancialAccounts,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ReceivedCredits < ::Stripe::StripeObject
                class BankAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can receive credits to a bank-account like financial address to credit a FinancialAccount.
                attr_reader :bank_accounts

                def self.inner_class_types
                  @inner_class_types = { bank_accounts: BankAccounts }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ReceivedDebits < ::Stripe::StripeObject
                class BankAccounts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Can receive debits to a FinancialAccount from a bank account.
                attr_reader :bank_accounts

                def self.inner_class_types
                  @inner_class_types = { bank_accounts: BankAccounts }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Can send or receive business storage-type funds on Stripe.
              attr_reader :business_storage
              # Hash containing capabilities related to InboundTransfers.
              attr_reader :inbound_transfers
              # Hash containing capabilities related to [OutboundPayments](/api/treasury/outbound_payments?api-version=preview).
              attr_reader :outbound_payments
              # Hash containing capabilities related to [OutboundTransfers](/api/treasury/outbound_transfers?api-version=preview).
              attr_reader :outbound_transfers
              # Hash containing capabilities related to ReceivedCredits.
              attr_reader :received_credits
              # Hash containing capabilities related to ReceivedDebits.
              attr_reader :received_debits

              def self.inner_class_types
                @inner_class_types = {
                  business_storage: BusinessStorage,
                  inbound_transfers: InboundTransfers,
                  outbound_payments: OutboundPayments,
                  outbound_transfers: OutboundTransfers,
                  received_credits: ReceivedCredits,
                  received_debits: ReceivedDebits,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the money manager configuration is active. You cannot deactivate (or reactivate) the money manager configuration by updating this property.
            attr_reader :applied
            # Capabilities that have been requested on the Money Manager Configuration.
            attr_reader :capabilities

            def self.inner_class_types
              @inner_class_types = { capabilities: Capabilities }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Recipient < ::Stripe::StripeObject
            class Capabilities < ::Stripe::StripeObject
              class BankAccounts < ::Stripe::StripeObject
                class Ach < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Fedwire < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Fps < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Local < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Rtp < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Sepa < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class SepaInstant < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Swift < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Enables this Account to receive OutboundPayments to linked bank accounts over ACH rails.
                attr_reader :ach
                # Enables this Account to receive OutboundPayments to linked bank accounts over Fedwire or CHIPS.
                attr_reader :fedwire
                # Enables this Account to receive OutboundPayments to linked bank accounts over FPS rails.
                attr_reader :fps
                # Enables this Account to receive OutboundPayments to linked bank accounts over local networks.
                attr_reader :local
                # Enables this Account to receive OutboundPayments to linked bank accounts over RTP rails.
                attr_reader :rtp
                # Enables this Account to receive OutboundPayments to linked bank accounts over SEPA rails.
                attr_reader :sepa
                # Enables this Account to receive OutboundPayments to linked bank accounts over SEPA instant (real time) rails.
                attr_reader :sepa_instant
                # Enables this Account to receive OutboundPayments to linked bank accounts over SWIFT.
                attr_reader :swift

                def self.inner_class_types
                  @inner_class_types = {
                    ach: Ach,
                    fedwire: Fedwire,
                    fps: Fps,
                    local: Local,
                    rtp: Rtp,
                    sepa: Sepa,
                    sepa_instant: SepaInstant,
                    swift: Swift,
                  }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Cards < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CryptoWallets < ::Stripe::StripeObject
                class StatusDetail < ::Stripe::StripeObject
                  # Machine-readable code explaining the reason for the Capability to be in its current status.
                  attr_reader :code
                  # Machine-readable code explaining how to make the Capability active.
                  attr_reader :resolution

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The status of the Capability.
                attr_reader :status
                # Additional details about the capability's status. This value is empty when `status` is `active`.
                attr_reader :status_details

                def self.inner_class_types
                  @inner_class_types = { status_details: StatusDetail }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class StripeBalance < ::Stripe::StripeObject
                class Payouts < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class StripeTransfers < ::Stripe::StripeObject
                  class StatusDetail < ::Stripe::StripeObject
                    # Machine-readable code explaining the reason for the Capability to be in its current status.
                    attr_reader :code
                    # Machine-readable code explaining how to make the Capability active.
                    attr_reader :resolution

                    def self.inner_class_types
                      @inner_class_types = {}
                    end

                    def self.field_remappings
                      @field_remappings = {}
                    end
                  end
                  # The status of the Capability.
                  attr_reader :status
                  # Additional details about the capability's status. This value is empty when `status` is `active`.
                  attr_reader :status_details

                  def self.inner_class_types
                    @inner_class_types = { status_details: StatusDetail }
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Enables this Account to complete payouts from their Stripe Balance (/v1/balance).
                attr_reader :payouts
                # Enables this Account to receive /v1/transfers into their Stripe Balance (/v1/balance). Use this capability if the Account will not be the Merchant of Record, like with Separate Charges & Transfers, or Destination Charges without on_behalf_of set.
                attr_reader :stripe_transfers

                def self.inner_class_types
                  @inner_class_types = { payouts: Payouts, stripe_transfers: StripeTransfers }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Capabilities that enable OutboundPayments to a bank account linked to this Account.
              attr_reader :bank_accounts
              # Enables this Account to receive OutboundPayments to a linked debit card.
              attr_reader :cards
              # Enables this Account to receive OutboundPayments to a linked crypto wallet.
              attr_reader :crypto_wallets
              # Capabilities that enable the recipient to manage their Stripe Balance (/v1/balance).
              attr_reader :stripe_balance

              def self.inner_class_types
                @inner_class_types = {
                  bank_accounts: BankAccounts,
                  cards: Cards,
                  crypto_wallets: CryptoWallets,
                  stripe_balance: StripeBalance,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the recipient configuration is active. You can deactivate or reactivate the recipient configuration by updating this property. Deactivating the configuration by setting this value to false  unrequest all capabilities within the configuration. It will not delete any of the configuration's other properties.
            attr_reader :applied
            # Capabilities that have been requested on the Recipient Configuration.
            attr_reader :capabilities

            def self.inner_class_types
              @inner_class_types = { capabilities: Capabilities }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The Customer Configuration allows the Account to be used in inbound payment flows (i.e. customer-facing payment and billing flows).
          attr_reader :customer
          # Enables the Account to act as a connected account and collect payments facilitated by a Connect platform. You must onboard your platform to Connect before you can add this configuration to your connected accounts. Utilize this configuration when the Account will be the Merchant of Record, like with Direct charges or Destination Charges with on_behalf_of set.
          attr_reader :merchant
          # The Money Manager Configuration allows the Account to store and move funds using FinancialAccounts.
          attr_reader :money_manager
          # The Recipient Configuration allows the Account to receive funds from you.
          attr_reader :recipient

          def self.inner_class_types
            @inner_class_types = {
              customer: Customer,
              merchant: Merchant,
              money_manager: MoneyManager,
              recipient: Recipient,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Defaults < ::Stripe::StripeObject
          class Profile < ::Stripe::StripeObject
            # The business's publicly-available website.
            attr_reader :business_url
            # The customer-facing business name.
            attr_reader :doing_business_as
            # Internal-only description of the product sold or service provided by the business. It's used by Stripe for risk and underwriting purposes.
            attr_reader :product_description

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Responsibilities < ::Stripe::StripeObject
            # The application that controls this account, relative to the caller. Null when no application controls the account.
            attr_reader :application_controller
            # Controls who pays Stripe fees for direct charges and other pricing-control-eligible Stripe products. For new integrations, setting `losses_collector=application` requires `fees_collector=application`; legacy Custom and Express accounts can also use `application_custom` or `application_express`. For destination charges and separate charges and transfers, Stripe bills the platform regardless of this setting. Learn more about [fee behavior on connected accounts](https://docs.stripe.com/connect/direct-charges-fee-payer-behavior), including application fees and pricing considerations.
            attr_reader :fees_collector
            # Controls who is responsible for payment-related negative balances on this account. The platform remains liable for negative balances on its own account. To use Stripe negative balance liability, your integration must meet [Managed Risk requirements](https://docs.stripe.com/connect/risk-management/managed-risk).
            attr_reader :losses_collector
            # A value indicating responsibility for collecting requirements on this account.
            attr_reader :requirements_collector

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          attr_reader :currency
          # The Account's preferred locales (languages), ordered by preference.
          attr_reader :locales
          # Default payout methods per currency. Keys are three-letter [ISO currency codes](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Values are v2 Payout Method IDs.
          attr_reader :payout_methods
          # Account profile information.
          attr_reader :profile
          # Default responsibilities held by either Stripe or the platform.
          attr_reader :responsibilities
          # The Account's local timezone. A list of possible time zone values is maintained at the [IANA Time Zone Database](https://www.iana.org/time-zones).
          attr_reader :timezone

          def self.inner_class_types
            @inner_class_types = { profile: Profile, responsibilities: Responsibilities }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class FutureRequirements < ::Stripe::StripeObject
          class Alternative < ::Stripe::StripeObject
            class Option < ::Stripe::StripeObject
              class Entry < ::Stripe::StripeObject
                class Error < ::Stripe::StripeObject
                  # Machine-readable code describing the error.
                  attr_reader :code
                  # Human-readable description of the error.
                  attr_reader :description

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Reference < ::Stripe::StripeObject
                  # If `inquiry` is the type, the inquiry token.
                  attr_reader :inquiry
                  # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
                  attr_reader :resource
                  # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
                  # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
                  attr_reader :type

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Indicates whether the user or Stripe is currently responsible for taking action on the requirement. Value can be `user` or `stripe`.
                attr_reader :awaiting_action_from
                # Machine-readable string describing the requirement.
                attr_reader :description
                # Descriptions of why the requirement must be collected, or why the collected information isn't satisfactory to Stripe.
                attr_reader :errors
                # A reference to the location of the requirement.
                attr_reader :reference

                def self.inner_class_types
                  @inner_class_types = { errors: Error, reference: Reference }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The requirements that must all be provided to satisfy this option.
              attr_reader :entries

              def self.inner_class_types
                @inner_class_types = { entries: Entry }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class OriginalEntry < ::Stripe::StripeObject
              class Reference < ::Stripe::StripeObject
                # If `inquiry` is the type, the inquiry token.
                attr_reader :inquiry
                # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
                attr_reader :resource
                # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
                # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Machine-readable string describing the requirement.
              attr_reader :description
              # A reference to the location of the requirement.
              attr_reader :reference

              def self.inner_class_types
                @inner_class_types = { reference: Reference }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The alternative sets of requirements that can be provided. Providing every entry in any one of these options resolves all of the requirements in `original_entries`.
            attr_reader :options
            # The requirements that can be satisfied either directly, or by providing every entry in any one of `options`.
            attr_reader :original_entries

            def self.inner_class_types
              @inner_class_types = { options: Option, original_entries: OriginalEntry }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Entry < ::Stripe::StripeObject
            class Error < ::Stripe::StripeObject
              # Machine-readable code describing the error.
              attr_reader :code
              # Human-readable description of the error.
              attr_reader :description

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Impact < ::Stripe::StripeObject
              class RestrictsCapability < ::Stripe::StripeObject
                class Deadline < ::Stripe::StripeObject
                  # The current status of the requirement's impact.
                  attr_reader :status

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The name of the Capability which will be restricted.
                attr_reader :capability
                # The configuration which specifies the Capability which will be restricted.
                attr_reader :configuration
                # Details about when in the account lifecycle the requirement must be collected by the avoid the Capability restriction.
                attr_reader :deadline

                def self.inner_class_types
                  @inner_class_types = { deadline: Deadline }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The Capabilities that will be restricted if the requirement is not collected and satisfactory to Stripe.
              attr_reader :restricts_capabilities

              def self.inner_class_types
                @inner_class_types = { restricts_capabilities: RestrictsCapability }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class MinimumDeadline < ::Stripe::StripeObject
              # The current status of the requirement's impact.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Reference < ::Stripe::StripeObject
              # If `inquiry` is the type, the inquiry token.
              attr_reader :inquiry
              # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
              attr_reader :resource
              # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
              # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class RequestedReason < ::Stripe::StripeObject
              # Machine-readable description of Stripe's reason for collecting the requirement.
              attr_reader :code

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the user or Stripe is currently responsible for taking action on the requirement. Value can be `user` or `stripe`.
            attr_reader :awaiting_action_from
            # Machine-readable string describing the requirement.
            attr_reader :description
            # Descriptions of why the requirement must be collected, or why the collected information isn't satisfactory to Stripe.
            attr_reader :errors
            # A hash describing the impact of not collecting the requirement, or Stripe not being able to verify the collected information.
            attr_reader :impact
            # The soonest point when the account will be impacted by not providing the requirement.
            attr_reader :minimum_deadline
            # A reference to the location of the requirement.
            attr_reader :reference
            # A list of reasons why Stripe is collecting the requirement.
            attr_reader :requested_reasons

            def self.inner_class_types
              @inner_class_types = {
                errors: Error,
                impact: Impact,
                minimum_deadline: MinimumDeadline,
                reference: Reference,
                requested_reasons: RequestedReason,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Summary < ::Stripe::StripeObject
            class MinimumDeadline < ::Stripe::StripeObject
              # The current strictest status of all requirements on the Account.
              attr_reader :status
              # The soonest RFC3339 date & time UTC value a requirement can impact the Account.
              attr_reader :time

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The soonest deadline across the Account's requirements: `status` is the strictest current status of all requirements, and `time` is the soonest time a requirement can impact the Account.
            attr_reader :minimum_deadline

            def self.inner_class_types
              @inner_class_types = { minimum_deadline: MinimumDeadline }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # A list of alternative sets of requirements that can be provided in lieu of requirements in `entries`.
          attr_reader :alternatives
          # A list of requirements for the Account.
          attr_reader :entries
          # The time at which the future requirements become effective.
          attr_reader :minimum_transition_date
          # An object containing an overview of requirements for the Account.
          attr_reader :summary

          def self.inner_class_types
            @inner_class_types = { alternatives: Alternative, entries: Entry, summary: Summary }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Identity < ::Stripe::StripeObject
          class Attestations < ::Stripe::StripeObject
            class DirectorshipDeclaration < ::Stripe::StripeObject
              # The time marking when the director attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_reader :date
              # The IP address from which the director attestation was made.
              attr_reader :ip
              # The user agent of the browser from which the director attestation was made.
              attr_reader :user_agent

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class OwnershipDeclaration < ::Stripe::StripeObject
              # The time marking when the beneficial owner attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_reader :date
              # The IP address from which the beneficial owner attestation was made.
              attr_reader :ip
              # The user agent of the browser from which the beneficial owner attestation was made.
              attr_reader :user_agent

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class PersonsProvided < ::Stripe::StripeObject
              # Whether the company’s directors have been provided. Set this Boolean to true after creating all the company’s directors with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_reader :directors
              # Whether the company’s executives have been provided. Set this Boolean to true after creating all the company’s executives with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_reader :executives
              # Whether the company’s owners have been provided. Set this Boolean to true after creating all the company’s owners with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_reader :owners
              # Reason for why the company is exempt from providing ownership information.
              attr_reader :ownership_exemption_reason

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class RepresentativeDeclaration < ::Stripe::StripeObject
              # The time marking when the representative attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_reader :date
              # The IP address from which the representative attestation was made.
              attr_reader :ip
              # The user agent of the browser from which the representative attestation was made.
              attr_reader :user_agent

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class TermsOfService < ::Stripe::StripeObject
              class Account < ::Stripe::StripeObject
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_reader :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_reader :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_reader :user_agent

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class MoneyManager < ::Stripe::StripeObject
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_reader :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_reader :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_reader :user_agent

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Details on the Account's acceptance of the Stripe Services Agreement.
              attr_reader :account
              # Details on the Account's acceptance of Treasury-specific terms of service.
              attr_reader :money_manager

              def self.inner_class_types
                @inner_class_types = { account: Account, money_manager: MoneyManager }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # This hash is used to attest that the directors information provided to Stripe is both current and correct.
            attr_reader :directorship_declaration
            # This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct.
            attr_reader :ownership_declaration
            # Attestation that all Persons with a specific Relationship value have been provided.
            attr_reader :persons_provided
            # This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            attr_reader :representative_declaration
            # Attestations of accepted terms of service agreements.
            attr_reader :terms_of_service

            def self.inner_class_types
              @inner_class_types = {
                directorship_declaration: DirectorshipDeclaration,
                ownership_declaration: OwnershipDeclaration,
                persons_provided: PersonsProvided,
                representative_declaration: RepresentativeDeclaration,
                terms_of_service: TermsOfService,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class BusinessDetails < ::Stripe::StripeObject
            class AdditionalAddress < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              attr_reader :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_reader :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_reader :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_reader :line2
              # ZIP or postal code.
              attr_reader :postal_code
              # Purpose of additional address.
              attr_reader :purpose
              # State, county, province, or region.
              attr_reader :state
              # Town or district.
              attr_reader :town

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Address < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              attr_reader :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_reader :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_reader :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_reader :line2
              # ZIP or postal code.
              attr_reader :postal_code
              # State, county, province, or region.
              attr_reader :state
              # Town or district.
              attr_reader :town

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class AnnualRevenue < ::Stripe::StripeObject
              # Annual revenue amount in minor currency units (for example, '123' for 1.23 USD).
              attr_reader :amount
              # The close-out date of the preceding fiscal year in ISO 8601 format. E.g. 2023-12-31 for the 31st of December, 2023.
              attr_reader :fiscal_year_end

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Documents < ::Stripe::StripeObject
              class BankAccountOwnershipVerification < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CompanyLicense < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CompanyMemorandumOfAssociation < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CompanyMinisterialDecree < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CompanyRegistrationVerification < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class CompanyTaxIdVerification < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PrimaryVerification < ::Stripe::StripeObject
                class FrontBack < ::Stripe::StripeObject
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :front

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens for the front and back of the verification document.
                attr_reader :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = { front_back: FrontBack }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ProofOfAddress < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ProofOfBusinessPresence < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ProofOfRegistration < ::Stripe::StripeObject
                class Signer < ::Stripe::StripeObject
                  # Person signing the document.
                  attr_reader :person

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # Person that is signing the document.
                attr_reader :signer
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = { signer: Signer }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class ProofOfUltimateBeneficialOwnership < ::Stripe::StripeObject
                class Signer < ::Stripe::StripeObject
                  # Person signing the document.
                  attr_reader :person

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # Person that is signing the document.
                attr_reader :signer
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = { signer: Signer }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # One or more documents that support the Bank account ownership verification requirement. Must be a document associated with the account's primary active bank account that displays the last 4 digits of the account number, either a statement or a check.
              attr_reader :bank_account_ownership_verification
              # One or more documents that demonstrate proof of a company's license to operate.
              attr_reader :company_license
              # One or more documents showing the company's Memorandum of Association.
              attr_reader :company_memorandum_of_association
              # Certain countries only: One or more documents showing the ministerial decree legalizing the company's establishment.
              attr_reader :company_ministerial_decree
              # One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
              attr_reader :company_registration_verification
              # One or more documents that demonstrate proof of a company's tax ID.
              attr_reader :company_tax_id_verification
              # A document verifying the business.
              attr_reader :primary_verification
              # One or more documents that demonstrate proof of address.
              attr_reader :proof_of_address
              # One or more documents that demonstrate proof of business presence.
              attr_reader :proof_of_business_presence
              # One or more documents showing the company's proof of registration with the national business registry.
              attr_reader :proof_of_registration
              # One or more documents that demonstrate proof of ultimate beneficial ownership.
              attr_reader :proof_of_ultimate_beneficial_ownership

              def self.inner_class_types
                @inner_class_types = {
                  bank_account_ownership_verification: BankAccountOwnershipVerification,
                  company_license: CompanyLicense,
                  company_memorandum_of_association: CompanyMemorandumOfAssociation,
                  company_ministerial_decree: CompanyMinisterialDecree,
                  company_registration_verification: CompanyRegistrationVerification,
                  company_tax_id_verification: CompanyTaxIdVerification,
                  primary_verification: PrimaryVerification,
                  proof_of_address: ProofOfAddress,
                  proof_of_business_presence: ProofOfBusinessPresence,
                  proof_of_registration: ProofOfRegistration,
                  proof_of_ultimate_beneficial_ownership: ProofOfUltimateBeneficialOwnership,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class IdNumber < ::Stripe::StripeObject
              # The registrar of the ID number (Only valid for DE ID number types).
              attr_reader :registrar
              # Open Enum. The ID number type of a business entity.
              attr_reader :type
              # The value of the ID number. Returned only when the API key is authorized to read it; otherwise null.
              attr_reader :value

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class MonthlyEstimatedRevenue < ::Stripe::StripeObject
              # Estimated monthly revenue amount in minor currency units (for example, '123' for 1.23 USD).
              attr_reader :amount

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class RegistrationDate < ::Stripe::StripeObject
              # The day of registration, between 1 and 31.
              attr_reader :day
              # The month of registration, between 1 and 12.
              attr_reader :month
              # The four-digit year of registration.
              attr_reader :year

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ScriptAddresses < ::Stripe::StripeObject
              class Kana < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state
                # Town or district.
                attr_reader :town

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kanji < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state
                # Town or district.
                attr_reader :town

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Kana Address.
              attr_reader :kana
              # Kanji Address.
              attr_reader :kanji

              def self.inner_class_types
                @inner_class_types = { kana: Kana, kanji: Kanji }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ScriptNames < ::Stripe::StripeObject
              class Chinese < ::Stripe::StripeObject
                # Registered name of the business.
                attr_reader :registered_name

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kana < ::Stripe::StripeObject
                # Registered name of the business.
                attr_reader :registered_name

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kanji < ::Stripe::StripeObject
                # Registered name of the business.
                attr_reader :registered_name

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Chinese name. The registered name can't exceed 32 characters.
              attr_reader :chinese
              # Kana name.
              attr_reader :kana
              # Kanji name.
              attr_reader :kanji

              def self.inner_class_types
                @inner_class_types = { chinese: Chinese, kana: Kana, kanji: Kanji }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Additional addresses associated with the business.
            attr_reader :additional_addresses
            # The company's primary address.
            attr_reader :address
            # The business gross annual revenue for its preceding fiscal year.
            attr_reader :annual_revenue
            # Documents that may be submitted to satisfy various informational requests.
            attr_reader :documents
            # Estimated maximum number of workers currently engaged by the business (including employees, contractors, and vendors).
            attr_reader :estimated_worker_count
            # The provided ID numbers of a business entity.
            attr_reader :id_numbers
            # An estimate of the monthly revenue of the business. Only accepted for accounts in Brazil and India.
            attr_reader :monthly_estimated_revenue
            # The company's phone number (used for verification).
            attr_reader :phone
            # The business legal name.
            attr_reader :registered_name
            # When the business was incorporated or registered.
            attr_reader :registration_date
            # The business registration address of the business entity in non latin script.
            attr_reader :script_addresses
            # The business legal name in non latin script.
            attr_reader :script_names
            # The category identifying the legal structure of the business.
            attr_reader :structure

            def self.inner_class_types
              @inner_class_types = {
                additional_addresses: AdditionalAddress,
                address: Address,
                annual_revenue: AnnualRevenue,
                documents: Documents,
                id_numbers: IdNumber,
                monthly_estimated_revenue: MonthlyEstimatedRevenue,
                registration_date: RegistrationDate,
                script_addresses: ScriptAddresses,
                script_names: ScriptNames,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Individual < ::Stripe::StripeObject
            class AdditionalAddress < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              attr_reader :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_reader :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_reader :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_reader :line2
              # ZIP or postal code.
              attr_reader :postal_code
              # Purpose of additional address.
              attr_reader :purpose
              # State, county, province, or region.
              attr_reader :state
              # Town or district.
              attr_reader :town

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class AdditionalName < ::Stripe::StripeObject
              # The individual's full name.
              attr_reader :full_name
              # The individual's first or given name.
              attr_reader :given_name
              # The purpose or type of the additional name.
              attr_reader :purpose
              # The individual's last or family name.
              attr_reader :surname

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class AdditionalTermsOfService < ::Stripe::StripeObject
              class Account < ::Stripe::StripeObject
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_reader :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_reader :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_reader :user_agent

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Stripe terms of service agreement.
              attr_reader :account

              def self.inner_class_types
                @inner_class_types = { account: Account }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Address < ::Stripe::StripeObject
              # City, district, suburb, town, or village.
              attr_reader :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_reader :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_reader :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_reader :line2
              # ZIP or postal code.
              attr_reader :postal_code
              # State, county, province, or region.
              attr_reader :state
              # Town or district.
              attr_reader :town

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class DateOfBirth < ::Stripe::StripeObject
              # The day of birth, between 1 and 31.
              attr_reader :day
              # The month of birth, between 1 and 12.
              attr_reader :month
              # The four-digit year of birth.
              attr_reader :year

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Documents < ::Stripe::StripeObject
              class CompanyAuthorization < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Passport < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class PrimaryVerification < ::Stripe::StripeObject
                class FrontBack < ::Stripe::StripeObject
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :front

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens for the front and back of the verification document.
                attr_reader :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = { front_back: FrontBack }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class SecondaryVerification < ::Stripe::StripeObject
                class FrontBack < ::Stripe::StripeObject
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_reader :front

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens for the front and back of the verification document.
                attr_reader :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = { front_back: FrontBack }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Visa < ::Stripe::StripeObject
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_reader :files
                # The format of the document. Currently supports `files` only.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # One or more documents that demonstrate proof that this person is authorized to represent the company.
              attr_reader :company_authorization
              # One or more documents showing the person's passport page with photo and personal data.
              attr_reader :passport
              # An identifying document showing the person's name, either a passport or local ID card.
              attr_reader :primary_verification
              # A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
              attr_reader :secondary_verification
              # One or more documents showing the person's visa required for living in the country where they are residing.
              attr_reader :visa

              def self.inner_class_types
                @inner_class_types = {
                  company_authorization: CompanyAuthorization,
                  passport: Passport,
                  primary_verification: PrimaryVerification,
                  secondary_verification: SecondaryVerification,
                  visa: Visa,
                }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class IdNumber < ::Stripe::StripeObject
              # The ID number type of an individual.
              attr_reader :type
              # The value of the ID number. Returned only when the API key is authorized to read it; otherwise null.
              attr_reader :value

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Relationship < ::Stripe::StripeObject
              # Whether the individual is an authorizer of the Account's identity.
              attr_reader :authorizer
              # Whether the individual is a director of the Account's identity. Directors are typically members of the governing board of the company or are responsible for making sure that the company meets its regulatory obligations.
              attr_reader :director
              # Whether the individual has significant responsibility to control, manage, or direct the organization.
              attr_reader :executive
              # Whether the individual is the legal guardian of the Account's representative.
              attr_reader :legal_guardian
              # Whether the individual is an owner of the Account's identity.
              attr_reader :owner
              # The percentage of the Account's identity that the individual owns.
              attr_reader :percent_ownership
              # Whether the individual is authorized as the primary representative of the Account. This is the person nominated by the business to provide information about themselves, and general information about the account. There can only be one representative at any given time. At the time the account is created, this person should be set to the person responsible for opening the account.
              attr_reader :representative
              # The individual's title (e.g., CEO, Support Engineer).
              attr_reader :title

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end

              def self.field_encodings
                @field_encodings = { percent_ownership: :decimal_string }
              end
            end

            class ScriptAddresses < ::Stripe::StripeObject
              class Kana < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state
                # Town or district.
                attr_reader :town

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kanji < ::Stripe::StripeObject
                # City, district, suburb, town, or village.
                attr_reader :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_reader :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_reader :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_reader :line2
                # ZIP or postal code.
                attr_reader :postal_code
                # State, county, province, or region.
                attr_reader :state
                # Town or district.
                attr_reader :town

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Kana Address.
              attr_reader :kana
              # Kanji Address.
              attr_reader :kanji

              def self.inner_class_types
                @inner_class_types = { kana: Kana, kanji: Kanji }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class ScriptNames < ::Stripe::StripeObject
              class Chinese < ::Stripe::StripeObject
                # The person's first or given name.
                attr_reader :given_name
                # The person's last or family name.
                attr_reader :surname

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kana < ::Stripe::StripeObject
                # The person's first or given name.
                attr_reader :given_name
                # The person's last or family name.
                attr_reader :surname

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end

              class Kanji < ::Stripe::StripeObject
                # The person's first or given name.
                attr_reader :given_name
                # The person's last or family name.
                attr_reader :surname

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Persons name in Chinese script. The surname and given name combined can't exceed 32 characters.
              attr_reader :chinese
              # Persons name in kana script.
              attr_reader :kana
              # Persons name in kanji script.
              attr_reader :kanji

              def self.inner_class_types
                @inner_class_types = { chinese: Chinese, kana: Kana, kanji: Kanji }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The account ID which the individual belongs to.
            attr_reader :account
            # Additional addresses associated with the individual.
            attr_reader :additional_addresses
            # Additional names (e.g. aliases) associated with the individual.
            attr_reader :additional_names
            # Terms of service acceptances.
            attr_reader :additional_terms_of_service
            # The individual's residential address.
            attr_reader :address
            # Time at which the object was created. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
            attr_reader :created
            # The individual's date of birth.
            attr_reader :date_of_birth
            # Documents that may be submitted to satisfy various informational requests.
            attr_reader :documents
            # The individual's email address. You can only set this field when the Account is configured as a `merchant` or `recipient`. Use `contact_email` as the primary contact email for this Account.
            attr_reader :email
            # The individual's first name.
            attr_reader :given_name
            # Unique identifier for the object.
            attr_reader :id
            # The identification numbers (e.g., SSN) associated with the individual.
            attr_reader :id_numbers
            # The individual's gender (International regulations require either "male" or "female").
            attr_reader :legal_gender
            # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
            attr_reader :metadata
            # The countries where the individual is a national. Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            attr_reader :nationalities
            # String representing the object's type. Objects of the same type share the same value.
            attr_reader :object
            # The individual's phone number.
            attr_reader :phone
            # Indicates if the individual or any of their representatives, family members, or other closely related persons, declares that they hold or have held an important public job or function, in any jurisdiction.
            attr_reader :political_exposure
            # The relationship that this individual has with the Account's identity.
            attr_reader :relationship
            # The script addresses (e.g., non-Latin characters) associated with the individual.
            attr_reader :script_addresses
            # The script names (e.g. non-Latin characters) associated with the individual.
            attr_reader :script_names
            # The individual's last name.
            attr_reader :surname
            # Time at which the object was last updated.
            attr_reader :updated

            def self.inner_class_types
              @inner_class_types = {
                additional_addresses: AdditionalAddress,
                additional_names: AdditionalName,
                additional_terms_of_service: AdditionalTermsOfService,
                address: Address,
                date_of_birth: DateOfBirth,
                documents: Documents,
                id_numbers: IdNumber,
                relationship: Relationship,
                script_addresses: ScriptAddresses,
                script_names: ScriptNames,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end

            def self.field_encodings
              @field_encodings = {
                relationship: { kind: :object, fields: { percent_ownership: :decimal_string } },
              }
            end
          end
          # Attestations from the identity's key people, e.g. owners, executives, directors, representatives.
          attr_reader :attestations
          # Information about the company or business.
          attr_reader :business_details
          # The country in which the account holder resides, or in which the business is legally established. This should be an [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) country code.
          attr_reader :country
          # The entity type represented by the Account. Ensure this field is accurate before adding configurations that rely on identity information, as it determines which identity fields apply and how the Account is validated.
          attr_reader :entity_type
          # Information about the individual represented by the Account. This property is `null` unless `entity_type` is set to `individual`.
          attr_reader :individual

          def self.inner_class_types
            @inner_class_types = {
              attestations: Attestations,
              business_details: BusinessDetails,
              individual: Individual,
            }
          end

          def self.field_remappings
            @field_remappings = {}
          end

          def self.field_encodings
            @field_encodings = {
              individual: {
                kind: :object,
                fields: {
                  relationship: { kind: :object, fields: { percent_ownership: :decimal_string } },
                },
              },
            }
          end
        end

        class Rejection < ::Stripe::StripeObject
          class PlatformRejection < ::Stripe::StripeObject
            # The reason the platform rejected the Account.
            attr_reader :reason

            def self.inner_class_types
              @inner_class_types = {}
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Details about the platform's rejection of the Account. Null if the platform hasn't rejected the Account.
          attr_reader :platform_rejection

          def self.inner_class_types
            @inner_class_types = { platform_rejection: PlatformRejection }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end

        class Requirements < ::Stripe::StripeObject
          class Alternative < ::Stripe::StripeObject
            class Option < ::Stripe::StripeObject
              class Entry < ::Stripe::StripeObject
                class Error < ::Stripe::StripeObject
                  # Machine-readable code describing the error.
                  attr_reader :code
                  # Human-readable description of the error.
                  attr_reader :description

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end

                class Reference < ::Stripe::StripeObject
                  # If `inquiry` is the type, the inquiry token.
                  attr_reader :inquiry
                  # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
                  attr_reader :resource
                  # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
                  # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
                  attr_reader :type

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # Indicates whether the user or Stripe is currently responsible for taking action on the requirement. Value can be `user` or `stripe`.
                attr_reader :awaiting_action_from
                # Machine-readable string describing the requirement.
                attr_reader :description
                # Descriptions of why the requirement must be collected, or why the collected information isn't satisfactory to Stripe.
                attr_reader :errors
                # A reference to the location of the requirement.
                attr_reader :reference

                def self.inner_class_types
                  @inner_class_types = { errors: Error, reference: Reference }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The requirements that must all be provided to satisfy this option.
              attr_reader :entries

              def self.inner_class_types
                @inner_class_types = { entries: Entry }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class OriginalEntry < ::Stripe::StripeObject
              class Reference < ::Stripe::StripeObject
                # If `inquiry` is the type, the inquiry token.
                attr_reader :inquiry
                # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
                attr_reader :resource
                # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
                # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
                attr_reader :type

                def self.inner_class_types
                  @inner_class_types = {}
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Machine-readable string describing the requirement.
              attr_reader :description
              # A reference to the location of the requirement.
              attr_reader :reference

              def self.inner_class_types
                @inner_class_types = { reference: Reference }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The alternative sets of requirements that can be provided. Providing every entry in any one of these options resolves all of the requirements in `original_entries`.
            attr_reader :options
            # The requirements that can be satisfied either directly, or by providing every entry in any one of `options`.
            attr_reader :original_entries

            def self.inner_class_types
              @inner_class_types = { options: Option, original_entries: OriginalEntry }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Entry < ::Stripe::StripeObject
            class Error < ::Stripe::StripeObject
              # Machine-readable code describing the error.
              attr_reader :code
              # Human-readable description of the error.
              attr_reader :description

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Impact < ::Stripe::StripeObject
              class RestrictsCapability < ::Stripe::StripeObject
                class Deadline < ::Stripe::StripeObject
                  # The current status of the requirement's impact.
                  attr_reader :status

                  def self.inner_class_types
                    @inner_class_types = {}
                  end

                  def self.field_remappings
                    @field_remappings = {}
                  end
                end
                # The name of the Capability which will be restricted.
                attr_reader :capability
                # The configuration which specifies the Capability which will be restricted.
                attr_reader :configuration
                # Details about when in the account lifecycle the requirement must be collected by the avoid the Capability restriction.
                attr_reader :deadline

                def self.inner_class_types
                  @inner_class_types = { deadline: Deadline }
                end

                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # The Capabilities that will be restricted if the requirement is not collected and satisfactory to Stripe.
              attr_reader :restricts_capabilities

              def self.inner_class_types
                @inner_class_types = { restricts_capabilities: RestrictsCapability }
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class MinimumDeadline < ::Stripe::StripeObject
              # The current status of the requirement's impact.
              attr_reader :status

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class Reference < ::Stripe::StripeObject
              # If `inquiry` is the type, the inquiry token.
              attr_reader :inquiry
              # If the type is an API resource, such as `person` or `payment_method`, the ID of that resource.
              attr_reader :resource
              # The type of the reference. If the type is "inquiry", the inquiry token can be found in the "inquiry" field.
              # Otherwise the type is an API resource, the token for which can be found in the "resource" field.
              attr_reader :type

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end

            class RequestedReason < ::Stripe::StripeObject
              # Machine-readable description of Stripe's reason for collecting the requirement.
              attr_reader :code

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Indicates whether the user or Stripe is currently responsible for taking action on the requirement. Value can be `user` or `stripe`.
            attr_reader :awaiting_action_from
            # Machine-readable string describing the requirement.
            attr_reader :description
            # Descriptions of why the requirement must be collected, or why the collected information isn't satisfactory to Stripe.
            attr_reader :errors
            # A hash describing the impact of not collecting the requirement, or Stripe not being able to verify the collected information.
            attr_reader :impact
            # The soonest point when the account will be impacted by not providing the requirement.
            attr_reader :minimum_deadline
            # A reference to the location of the requirement.
            attr_reader :reference
            # A list of reasons why Stripe is collecting the requirement.
            attr_reader :requested_reasons

            def self.inner_class_types
              @inner_class_types = {
                errors: Error,
                impact: Impact,
                minimum_deadline: MinimumDeadline,
                reference: Reference,
                requested_reasons: RequestedReason,
              }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end

          class Summary < ::Stripe::StripeObject
            class MinimumDeadline < ::Stripe::StripeObject
              # The current strictest status of all requirements on the Account.
              attr_reader :status
              # The soonest RFC3339 date & time UTC value a requirement can impact the Account.
              attr_reader :time

              def self.inner_class_types
                @inner_class_types = {}
              end

              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The soonest deadline across the Account's requirements: `status` is the strictest current status of all requirements, and `time` is the soonest time a requirement can impact the Account.
            attr_reader :minimum_deadline

            def self.inner_class_types
              @inner_class_types = { minimum_deadline: MinimumDeadline }
            end

            def self.field_remappings
              @field_remappings = {}
            end
          end
          # A list of alternative sets of requirements that can be provided in lieu of requirements in `entries`.
          attr_reader :alternatives
          # A list of requirements for the Account.
          attr_reader :entries
          # An object containing an overview of requirements for the Account.
          attr_reader :summary

          def self.inner_class_types
            @inner_class_types = { alternatives: Alternative, entries: Entry, summary: Summary }
          end

          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The configurations that have been applied to this account.
        attr_reader :applied_configurations
        # Indicates whether the account has been closed.
        attr_reader :closed
        # An Account represents a company, individual, or other entity that a user interacts with. Accounts store identity information and one or more configurations that enable product-specific capabilities. You can assign configurations at creation or add them later.
        attr_reader :configuration
        # The primary contact email address for the Account.
        attr_reader :contact_email
        # The default contact phone for the Account.
        attr_reader :contact_phone
        # Time at which the object was created. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
        attr_reader :created
        # Specifies the account's Stripe-hosted Dashboard access. Available values depend on the configurations enabled for the account. Learn more about [configuring Dashboard access](https://docs.stripe.com/connect/accounts-v2/connected-account-configuration#set-dashboard-access).
        attr_reader :dashboard
        # Default values for settings shared across Account configurations.
        attr_reader :defaults
        # A descriptive name for the Account. This name will be surfaced in the Stripe Dashboard and on any invoices sent to the Account.
        attr_reader :display_name
        # Information about the future requirements for the Account that will eventually come into effect, including what information needs to be collected, and by when.
        attr_reader :future_requirements
        # Unique identifier for the Account.
        attr_reader :id
        # Information about the company, individual, and business represented by the Account.
        attr_reader :identity
        # Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.
        attr_reader :livemode
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        attr_reader :metadata
        # String representing the object's type. Objects of the same type share the same value of the object field.
        attr_reader :object
        # Information about the rejection of the Account. Null if the platform has not rejected the Account.
        attr_reader :rejection
        # Information about the active requirements for the Account, including what information needs to be collected, and by when.
        attr_reader :requirements

        def self.inner_class_types
          @inner_class_types = {
            configuration: Configuration,
            defaults: Defaults,
            future_requirements: FutureRequirements,
            identity: Identity,
            rejection: Rejection,
            requirements: Requirements,
          }
        end

        def self.field_remappings
          @field_remappings = {}
        end

        def self.field_encodings
          @field_encodings = {
            identity: {
              kind: :object,
              fields: {
                individual: {
                  kind: :object,
                  fields: {
                    relationship: { kind: :object, fields: { percent_ownership: :decimal_string } },
                  },
                },
              },
            },
          }
        end
      end
    end
  end
end
