# File generated from our OpenAPI spec
# frozen_string_literal: true

module Stripe
  module V2
    module Core
      class AccountUpdateParams < ::Stripe::RequestParams
        class Configuration < ::Stripe::RequestParams
          class CardCreator < ::Stripe::RequestParams
            class Capabilities < ::Stripe::RequestParams
              class Commercial < ::Stripe::RequestParams
                class Celtic < ::Stripe::RequestParams
                  class ChargeCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class SpendCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create commercial issuing charge cards with Celtic as BIN sponsor.
                  attr_accessor :charge_card
                  # Can create commercial issuing spend cards with Celtic as BIN sponsor.
                  attr_accessor :spend_card

                  def initialize(charge_card: nil, spend_card: nil)
                    @charge_card = charge_card
                    @spend_card = spend_card
                  end
                end

                class CrossRiverBank < ::Stripe::RequestParams
                  class ChargeCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class PrepaidCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class SpendCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create commercial issuing charge cards with Cross River Bank as BIN sponsor.
                  attr_accessor :charge_card
                  # Can create commercial issuing prepaid cards with Cross River Bank as BIN sponsor.
                  attr_accessor :prepaid_card
                  # Can create commercial issuing spend cards with Cross River Bank as BIN sponsor.
                  attr_accessor :spend_card

                  def initialize(charge_card: nil, prepaid_card: nil, spend_card: nil)
                    @charge_card = charge_card
                    @prepaid_card = prepaid_card
                    @spend_card = spend_card
                  end
                end

                class FifthThird < ::Stripe::RequestParams
                  class ChargeCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create commercial issuing charge cards with Fifth Third as BIN sponsor.
                  attr_accessor :charge_card

                  def initialize(charge_card: nil)
                    @charge_card = charge_card
                  end
                end

                class Lead < ::Stripe::RequestParams
                  class PrepaidCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create commercial issuing prepaid cards with Lead as BIN sponsor.
                  attr_accessor :prepaid_card

                  def initialize(prepaid_card: nil)
                    @prepaid_card = prepaid_card
                  end
                end

                class Stripe < ::Stripe::RequestParams
                  class ChargeCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class PrepaidCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class SpendCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create commercial issuing charge cards with Stripe as BIN sponsor.
                  attr_accessor :charge_card
                  # Can create commercial issuing prepaid cards with Stripe as BIN sponsor.
                  attr_accessor :prepaid_card
                  # Can create commercial issuing spend cards with Stripe as BIN sponsor.
                  attr_accessor :spend_card

                  def initialize(charge_card: nil, prepaid_card: nil, spend_card: nil)
                    @charge_card = charge_card
                    @prepaid_card = prepaid_card
                    @spend_card = spend_card
                  end
                end
                # Can create commercial issuing cards with Celtic as BIN sponsor.
                attr_accessor :celtic
                # Can create commercial issuing cards with Cross River Bank as BIN sponsor.
                attr_accessor :cross_river_bank
                # Can create commercial issuing cards with Fifth Third as BIN sponsor.
                attr_accessor :fifth_third
                # Can create commercial issuing cards with Lead as BIN sponsor.
                attr_accessor :lead
                # Can create commercial issuing cards with Stripe as BIN sponsor.
                attr_accessor :stripe

                def initialize(
                  celtic: nil,
                  cross_river_bank: nil,
                  fifth_third: nil,
                  lead: nil,
                  stripe: nil
                )
                  @celtic = celtic
                  @cross_river_bank = cross_river_bank
                  @fifth_third = fifth_third
                  @lead = lead
                  @stripe = stripe
                end
              end

              class Consumer < ::Stripe::RequestParams
                class Celtic < ::Stripe::RequestParams
                  class RevolvingCreditCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create consumer issuing revolving credit cards with Celtic as BIN sponsor.
                  attr_accessor :revolving_credit_card

                  def initialize(revolving_credit_card: nil)
                    @revolving_credit_card = revolving_credit_card
                  end
                end

                class CrossRiverBank < ::Stripe::RequestParams
                  class PrepaidCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create consumer issuing prepaid cards with Cross River Bank as BIN sponsor.
                  attr_accessor :prepaid_card

                  def initialize(prepaid_card: nil)
                    @prepaid_card = prepaid_card
                  end
                end

                class Lead < ::Stripe::RequestParams
                  class DebitCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class PrepaidCard < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can create consumer issuing debit cards with Lead as BIN sponsor.
                  attr_accessor :debit_card
                  # Can create consumer issuing prepaid cards with Lead as BIN sponsor.
                  attr_accessor :prepaid_card

                  def initialize(debit_card: nil, prepaid_card: nil)
                    @debit_card = debit_card
                    @prepaid_card = prepaid_card
                  end
                end
                # Can create consumer issuing cards with Celtic as BIN sponsor.
                attr_accessor :celtic
                # Can create consumer issuing cards with Cross River Bank as BIN sponsor.
                attr_accessor :cross_river_bank
                # Can create consumer issuing cards with Lead as BIN sponsor.
                attr_accessor :lead

                def initialize(celtic: nil, cross_river_bank: nil, lead: nil)
                  @celtic = celtic
                  @cross_river_bank = cross_river_bank
                  @lead = lead
                end
              end
              # Can create cards for commercial issuing use cases.
              attr_accessor :commercial
              # Can create cards for consumer issuing use cases.
              attr_accessor :consumer

              def initialize(commercial: nil, consumer: nil)
                @commercial = commercial
                @consumer = consumer
              end
            end
            # Represents the state of the configuration, and can be updated to deactivate or re-apply a configuration.
            attr_accessor :applied
            # Capabilities to request on the CardCreator Configuration.
            attr_accessor :capabilities

            def initialize(applied: nil, capabilities: nil)
              @applied = applied
              @capabilities = capabilities
            end
          end

          class Customer < ::Stripe::RequestParams
            class AutomaticIndirectTax < ::Stripe::RequestParams
              # The customer account's tax exemption status: `none`, `exempt`, or `reverse`. When `reverse`, invoice and receipt PDFs include "Reverse charge".
              attr_accessor :exempt
              # A recent IP address of the customer used for tax reporting and tax location inference.
              attr_accessor :ip_address
              # Data source used to identify the customer account's tax location. Defaults to `identity_address`. Used for automatic indirect tax calculation.
              attr_accessor :location_source
              # A per-request flag that indicates when Stripe should validate the customer tax location - defaults to `auto`.
              attr_accessor :validate_location

              def initialize(
                exempt: nil,
                ip_address: nil,
                location_source: nil,
                validate_location: nil
              )
                @exempt = exempt
                @ip_address = ip_address
                @location_source = location_source
                @validate_location = validate_location
              end
            end

            class Billing < ::Stripe::RequestParams
              class Invoice < ::Stripe::RequestParams
                class CustomField < ::Stripe::RequestParams
                  # The name of the custom field. This may be up to 40 characters.
                  attr_accessor :name
                  # The value of the custom field. This may be up to 140 characters. When updating, pass an empty string to remove previously-defined values.
                  attr_accessor :value

                  def initialize(name: nil, value: nil)
                    @name = name
                    @value = value
                  end
                end

                class Rendering < ::Stripe::RequestParams
                  # Indicates whether displayed line item prices and amounts on invoice PDFs include inclusive tax amounts. Must be either `include_inclusive_tax` or `exclude_tax`.
                  attr_accessor :amount_tax_display
                  # ID of the invoice rendering template to use for future invoices.
                  attr_accessor :template

                  def initialize(amount_tax_display: nil, template: nil)
                    @amount_tax_display = amount_tax_display
                    @template = template
                  end
                end
                # The list of up to 4 default custom fields to be displayed on invoices for this customer.
                attr_accessor :custom_fields
                # Default invoice footer.
                attr_accessor :footer
                # Sequence number to use on the customer account's next invoice. Defaults to 1.
                attr_accessor :next_sequence
                # Prefix used to generate unique invoice numbers. Must be 3-12 uppercase letters or numbers.
                attr_accessor :prefix
                # Default invoice PDF rendering options.
                attr_accessor :rendering

                def initialize(
                  custom_fields: nil,
                  footer: nil,
                  next_sequence: nil,
                  prefix: nil,
                  rendering: nil
                )
                  @custom_fields = custom_fields
                  @footer = footer
                  @next_sequence = next_sequence
                  @prefix = prefix
                  @rendering = rendering
                end
              end
              # The ID of a `PaymentMethod` attached to this Account's `customer` configuration, used as the default payment method for invoices and subscriptions.
              attr_accessor :default_payment_method
              # Default invoice settings for the customer account.
              attr_accessor :invoice

              def initialize(default_payment_method: nil, invoice: nil)
                @default_payment_method = default_payment_method
                @invoice = invoice
              end
            end

            class Capabilities < ::Stripe::RequestParams
              class AutomaticIndirectTax < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end
              # Generates requirements for enabling automatic indirect tax calculation on this customer's invoices or subscriptions. Recommended to request this capability if planning to enable automatic tax calculation on this customer's invoices or subscriptions.
              attr_accessor :automatic_indirect_tax

              def initialize(automatic_indirect_tax: nil)
                @automatic_indirect_tax = automatic_indirect_tax
              end
            end

            class Shipping < ::Stripe::RequestParams
              class Address < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                end
              end
              # Customer shipping address.
              attr_accessor :address
              # Customer name.
              attr_accessor :name
              # Customer phone (including extension).
              attr_accessor :phone

              def initialize(address: nil, name: nil, phone: nil)
                @address = address
                @name = name
                @phone = phone
              end
            end
            # Represents the state of the configuration, and can be updated to deactivate or re-apply a configuration.
            attr_accessor :applied
            # Automatic indirect tax settings to be used when automatic tax calculation is enabled on the customer's invoices, subscriptions, checkout sessions, or payment links. Surfaces if automatic tax calculation is possible given the current customer location information.
            attr_accessor :automatic_indirect_tax
            # Billing settings - default settings used for this customer in Billing flows such as Invoices and Subscriptions.
            attr_accessor :billing
            # Capabilities that have been requested on the Customer Configuration.
            attr_accessor :capabilities
            # The customer's shipping information. Appears on invoices emailed to this customer.
            attr_accessor :shipping
            # ID of the test clock to attach to the customer. Can only be set on testmode Accounts, and when the Customer Configuration is first set on an Account.
            attr_accessor :test_clock

            def initialize(
              applied: nil,
              automatic_indirect_tax: nil,
              billing: nil,
              capabilities: nil,
              shipping: nil,
              test_clock: nil
            )
              @applied = applied
              @automatic_indirect_tax = automatic_indirect_tax
              @billing = billing
              @capabilities = capabilities
              @shipping = shipping
              @test_clock = test_clock
            end
          end

          class Developer < ::Stripe::RequestParams
            class Capabilities < ::Stripe::RequestParams
              class Projects < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end
              # Updates access to Stripe developer tooling.
              attr_accessor :projects

              def initialize(projects: nil)
                @projects = projects
              end
            end
            # Represents the state of the configuration and can be updated to deactivate or reapply it.
            attr_accessor :applied
            # Capabilities to request on the Developer Configuration.
            attr_accessor :capabilities

            def initialize(applied: nil, capabilities: nil)
              @applied = applied
              @capabilities = capabilities
            end
          end

          class Merchant < ::Stripe::RequestParams
            class BacsDebitPayments < ::Stripe::RequestParams
              # Display name for Bacs Direct Debit payments.
              attr_accessor :display_name

              def initialize(display_name: nil)
                @display_name = display_name
              end
            end

            class Branding < ::Stripe::RequestParams
              # ID of a [file upload](https://docs.stripe.com/api/files/create): An icon for the merchant. Must be square and at least 128px x 128px.
              attr_accessor :icon
              # ID of a [file upload](https://docs.stripe.com/api/files/create): A logo for the merchant that will be used in Checkout instead of the icon and without the merchant's name next to it if provided. Must be at least 128px x 128px.
              attr_accessor :logo
              # A CSS hex color value representing the primary branding color for the merchant.
              attr_accessor :primary_color
              # A CSS hex color value representing the secondary branding color for the merchant.
              attr_accessor :secondary_color

              def initialize(icon: nil, logo: nil, primary_color: nil, secondary_color: nil)
                @icon = icon
                @logo = logo
                @primary_color = primary_color
                @secondary_color = secondary_color
              end
            end

            class Capabilities < ::Stripe::RequestParams
              class AchDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AcssDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AffirmPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AfterpayClearpayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AlipayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AlmaPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AmazonPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class AuBecsDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BacsDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BancontactPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BilliePayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BlikPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BlikRecurringPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class BoletoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class CardPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class CartesBancairesPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class CashappPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class EpsPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class FpxPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class GbBankTransferPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class GrabpayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class IdealPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class JcbPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class JpBankTransferPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class KakaoPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class KlarnaPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class KonbiniPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class KrCardPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class LinkPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class MbWayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class MobilepayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class MomoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class MultibancoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class MxBankTransferPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class NaverPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class NzBankAccountBecsDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class OxxoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class P24Payments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PayByBankPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PaycoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PaymentInstruction < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PaynowPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PaypayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PixPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PromptpayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class RevolutPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SamsungPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SatispayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class ScalapayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SepaBankTransferPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SepaDebitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SequraPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SunbitPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class SwishPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class TouchNGoPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class TruemoneyPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class TwintPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class UpiPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class UsBankTransferPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class VippsPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class WechatPayMobileWebPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class WechatPayPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class WeroPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class ZipPayments < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end
              # Allow the merchant to process ACH debit payments.
              attr_accessor :ach_debit_payments
              # Allow the merchant to process ACSS debit payments.
              attr_accessor :acss_debit_payments
              # Allow the merchant to process Affirm payments.
              attr_accessor :affirm_payments
              # Allow the merchant to process Afterpay/Clearpay payments.
              attr_accessor :afterpay_clearpay_payments
              # Allow the merchant to process Alipay payments.
              attr_accessor :alipay_payments
              # Allow the merchant to process Alma payments.
              attr_accessor :alma_payments
              # Allow the merchant to process Amazon Pay payments.
              attr_accessor :amazon_pay_payments
              # Allow the merchant to process Australian BECS Direct Debit payments.
              attr_accessor :au_becs_debit_payments
              # Allow the merchant to process BACS Direct Debit payments.
              attr_accessor :bacs_debit_payments
              # Allow the merchant to process Bancontact payments.
              attr_accessor :bancontact_payments
              # Allow the merchant to process Billie payments.
              attr_accessor :billie_payments
              # Allow the merchant to process BLIK payments.
              attr_accessor :blik_payments
              # Allow the merchant to process recurring BLIK payments.
              attr_accessor :blik_recurring_payments
              # Allow the merchant to process Boleto payments.
              attr_accessor :boleto_payments
              # Allow the merchant to collect card payments.
              attr_accessor :card_payments
              # Allow the merchant to process Cartes Bancaires payments.
              attr_accessor :cartes_bancaires_payments
              # Allow the merchant to process Cash App payments.
              attr_accessor :cashapp_payments
              # Allow the merchant to process EPS payments.
              attr_accessor :eps_payments
              # Allow the merchant to process FPX payments.
              attr_accessor :fpx_payments
              # Allow the merchant to process UK bank transfer payments.
              attr_accessor :gb_bank_transfer_payments
              # Allow the merchant to process GrabPay payments.
              attr_accessor :grabpay_payments
              # Allow the merchant to process iDEAL payments.
              attr_accessor :ideal_payments
              # Allow the merchant to process JCB card payments.
              attr_accessor :jcb_payments
              # Allow the merchant to process Japanese bank transfer payments.
              attr_accessor :jp_bank_transfer_payments
              # Allow the merchant to process Kakao Pay payments.
              attr_accessor :kakao_pay_payments
              # Allow the merchant to process Klarna payments.
              attr_accessor :klarna_payments
              # Allow the merchant to process Konbini convenience store payments.
              attr_accessor :konbini_payments
              # Allow the merchant to process Korean card payments.
              attr_accessor :kr_card_payments
              # Allow the merchant to process Link payments.
              attr_accessor :link_payments
              # Allow the merchant to process MB WAY payments.
              attr_accessor :mb_way_payments
              # Allow the merchant to process MobilePay payments.
              attr_accessor :mobilepay_payments
              # Allow the merchant to process Momo payments.
              attr_accessor :momo_payments
              # Allow the merchant to process Multibanco payments.
              attr_accessor :multibanco_payments
              # Allow the merchant to process Mexican bank transfer payments.
              attr_accessor :mx_bank_transfer_payments
              # Allow the merchant to process Naver Pay payments.
              attr_accessor :naver_pay_payments
              # Allow the merchant to process New Zealand BECS Direct Debit payments.
              attr_accessor :nz_bank_account_becs_debit_payments
              # Allow the merchant to process OXXO payments.
              attr_accessor :oxxo_payments
              # Allow the merchant to process Przelewy24 (P24) payments.
              attr_accessor :p24_payments
              # Allow the merchant to process Pay by Bank payments.
              attr_accessor :pay_by_bank_payments
              # Allow the merchant to process PAYCO payments.
              attr_accessor :payco_payments
              # Allows an eligible account to perform Billing operations that facilitate money movement.
              attr_accessor :payment_instruction
              # Allow the merchant to process PayNow payments.
              attr_accessor :paynow_payments
              # Allow the merchant to process PayPay payments.
              attr_accessor :paypay_payments
              # Allow the merchant to process Pix payments.
              attr_accessor :pix_payments
              # Allow the merchant to process PromptPay payments.
              attr_accessor :promptpay_payments
              # Allow the merchant to process Revolut Pay payments.
              attr_accessor :revolut_pay_payments
              # Allow the merchant to process Samsung Pay payments.
              attr_accessor :samsung_pay_payments
              # Allow the merchant to process Satispay payments.
              attr_accessor :satispay_payments
              # Allow the merchant to process Scalapay payments.
              attr_accessor :scalapay_payments
              # Allow the merchant to process SEPA bank transfer payments.
              attr_accessor :sepa_bank_transfer_payments
              # Allow the merchant to process SEPA Direct Debit payments.
              attr_accessor :sepa_debit_payments
              # Allow the merchant to process SeQura payments.
              attr_accessor :sequra_payments
              # Allow the merchant to process Sunbit payments.
              attr_accessor :sunbit_payments
              # Allow the merchant to process Swish payments.
              attr_accessor :swish_payments
              # Allow the merchant to process Touch 'n Go payments.
              attr_accessor :touch_n_go_payments
              # Allow the merchant to process TrueMoney payments.
              attr_accessor :truemoney_payments
              # Allow the merchant to process TWINT payments.
              attr_accessor :twint_payments
              # Allow the merchant to process UPI payments.
              attr_accessor :upi_payments
              # Allow the merchant to process US bank transfer payments.
              attr_accessor :us_bank_transfer_payments
              # Allow the merchant to process Vipps payments.
              attr_accessor :vipps_payments
              # Allow the merchant to process WeChat Pay mobile web payments. Requires the wechat_pay_payments capability.
              attr_accessor :wechat_pay_mobile_web_payments
              # Allow the merchant to process WeChat Pay payments.
              attr_accessor :wechat_pay_payments
              # Allow the merchant to process Wero payments.
              attr_accessor :wero_payments
              # Allow the merchant to process Zip payments.
              attr_accessor :zip_payments

              def initialize(
                ach_debit_payments: nil,
                acss_debit_payments: nil,
                affirm_payments: nil,
                afterpay_clearpay_payments: nil,
                alipay_payments: nil,
                alma_payments: nil,
                amazon_pay_payments: nil,
                au_becs_debit_payments: nil,
                bacs_debit_payments: nil,
                bancontact_payments: nil,
                billie_payments: nil,
                blik_payments: nil,
                blik_recurring_payments: nil,
                boleto_payments: nil,
                card_payments: nil,
                cartes_bancaires_payments: nil,
                cashapp_payments: nil,
                eps_payments: nil,
                fpx_payments: nil,
                gb_bank_transfer_payments: nil,
                grabpay_payments: nil,
                ideal_payments: nil,
                jcb_payments: nil,
                jp_bank_transfer_payments: nil,
                kakao_pay_payments: nil,
                klarna_payments: nil,
                konbini_payments: nil,
                kr_card_payments: nil,
                link_payments: nil,
                mb_way_payments: nil,
                mobilepay_payments: nil,
                momo_payments: nil,
                multibanco_payments: nil,
                mx_bank_transfer_payments: nil,
                naver_pay_payments: nil,
                nz_bank_account_becs_debit_payments: nil,
                oxxo_payments: nil,
                p24_payments: nil,
                pay_by_bank_payments: nil,
                payco_payments: nil,
                payment_instruction: nil,
                paynow_payments: nil,
                paypay_payments: nil,
                pix_payments: nil,
                promptpay_payments: nil,
                revolut_pay_payments: nil,
                samsung_pay_payments: nil,
                satispay_payments: nil,
                scalapay_payments: nil,
                sepa_bank_transfer_payments: nil,
                sepa_debit_payments: nil,
                sequra_payments: nil,
                sunbit_payments: nil,
                swish_payments: nil,
                touch_n_go_payments: nil,
                truemoney_payments: nil,
                twint_payments: nil,
                upi_payments: nil,
                us_bank_transfer_payments: nil,
                vipps_payments: nil,
                wechat_pay_mobile_web_payments: nil,
                wechat_pay_payments: nil,
                wero_payments: nil,
                zip_payments: nil
              )
                @ach_debit_payments = ach_debit_payments
                @acss_debit_payments = acss_debit_payments
                @affirm_payments = affirm_payments
                @afterpay_clearpay_payments = afterpay_clearpay_payments
                @alipay_payments = alipay_payments
                @alma_payments = alma_payments
                @amazon_pay_payments = amazon_pay_payments
                @au_becs_debit_payments = au_becs_debit_payments
                @bacs_debit_payments = bacs_debit_payments
                @bancontact_payments = bancontact_payments
                @billie_payments = billie_payments
                @blik_payments = blik_payments
                @blik_recurring_payments = blik_recurring_payments
                @boleto_payments = boleto_payments
                @card_payments = card_payments
                @cartes_bancaires_payments = cartes_bancaires_payments
                @cashapp_payments = cashapp_payments
                @eps_payments = eps_payments
                @fpx_payments = fpx_payments
                @gb_bank_transfer_payments = gb_bank_transfer_payments
                @grabpay_payments = grabpay_payments
                @ideal_payments = ideal_payments
                @jcb_payments = jcb_payments
                @jp_bank_transfer_payments = jp_bank_transfer_payments
                @kakao_pay_payments = kakao_pay_payments
                @klarna_payments = klarna_payments
                @konbini_payments = konbini_payments
                @kr_card_payments = kr_card_payments
                @link_payments = link_payments
                @mb_way_payments = mb_way_payments
                @mobilepay_payments = mobilepay_payments
                @momo_payments = momo_payments
                @multibanco_payments = multibanco_payments
                @mx_bank_transfer_payments = mx_bank_transfer_payments
                @naver_pay_payments = naver_pay_payments
                @nz_bank_account_becs_debit_payments = nz_bank_account_becs_debit_payments
                @oxxo_payments = oxxo_payments
                @p24_payments = p24_payments
                @pay_by_bank_payments = pay_by_bank_payments
                @payco_payments = payco_payments
                @payment_instruction = payment_instruction
                @paynow_payments = paynow_payments
                @paypay_payments = paypay_payments
                @pix_payments = pix_payments
                @promptpay_payments = promptpay_payments
                @revolut_pay_payments = revolut_pay_payments
                @samsung_pay_payments = samsung_pay_payments
                @satispay_payments = satispay_payments
                @scalapay_payments = scalapay_payments
                @sepa_bank_transfer_payments = sepa_bank_transfer_payments
                @sepa_debit_payments = sepa_debit_payments
                @sequra_payments = sequra_payments
                @sunbit_payments = sunbit_payments
                @swish_payments = swish_payments
                @touch_n_go_payments = touch_n_go_payments
                @truemoney_payments = truemoney_payments
                @twint_payments = twint_payments
                @upi_payments = upi_payments
                @us_bank_transfer_payments = us_bank_transfer_payments
                @vipps_payments = vipps_payments
                @wechat_pay_mobile_web_payments = wechat_pay_mobile_web_payments
                @wechat_pay_payments = wechat_pay_payments
                @wero_payments = wero_payments
                @zip_payments = zip_payments
              end
            end

            class CardPayments < ::Stripe::RequestParams
              class DeclineOn < ::Stripe::RequestParams
                # Whether Stripe automatically declines charges with an incorrect ZIP or postal code. This setting only applies when a ZIP or postal code is provided and they fail bank verification.
                attr_accessor :avs_failure
                # Whether Stripe automatically declines charges with an incorrect CVC. This setting only applies when a CVC is provided and it fails bank verification.
                attr_accessor :cvc_failure

                def initialize(avs_failure: nil, cvc_failure: nil)
                  @avs_failure = avs_failure
                  @cvc_failure = cvc_failure
                end
              end
              # Automatically declines certain charge types regardless of whether the card issuer accepted or declined the charge.
              attr_accessor :decline_on

              def initialize(decline_on: nil)
                @decline_on = decline_on
              end
            end

            class GrossSettlement < ::Stripe::RequestParams
              # The ID of the payment method to use for gross settlement payouts.
              attr_accessor :payment_method

              def initialize(payment_method: nil)
                @payment_method = payment_method
              end
            end

            class KonbiniPayments < ::Stripe::RequestParams
              class Support < ::Stripe::RequestParams
                class Hours < ::Stripe::RequestParams
                  # Support hours end time (JST time of day) for in `HH:MM` format.
                  attr_accessor :end_time
                  # Support hours start time (JST time of day) for in `HH:MM` format.
                  attr_accessor :start_time

                  def initialize(end_time: nil, start_time: nil)
                    @end_time = end_time
                    @start_time = start_time
                  end
                end
                # Support email address for Konbini payments.
                attr_accessor :email
                # Support hours for Konbini payments.
                attr_accessor :hours
                # Support phone number for Konbini payments.
                attr_accessor :phone

                def initialize(email: nil, hours: nil, phone: nil)
                  @email = email
                  @hours = hours
                  @phone = phone
                end
              end
              # Information provided to support the onboarding process for Konbini payments.
              attr_accessor :additional_material
              # Support for Konbini payments.
              attr_accessor :support

              def initialize(additional_material: nil, support: nil)
                @additional_material = additional_material
                @support = support
              end
            end

            class PaypayPayments < ::Stripe::RequestParams
              class Site < ::Stripe::RequestParams
                class Accessible < ::Stripe::RequestParams; end

                class InDevelopment < ::Stripe::RequestParams
                  # The password needed to access the business's website.
                  attr_accessor :password
                  # The username needed to access the business's website.
                  attr_accessor :username

                  def initialize(password: nil, username: nil)
                    @password = password
                    @username = username
                  end
                end

                class Restricted < ::Stripe::RequestParams
                  # The file explaining the payment flow for the business.
                  attr_accessor :payment_flow_file

                  def initialize(payment_flow_file: nil)
                    @payment_flow_file = payment_flow_file
                  end
                end
                # Additional information about the business's website when it's accessible.
                attr_accessor :accessible
                # Additional information about the business's website when it's in development.
                attr_accessor :in_development
                # Additional information about the business's website when it has restricted access.
                attr_accessor :restricted
                # The status of the business's website.
                attr_accessor :type

                def initialize(accessible: nil, in_development: nil, restricted: nil, type: nil)
                  @accessible = accessible
                  @in_development = in_development
                  @restricted = restricted
                  @type = type
                end
              end
              # Additional files supporting PayPay payments configuration.
              attr_accessor :additional_files
              # The type of goods sold by the merchant for PayPay payments.
              attr_accessor :goods_type
              # The business's website for PayPay payments.
              attr_accessor :site
              # URL to the Specified Commercial Transactions Act page for PayPay payments.
              attr_accessor :specified_commercial_transactions_act_url

              def initialize(
                additional_files: nil,
                goods_type: nil,
                site: nil,
                specified_commercial_transactions_act_url: nil
              )
                @additional_files = additional_files
                @goods_type = goods_type
                @site = site
                @specified_commercial_transactions_act_url = specified_commercial_transactions_act_url
              end
            end

            class ScriptStatementDescriptor < ::Stripe::RequestParams
              class Kana < ::Stripe::RequestParams
                # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_accessor :descriptor
                # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_accessor :prefix

                def initialize(descriptor: nil, prefix: nil)
                  @descriptor = descriptor
                  @prefix = prefix
                end
              end

              class Kanji < ::Stripe::RequestParams
                # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_accessor :descriptor
                # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
                attr_accessor :prefix

                def initialize(descriptor: nil, prefix: nil)
                  @descriptor = descriptor
                  @prefix = prefix
                end
              end
              # The Kana variation of statement_descriptor used for charges in Japan. Japanese statement descriptors have [special requirements](https://docs.stripe.com/get-started/account/statement-descriptors#set-japanese-statement-descriptors).
              attr_accessor :kana
              # The Kanji variation of statement_descriptor used for charges in Japan. Japanese statement descriptors have [special requirements](https://docs.stripe.com/get-started/account/statement-descriptors#set-japanese-statement-descriptors).
              attr_accessor :kanji

              def initialize(kana: nil, kanji: nil)
                @kana = kana
                @kanji = kanji
              end
            end

            class SepaDebitPayments < ::Stripe::RequestParams
              # Creditor ID for SEPA Direct Debit payments.
              attr_accessor :creditor_id

              def initialize(creditor_id: nil)
                @creditor_id = creditor_id
              end
            end

            class SmartDisputes < ::Stripe::RequestParams
              class AutoRespond < ::Stripe::RequestParams
                # The preference for automatic dispute responses.
                attr_accessor :preference

                def initialize(preference: nil)
                  @preference = preference
                end
              end
              # Settings for Smart Disputes auto_respond.
              attr_accessor :auto_respond

              def initialize(auto_respond: nil)
                @auto_respond = auto_respond
              end
            end

            class StatementDescriptor < ::Stripe::RequestParams
              # The default text that appears on statements for non-card charges outside of Japan. For card charges, if you don’t set a statement_descriptor_prefix, this text is also used as the statement descriptor prefix. In that case, if concatenating the statement descriptor suffix causes the combined statement descriptor to exceed 22 characters, we truncate the statement_descriptor text to limit the full descriptor to 22 characters. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
              attr_accessor :descriptor
              # Default text that appears on statements for card charges outside of Japan, prefixing any dynamic statement_descriptor_suffix specified on the charge. To maximize space for the dynamic part of the descriptor, keep this text short. If you don’t specify this value, statement_descriptor is used as the prefix. For more information about statement descriptors and their requirements, see the Merchant Configuration settings documentation.
              attr_accessor :prefix

              def initialize(descriptor: nil, prefix: nil)
                @descriptor = descriptor
                @prefix = prefix
              end
            end

            class Support < ::Stripe::RequestParams
              class Address < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state
                # Town or district.
                attr_accessor :town

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil,
                  town: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                  @town = town
                end
              end
              # A publicly available mailing address for sending support issues to.
              attr_accessor :address
              # A publicly available email address for sending support issues to.
              attr_accessor :email
              # A publicly available phone number to call with support issues.
              attr_accessor :phone
              # A publicly available website for handling support issues.
              attr_accessor :url

              def initialize(address: nil, email: nil, phone: nil, url: nil)
                @address = address
                @email = email
                @phone = phone
                @url = url
              end
            end
            # Represents the state of the configuration, and can be updated to deactivate or re-apply a configuration.
            attr_accessor :applied
            # Settings for Bacs Direct Debit payments.
            attr_accessor :bacs_debit_payments
            # Settings used to apply the merchant's branding to email receipts, invoices, Checkout, and other products.
            attr_accessor :branding
            # Capabilities to request on the Merchant Configuration.
            attr_accessor :capabilities
            # Card payments settings.
            attr_accessor :card_payments
            # Settings for gross settlement.
            attr_accessor :gross_settlement
            # Settings specific to Konbini payments on the account.
            attr_accessor :konbini_payments
            # The Merchant Category Code (MCC) for the merchant. MCCs classify businesses based on the goods or services they provide.
            attr_accessor :mcc
            # Settings for PayPay payments.
            attr_accessor :paypay_payments
            # Settings for the default text that appears on statements for language variations.
            attr_accessor :script_statement_descriptor
            # Settings for SEPA Direct Debit payments.
            attr_accessor :sepa_debit_payments
            # Settings for Smart Disputes automatic response feature.
            attr_accessor :smart_disputes
            # Settings for the default statement descriptor text.
            attr_accessor :statement_descriptor
            # Publicly available contact information for sending support issues to.
            attr_accessor :support

            def initialize(
              applied: nil,
              bacs_debit_payments: nil,
              branding: nil,
              capabilities: nil,
              card_payments: nil,
              gross_settlement: nil,
              konbini_payments: nil,
              mcc: nil,
              paypay_payments: nil,
              script_statement_descriptor: nil,
              sepa_debit_payments: nil,
              smart_disputes: nil,
              statement_descriptor: nil,
              support: nil
            )
              @applied = applied
              @bacs_debit_payments = bacs_debit_payments
              @branding = branding
              @capabilities = capabilities
              @card_payments = card_payments
              @gross_settlement = gross_settlement
              @konbini_payments = konbini_payments
              @mcc = mcc
              @paypay_payments = paypay_payments
              @script_statement_descriptor = script_statement_descriptor
              @sepa_debit_payments = sepa_debit_payments
              @smart_disputes = smart_disputes
              @statement_descriptor = statement_descriptor
              @support = support
            end
          end

          class MoneyManager < ::Stripe::RequestParams
            class Capabilities < ::Stripe::RequestParams
              class BusinessCustodialStorage < ::Stripe::RequestParams
                class Inbound < ::Stripe::RequestParams
                  class Ousd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can receive business custodial storage-type funds on Stripe in OUSD.
                  attr_accessor :ousd
                  # Can receive business custodial storage-type funds on Stripe in USDC.
                  attr_accessor :usdc

                  def initialize(ousd: nil, usdc: nil)
                    @ousd = ousd
                    @usdc = usdc
                  end
                end

                class Outbound < ::Stripe::RequestParams
                  class Ousd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can send business custodial storage-type funds on Stripe in OUSD.
                  attr_accessor :ousd
                  # Can send business custodial storage-type funds on Stripe in USDC.
                  attr_accessor :usdc

                  def initialize(ousd: nil, usdc: nil)
                    @ousd = ousd
                    @usdc = usdc
                  end
                end
                # Can receive business custodial storage-type funds on Stripe.
                attr_accessor :inbound
                # Can send business custodial storage-type funds on Stripe.
                attr_accessor :outbound

                def initialize(inbound: nil, outbound: nil)
                  @inbound = inbound
                  @outbound = outbound
                end
              end

              class BusinessDemandDepositAccountFifthThirdStorage < ::Stripe::RequestParams
                class Inbound < ::Stripe::RequestParams
                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can receive funds in business storage FinancialAccounts backed by Fifth Third demand deposit accounts in USD.
                  attr_accessor :usd

                  def initialize(usd: nil)
                    @usd = usd
                  end
                end

                class Outbound < ::Stripe::RequestParams
                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can send funds from business storage FinancialAccounts backed by Fifth Third demand deposit accounts in USD.
                  attr_accessor :usd

                  def initialize(usd: nil)
                    @usd = usd
                  end
                end
                # Can receive funds in business storage FinancialAccounts backed by Fifth Third demand deposit accounts.
                attr_accessor :inbound
                # Can send funds from business storage FinancialAccounts backed by Fifth Third demand deposit accounts.
                attr_accessor :outbound

                def initialize(inbound: nil, outbound: nil)
                  @inbound = inbound
                  @outbound = outbound
                end
              end

              class BusinessStorage < ::Stripe::RequestParams
                class Inbound < ::Stripe::RequestParams
                  class Aud < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Cad < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Chf < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Czk < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Eur < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Gbp < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Hkd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Huf < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Jpy < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Nok < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Ousd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Pln < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Ron < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Sek < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Zar < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can receive business storage-type funds on Stripe in AUD.
                  attr_accessor :aud
                  # Can receive business storage-type funds on Stripe in CAD.
                  attr_accessor :cad
                  # Can receive business storage-type funds on Stripe in CHF.
                  attr_accessor :chf
                  # Can receive business storage-type funds on Stripe in CZK.
                  attr_accessor :czk
                  # Can receive business storage-type funds on Stripe in EUR.
                  attr_accessor :eur
                  # Can receive business storage-type funds on Stripe in GBP.
                  attr_accessor :gbp
                  # Can receive business storage-type funds on Stripe in HKD.
                  attr_accessor :hkd
                  # Can receive business storage-type funds on Stripe in HUF.
                  attr_accessor :huf
                  # Can receive business storage-type funds on Stripe in JPY.
                  attr_accessor :jpy
                  # Can receive business storage-type funds on Stripe in NOK.
                  attr_accessor :nok
                  # Can receive business storage-type funds on Stripe in OUSD.
                  attr_accessor :ousd
                  # Can receive business storage-type funds on Stripe in PLN.
                  attr_accessor :pln
                  # Can receive business storage-type funds on Stripe in RON.
                  attr_accessor :ron
                  # Can receive business storage-type funds on Stripe in SEK.
                  attr_accessor :sek
                  # Can receive business storage-type funds on Stripe in USD.
                  attr_accessor :usd
                  # Can receive business storage-type funds on Stripe in USDC.
                  attr_accessor :usdc
                  # Can receive business storage-type funds on Stripe in ZAR.
                  attr_accessor :zar

                  def initialize(
                    aud: nil,
                    cad: nil,
                    chf: nil,
                    czk: nil,
                    eur: nil,
                    gbp: nil,
                    hkd: nil,
                    huf: nil,
                    jpy: nil,
                    nok: nil,
                    ousd: nil,
                    pln: nil,
                    ron: nil,
                    sek: nil,
                    usd: nil,
                    usdc: nil,
                    zar: nil
                  )
                    @aud = aud
                    @cad = cad
                    @chf = chf
                    @czk = czk
                    @eur = eur
                    @gbp = gbp
                    @hkd = hkd
                    @huf = huf
                    @jpy = jpy
                    @nok = nok
                    @ousd = ousd
                    @pln = pln
                    @ron = ron
                    @sek = sek
                    @usd = usd
                    @usdc = usdc
                    @zar = zar
                  end
                end

                class Outbound < ::Stripe::RequestParams
                  class Aud < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Cad < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Chf < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Czk < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Eur < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Gbp < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Hkd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Huf < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Jpy < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Nok < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Ousd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Pln < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Ron < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Sek < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Zar < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can send business storage-type funds on Stripe in AUD.
                  attr_accessor :aud
                  # Can send business storage-type funds on Stripe in CAD.
                  attr_accessor :cad
                  # Can send business storage-type funds on Stripe in CHF.
                  attr_accessor :chf
                  # Can send business storage-type funds on Stripe in CZK.
                  attr_accessor :czk
                  # Can send business storage-type funds on Stripe in EUR.
                  attr_accessor :eur
                  # Can send business storage-type funds on Stripe in GBP.
                  attr_accessor :gbp
                  # Can send business storage-type funds on Stripe in HKD.
                  attr_accessor :hkd
                  # Can send business storage-type funds on Stripe in HUF.
                  attr_accessor :huf
                  # Can send business storage-type funds on Stripe in JPY.
                  attr_accessor :jpy
                  # Can send business storage-type funds on Stripe in NOK.
                  attr_accessor :nok
                  # Can send business storage-type funds on Stripe in OUSD.
                  attr_accessor :ousd
                  # Can send business storage-type funds on Stripe in PLN.
                  attr_accessor :pln
                  # Can send business storage-type funds on Stripe in RON.
                  attr_accessor :ron
                  # Can send business storage-type funds on Stripe in SEK.
                  attr_accessor :sek
                  # Can send business storage-type funds on Stripe in USD.
                  attr_accessor :usd
                  # Can send business storage-type funds on Stripe in USDC.
                  attr_accessor :usdc
                  # Can send business storage-type funds on Stripe in ZAR.
                  attr_accessor :zar

                  def initialize(
                    aud: nil,
                    cad: nil,
                    chf: nil,
                    czk: nil,
                    eur: nil,
                    gbp: nil,
                    hkd: nil,
                    huf: nil,
                    jpy: nil,
                    nok: nil,
                    ousd: nil,
                    pln: nil,
                    ron: nil,
                    sek: nil,
                    usd: nil,
                    usdc: nil,
                    zar: nil
                  )
                    @aud = aud
                    @cad = cad
                    @chf = chf
                    @czk = czk
                    @eur = eur
                    @gbp = gbp
                    @hkd = hkd
                    @huf = huf
                    @jpy = jpy
                    @nok = nok
                    @ousd = ousd
                    @pln = pln
                    @ron = ron
                    @sek = sek
                    @usd = usd
                    @usdc = usdc
                    @zar = zar
                  end
                end
                # Can receive business storage-type funds on Stripe.
                attr_accessor :inbound
                # Can send business storage-type funds on Stripe.
                attr_accessor :outbound

                def initialize(inbound: nil, outbound: nil)
                  @inbound = inbound
                  @outbound = outbound
                end
              end

              class ConsumerStorage < ::Stripe::RequestParams
                class Inbound < ::Stripe::RequestParams
                  class Eur < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Gbp < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can receive consumer storage-type funds on Stripe in EUR.
                  attr_accessor :eur
                  # Can receive consumer storage-type funds on Stripe in GBP.
                  attr_accessor :gbp
                  # Can receive consumer storage-type funds on Stripe in USD.
                  attr_accessor :usd
                  # Can receive consumer storage-type funds on Stripe in USDC.
                  attr_accessor :usdc

                  def initialize(eur: nil, gbp: nil, usd: nil, usdc: nil)
                    @eur = eur
                    @gbp = gbp
                    @usd = usd
                    @usdc = usdc
                  end
                end

                class Outbound < ::Stripe::RequestParams
                  class Eur < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Gbp < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usd < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end

                  class Usdc < ::Stripe::RequestParams
                    class Protections < ::Stripe::RequestParams
                      class PspMigration < ::Stripe::RequestParams
                        # To request a protection, pass true.
                        attr_accessor :requested

                        def initialize(requested: nil)
                          @requested = requested
                        end
                      end
                      # Parameter to request psp_migration protection.
                      attr_accessor :psp_migration

                      def initialize(psp_migration: nil)
                        @psp_migration = psp_migration
                      end
                    end
                    # Protection types to request for this capability (e.g. "psp_migration").
                    attr_accessor :protections
                    # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                    attr_accessor :requested

                    def initialize(protections: nil, requested: nil)
                      @protections = protections
                      @requested = requested
                    end
                  end
                  # Can send consumer storage-type funds on Stripe in EUR.
                  attr_accessor :eur
                  # Can send consumer storage-type funds on Stripe in GBP.
                  attr_accessor :gbp
                  # Can send consumer storage-type funds on Stripe in USD.
                  attr_accessor :usd
                  # Can send consumer storage-type funds on Stripe in USDC.
                  attr_accessor :usdc

                  def initialize(eur: nil, gbp: nil, usd: nil, usdc: nil)
                    @eur = eur
                    @gbp = gbp
                    @usd = usd
                    @usdc = usdc
                  end
                end
                # Can receive consumer storage-type funds on Stripe.
                attr_accessor :inbound
                # Can send consumer storage-type funds on Stripe.
                attr_accessor :outbound

                def initialize(inbound: nil, outbound: nil)
                  @inbound = inbound
                  @outbound = outbound
                end
              end

              class InboundFundings < ::Stripe::RequestParams
                class PaperChecks < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Can fund a FinancialAccount by paper check.
                attr_accessor :paper_checks

                def initialize(paper_checks: nil)
                  @paper_checks = paper_checks
                end
              end

              class InboundTransfers < ::Stripe::RequestParams
                class BankAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Can pull funds from an external bank account owned by yourself to a FinancialAccount.
                attr_accessor :bank_accounts

                def initialize(bank_accounts: nil)
                  @bank_accounts = bank_accounts
                end
              end

              class OutboundPayments < ::Stripe::RequestParams
                class BankAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Cards < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class CryptoWallets < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class FinancialAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Offramp < ::Stripe::RequestParams
                  class BankAccounts < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can send crypto converted into BRL to a bank account.
                    attr_accessor :brl
                    # Can send crypto converted into COP to a bank account.
                    attr_accessor :cop
                    # Can send crypto converted into EUR to a bank account.
                    attr_accessor :eur
                    # Can send crypto converted into GBP to a bank account.
                    attr_accessor :gbp
                    # Can send crypto converted into MXN to a bank account.
                    attr_accessor :mxn
                    # Can send crypto converted into USD to a bank account.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Bank accounts for crypto converted into fiat.
                  attr_accessor :bank_accounts

                  def initialize(bank_accounts: nil)
                    @bank_accounts = bank_accounts
                  end
                end

                class Onramp < ::Stripe::RequestParams
                  class CryptoWallets < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can send BRL converted into crypto to a crypto wallet.
                    attr_accessor :brl
                    # Can send COP converted into crypto to a crypto wallet.
                    attr_accessor :cop
                    # Can send EUR converted into crypto to a crypto wallet.
                    attr_accessor :eur
                    # Can send GBP converted into crypto to a crypto wallet.
                    attr_accessor :gbp
                    # Can send MXN converted into crypto to a crypto wallet.
                    attr_accessor :mxn
                    # Can send USD converted into crypto to a crypto wallet.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Crypto wallets for fiat converted into crypto.
                  attr_accessor :crypto_wallets

                  def initialize(crypto_wallets: nil)
                    @crypto_wallets = crypto_wallets
                  end
                end

                class PaperChecks < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Can send funds from a FinancialAccount to a bank account owned by someone else.
                attr_accessor :bank_accounts
                # Can send funds from a FinancialAccount to a debit card owned by someone else.
                attr_accessor :cards
                # Can send funds from a FinancialAccount to a crypto wallet owned by someone else.
                attr_accessor :crypto_wallets
                # Can send funds from a FinancialAccount to another FinancialAccount owned by someone else.
                attr_accessor :financial_accounts
                # Can send crypto converted into fiat to a bank account.
                attr_accessor :offramp
                # Can send fiat converted into crypto to a crypto wallet.
                attr_accessor :onramp
                # Can send funds from a FinancialAccount to someone else via paper check.
                attr_accessor :paper_checks

                def initialize(
                  bank_accounts: nil,
                  cards: nil,
                  crypto_wallets: nil,
                  financial_accounts: nil,
                  offramp: nil,
                  onramp: nil,
                  paper_checks: nil
                )
                  @bank_accounts = bank_accounts
                  @cards = cards
                  @crypto_wallets = crypto_wallets
                  @financial_accounts = financial_accounts
                  @offramp = offramp
                  @onramp = onramp
                  @paper_checks = paper_checks
                end
              end

              class OutboundTransfers < ::Stripe::RequestParams
                class BankAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class CryptoWallets < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class FinancialAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Offramp < ::Stripe::RequestParams
                  class BankAccounts < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can send crypto converted into BRL to a bank account belonging to the same user.
                    attr_accessor :brl
                    # Can send crypto converted into COP to a bank account belonging to the same user.
                    attr_accessor :cop
                    # Can send crypto converted into EUR to a bank account belonging to the same user.
                    attr_accessor :eur
                    # Can send crypto converted into GBP to a bank account belonging to the same user.
                    attr_accessor :gbp
                    # Can send crypto converted into MXN to a bank account belonging to the same user.
                    attr_accessor :mxn
                    # Can send crypto converted into USD to a bank account belonging to the same user.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Bank accounts for crypto converted into fiat.
                  attr_accessor :bank_accounts

                  def initialize(bank_accounts: nil)
                    @bank_accounts = bank_accounts
                  end
                end

                class Onramp < ::Stripe::RequestParams
                  class CryptoWallets < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can send BRL converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :brl
                    # Can send COP converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :cop
                    # Can send EUR converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :eur
                    # Can send GBP converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :gbp
                    # Can send MXN converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :mxn
                    # Can send USD converted into crypto to a crypto wallet belonging to the same user.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Crypto wallets for fiat converted into crypto.
                  attr_accessor :crypto_wallets

                  def initialize(crypto_wallets: nil)
                    @crypto_wallets = crypto_wallets
                  end
                end
                # Can send funds from a FinancialAccount to a bank account owned by yourself.
                attr_accessor :bank_accounts
                # Can send funds from a FinancialAccount to a crypto wallet owned by yourself.
                attr_accessor :crypto_wallets
                # Can send funds from a FinancialAccount to another FinancialAccount owned by yourself.
                attr_accessor :financial_accounts
                # Can send crypto converted into fiat to a bank account belonging to the same user.
                attr_accessor :offramp
                # Can send fiat converted into crypto to a crypto wallet belonging to the same user.
                attr_accessor :onramp

                def initialize(
                  bank_accounts: nil,
                  crypto_wallets: nil,
                  financial_accounts: nil,
                  offramp: nil,
                  onramp: nil
                )
                  @bank_accounts = bank_accounts
                  @crypto_wallets = crypto_wallets
                  @financial_accounts = financial_accounts
                  @offramp = offramp
                  @onramp = onramp
                end
              end

              class ReceivedCredits < ::Stripe::RequestParams
                class BankAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class CryptoWallets < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Offramp < ::Stripe::RequestParams
                  class BankAccounts < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can receive BRL converted from crypto through a bank-account-like financial address.
                    attr_accessor :brl
                    # Can receive COP converted from crypto through a bank-account-like financial address.
                    attr_accessor :cop
                    # Can receive EUR converted from crypto through a bank-account-like financial address.
                    attr_accessor :eur
                    # Can receive GBP converted from crypto through a bank-account-like financial address.
                    attr_accessor :gbp
                    # Can receive MXN converted from crypto through a bank-account-like financial address.
                    attr_accessor :mxn
                    # Can receive USD converted from crypto through a bank-account-like financial address.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Bank accounts for crypto converted into fiat.
                  attr_accessor :bank_accounts

                  def initialize(bank_accounts: nil)
                    @bank_accounts = bank_accounts
                  end
                end

                class Onramp < ::Stripe::RequestParams
                  class CryptoWallets < ::Stripe::RequestParams
                    class Brl < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Cop < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Eur < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Gbp < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Mxn < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end

                    class Usd < ::Stripe::RequestParams
                      class Protections < ::Stripe::RequestParams
                        class PspMigration < ::Stripe::RequestParams
                          # To request a protection, pass true.
                          attr_accessor :requested

                          def initialize(requested: nil)
                            @requested = requested
                          end
                        end
                        # Parameter to request psp_migration protection.
                        attr_accessor :psp_migration

                        def initialize(psp_migration: nil)
                          @psp_migration = psp_migration
                        end
                      end
                      # Protection types to request for this capability (e.g. "psp_migration").
                      attr_accessor :protections
                      # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                      attr_accessor :requested

                      def initialize(protections: nil, requested: nil)
                        @protections = protections
                        @requested = requested
                      end
                    end
                    # Can receive crypto converted from BRL through a crypto-wallet-like financial address.
                    attr_accessor :brl
                    # Can receive crypto converted from COP through a crypto-wallet-like financial address.
                    attr_accessor :cop
                    # Can receive crypto converted from EUR through a crypto-wallet-like financial address.
                    attr_accessor :eur
                    # Can receive crypto converted from GBP through a crypto-wallet-like financial address.
                    attr_accessor :gbp
                    # Can receive crypto converted from MXN through a crypto-wallet-like financial address.
                    attr_accessor :mxn
                    # Can receive crypto converted from USD through a crypto-wallet-like financial address.
                    attr_accessor :usd

                    def initialize(brl: nil, cop: nil, eur: nil, gbp: nil, mxn: nil, usd: nil)
                      @brl = brl
                      @cop = cop
                      @eur = eur
                      @gbp = gbp
                      @mxn = mxn
                      @usd = usd
                    end
                  end
                  # Crypto wallets for fiat converted into crypto.
                  attr_accessor :crypto_wallets

                  def initialize(crypto_wallets: nil)
                    @crypto_wallets = crypto_wallets
                  end
                end
                # Can receive funds on a bank-account-like financial address (VBAN) to credit a FinancialAccount.
                attr_accessor :bank_accounts
                # Can receive funds on a crypto wallet like financial address to credit a FinancialAccount.
                attr_accessor :crypto_wallets
                # Can receive fiat converted from crypto through a bank-account-like financial address.
                attr_accessor :offramp
                # Can receive crypto converted from fiat through a crypto-wallet-like financial address.
                attr_accessor :onramp

                def initialize(bank_accounts: nil, crypto_wallets: nil, offramp: nil, onramp: nil)
                  @bank_accounts = bank_accounts
                  @crypto_wallets = crypto_wallets
                  @offramp = offramp
                  @onramp = onramp
                end
              end

              class ReceivedDebits < ::Stripe::RequestParams
                class BankAccounts < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Can receive debits to a FinancialAccount from a bank account.
                attr_accessor :bank_accounts

                def initialize(bank_accounts: nil)
                  @bank_accounts = bank_accounts
                end
              end
              # Can send or receive business custodial storage-type funds on Stripe.
              attr_accessor :business_custodial_storage
              # Capabilities related to business storage FinancialAccounts backed by Fifth Third demand deposit accounts.
              attr_accessor :business_demand_deposit_account_fifth_third_storage
              # Can send or receive business storage-type funds on Stripe.
              attr_accessor :business_storage
              # Can send or receive consumer storage-type funds on Stripe.
              attr_accessor :consumer_storage
              # Can fund a FinancialAccount.
              attr_accessor :inbound_fundings
              # Can pull funds from an external source, owned by yourself, to a FinancialAccount.
              attr_accessor :inbound_transfers
              # Can send funds from a FinancialAccount to a destination owned by someone else.
              attr_accessor :outbound_payments
              # Can send funds from a FinancialAccount to a destination owned by yourself.
              attr_accessor :outbound_transfers
              # Can receive funds on a financial address to credit a FinancialAccount.
              attr_accessor :received_credits
              # Can receive debits to a FinancialAccount.
              attr_accessor :received_debits

              def initialize(
                business_custodial_storage: nil,
                business_demand_deposit_account_fifth_third_storage: nil,
                business_storage: nil,
                consumer_storage: nil,
                inbound_fundings: nil,
                inbound_transfers: nil,
                outbound_payments: nil,
                outbound_transfers: nil,
                received_credits: nil,
                received_debits: nil
              )
                @business_custodial_storage = business_custodial_storage
                @business_demand_deposit_account_fifth_third_storage = business_demand_deposit_account_fifth_third_storage
                @business_storage = business_storage
                @consumer_storage = consumer_storage
                @inbound_fundings = inbound_fundings
                @inbound_transfers = inbound_transfers
                @outbound_payments = outbound_payments
                @outbound_transfers = outbound_transfers
                @received_credits = received_credits
                @received_debits = received_debits
              end
            end

            class RegulatedActivity < ::Stripe::RequestParams
              # A detailed description of the regulated activities the business is licensed to conduct.
              attr_accessor :description
              # The license number or registration number assigned by the business's primary regulator.
              attr_accessor :license_number
              # The country of the primary regulatory authority that oversees the business's regulated activities.
              attr_accessor :primary_regulatory_authority_country
              # The name of the primary regulatory authority that oversees the business's regulated activities.
              attr_accessor :primary_regulatory_authority_name

              def initialize(
                description: nil,
                license_number: nil,
                primary_regulatory_authority_country: nil,
                primary_regulatory_authority_name: nil
              )
                @description = description
                @license_number = license_number
                @primary_regulatory_authority_country = primary_regulatory_authority_country
                @primary_regulatory_authority_name = primary_regulatory_authority_name
              end
            end
            # Represents the state of the configuration, and can be updated to deactivate or re-apply a configuration.
            attr_accessor :applied
            # Capabilities to request on the Money Manager Configuration.
            attr_accessor :capabilities
            # List of high-risk activities the business is involved in.
            attr_accessor :high_risk_activities
            # Description of the high-risk activities the business offers.
            attr_accessor :high_risk_activities_description
            # Description of the money services offered by the business.
            attr_accessor :money_services_description
            # Does the business operate in any prohibited countries.
            attr_accessor :operates_in_prohibited_countries
            # Indicates whether the business participates in any regulated activity.
            attr_accessor :participates_in_regulated_activity
            # Primary purpose of the stored funds.
            attr_accessor :purpose_of_funds
            # Description of the purpose of the stored funds.
            attr_accessor :purpose_of_funds_description
            # Details of the regulated activity if the business participates in one.
            attr_accessor :regulated_activity
            # The source of funds for the business, e.g. profits, income, venture capital, etc.
            attr_accessor :source_of_funds
            # Description of the source of funds for the business' account.
            attr_accessor :source_of_funds_description

            def initialize(
              applied: nil,
              capabilities: nil,
              high_risk_activities: nil,
              high_risk_activities_description: nil,
              money_services_description: nil,
              operates_in_prohibited_countries: nil,
              participates_in_regulated_activity: nil,
              purpose_of_funds: nil,
              purpose_of_funds_description: nil,
              regulated_activity: nil,
              source_of_funds: nil,
              source_of_funds_description: nil
            )
              @applied = applied
              @capabilities = capabilities
              @high_risk_activities = high_risk_activities
              @high_risk_activities_description = high_risk_activities_description
              @money_services_description = money_services_description
              @operates_in_prohibited_countries = operates_in_prohibited_countries
              @participates_in_regulated_activity = participates_in_regulated_activity
              @purpose_of_funds = purpose_of_funds
              @purpose_of_funds_description = purpose_of_funds_description
              @regulated_activity = regulated_activity
              @source_of_funds = source_of_funds
              @source_of_funds_description = source_of_funds_description
            end
          end

          class Recipient < ::Stripe::RequestParams
            class Capabilities < ::Stripe::RequestParams
              class BankAccounts < ::Stripe::RequestParams
                class Ach < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Becs < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Eft < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Fedwire < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Fps < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Local < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Npp < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Rtp < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Sepa < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class SepaInstant < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Swift < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class Tips < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Enables this Account to receive OutboundPayments to linked bank accounts over ACH rails.
                attr_accessor :ach
                # Enables this Account to receive OutboundPayments to linked bank accounts over BECS rails.
                attr_accessor :becs
                # Enables this Account to receive OutboundPayments to linked bank accounts over EFT rails.
                attr_accessor :eft
                # Enables this Account to receive OutboundPayments to linked bank accounts over Fedwire or CHIPS.
                attr_accessor :fedwire
                # Enables this Account to receive OutboundPayments to linked bank accounts over FPS rails.
                attr_accessor :fps
                # Enables this Account to receive OutboundPayments to linked bank accounts over local networks.
                attr_accessor :local
                # Enables this Account to receive OutboundPayments to linked bank accounts over NPP (real time) rails.
                attr_accessor :npp
                # Enables this Account to receive OutboundPayments to linked bank accounts over RTP rails.
                attr_accessor :rtp
                # Enables this Account to receive OutboundPayments to linked bank accounts over SEPA rails.
                attr_accessor :sepa
                # Enables this Account to receive OutboundPayments to linked bank accounts over SEPA instant (real time) rails.
                attr_accessor :sepa_instant
                # Enables this Account to receive OutboundPayments to linked bank accounts over SWIFT.
                attr_accessor :swift
                # Enables this Account to receive OutboundPayments to linked bank accounts over TIPS rails.
                attr_accessor :tips

                def initialize(
                  ach: nil,
                  becs: nil,
                  eft: nil,
                  fedwire: nil,
                  fps: nil,
                  local: nil,
                  npp: nil,
                  rtp: nil,
                  sepa: nil,
                  sepa_instant: nil,
                  swift: nil,
                  tips: nil
                )
                  @ach = ach
                  @becs = becs
                  @eft = eft
                  @fedwire = fedwire
                  @fps = fps
                  @local = local
                  @npp = npp
                  @rtp = rtp
                  @sepa = sepa
                  @sepa_instant = sepa_instant
                  @swift = swift
                  @tips = tips
                end
              end

              class Cards < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class CryptoWallets < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class PaperChecks < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class Pix < ::Stripe::RequestParams
                class Protections < ::Stripe::RequestParams
                  class PspMigration < ::Stripe::RequestParams
                    # To request a protection, pass true.
                    attr_accessor :requested

                    def initialize(requested: nil)
                      @requested = requested
                    end
                  end
                  # Parameter to request psp_migration protection.
                  attr_accessor :psp_migration

                  def initialize(psp_migration: nil)
                    @psp_migration = psp_migration
                  end
                end
                # Protection types to request for this capability (e.g. "psp_migration").
                attr_accessor :protections
                # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                attr_accessor :requested

                def initialize(protections: nil, requested: nil)
                  @protections = protections
                  @requested = requested
                end
              end

              class StripeBalance < ::Stripe::RequestParams
                class StablecoinCustodial < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end

                class StripeTransfers < ::Stripe::RequestParams
                  class Protections < ::Stripe::RequestParams
                    class PspMigration < ::Stripe::RequestParams
                      # To request a protection, pass true.
                      attr_accessor :requested

                      def initialize(requested: nil)
                        @requested = requested
                      end
                    end
                    # Parameter to request psp_migration protection.
                    attr_accessor :psp_migration

                    def initialize(psp_migration: nil)
                      @psp_migration = psp_migration
                    end
                  end
                  # Protection types to request for this capability (e.g. "psp_migration").
                  attr_accessor :protections
                  # To request a new Capability for an account, pass true. There can be a delay before the requested Capability becomes active.
                  attr_accessor :requested

                  def initialize(protections: nil, requested: nil)
                    @protections = protections
                    @requested = requested
                  end
                end
                # Enables this Account to hold USDC in their Stripe Balance via Bridge custodial wallets.
                attr_accessor :stablecoin_custodial
                # Enables this Account to receive /v1/transfers into their Stripe Balance (/v1/balance).
                attr_accessor :stripe_transfers

                def initialize(stablecoin_custodial: nil, stripe_transfers: nil)
                  @stablecoin_custodial = stablecoin_custodial
                  @stripe_transfers = stripe_transfers
                end
              end
              # Capabilities that enable OutboundPayments to a bank account linked to this Account.
              attr_accessor :bank_accounts
              # Capability that enable OutboundPayments to a debit card linked to this Account.
              attr_accessor :cards
              # Capabilities that enable OutboundPayments to a crypto wallet linked to this Account.
              attr_accessor :crypto_wallets
              # Capabilities that enable OutboundPayments via paper check.
              attr_accessor :paper_checks
              # Capabilities that enable OutboundPayments to a Pix account.
              attr_accessor :pix
              # Capabilities that enable the recipient to manage their Stripe Balance (/v1/balance).
              attr_accessor :stripe_balance

              def initialize(
                bank_accounts: nil,
                cards: nil,
                crypto_wallets: nil,
                paper_checks: nil,
                pix: nil,
                stripe_balance: nil
              )
                @bank_accounts = bank_accounts
                @cards = cards
                @crypto_wallets = crypto_wallets
                @paper_checks = paper_checks
                @pix = pix
                @stripe_balance = stripe_balance
              end
            end
            # Represents the state of the configuration, and can be updated to deactivate or re-apply a configuration.
            attr_accessor :applied
            # Capabilities to request on the Recipient Configuration.
            attr_accessor :capabilities

            def initialize(applied: nil, capabilities: nil)
              @applied = applied
              @capabilities = capabilities
            end
          end
          # The CardCreator Configuration allows the Account to create and issue cards to users.
          attr_accessor :card_creator
          # The Customer Configuration allows the Account to be charged.
          attr_accessor :customer
          # The Developer Configuration allows the Account to use developer tooling.
          attr_accessor :developer
          # Enables the Account to act as a connected account and collect payments facilitated by a Connect platform. You must onboard your platform to Connect before you can add this configuration to your connected accounts. Utilize this configuration when the Account will be the Merchant of Record, like with Direct charges or Destination Charges with on_behalf_of set.
          attr_accessor :merchant
          # The Money Manager Configuration allows the Account to store and move funds using FinancialAccounts.
          attr_accessor :money_manager
          # The Recipient Configuration allows the Account to receive funds. Utilize this configuration if the Account will not be the Merchant of Record, like with Separate Charges & Transfers, or Destination Charges without on_behalf_of set.
          attr_accessor :recipient

          def initialize(
            card_creator: nil,
            customer: nil,
            developer: nil,
            merchant: nil,
            money_manager: nil,
            recipient: nil
          )
            @card_creator = card_creator
            @customer = customer
            @developer = developer
            @merchant = merchant
            @money_manager = money_manager
            @recipient = recipient
          end
        end

        class Defaults < ::Stripe::RequestParams
          class Profile < ::Stripe::RequestParams
            # The business's publicly-available website.
            attr_accessor :business_url
            # The name which is used by the business.
            attr_accessor :doing_business_as
            # Internal-only description of the product sold or service provided by the business. It's used by Stripe for risk and underwriting purposes.
            attr_accessor :product_description

            def initialize(business_url: nil, doing_business_as: nil, product_description: nil)
              @business_url = business_url
              @doing_business_as = doing_business_as
              @product_description = product_description
            end
          end

          class Responsibilities < ::Stripe::RequestParams
            # Controls who pays Stripe fees for direct charges and other pricing-control-eligible Stripe products. For new integrations, setting `losses_collector=application` requires `fees_collector=application`; legacy Custom and Express accounts can also use `application_custom` or `application_express`. For destination charges and separate charges and transfers, Stripe bills the platform regardless of this setting. Learn more about [fee behavior on connected accounts](https://docs.stripe.com/connect/direct-charges-fee-payer-behavior), including application fees and pricing considerations. Set this value when adding an applicable configuration to the account. You can't change it after it's set.
            attr_accessor :fees_collector
            # Controls who is responsible for payment-related negative balances on this account. The platform remains liable for negative balances on its own account. To use Stripe negative balance liability, your integration must meet [Managed Risk requirements](https://docs.stripe.com/connect/risk-management/managed-risk). Set this value when adding an applicable configuration to the account. You can't change it after it's set.
            attr_accessor :losses_collector
            # A value indicating the party responsible for collecting requirements on this account.
            attr_accessor :requirements_collector

            def initialize(fees_collector: nil, losses_collector: nil, requirements_collector: nil)
              @fees_collector = fees_collector
              @losses_collector = losses_collector
              @requirements_collector = requirements_collector
            end
          end
          # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
          attr_accessor :currency
          # The Account's preferred locales (languages), ordered by preference.
          attr_accessor :locales
          # Default payout methods per currency. Keys are three-letter [ISO currency codes](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Values are v2 Payout Method IDs.
          attr_accessor :payout_methods
          # Account profile information.
          attr_accessor :profile
          # Default responsibilities held by either Stripe or the platform.
          attr_accessor :responsibilities
          # The Account's local timezone. A list of possible time zone values is maintained at the [IANA Time Zone Database](https://www.iana.org/time-zones).
          attr_accessor :timezone

          def initialize(
            currency: nil,
            locales: nil,
            payout_methods: nil,
            profile: nil,
            responsibilities: nil,
            timezone: nil
          )
            @currency = currency
            @locales = locales
            @payout_methods = payout_methods
            @profile = profile
            @responsibilities = responsibilities
            @timezone = timezone
          end
        end

        class Identity < ::Stripe::RequestParams
          class Attestations < ::Stripe::RequestParams
            class DirectorshipDeclaration < ::Stripe::RequestParams
              # The time marking when the director attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_accessor :date
              # The IP address from which the director attestation was made.
              attr_accessor :ip
              # The user agent of the browser from which the director attestation was made.
              attr_accessor :user_agent

              def initialize(date: nil, ip: nil, user_agent: nil)
                @date = date
                @ip = ip
                @user_agent = user_agent
              end
            end

            class OwnershipDeclaration < ::Stripe::RequestParams
              # The time marking when the beneficial owner attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_accessor :date
              # The IP address from which the beneficial owner attestation was made.
              attr_accessor :ip
              # The user agent of the browser from which the beneficial owner attestation was made.
              attr_accessor :user_agent

              def initialize(date: nil, ip: nil, user_agent: nil)
                @date = date
                @ip = ip
                @user_agent = user_agent
              end
            end

            class PersonsProvided < ::Stripe::RequestParams
              # Whether the company’s directors have been provided. Set this Boolean to true after creating all the company’s directors with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_accessor :directors
              # Whether the company’s executives have been provided. Set this Boolean to true after creating all the company’s executives with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_accessor :executives
              # Whether the company’s owners have been provided. Set this Boolean to true after creating all the company’s owners with the [Persons API](https://docs.stripe.com/api/v2/core/persons/create).
              attr_accessor :owners
              # Reason for why the company is exempt from providing ownership information.
              attr_accessor :ownership_exemption_reason

              def initialize(
                directors: nil,
                executives: nil,
                owners: nil,
                ownership_exemption_reason: nil
              )
                @directors = directors
                @executives = executives
                @owners = owners
                @ownership_exemption_reason = ownership_exemption_reason
              end
            end

            class RepresentativeDeclaration < ::Stripe::RequestParams
              # The time marking when the representative attestation was made. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
              attr_accessor :date
              # The IP address from which the representative attestation was made.
              attr_accessor :ip
              # The user agent of the browser from which the representative attestation was made.
              attr_accessor :user_agent

              def initialize(date: nil, ip: nil, user_agent: nil)
                @date = date
                @ip = ip
                @user_agent = user_agent
              end
            end

            class TermsOfService < ::Stripe::RequestParams
              class Account < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class BusinessDemandDepositAccountFifthThird < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class CardCreator < ::Stripe::RequestParams
                class Commercial < ::Stripe::RequestParams
                  class AccountHolder < ::Stripe::RequestParams
                    # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                    attr_accessor :date
                    # The IP address from which the Account's representative accepted the terms of service.
                    attr_accessor :ip
                    # The user agent of the browser from which the Account's representative accepted the terms of service.
                    attr_accessor :user_agent

                    def initialize(date: nil, ip: nil, user_agent: nil)
                      @date = date
                      @ip = ip
                      @user_agent = user_agent
                    end
                  end

                  class Celtic < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class ChargeCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing charge cards with Celtic as BIN sponsor.
                      attr_accessor :bank_terms
                      # Platform terms of service acceptance for commercial issuing charge cards with Celtic as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, platform: nil)
                        @bank_terms = bank_terms
                        @platform = platform
                      end
                    end

                    class SpendCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for commercial issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for commercial issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for commercial issuing Apple Pay cards with Celtic as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for commercial issuing charge cards with Celtic as BIN sponsor.
                    attr_accessor :charge_card
                    # Terms of service acceptances for commercial issuing spend cards with Celtic as BIN sponsor.
                    attr_accessor :spend_card

                    def initialize(apple_pay: nil, charge_card: nil, spend_card: nil)
                      @apple_pay = apple_pay
                      @charge_card = charge_card
                      @spend_card = spend_card
                    end
                  end

                  class CrossRiverBank < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class ChargeCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing charge cards with Cross River Bank as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for commercial issuing charge cards with Cross River Bank as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for commercial issuing charge cards with Cross River Bank as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end

                    class PrepaidCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing prepaid cards with Cross River Bank as BIN sponsor.
                      attr_accessor :bank_terms
                      # Platform terms of service acceptance for commercial issuing prepaid cards with Cross River Bank as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, platform: nil)
                        @bank_terms = bank_terms
                        @platform = platform
                      end
                    end

                    class SpendCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing spend cards with Cross River Bank as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for commercial issuing spend cards with Cross River Bank as BIN sponsor.
                      attr_accessor :financing_disclosures

                      def initialize(bank_terms: nil, financing_disclosures: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                      end
                    end
                    # Terms of service acceptances for commercial issuing Apple Pay cards with Cross River Bank as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for commercial issuing charge cards with Cross River Bank as BIN sponsor.
                    attr_accessor :charge_card
                    # Terms of service acceptances for commercial issuing prepaid cards with Cross River Bank as BIN sponsor.
                    attr_accessor :prepaid_card
                    # Terms of service acceptances for commercial issuing spend cards with Cross River Bank as BIN sponsor.
                    attr_accessor :spend_card

                    def initialize(
                      apple_pay: nil,
                      charge_card: nil,
                      prepaid_card: nil,
                      spend_card: nil
                    )
                      @apple_pay = apple_pay
                      @charge_card = charge_card
                      @prepaid_card = prepaid_card
                      @spend_card = spend_card
                    end
                  end

                  class FifthThird < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class ChargeCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing charge cards with Fifth Third as BIN sponsor.
                      attr_accessor :bank_terms
                      # Platform terms of service acceptance for commercial issuing charge cards with Fifth Third as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, platform: nil)
                        @bank_terms = bank_terms
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for commercial issuing Apple Pay cards with Fifth Third as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for commercial issuing charge cards with Fifth Third as BIN sponsor.
                    attr_accessor :charge_card

                    def initialize(apple_pay: nil, charge_card: nil)
                      @apple_pay = apple_pay
                      @charge_card = charge_card
                    end
                  end

                  class GlobalAccountHolder < ::Stripe::RequestParams
                    # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                    attr_accessor :date
                    # The IP address from which the Account's representative accepted the terms of service.
                    attr_accessor :ip
                    # The user agent of the browser from which the Account's representative accepted the terms of service.
                    attr_accessor :user_agent

                    def initialize(date: nil, ip: nil, user_agent: nil)
                      @date = date
                      @ip = ip
                      @user_agent = user_agent
                    end
                  end

                  class Lead < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class PrepaidCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for commercial issuing prepaid cards with Lead as BIN sponsor.
                      attr_accessor :bank_terms
                      # Platform terms of service acceptance for commercial issuing prepaid cards with Lead as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, platform: nil)
                        @bank_terms = bank_terms
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for commercial issuing Apple Pay cards with Lead as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for commercial issuing prepaid cards with Lead as BIN sponsor.
                    attr_accessor :prepaid_card

                    def initialize(apple_pay: nil, prepaid_card: nil)
                      @apple_pay = apple_pay
                      @prepaid_card = prepaid_card
                    end
                  end
                  # Terms of service acceptances for Stripe commercial card issuing.
                  attr_accessor :account_holder
                  # Terms of service acceptances for commercial issuing cards with Celtic as BIN sponsor.
                  attr_accessor :celtic
                  # Terms of service acceptances for commercial issuing cards with Cross River Bank as BIN sponsor.
                  attr_accessor :cross_river_bank
                  # Terms of service acceptances for commercial issuing cards with Fifth Third as BIN sponsor.
                  attr_accessor :fifth_third
                  # Terms of service acceptances for Stripe commercial card Global issuing.
                  attr_accessor :global_account_holder
                  # Terms of service acceptances for commercial issuing cards with Lead as BIN sponsor.
                  attr_accessor :lead

                  def initialize(
                    account_holder: nil,
                    celtic: nil,
                    cross_river_bank: nil,
                    fifth_third: nil,
                    global_account_holder: nil,
                    lead: nil
                  )
                    @account_holder = account_holder
                    @celtic = celtic
                    @cross_river_bank = cross_river_bank
                    @fifth_third = fifth_third
                    @global_account_holder = global_account_holder
                    @lead = lead
                  end
                end

                class Consumer < ::Stripe::RequestParams
                  class AccountHolder < ::Stripe::RequestParams
                    # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                    attr_accessor :date
                    # The IP address from which the Account's representative accepted the terms of service.
                    attr_accessor :ip
                    # The user agent of the browser from which the Account's representative accepted the terms of service.
                    attr_accessor :user_agent

                    def initialize(date: nil, ip: nil, user_agent: nil)
                      @date = date
                      @ip = ip
                      @user_agent = user_agent
                    end
                  end

                  class Celtic < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class RevolvingCreditCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for consumer issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for consumer issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for consumer issuing spend cards with Celtic as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for consumer issuing Apple Pay cards with Celtic as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for consumer issuing revolving credit cards with Celtic as BIN sponsor.
                    attr_accessor :revolving_credit_card

                    def initialize(apple_pay: nil, revolving_credit_card: nil)
                      @apple_pay = apple_pay
                      @revolving_credit_card = revolving_credit_card
                    end
                  end

                  class CrossRiverBank < ::Stripe::RequestParams
                    class PrepaidCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for consumer issuing prepaid cards with Cross River Bank as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for consumer issuing prepaid cards with Cross River Bank as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for consumer issuing prepaid cards with Cross River Bank as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for consumer issuing prepaid cards with Cross River Bank as BIN sponsor.
                    attr_accessor :prepaid_card

                    def initialize(prepaid_card: nil)
                      @prepaid_card = prepaid_card
                    end
                  end

                  class GlobalAccountHolder < ::Stripe::RequestParams
                    # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                    attr_accessor :date
                    # The IP address from which the Account's representative accepted the terms of service.
                    attr_accessor :ip
                    # The user agent of the browser from which the Account's representative accepted the terms of service.
                    attr_accessor :user_agent

                    def initialize(date: nil, ip: nil, user_agent: nil)
                      @date = date
                      @ip = ip
                      @user_agent = user_agent
                    end
                  end

                  class Lead < ::Stripe::RequestParams
                    class ApplePay < ::Stripe::RequestParams
                      # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                      attr_accessor :date
                      # The IP address from which the Account's representative accepted the terms of service.
                      attr_accessor :ip
                      # The user agent of the browser from which the Account's representative accepted the terms of service.
                      attr_accessor :user_agent

                      def initialize(date: nil, ip: nil, user_agent: nil)
                        @date = date
                        @ip = ip
                        @user_agent = user_agent
                      end
                    end

                    class DebitCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for consumer issuing debit cards with Lead as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for consumer issuing debit cards with Lead as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for consumer issuing debit cards with Lead as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end

                    class PrepaidCard < ::Stripe::RequestParams
                      class BankTerms < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class FinancingDisclosures < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end

                      class Platform < ::Stripe::RequestParams
                        # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                        attr_accessor :date
                        # The IP address from which the Account's representative accepted the terms of service.
                        attr_accessor :ip
                        # The user agent of the browser from which the Account's representative accepted the terms of service.
                        attr_accessor :user_agent

                        def initialize(date: nil, ip: nil, user_agent: nil)
                          @date = date
                          @ip = ip
                          @user_agent = user_agent
                        end
                      end
                      # Bank terms of service acceptance for consumer issuing prepaid cards with Lead as BIN sponsor.
                      attr_accessor :bank_terms
                      # Financial disclosures terms of service acceptance for consumer issuing prepaid cards with Lead as BIN sponsor.
                      attr_accessor :financing_disclosures
                      # Platform terms of service acceptance for consumer issuing prepaid cards with Lead as BIN sponsor.
                      attr_accessor :platform

                      def initialize(bank_terms: nil, financing_disclosures: nil, platform: nil)
                        @bank_terms = bank_terms
                        @financing_disclosures = financing_disclosures
                        @platform = platform
                      end
                    end
                    # Terms of service acceptances for consumer issuing Apple Pay cards with Lead as BIN sponsor.
                    attr_accessor :apple_pay
                    # Terms of service acceptances for consumer issuing debit cards with Lead as BIN sponsor.
                    attr_accessor :debit_card
                    # Terms of service acceptances for consumer issuing prepaid cards with Lead as BIN sponsor.
                    attr_accessor :prepaid_card

                    def initialize(apple_pay: nil, debit_card: nil, prepaid_card: nil)
                      @apple_pay = apple_pay
                      @debit_card = debit_card
                      @prepaid_card = prepaid_card
                    end
                  end
                  # Terms of service acceptances for Stripe consumer card issuing.
                  attr_accessor :account_holder
                  # Terms of service acceptances for consumer issuing cards with Celtic as BIN sponsor.
                  attr_accessor :celtic
                  # Terms of service acceptances for consumer issuing cards with Cross River Bank as BIN sponsor.
                  attr_accessor :cross_river_bank
                  # Terms of service acceptances for Stripe consumer card Global issuing.
                  attr_accessor :global_account_holder
                  # Terms of service acceptances for consumer issuing cards with Lead as BIN sponsor.
                  attr_accessor :lead

                  def initialize(
                    account_holder: nil,
                    celtic: nil,
                    cross_river_bank: nil,
                    global_account_holder: nil,
                    lead: nil
                  )
                    @account_holder = account_holder
                    @celtic = celtic
                    @cross_river_bank = cross_river_bank
                    @global_account_holder = global_account_holder
                    @lead = lead
                  end
                end
                # Terms of service acceptances to create cards for commercial issuing use cases.
                attr_accessor :commercial
                # Terms of service acceptances to create cards for consumer issuing use cases.
                attr_accessor :consumer

                def initialize(commercial: nil, consumer: nil)
                  @commercial = commercial
                  @consumer = consumer
                end
              end

              class ConsumerMoneyManager < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class ConsumerPrivacyDisclosures < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class CryptoMoneyManager < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class MoneyManager < ::Stripe::RequestParams
                # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                attr_accessor :date
                # The IP address from which the Account's representative accepted the terms of service.
                attr_accessor :ip
                # The user agent of the browser from which the Account's representative accepted the terms of service.
                attr_accessor :user_agent

                def initialize(date: nil, ip: nil, user_agent: nil)
                  @date = date
                  @ip = ip
                  @user_agent = user_agent
                end
              end

              class SelfCustodialWallet < ::Stripe::RequestParams
                class Account < ::Stripe::RequestParams
                  # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                  attr_accessor :date
                  # The IP address from which the Account's representative accepted the terms of service.
                  attr_accessor :ip
                  # The user agent of the browser from which the Account's representative accepted the terms of service.
                  attr_accessor :user_agent

                  def initialize(date: nil, ip: nil, user_agent: nil)
                    @date = date
                    @ip = ip
                    @user_agent = user_agent
                  end
                end

                class Platform < ::Stripe::RequestParams
                  # The time when the Account's representative accepted the terms of service. Represented as a RFC 3339 date & time UTC value in millisecond precision, for example: 2022-09-18T13:22:18.123Z.
                  attr_accessor :date
                  # The IP address from which the Account's representative accepted the terms of service.
                  attr_accessor :ip
                  # The user agent of the browser from which the Account's representative accepted the terms of service.
                  attr_accessor :user_agent

                  def initialize(date: nil, ip: nil, user_agent: nil)
                    @date = date
                    @ip = ip
                    @user_agent = user_agent
                  end
                end
                # Details on the Account's acceptance of the Privy End User Terms.
                attr_accessor :account
                # Details on the Account's acceptance of the platform's self-custodial wallet terms of service.
                attr_accessor :platform

                def initialize(account: nil, platform: nil)
                  @account = account
                  @platform = platform
                end
              end
              # Details on the Account's acceptance of the Stripe Services Agreement.
              attr_accessor :account
              # Terms of service acceptances for financial accounts backed by Fifth Third demand deposit accounts.
              attr_accessor :business_demand_deposit_account_fifth_third
              # Details on the Account's acceptance of Issuing-specific terms of service.
              attr_accessor :card_creator
              # Details on the Account's acceptance of Consumer-specific terms of service.
              attr_accessor :consumer_money_manager
              # Details on the Account's acceptance of Consumer-privacy-disclosures-specific terms of service.
              attr_accessor :consumer_privacy_disclosures
              # Details on the Account's acceptance of Crypto-specific terms of service.
              attr_accessor :crypto_money_manager
              # Details on the Account's acceptance of Treasury-specific terms of service.
              attr_accessor :money_manager
              # Partial updates to the Account's self-custodial wallet terms of service acceptances.
              attr_accessor :self_custodial_wallet

              def initialize(
                account: nil,
                business_demand_deposit_account_fifth_third: nil,
                card_creator: nil,
                consumer_money_manager: nil,
                consumer_privacy_disclosures: nil,
                crypto_money_manager: nil,
                money_manager: nil,
                self_custodial_wallet: nil
              )
                @account = account
                @business_demand_deposit_account_fifth_third = business_demand_deposit_account_fifth_third
                @card_creator = card_creator
                @consumer_money_manager = consumer_money_manager
                @consumer_privacy_disclosures = consumer_privacy_disclosures
                @crypto_money_manager = crypto_money_manager
                @money_manager = money_manager
                @self_custodial_wallet = self_custodial_wallet
              end
            end
            # This hash is used to attest that the directors information provided to Stripe is both current and correct.
            attr_accessor :directorship_declaration
            # This hash is used to attest that the beneficial owner information provided to Stripe is both current and correct.
            attr_accessor :ownership_declaration
            # Attestation that all Persons with a specific Relationship value have been provided.
            attr_accessor :persons_provided
            # This hash is used to attest that the representative is authorized to act as the representative of their legal entity.
            attr_accessor :representative_declaration
            # Attestations of accepted terms of service agreements.
            attr_accessor :terms_of_service

            def initialize(
              directorship_declaration: nil,
              ownership_declaration: nil,
              persons_provided: nil,
              representative_declaration: nil,
              terms_of_service: nil
            )
              @directorship_declaration = directorship_declaration
              @ownership_declaration = ownership_declaration
              @persons_provided = persons_provided
              @representative_declaration = representative_declaration
              @terms_of_service = terms_of_service
            end
          end

          class BusinessDetails < ::Stripe::RequestParams
            class AdditionalAddress < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_accessor :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # Purpose of additional address.
              attr_accessor :purpose
              # State, county, province, or region.
              attr_accessor :state
              # Town or district.
              attr_accessor :town

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                purpose: nil,
                state: nil,
                town: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @purpose = purpose
                @state = state
                @town = town
              end
            end

            class Address < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_accessor :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # State, county, province, or region.
              attr_accessor :state
              # Town or district.
              attr_accessor :town

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil,
                town: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @state = state
                @town = town
              end
            end

            class AnnualRevenue < ::Stripe::RequestParams
              # A non-negative integer representing the amount in the smallest currency unit.
              attr_accessor :amount
              # The close-out date of the preceding fiscal year in ISO 8601 format. E.g. 2023-12-31 for the 31st of December, 2023.
              attr_accessor :fiscal_year_end

              def initialize(amount: nil, fiscal_year_end: nil)
                @amount = amount
                @fiscal_year_end = fiscal_year_end
              end
            end

            class Documents < ::Stripe::RequestParams
              class BankAccountOwnershipVerification < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class CompanyLicense < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class CompanyMemorandumOfAssociation < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class CompanyMinisterialDecree < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class CompanyRegistrationVerification < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class CompanyTaxIdVerification < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class PrimaryVerification < ::Stripe::RequestParams
                class FrontBack < ::Stripe::RequestParams
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :front

                  def initialize(back: nil, front: nil)
                    @back = back
                    @front = front
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens referring to each side of the document.
                attr_accessor :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_accessor :type

                def initialize(front_back: nil, type: nil)
                  @front_back = front_back
                  @type = type
                end
              end

              class ProofOfAddress < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class ProofOfBusinessPresence < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class ProofOfRegistration < ::Stripe::RequestParams
                class Signer < ::Stripe::RequestParams
                  # Person signing the document.
                  attr_accessor :person

                  def initialize(person: nil)
                    @person = person
                  end
                end
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # Person that is signing the document.
                attr_accessor :signer
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, signer: nil, type: nil)
                  @files = files
                  @signer = signer
                  @type = type
                end
              end

              class ProofOfUltimateBeneficialOwnership < ::Stripe::RequestParams
                class Signer < ::Stripe::RequestParams
                  # Person signing the document.
                  attr_accessor :person

                  def initialize(person: nil)
                    @person = person
                  end
                end
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # Person that is signing the document.
                attr_accessor :signer
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, signer: nil, type: nil)
                  @files = files
                  @signer = signer
                  @type = type
                end
              end
              # One or more documents that support the bank account ownership verification requirement. Must be a document associated with the account's primary active bank account that displays the last 4 digits of the account number, either a statement or a check.
              attr_accessor :bank_account_ownership_verification
              # One or more documents that demonstrate proof of a company's license to operate.
              attr_accessor :company_license
              # One or more documents showing the company's Memorandum of Association.
              attr_accessor :company_memorandum_of_association
              # Certain countries only: One or more documents showing the ministerial decree legalizing the company's establishment.
              attr_accessor :company_ministerial_decree
              # One or more documents that demonstrate proof of a company's registration with the appropriate local authorities.
              attr_accessor :company_registration_verification
              # One or more documents that demonstrate proof of a company's tax ID.
              attr_accessor :company_tax_id_verification
              # A document verifying the business.
              attr_accessor :primary_verification
              # One or more documents that demonstrate proof of address.
              attr_accessor :proof_of_address
              # One or more documents that demonstrate proof of business presence.
              attr_accessor :proof_of_business_presence
              # One or more documents that demonstrate proof of ultimate beneficial ownership.
              attr_accessor :proof_of_registration
              # One or more documents that demonstrate proof of ultimate beneficial ownership.
              attr_accessor :proof_of_ultimate_beneficial_ownership

              def initialize(
                bank_account_ownership_verification: nil,
                company_license: nil,
                company_memorandum_of_association: nil,
                company_ministerial_decree: nil,
                company_registration_verification: nil,
                company_tax_id_verification: nil,
                primary_verification: nil,
                proof_of_address: nil,
                proof_of_business_presence: nil,
                proof_of_registration: nil,
                proof_of_ultimate_beneficial_ownership: nil
              )
                @bank_account_ownership_verification = bank_account_ownership_verification
                @company_license = company_license
                @company_memorandum_of_association = company_memorandum_of_association
                @company_ministerial_decree = company_ministerial_decree
                @company_registration_verification = company_registration_verification
                @company_tax_id_verification = company_tax_id_verification
                @primary_verification = primary_verification
                @proof_of_address = proof_of_address
                @proof_of_business_presence = proof_of_business_presence
                @proof_of_registration = proof_of_registration
                @proof_of_ultimate_beneficial_ownership = proof_of_ultimate_beneficial_ownership
              end
            end

            class IdNumber < ::Stripe::RequestParams
              # The registrar of the ID number (Only valid for DE ID number types).
              attr_accessor :registrar
              # Open Enum. The ID number type of a business entity.
              attr_accessor :type
              # The value of the ID number.
              attr_accessor :value

              def initialize(registrar: nil, type: nil, value: nil)
                @registrar = registrar
                @type = type
                @value = value
              end
            end

            class MonthlyEstimatedRevenue < ::Stripe::RequestParams
              # A non-negative integer representing the amount in the smallest currency unit.
              attr_accessor :amount

              def initialize(amount: nil)
                @amount = amount
              end
            end

            class RegistrationDate < ::Stripe::RequestParams
              # The day of registration, between 1 and 31.
              attr_accessor :day
              # The month of registration, between 1 and 12.
              attr_accessor :month
              # The four-digit year of registration.
              attr_accessor :year

              def initialize(day: nil, month: nil, year: nil)
                @day = day
                @month = month
                @year = year
              end
            end

            class ScriptAddresses < ::Stripe::RequestParams
              class Kana < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state
                # Town or district.
                attr_accessor :town

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil,
                  town: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                  @town = town
                end
              end

              class Kanji < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state
                # Town or district.
                attr_accessor :town

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil,
                  town: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                  @town = town
                end
              end
              # Kana Address.
              attr_accessor :kana
              # Kanji Address.
              attr_accessor :kanji

              def initialize(kana: nil, kanji: nil)
                @kana = kana
                @kanji = kanji
              end
            end

            class ScriptNames < ::Stripe::RequestParams
              class Kana < ::Stripe::RequestParams
                # Registered name of the business.
                attr_accessor :registered_name

                def initialize(registered_name: nil)
                  @registered_name = registered_name
                end
              end

              class Kanji < ::Stripe::RequestParams
                # Registered name of the business.
                attr_accessor :registered_name

                def initialize(registered_name: nil)
                  @registered_name = registered_name
                end
              end
              # Kana name.
              attr_accessor :kana
              # Kanji name.
              attr_accessor :kanji

              def initialize(kana: nil, kanji: nil)
                @kana = kana
                @kanji = kanji
              end
            end
            # Additional addresses associated with the business.
            attr_accessor :additional_addresses
            # The business registration address of the business entity.
            attr_accessor :address
            # The business gross annual revenue for its preceding fiscal year.
            attr_accessor :annual_revenue
            # A detailed description of the business's compliance and anti-money laundering controls and practices.
            attr_accessor :compliance_screening_description
            # A document verifying the business.
            attr_accessor :documents
            # Estimated maximum number of workers currently engaged by the business (including employees, contractors, and vendors).
            attr_accessor :estimated_worker_count
            # The ID numbers of a business entity.
            attr_accessor :id_numbers
            # An estimate of the monthly revenue of the business.
            attr_accessor :monthly_estimated_revenue
            # The phone number of the Business Entity.
            attr_accessor :phone
            # The business legal name.
            attr_accessor :registered_name
            # When the business was incorporated or registered.
            attr_accessor :registration_date
            # The business registration address of the business entity in non latin script.
            attr_accessor :script_addresses
            # The business legal name in non latin script.
            attr_accessor :script_names
            # The category identifying the legal structure of the business.
            attr_accessor :structure

            def initialize(
              additional_addresses: nil,
              address: nil,
              annual_revenue: nil,
              compliance_screening_description: nil,
              documents: nil,
              estimated_worker_count: nil,
              id_numbers: nil,
              monthly_estimated_revenue: nil,
              phone: nil,
              registered_name: nil,
              registration_date: nil,
              script_addresses: nil,
              script_names: nil,
              structure: nil
            )
              @additional_addresses = additional_addresses
              @address = address
              @annual_revenue = annual_revenue
              @compliance_screening_description = compliance_screening_description
              @documents = documents
              @estimated_worker_count = estimated_worker_count
              @id_numbers = id_numbers
              @monthly_estimated_revenue = monthly_estimated_revenue
              @phone = phone
              @registered_name = registered_name
              @registration_date = registration_date
              @script_addresses = script_addresses
              @script_names = script_names
              @structure = structure
            end
          end

          class Individual < ::Stripe::RequestParams
            class AdditionalAddress < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_accessor :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # Purpose of additional address.
              attr_accessor :purpose
              # State, county, province, or region.
              attr_accessor :state
              # Town or district.
              attr_accessor :town

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                purpose: nil,
                state: nil,
                town: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @purpose = purpose
                @state = state
                @town = town
              end
            end

            class AdditionalName < ::Stripe::RequestParams
              # The person's full name.
              attr_accessor :full_name
              # The person's first or given name.
              attr_accessor :given_name
              # The purpose or type of the additional name.
              attr_accessor :purpose
              # The person's last or family name.
              attr_accessor :surname

              def initialize(full_name: nil, given_name: nil, purpose: nil, surname: nil)
                @full_name = full_name
                @given_name = given_name
                @purpose = purpose
                @surname = surname
              end
            end

            class Address < ::Stripe::RequestParams
              # City, district, suburb, town, or village.
              attr_accessor :city
              # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
              attr_accessor :country
              # Address line 1 (e.g., street, PO Box, or company name).
              attr_accessor :line1
              # Address line 2 (e.g., apartment, suite, unit, or building).
              attr_accessor :line2
              # ZIP or postal code.
              attr_accessor :postal_code
              # State, county, province, or region.
              attr_accessor :state
              # Town or district.
              attr_accessor :town

              def initialize(
                city: nil,
                country: nil,
                line1: nil,
                line2: nil,
                postal_code: nil,
                state: nil,
                town: nil
              )
                @city = city
                @country = country
                @line1 = line1
                @line2 = line2
                @postal_code = postal_code
                @state = state
                @town = town
              end
            end

            class DateOfBirth < ::Stripe::RequestParams
              # The day of the birth.
              attr_accessor :day
              # The month of birth.
              attr_accessor :month
              # The year of birth.
              attr_accessor :year

              def initialize(day: nil, month: nil, year: nil)
                @day = day
                @month = month
                @year = year
              end
            end

            class Documents < ::Stripe::RequestParams
              class CompanyAuthorization < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class Passport < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end

              class PrimaryVerification < ::Stripe::RequestParams
                class FrontBack < ::Stripe::RequestParams
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :front

                  def initialize(back: nil, front: nil)
                    @back = back
                    @front = front
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens referring to each side of the document.
                attr_accessor :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_accessor :type

                def initialize(front_back: nil, type: nil)
                  @front_back = front_back
                  @type = type
                end
              end

              class SecondaryVerification < ::Stripe::RequestParams
                class FrontBack < ::Stripe::RequestParams
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the back of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :back
                  # A [file upload](https://docs.stripe.com/api/files/create) token representing the front of the verification document. The purpose of the uploaded file should be 'identity_document'. The uploaded file needs to be a color image (smaller than 8,000px by 8,000px), in JPG, PNG, or PDF format, and less than 10 MB in size.
                  attr_accessor :front

                  def initialize(back: nil, front: nil)
                    @back = back
                    @front = front
                  end
                end
                # The [file upload](https://docs.stripe.com/api/files/create) tokens referring to each side of the document.
                attr_accessor :front_back
                # The format of the verification document. Currently supports `front_back` only.
                attr_accessor :type

                def initialize(front_back: nil, type: nil)
                  @front_back = front_back
                  @type = type
                end
              end

              class Visa < ::Stripe::RequestParams
                # One or more document IDs returned by a [file upload](https://docs.stripe.com/api/files/create) with a purpose value of `account_requirement`.
                attr_accessor :files
                # The format of the document. Currently supports `files` only.
                attr_accessor :type

                def initialize(files: nil, type: nil)
                  @files = files
                  @type = type
                end
              end
              # One or more documents that demonstrate proof that this person is authorized to represent the company.
              attr_accessor :company_authorization
              # One or more documents showing the person's passport page with photo and personal data.
              attr_accessor :passport
              # An identifying document showing the person's name, either a passport or local ID card.
              attr_accessor :primary_verification
              # A document showing address, either a passport, local ID card, or utility bill from a well-known utility company.
              attr_accessor :secondary_verification
              # One or more documents showing the person's visa required for living in the country where they are residing.
              attr_accessor :visa

              def initialize(
                company_authorization: nil,
                passport: nil,
                primary_verification: nil,
                secondary_verification: nil,
                visa: nil
              )
                @company_authorization = company_authorization
                @passport = passport
                @primary_verification = primary_verification
                @secondary_verification = secondary_verification
                @visa = visa
              end
            end

            class IdNumber < ::Stripe::RequestParams
              # The ID number type of an individual.
              attr_accessor :type
              # The value of the ID number.
              attr_accessor :value

              def initialize(type: nil, value: nil)
                @type = type
                @value = value
              end
            end

            class Relationship < ::Stripe::RequestParams
              # Whether the person is a director of the account's identity. Directors are typically members of the governing board of the company, or responsible for ensuring the company meets its regulatory obligations.
              attr_accessor :director
              # Whether the person has significant responsibility to control, manage, or direct the organization.
              attr_accessor :executive
              # Whether the person is an owner of the account's identity.
              attr_accessor :owner
              # The percent owned by the person of the account's legal entity.
              attr_accessor :percent_ownership
              # The person's title (e.g., CEO, Support Engineer).
              attr_accessor :title

              def initialize(
                director: nil,
                executive: nil,
                owner: nil,
                percent_ownership: nil,
                title: nil
              )
                @director = director
                @executive = executive
                @owner = owner
                @percent_ownership = percent_ownership
                @title = title
              end

              def self.field_encodings
                @field_encodings = { percent_ownership: :decimal_string }
              end
            end

            class ScriptAddresses < ::Stripe::RequestParams
              class Kana < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state
                # Town or district.
                attr_accessor :town

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil,
                  town: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                  @town = town
                end
              end

              class Kanji < ::Stripe::RequestParams
                # City, district, suburb, town, or village.
                attr_accessor :city
                # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
                attr_accessor :country
                # Address line 1 (e.g., street, PO Box, or company name).
                attr_accessor :line1
                # Address line 2 (e.g., apartment, suite, unit, or building).
                attr_accessor :line2
                # ZIP or postal code.
                attr_accessor :postal_code
                # State, county, province, or region.
                attr_accessor :state
                # Town or district.
                attr_accessor :town

                def initialize(
                  city: nil,
                  country: nil,
                  line1: nil,
                  line2: nil,
                  postal_code: nil,
                  state: nil,
                  town: nil
                )
                  @city = city
                  @country = country
                  @line1 = line1
                  @line2 = line2
                  @postal_code = postal_code
                  @state = state
                  @town = town
                end
              end
              # Kana Address.
              attr_accessor :kana
              # Kanji Address.
              attr_accessor :kanji

              def initialize(kana: nil, kanji: nil)
                @kana = kana
                @kanji = kanji
              end
            end

            class ScriptNames < ::Stripe::RequestParams
              class Kana < ::Stripe::RequestParams
                # The person's first or given name.
                attr_accessor :given_name
                # The person's last or family name.
                attr_accessor :surname

                def initialize(given_name: nil, surname: nil)
                  @given_name = given_name
                  @surname = surname
                end
              end

              class Kanji < ::Stripe::RequestParams
                # The person's first or given name.
                attr_accessor :given_name
                # The person's last or family name.
                attr_accessor :surname

                def initialize(given_name: nil, surname: nil)
                  @given_name = given_name
                  @surname = surname
                end
              end
              # Persons name in kana script.
              attr_accessor :kana
              # Persons name in kanji script.
              attr_accessor :kanji

              def initialize(kana: nil, kanji: nil)
                @kana = kana
                @kanji = kanji
              end
            end
            # Additional addresses associated with the individual.
            attr_accessor :additional_addresses
            # Additional names (e.g. aliases) associated with the individual.
            attr_accessor :additional_names
            # The individual's residential address.
            attr_accessor :address
            # The individual's date of birth.
            attr_accessor :date_of_birth
            # Documents that may be submitted to satisfy various informational requests.
            attr_accessor :documents
            # The individual's email address. You can only set this field when the Account is configured as a `merchant` or `recipient`. Use `contact_email` as the primary contact email for this Account.
            attr_accessor :email
            # The individual's first name.
            attr_accessor :given_name
            # The identification numbers (e.g., SSN) associated with the individual.
            attr_accessor :id_numbers
            # The individual's gender (International regulations require either "male" or "female").
            attr_accessor :legal_gender
            # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
            attr_accessor :metadata
            # The countries where the individual is a national. Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            attr_accessor :nationalities
            # The individual's phone number. You can include a country calling code prefixed with `+`,
            # for example `+12025550123`, or omit it, for example `2025550123`. Spaces, hyphens, periods,
            # and parentheses are optional and accepted. Numbers beginning with `+` are checked against
            # the numbering rules for their country calling code, including valid prefixes and number lengths.
            attr_accessor :phone
            # The individual's political exposure.
            attr_accessor :political_exposure
            # The relationship that this individual has with the account's identity.
            attr_accessor :relationship
            # The script addresses (e.g., non-Latin characters) associated with the individual.
            attr_accessor :script_addresses
            # The individuals primary name in non latin script.
            attr_accessor :script_names
            # The individual's last name.
            attr_accessor :surname

            def initialize(
              additional_addresses: nil,
              additional_names: nil,
              address: nil,
              date_of_birth: nil,
              documents: nil,
              email: nil,
              given_name: nil,
              id_numbers: nil,
              legal_gender: nil,
              metadata: nil,
              nationalities: nil,
              phone: nil,
              political_exposure: nil,
              relationship: nil,
              script_addresses: nil,
              script_names: nil,
              surname: nil
            )
              @additional_addresses = additional_addresses
              @additional_names = additional_names
              @address = address
              @date_of_birth = date_of_birth
              @documents = documents
              @email = email
              @given_name = given_name
              @id_numbers = id_numbers
              @legal_gender = legal_gender
              @metadata = metadata
              @nationalities = nationalities
              @phone = phone
              @political_exposure = political_exposure
              @relationship = relationship
              @script_addresses = script_addresses
              @script_names = script_names
              @surname = surname
            end

            def self.field_encodings
              @field_encodings = {
                relationship: { kind: :object, fields: { percent_ownership: :decimal_string } },
              }
            end
          end
          # Attestations from the identity's key people, e.g. owners, executives, directors, representatives.
          attr_accessor :attestations
          # Information about the company or business.
          attr_accessor :business_details
          # The country in which the account holder resides, or in which the business is legally established. This should be an [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) country code.
          attr_accessor :country
          # The entity type represented by the Account. Ensure this field is accurate before adding configurations that rely on identity information, as it determines which identity fields apply and how the Account is validated.
          attr_accessor :entity_type
          # Information about the individual represented by the Account. This property is `null` unless `entity_type` is set to `individual`.
          attr_accessor :individual

          def initialize(
            attestations: nil,
            business_details: nil,
            country: nil,
            entity_type: nil,
            individual: nil
          )
            @attestations = attestations
            @business_details = business_details
            @country = country
            @entity_type = entity_type
            @individual = individual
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
        # The account token generated by the account token API.
        attr_accessor :account_token
        # An Account Configuration which allows the Account to take on a key persona across Stripe products.
        attr_accessor :configuration
        # The primary contact email address for the Account.
        attr_accessor :contact_email
        # The default contact phone for the Account.
        attr_accessor :contact_phone
        # Specifies the account's Stripe-hosted Dashboard access. Available values depend on the configurations enabled for the account. Learn more about [configuring Dashboard access](https://docs.stripe.com/connect/accounts-v2/connected-account-configuration#set-dashboard-access).
        attr_accessor :dashboard
        # Default values to be used on Account Configurations.
        attr_accessor :defaults
        # A descriptive name for the Account. This name will be surfaced in the Stripe Dashboard and on any invoices sent to the Account.
        attr_accessor :display_name
        # Information about the company, individual, and business represented by the Account.
        attr_accessor :identity
        # Additional fields to include in the response.
        attr_accessor :include
        # Set of key-value pairs that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        attr_accessor :metadata

        def initialize(
          account_token: nil,
          configuration: nil,
          contact_email: nil,
          contact_phone: nil,
          dashboard: nil,
          defaults: nil,
          display_name: nil,
          identity: nil,
          include: nil,
          metadata: nil
        )
          @account_token = account_token
          @configuration = configuration
          @contact_email = contact_email
          @contact_phone = contact_phone
          @dashboard = dashboard
          @defaults = defaults
          @display_name = display_name
          @identity = identity
          @include = include
          @metadata = metadata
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
