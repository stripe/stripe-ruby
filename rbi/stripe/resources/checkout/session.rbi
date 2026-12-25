# File generated from our OpenAPI spec
# frozen_string_literal: true

# typed: true
module Stripe
  module Checkout
    # A Checkout Session represents your customer's session as they pay for
    # one-time purchases or subscriptions through [Checkout](https://docs.stripe.com/payments/checkout)
    # or [Payment Links](https://docs.stripe.com/payments/payment-links). We recommend creating a
    # new Session each time your customer attempts to pay.
    #
    # Once payment is successful, the Checkout Session will contain a reference
    # to the [Customer](https://docs.stripe.com/api/customers), and either the successful
    # [PaymentIntent](https://docs.stripe.com/api/payment_intents) or an active
    # [Subscription](https://docs.stripe.com/api/subscriptions).
    #
    # You can create a Checkout Session on your server and redirect to its URL
    # to begin Checkout.
    #
    # Related guide: [Checkout quickstart](https://docs.stripe.com/checkout/quickstart)
    class Session < APIResource
      class AdaptivePricing < ::Stripe::StripeObject
        # If enabled, Adaptive Pricing is available on [eligible sessions](https://docs.stripe.com/payments/currencies/localize-prices/adaptive-pricing?payment-ui=stripe-hosted#restrictions).
        sig { returns(T::Boolean) }
        def enabled; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class AfterExpiration < ::Stripe::StripeObject
        class Recovery < ::Stripe::StripeObject
          # Enables user redeemable promotion codes on the recovered Checkout Sessions. Defaults to `false`
          sig { returns(T::Boolean) }
          def allow_promotion_codes; end
          # If `true`, a recovery url will be generated to recover this Checkout Session if it
          # expires before a transaction is completed. It will be attached to the
          # Checkout Session object upon expiration.
          sig { returns(T::Boolean) }
          def enabled; end
          # The timestamp at which the recovery URL will expire.
          sig { returns(T.nilable(Integer)) }
          def expires_at; end
          # URL that creates a new Checkout Session when clicked that is a copy of this expired Checkout Session
          sig { returns(T.nilable(String)) }
          def url; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # When set, configuration used to recover the Checkout Session on expiry.
        sig { returns(T.nilable(Recovery)) }
        def recovery; end
        def self.inner_class_types
          @inner_class_types = {recovery: Recovery}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class AutomaticPassThroughFee < ::Stripe::StripeObject
        # Whether the fee is calculated on the amount due before or after tax.
        sig { returns(T.nilable(String)) }
        def calculation_basis; end
        # Indicates whether a pass-through fee is calculated and added to this session.
        sig { returns(T::Boolean) }
        def enabled; end
        # The provider that performed this session's latest pass-through fee calculation.
        sig { returns(T.nilable(String)) }
        def provider; end
        # The status of the most recent pass-through fee calculation for this session.
        sig { returns(T.nilable(String)) }
        def status; end
        # The type of fee calculated for this session.
        sig { returns(T.nilable(String)) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class AutomaticSurcharge < ::Stripe::StripeObject
        # Determines which amount serves as the basis for calculating the surcharge.
        sig { returns(T.nilable(String)) }
        def calculation_basis; end
        # Indicates whether automatic surcharge is enabled for the session.
        sig { returns(T::Boolean) }
        def enabled; end
        # The surcharge provider used for this session.
        sig { returns(T.nilable(String)) }
        def provider; end
        # The status of the most recent surcharge calculation for this session.
        sig { returns(T.nilable(String)) }
        def status; end
        # Specifies whether the surcharge is considered inclusive or exclusive of taxes.
        sig { returns(T.nilable(String)) }
        def tax_behavior; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class AutomaticTax < ::Stripe::StripeObject
        class EnablementDetails < ::Stripe::StripeObject
          class IntegrationConfigurationDisabledReason < ::Stripe::StripeObject
            # The parameter that prevented `automatic_tax` from being enabled (for example `line_items[][tax_rates]`).
            sig { returns(String) }
            def conflicting_field; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Present when `source=tax_integration_configuration` and `automatic_tax[enabled]=false`.
          sig { returns(T.nilable(IntegrationConfigurationDisabledReason)) }
          def integration_configuration_disabled_reason; end
          # How `automatic_tax` was set: `explicit`, `managed_payments`, or `tax_integration_configuration`.
          sig { returns(String) }
          def source; end
          def self.inner_class_types
            @inner_class_types = {
              integration_configuration_disabled_reason: IntegrationConfigurationDisabledReason,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Liability < ::Stripe::StripeObject
          # The connected account being referenced when `type` is `account`.
          sig { returns(T.nilable(T.any(String, ::Stripe::Account))) }
          def account; end
          # Type of the account referenced.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Controls how much address information Checkout collects when automatic tax is enabled.
        sig { returns(T.nilable(String)) }
        def address_collection_precision; end
        # Indicates whether automatic tax is enabled for the session
        sig { returns(T::Boolean) }
        def enabled; end
        # How `automatic_tax` was set (`explicit`, `managed_payments`, or `tax_integration_configuration`) and why it may have been disabled.
        sig { returns(T.nilable(EnablementDetails)) }
        def enablement_details; end
        # The account that's liable for tax. If set, the business address and tax registrations required to perform the tax calculation are loaded from this account. The tax transaction is returned in the report of the connected account.
        sig { returns(T.nilable(Liability)) }
        def liability; end
        # The tax provider powering automatic tax.
        sig { returns(T.nilable(String)) }
        def provider; end
        # The status of the most recent automated tax calculation for this session.
        sig { returns(T.nilable(String)) }
        def status; end
        def self.inner_class_types
          @inner_class_types = {enablement_details: EnablementDetails, liability: Liability}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class BrandingSettings < ::Stripe::StripeObject
        class Icon < ::Stripe::StripeObject
          # The ID of a [File upload](https://stripe.com/docs/api/files) representing the icon. Purpose must be `business_icon`. Required if `type` is `file` and disallowed otherwise.
          sig { returns(T.nilable(String)) }
          def file; end
          # The type of image for the icon. Must be one of `file` or `url`.
          sig { returns(String) }
          def type; end
          # The URL of the image. Present when `type` is `url`.
          sig { returns(T.nilable(String)) }
          def url; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Logo < ::Stripe::StripeObject
          # The ID of a [File upload](https://stripe.com/docs/api/files) representing the logo. Purpose must be `business_logo`. Required if `type` is `file` and disallowed otherwise.
          sig { returns(T.nilable(String)) }
          def file; end
          # The type of image for the logo. Must be one of `file` or `url`.
          sig { returns(String) }
          def type; end
          # The URL of the image. Present when `type` is `url`.
          sig { returns(T.nilable(String)) }
          def url; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # A hex color value starting with `#` representing the background color for the Checkout Session.
        sig { returns(String) }
        def background_color; end
        # The border style for the Checkout Session. Must be one of `rounded`, `rectangular`, or `pill`.
        sig { returns(String) }
        def border_style; end
        # A hex color value starting with `#` representing the button color for the Checkout Session.
        sig { returns(String) }
        def button_color; end
        # The display name shown on the Checkout Session.
        sig { returns(String) }
        def display_name; end
        # The font family for the Checkout Session. Must be one of the [supported font families](https://docs.stripe.com/payments/checkout/customization/appearance?payment-ui=stripe-hosted#font-compatibility).
        sig { returns(String) }
        def font_family; end
        # The icon for the Checkout Session. You cannot set both `logo` and `icon`.
        sig { returns(T.nilable(Icon)) }
        def icon; end
        # The logo for the Checkout Session. You cannot set both `logo` and `icon`.
        sig { returns(T.nilable(Logo)) }
        def logo; end
        def self.inner_class_types
          @inner_class_types = {icon: Icon, logo: Logo}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CollectedInformation < ::Stripe::StripeObject
        class ShippingDetails < ::Stripe::StripeObject
          class Address < ::Stripe::StripeObject
            # City, district, suburb, town, or village.
            sig { returns(T.nilable(String)) }
            def city; end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(T.nilable(String)) }
            def country; end
            # Address line 1, such as the street, PO Box, or company name.
            sig { returns(T.nilable(String)) }
            def line1; end
            # Address line 2, such as the apartment, suite, unit, or building.
            sig { returns(T.nilable(String)) }
            def line2; end
            # ZIP or postal code.
            sig { returns(T.nilable(String)) }
            def postal_code; end
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            sig { returns(T.nilable(String)) }
            def state; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field address
          sig { returns(Address) }
          def address; end
          # Customer name.
          sig { returns(String) }
          def name; end
          def self.inner_class_types
            @inner_class_types = {address: Address}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TaxId < ::Stripe::StripeObject
          # The type of the tax ID, one of `ad_nrt`, `ar_cuit`, `eu_vat`, `bo_tin`, `br_cnpj`, `br_cpf`, `cn_tin`, `co_nit`, `cr_tin`, `do_rcn`, `ec_ruc`, `eu_oss_vat`, `hr_oib`, `pe_ruc`, `ro_tin`, `rs_pib`, `sv_nit`, `uy_ruc`, `ve_rif`, `vn_tin`, `gb_vat`, `nz_gst`, `au_abn`, `au_arn`, `in_gst`, `no_vat`, `no_voec`, `za_vat`, `ch_vat`, `mx_rfc`, `sg_uen`, `ru_inn`, `ru_kpp`, `ca_bn`, `hk_br`, `es_cif`, `pl_nip`, `it_cf`, `fo_vat`, `gi_tin`, `py_ruc`, `tw_vat`, `th_vat`, `jp_cn`, `jp_rn`, `jp_trn`, `li_uid`, `li_vat`, `lk_vat`, `my_itn`, `us_ein`, `kr_brn`, `ca_qst`, `ca_gst_hst`, `ca_pst_bc`, `ca_pst_mb`, `ca_pst_sk`, `my_sst`, `sg_gst`, `ae_trn`, `cl_tin`, `sa_vat`, `id_npwp`, `my_frp`, `il_vat`, `ge_vat`, `ua_vat`, `is_vat`, `bg_uic`, `hu_tin`, `si_tin`, `ke_pin`, `tr_tin`, `eg_tin`, `ph_tin`, `al_tin`, `bh_vat`, `kz_bin`, `ng_tin`, `om_vat`, `de_stn`, `ch_uid`, `tz_vat`, `uz_vat`, `uz_tin`, `md_vat`, `ma_vat`, `by_tin`, `ao_tin`, `bs_tin`, `bb_tin`, `cd_nif`, `mr_nif`, `me_pib`, `zw_tin`, `ba_tin`, `gn_nif`, `mk_vat`, `sr_fin`, `sn_ninea`, `am_tin`, `np_pan`, `tj_tin`, `ug_tin`, `zm_tin`, `kh_tin`, `aw_tin`, `az_tin`, `bd_bin`, `au_acn`, `nz_bn`, `pt_nif`, `cz_dic`, `fr_siret`, `fr_siren`, `fr_spi`, `sm_coe`, `tt_vat`, `tt_bir`, `mu_vat`, `mz_nuit`, `au_wpn`, `md_cf`, `is_kt`, `bj_ifu`, `et_tin`, `kg_tin`, `la_tin`, `cm_niu`, `cv_nif`, `bf_ifu`, `ic_nif`, `gh_tin`, `bw_vat`, `ci_vat`, or `unknown`
          sig { returns(String) }
          def type; end
          # The value of the tax ID.
          sig { returns(T.nilable(String)) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Customer’s business name for this Checkout Session
        sig { returns(T.nilable(String)) }
        def business_name; end
        # Customer’s email for this Checkout Session
        sig { returns(T.nilable(String)) }
        def email; end
        # Customer’s individual name for this Checkout Session
        sig { returns(T.nilable(String)) }
        def individual_name; end
        # The PaymentMethod used to complete this Checkout Session. This can be a newly collected or saved PaymentMethod. This field is null until the Session is complete.
        sig { returns(T.nilable(T.any(String, ::Stripe::PaymentMethod))) }
        def payment_method; end
        # Customer’s phone number for this Checkout Session
        sig { returns(T.nilable(String)) }
        def phone; end
        # Shipping information for this Checkout Session.
        sig { returns(T.nilable(ShippingDetails)) }
        def shipping_details; end
        # Customer’s tax id for this Checkout Session.
        sig { returns(T.nilable(TaxId)) }
        def tax_id; end
        def self.inner_class_types
          @inner_class_types = {shipping_details: ShippingDetails, tax_id: TaxId}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Consent < ::Stripe::StripeObject
        # If `opt_in`, the customer consents to receiving promotional communications
        # from the merchant about this Checkout Session.
        sig { returns(T.nilable(String)) }
        def promotions; end
        # If `accepted`, the customer in this Checkout Session has agreed to the merchant's terms of service.
        sig { returns(T.nilable(String)) }
        def terms_of_service; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ConsentCollection < ::Stripe::StripeObject
        class PaymentMethodReuseAgreement < ::Stripe::StripeObject
          # Determines the position and visibility of the payment method reuse agreement in the UI. When set to `auto`, Stripe's defaults will be used.
          #
          # When set to `hidden`, the payment method reuse agreement text will always be hidden in the UI.
          sig { returns(String) }
          def position; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # If set to `hidden`, it will hide legal text related to the reuse of a payment method.
        sig { returns(T.nilable(PaymentMethodReuseAgreement)) }
        def payment_method_reuse_agreement; end
        # If set to `auto`, enables the collection of customer consent for promotional communications. The Checkout
        # Session will determine whether to display an option to opt into promotional communication
        # from the merchant depending on the customer's locale. Only available to US merchants and US customers.
        sig { returns(T.nilable(String)) }
        def promotions; end
        # If set to `required`, it requires customers to accept the terms of service before being able to pay.
        sig { returns(T.nilable(String)) }
        def terms_of_service; end
        def self.inner_class_types
          @inner_class_types = {payment_method_reuse_agreement: PaymentMethodReuseAgreement}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CurrencyConversion < ::Stripe::StripeObject
        # Total of all items in source currency before discounts or taxes are applied.
        sig { returns(Integer) }
        def amount_subtotal; end
        # Total of all items in source currency after discounts and taxes are applied.
        sig { returns(Integer) }
        def amount_total; end
        # Exchange rate used to convert source currency amounts to customer currency amounts
        sig { returns(BigDecimal) }
        def fx_rate; end
        # Creation currency of the CheckoutSession before localization
        sig { returns(String) }
        def source_currency; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
        def self.field_encodings
          @field_encodings = {fx_rate: :decimal_string}
        end
      end
      class CurrentAttempt < ::Stripe::StripeObject
        class BillingDetails < ::Stripe::StripeObject
          class Address < ::Stripe::StripeObject
            # City, district, suburb, town, or village.
            sig { returns(T.nilable(String)) }
            def city; end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(T.nilable(String)) }
            def country; end
            # Address line 1, such as the street, PO Box, or company name.
            sig { returns(T.nilable(String)) }
            def line1; end
            # Address line 2, such as the apartment, suite, unit, or building.
            sig { returns(T.nilable(String)) }
            def line2; end
            # ZIP or postal code.
            sig { returns(T.nilable(String)) }
            def postal_code; end
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            sig { returns(T.nilable(String)) }
            def state; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field address
          sig { returns(Address) }
          def address; end
          # Customer name.
          sig { returns(T.nilable(String)) }
          def name; end
          def self.inner_class_types
            @inner_class_types = {address: Address}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class PaymentMethodDetails < ::Stripe::StripeObject
          class AuBecsDebit < ::Stripe::StripeObject
            # Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class BacsDebit < ::Stripe::StripeObject
            # Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Boleto < ::Stripe::StripeObject
            # Uniquely identifies this particular boleto payment method. You can use this attribute to check whether two boleto payment methods are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Card < ::Stripe::StripeObject
            class Wallet < ::Stripe::StripeObject
              # The type of the wallet, one of `amex_express_checkout`, `apple_pay`, `google_pay`, `masterpass`, `samsung_pay`, `visa_checkout`, `meta_pay`, or `link`.
              sig { returns(String) }
              def type; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The brand of the card, accounting for customer's brand choice on dual-branded cards.
            sig { returns(String) }
            def brand; end
            # Two-letter ISO code representing the country of the card. You could use this attribute to get a sense of the international breakdown of cards you've collected.
            sig { returns(T.nilable(String)) }
            def country; end
            # Two-digit number representing the card's expiration month.
            sig { returns(Integer) }
            def exp_month; end
            # Four-digit number representing the card's expiration year.
            sig { returns(Integer) }
            def exp_year; end
            # Uniquely identifies this particular card number. You can use this attribute to check whether two customers who’ve signed up with you are using the same card number, for example. For payment methods that tokenize card information (Apple Pay, Google Pay), the tokenized number might be provided instead of the underlying card number.
            #
            # *As of May 1, 2021, card fingerprint in India for Connect changed to allow two fingerprints for the same card---one for India and one for the rest of the world.*
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            # Card funding type. Can be `credit`, `debit`, `prepaid`, or `unknown`.
            sig { returns(String) }
            def funding; end
            # Issuer identification number of the card. (For internal use only and not typically available in standard API requests.)
            sig { returns(T.nilable(String)) }
            def iin; end
            # The last four digits of the card.
            sig { returns(String) }
            def last4; end
            # If this Card is part of a card wallet, this contains the details of the card wallet.
            sig { returns(T.nilable(Wallet)) }
            def wallet; end
            def self.inner_class_types
              @inner_class_types = {wallet: Wallet}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Custom < ::Stripe::StripeObject
            # ID of the Dashboard-only CustomPaymentMethodType. Not expandable.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Link < ::Stripe::StripeObject
            # Unique, encrypted bank account identifier.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Pix < ::Stripe::StripeObject
            # Uniquely identifies this particular Pix account. You can use this attribute to check whether two Pix accounts are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class SepaDebit < ::Stripe::StripeObject
            # Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class UsBankAccount < ::Stripe::StripeObject
            # Uniquely identifies this particular bank account. You can use this attribute to check whether two bank accounts are the same.
            sig { returns(T.nilable(String)) }
            def fingerprint; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Indicates whether this payment method can be shown again to its customer in a checkout flow.
          sig { returns(String) }
          def allow_redisplay; end
          # Attribute for field au_becs_debit
          sig { returns(T.nilable(AuBecsDebit)) }
          def au_becs_debit; end
          # Attribute for field bacs_debit
          sig { returns(T.nilable(BacsDebit)) }
          def bacs_debit; end
          # Attribute for field boleto
          sig { returns(T.nilable(Boleto)) }
          def boleto; end
          # Attribute for field card
          sig { returns(T.nilable(Card)) }
          def card; end
          # Attribute for field custom
          sig { returns(T.nilable(Custom)) }
          def custom; end
          # Attribute for field link
          sig { returns(T.nilable(Link)) }
          def link; end
          # Attribute for field pix
          sig { returns(T.nilable(Pix)) }
          def pix; end
          # Attribute for field sepa_debit
          sig { returns(T.nilable(SepaDebit)) }
          def sepa_debit; end
          # The type of payment method the customer is attempting to pay with. An additional hash is included in the payment method details with a name matching this value. It contains additional information specific to the payment method type.
          sig { returns(String) }
          def type; end
          # Attribute for field us_bank_account
          sig { returns(T.nilable(UsBankAccount)) }
          def us_bank_account; end
          def self.inner_class_types
            @inner_class_types = {
              au_becs_debit: AuBecsDebit,
              bacs_debit: BacsDebit,
              boleto: Boleto,
              card: Card,
              custom: Custom,
              link: Link,
              pix: Pix,
              sepa_debit: SepaDebit,
              us_bank_account: UsBankAccount,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class ShippingDetails < ::Stripe::StripeObject
          class Address < ::Stripe::StripeObject
            # City, district, suburb, town, or village.
            sig { returns(T.nilable(String)) }
            def city; end
            # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
            sig { returns(T.nilable(String)) }
            def country; end
            # Address line 1, such as the street, PO Box, or company name.
            sig { returns(T.nilable(String)) }
            def line1; end
            # Address line 2, such as the apartment, suite, unit, or building.
            sig { returns(T.nilable(String)) }
            def line2; end
            # ZIP or postal code.
            sig { returns(T.nilable(String)) }
            def postal_code; end
            # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
            sig { returns(T.nilable(String)) }
            def state; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field address
          sig { returns(Address) }
          def address; end
          # Customer name.
          sig { returns(String) }
          def name; end
          def self.inner_class_types
            @inner_class_types = {address: Address}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The customer's billing information, if provided.
        sig { returns(T.nilable(BillingDetails)) }
        def billing_details; end
        # The customer's email.
        sig { returns(T.nilable(String)) }
        def email; end
        # The attempt ID you will pass to the [Checkout Session approve](api/checkout/sessions/approve) endpoint to approve the attempt.
        sig { returns(String) }
        def id; end
        # Information about the payment method the customer is attempting to pay with. Relevant payment method information is provided when available. Some payment details are only available after the payment has completed and can't be returned in the manual approval flow.
        sig { returns(T.nilable(PaymentMethodDetails)) }
        def payment_method_details; end
        # The customer's phone number.
        sig { returns(T.nilable(String)) }
        def phone; end
        # The customer's shipping information, if provided.
        sig { returns(T.nilable(ShippingDetails)) }
        def shipping_details; end
        def self.inner_class_types
          @inner_class_types = {
            billing_details: BillingDetails,
            payment_method_details: PaymentMethodDetails,
            shipping_details: ShippingDetails,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CustomField < ::Stripe::StripeObject
        class Dropdown < ::Stripe::StripeObject
          class Option < ::Stripe::StripeObject
            # The label for the option, displayed to the customer. Up to 100 characters.
            sig { returns(String) }
            def label; end
            # The value for this option, not displayed to the customer, used by your integration to reconcile the option selected by the customer. Must be unique to this option, alphanumeric, and up to 100 characters.
            sig { returns(String) }
            def value; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The value that pre-fills on the payment page.
          sig { returns(T.nilable(String)) }
          def default_value; end
          # The options available for the customer to select. Up to 200 options allowed.
          sig { returns(T::Array[Option]) }
          def options; end
          # The option selected by the customer. This will be the `value` for the option.
          sig { returns(T.nilable(String)) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {options: Option}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Label < ::Stripe::StripeObject
          # Custom text for the label, displayed to the customer. Up to 100 characters.
          sig { returns(T.nilable(String)) }
          def custom; end
          # The type of the label.
          sig { returns(String) }
          def type; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Numeric < ::Stripe::StripeObject
          # The value that pre-fills the field on the payment page.
          sig { returns(T.nilable(String)) }
          def default_value; end
          # The maximum character length constraint for the customer's input.
          sig { returns(T.nilable(Integer)) }
          def maximum_length; end
          # The minimum character length requirement for the customer's input.
          sig { returns(T.nilable(Integer)) }
          def minimum_length; end
          # The value entered by the customer, containing only digits.
          sig { returns(T.nilable(String)) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Text < ::Stripe::StripeObject
          # The value that pre-fills the field on the payment page.
          sig { returns(T.nilable(String)) }
          def default_value; end
          # The maximum character length constraint for the customer's input.
          sig { returns(T.nilable(Integer)) }
          def maximum_length; end
          # The minimum character length requirement for the customer's input.
          sig { returns(T.nilable(Integer)) }
          def minimum_length; end
          # The value entered by the customer.
          sig { returns(T.nilable(String)) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field dropdown
        sig { returns(T.nilable(Dropdown)) }
        def dropdown; end
        # String of your choice that your integration can use to reconcile this field. Must be unique to this field, contain only ASCII letters, digits, underscores, or hyphens, and be up to 200 characters.
        sig { returns(String) }
        def key; end
        # Attribute for field label
        sig { returns(Label) }
        def label; end
        # Attribute for field numeric
        sig { returns(T.nilable(Numeric)) }
        def numeric; end
        # Whether the customer is required to complete the field before completing the Checkout Session. Defaults to `false`.
        sig { returns(T::Boolean) }
        def optional; end
        # Attribute for field text
        sig { returns(T.nilable(Text)) }
        def text; end
        # The type of the field.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {dropdown: Dropdown, label: Label, numeric: Numeric, text: Text}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CustomText < ::Stripe::StripeObject
        class AfterSubmit < ::Stripe::StripeObject
          # Text can be up to 1200 characters in length.
          sig { returns(String) }
          def message; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class ShippingAddress < ::Stripe::StripeObject
          # Text can be up to 1200 characters in length.
          sig { returns(String) }
          def message; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Submit < ::Stripe::StripeObject
          # Text can be up to 1200 characters in length.
          sig { returns(String) }
          def message; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TermsOfServiceAcceptance < ::Stripe::StripeObject
          # Text can be up to 1200 characters in length.
          sig { returns(String) }
          def message; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Custom text that should be displayed after the payment confirmation button.
        sig { returns(T.nilable(AfterSubmit)) }
        def after_submit; end
        # Custom text that should be displayed alongside shipping address collection.
        sig { returns(T.nilable(ShippingAddress)) }
        def shipping_address; end
        # Custom text that should be displayed alongside the payment confirmation button.
        sig { returns(T.nilable(Submit)) }
        def submit; end
        # Custom text that should be displayed in place of the default terms of service agreement text.
        sig { returns(T.nilable(TermsOfServiceAcceptance)) }
        def terms_of_service_acceptance; end
        def self.inner_class_types
          @inner_class_types = {
            after_submit: AfterSubmit,
            shipping_address: ShippingAddress,
            submit: Submit,
            terms_of_service_acceptance: TermsOfServiceAcceptance,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CustomerDetails < ::Stripe::StripeObject
        class Address < ::Stripe::StripeObject
          # City, district, suburb, town, or village.
          sig { returns(T.nilable(String)) }
          def city; end
          # Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).
          sig { returns(T.nilable(String)) }
          def country; end
          # Address line 1, such as the street, PO Box, or company name.
          sig { returns(T.nilable(String)) }
          def line1; end
          # Address line 2, such as the apartment, suite, unit, or building.
          sig { returns(T.nilable(String)) }
          def line2; end
          # ZIP or postal code.
          sig { returns(T.nilable(String)) }
          def postal_code; end
          # State, county, province, or region ([ISO 3166-2](https://en.wikipedia.org/wiki/ISO_3166-2)).
          sig { returns(T.nilable(String)) }
          def state; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class TaxId < ::Stripe::StripeObject
          # The type of the tax ID, one of `ad_nrt`, `ar_cuit`, `eu_vat`, `bo_tin`, `br_cnpj`, `br_cpf`, `cn_tin`, `co_nit`, `cr_tin`, `do_rcn`, `ec_ruc`, `eu_oss_vat`, `hr_oib`, `pe_ruc`, `ro_tin`, `rs_pib`, `sv_nit`, `uy_ruc`, `ve_rif`, `vn_tin`, `gb_vat`, `nz_gst`, `au_abn`, `au_arn`, `in_gst`, `no_vat`, `no_voec`, `za_vat`, `ch_vat`, `mx_rfc`, `sg_uen`, `ru_inn`, `ru_kpp`, `ca_bn`, `hk_br`, `es_cif`, `pl_nip`, `it_cf`, `fo_vat`, `gi_tin`, `py_ruc`, `tw_vat`, `th_vat`, `jp_cn`, `jp_rn`, `jp_trn`, `li_uid`, `li_vat`, `lk_vat`, `my_itn`, `us_ein`, `kr_brn`, `ca_qst`, `ca_gst_hst`, `ca_pst_bc`, `ca_pst_mb`, `ca_pst_sk`, `my_sst`, `sg_gst`, `ae_trn`, `cl_tin`, `sa_vat`, `id_npwp`, `my_frp`, `il_vat`, `ge_vat`, `ua_vat`, `is_vat`, `bg_uic`, `hu_tin`, `si_tin`, `ke_pin`, `tr_tin`, `eg_tin`, `ph_tin`, `al_tin`, `bh_vat`, `kz_bin`, `ng_tin`, `om_vat`, `de_stn`, `ch_uid`, `tz_vat`, `uz_vat`, `uz_tin`, `md_vat`, `ma_vat`, `by_tin`, `ao_tin`, `bs_tin`, `bb_tin`, `cd_nif`, `mr_nif`, `me_pib`, `zw_tin`, `ba_tin`, `gn_nif`, `mk_vat`, `sr_fin`, `sn_ninea`, `am_tin`, `np_pan`, `tj_tin`, `ug_tin`, `zm_tin`, `kh_tin`, `aw_tin`, `az_tin`, `bd_bin`, `au_acn`, `nz_bn`, `pt_nif`, `cz_dic`, `fr_siret`, `fr_siren`, `fr_spi`, `sm_coe`, `tt_vat`, `tt_bir`, `mu_vat`, `mz_nuit`, `au_wpn`, `md_cf`, `is_kt`, `bj_ifu`, `et_tin`, `kg_tin`, `la_tin`, `cm_niu`, `cv_nif`, `bf_ifu`, `ic_nif`, `gh_tin`, `bw_vat`, `ci_vat`, or `unknown`
          sig { returns(String) }
          def type; end
          # The value of the tax ID.
          sig { returns(T.nilable(String)) }
          def value; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The customer's address after a completed Checkout Session. Note: This property is populated only for sessions on or after March 30, 2022.
        sig { returns(T.nilable(Address)) }
        def address; end
        # The customer's business name after a completed Checkout Session.
        sig { returns(T.nilable(String)) }
        def business_name; end
        # The email associated with the Customer, if one exists, on the Checkout Session after a completed Checkout Session or at time of session expiry.
        # Otherwise, if the customer has consented to promotional content, this value is the most recent valid email provided by the customer on the Checkout form.
        sig { returns(T.nilable(String)) }
        def email; end
        # The customer's individual name after a completed Checkout Session.
        sig { returns(T.nilable(String)) }
        def individual_name; end
        # The customer's name after a completed Checkout Session. Note: This property is populated only for sessions on or after March 30, 2022.
        sig { returns(T.nilable(String)) }
        def name; end
        # The customer's phone number after a completed Checkout Session.
        sig { returns(T.nilable(String)) }
        def phone; end
        # The customer’s tax exempt status after a completed Checkout Session.
        sig { returns(T.nilable(String)) }
        def tax_exempt; end
        # The customer’s tax IDs after a completed Checkout Session.
        sig { returns(T.nilable(T::Array[TaxId])) }
        def tax_ids; end
        def self.inner_class_types
          @inner_class_types = {address: Address, tax_ids: TaxId}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Discount < ::Stripe::StripeObject
        # Coupon attached to the Checkout Session.
        sig { returns(T.nilable(T.any(String, ::Stripe::Coupon))) }
        def coupon; end
        # Promotion code attached to the Checkout Session.
        sig { returns(T.nilable(T.any(String, ::Stripe::PromotionCode))) }
        def promotion_code; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class InvoiceCreation < ::Stripe::StripeObject
        class InvoiceData < ::Stripe::StripeObject
          class CustomField < ::Stripe::StripeObject
            # The name of the custom field.
            sig { returns(String) }
            def name; end
            # The value of the custom field.
            sig { returns(String) }
            def value; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Issuer < ::Stripe::StripeObject
            # The connected account being referenced when `type` is `account`.
            sig { returns(T.nilable(T.any(String, ::Stripe::Account))) }
            def account; end
            # Type of the account referenced.
            sig { returns(String) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class RenderingOptions < ::Stripe::StripeObject
            # How line-item prices and amounts will be displayed with respect to tax on invoice PDFs.
            sig { returns(T.nilable(String)) }
            def amount_tax_display; end
            # ID of the invoice rendering template to be used for the generated invoice.
            sig { returns(T.nilable(String)) }
            def template; end
            # The version of the invoice rendering template to be used for the generated invoice. If null, the latest version of the template will be used. Only available in unified mode.
            sig { returns(T.nilable(Integer)) }
            def template_version; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The account tax IDs associated with the invoice.
          sig { returns(T.nilable(T::Array[T.any(String, ::Stripe::TaxId)])) }
          def account_tax_ids; end
          # Custom fields displayed on the invoice.
          sig { returns(T.nilable(T::Array[CustomField])) }
          def custom_fields; end
          # An arbitrary string attached to the object. Often useful for displaying to users.
          sig { returns(T.nilable(String)) }
          def description; end
          # Footer displayed on the invoice.
          sig { returns(T.nilable(String)) }
          def footer; end
          # The connected account that issues the invoice. The invoice is presented with the branding and support information of the specified account.
          sig { returns(T.nilable(Issuer)) }
          def issuer; end
          # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
          sig { returns(T.nilable(T::Hash[String, String])) }
          def metadata; end
          # Options for invoice PDF rendering.
          sig { returns(T.nilable(RenderingOptions)) }
          def rendering_options; end
          def self.inner_class_types
            @inner_class_types = {
              custom_fields: CustomField,
              issuer: Issuer,
              rendering_options: RenderingOptions,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Indicates whether invoice creation is enabled for the Checkout Session.
        sig { returns(T::Boolean) }
        def enabled; end
        # Attribute for field invoice_data
        sig { returns(InvoiceData) }
        def invoice_data; end
        def self.inner_class_types
          @inner_class_types = {invoice_data: InvoiceData}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Item < ::Stripe::StripeObject
        class MetronomeCommit < ::Stripe::StripeObject
          class Commit < ::Stripe::StripeObject
            class AccessSchedule < ::Stripe::StripeObject
              class ScheduleItem < ::Stripe::StripeObject
                # The access amount in credit_type_id units.
                sig { returns(BigDecimal) }
                def amount; end
                # Hour-aligned RFC 3339 timestamp in UTC at which access to the balance amount ends (exclusive).
                sig { returns(String) }
                def ending_before; end
                # Hour-aligned RFC 3339 timestamp in UTC at which access to the balance amount starts (inclusive).
                sig { returns(String) }
                def starting_at; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
                def self.field_encodings
                  @field_encodings = {amount: :decimal_string}
                end
              end
              # The fixed price the buyer pays, in minor currency units.
              sig { returns(Integer) }
              def price_amount; end
              # When and how many credits become available.
              sig { returns(T::Array[ScheduleItem]) }
              def schedule_items; end
              def self.inner_class_types
                @inner_class_types = {schedule_items: ScheduleItem}
              end
              def self.field_remappings
                @field_remappings = {}
              end
              def self.field_encodings
                @field_encodings = {
                  schedule_items: {
                    kind: :array,
                    element: {kind: :object, fields: {amount: :decimal_string}},
                  },
                }
              end
            end
            class CommitOptions < ::Stripe::StripeObject
              class CustomAmount < ::Stripe::StripeObject
                # Whether custom amount input is enabled.
                sig { returns(T::Boolean) }
                def enabled; end
                # Maximum `access_amount` the customer can enter. `null` means the effective maximum is `999999999999999`.
                sig { returns(T.nilable(Integer)) }
                def maximum; end
                # Minimum `access_amount` the customer can enter. `null` means the effective minimum is `1`.
                sig { returns(T.nilable(Integer)) }
                def minimum; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              class DiscountTier < ::Stripe::StripeObject
                # Percentage discount applied to the full access_amount.
                sig { returns(Integer) }
                def discount_percentage; end
                # Upper bound (inclusive) in credit_type_id units. Null means unbounded.
                sig { returns(T.nilable(Integer)) }
                def up_to; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              class Option < ::Stripe::StripeObject
                # The access amount for this option.
                sig { returns(Integer) }
                def access_amount; end
                # Whether this option is pre-selected in the Checkout UI.
                sig { returns(T.nilable(T::Boolean)) }
                def default_option; end
                def self.inner_class_types
                  @inner_class_types = {}
                end
                def self.field_remappings
                  @field_remappings = {}
                end
              end
              # Custom access amount configuration.
              sig { returns(T.nilable(CustomAmount)) }
              def custom_amount; end
              # Volume-based discount tiers.
              sig { returns(T.nilable(T::Array[DiscountTier])) }
              def discount_tiers; end
              # When access for the purchased credits ends.
              sig { returns(String) }
              def ending_before; end
              # Access-amount presets for the buyer to choose from.
              sig { returns(T::Array[Option]) }
              def options; end
              # The selected access amount. It matches an `options[].access_amount` for a preset selection, but may be a custom value when `custom_amount` is enabled. New sessions initialize it from the option marked `default_option`, or from the first option when none is marked. It is not necessarily the item's monetary price; use `amount_details` for display and totals.
              sig { returns(T.nilable(Integer)) }
              def selected_access_amount; end
              # When access for the purchased credits starts.
              sig { returns(String) }
              def starting_at; end
              def self.inner_class_types
                @inner_class_types = {
                  custom_amount: CustomAmount,
                  discount_tiers: DiscountTier,
                  options: Option,
                }
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class Specifier < ::Stripe::StripeObject
              # Key-value pairs for presentation group filters.
              sig { returns(T.nilable(T::Hash[String, String])) }
              def presentation_group_values; end
              # Key-value pairs for pricing group filters.
              sig { returns(T.nilable(T::Hash[String, String])) }
              def pricing_group_values; end
              # Metronome product ID to scope this specifier to.
              sig { returns(T.nilable(String)) }
              def product_id; end
              # Metronome product tags to scope this specifier to. Products must have all specified tags.
              sig { returns(T.nilable(T::Array[String])) }
              def product_tags; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class TaxDetails < ::Stripe::StripeObject
              # Stripe [tax code](https://docs.stripe.com/tax/tax-codes) for this commit (for example, `txcd_10103000`).
              sig { returns(String) }
              def tax_code; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Sets the balance amount and release schedule. Mutually exclusive with `commit_options`.
            sig { returns(T.nilable(AccessSchedule)) }
            def access_schedule; end
            # Metronome product tags this commit can be drawn down against. Products must have all specified tags. If `applicable_metronome_products`, `applicable_metronome_product_tags`, and `specifiers` are all absent, the commit applies to all products. See Metronome's [applicable_product_tags](https://docs.metronome.com/api-reference/contracts/edit-a-contract#body-add-commits-items-applicable-product-tags).
            sig { returns(T.nilable(T::Array[String])) }
            def applicable_metronome_product_tags; end
            # Metronome product IDs this commit can be drawn down against. If `applicable_metronome_products`, `applicable_metronome_product_tags`, and `specifiers` are all absent, the commit applies to all products. See Metronome's [applicable_product_ids](https://docs.metronome.com/api-reference/contracts/edit-a-contract#body-add-commits-items-applicable-product-ids).
            sig { returns(T.nilable(T::Array[String])) }
            def applicable_metronome_products; end
            # Customer selects the balance amount to purchase. Mutually exclusive with `access_schedule`.
            sig { returns(T.nilable(CommitOptions)) }
            def commit_options; end
            # The Metronome Custom Pricing Unit credit type ID for this commit. Null when the commit prices in fiat.
            sig { returns(T.nilable(String)) }
            def credit_type_id; end
            # Key-value pairs forwarded to the Metronome commit's [custom_fields](https://docs.metronome.com/api-reference/contracts/edit-a-contract#body-add-commits-items-custom-fields).
            sig { returns(T.nilable(T::Hash[String, String])) }
            def custom_fields; end
            # Free-form description. Forwarded to the Metronome commit's description.
            sig { returns(T.nilable(String)) }
            def description; end
            # The Metronome commit ID, populated after successful activation.
            sig { returns(T.nilable(String)) }
            def metronome_commit; end
            # The Metronome product ID for this commit.
            sig { returns(String) }
            def metronome_product; end
            # Display name for the commit. Surfaced on the Metronome commit's name.
            sig { returns(String) }
            def name; end
            # Priority for applying the commit. Lower priority values apply first. Forwarded to Metronome as-is.
            sig { returns(T.nilable(BigDecimal)) }
            def priority; end
            # Specifies which rates are used to draw down the commit. Accepts `commit_rate`, `list_rate`, `COMMIT_RATE`, or `LIST_RATE`.
            sig { returns(T.nilable(String)) }
            def rate_type; end
            # Fraction of unused balance that rolls over on a Metronome contract transition. Must be between `0` and `1`. Forwarded to Metronome as-is.
            sig { returns(T.nilable(BigDecimal)) }
            def rollover_fraction; end
            # Usage filters that determine what draws down the commit. If `applicable_metronome_products`, `applicable_metronome_product_tags`, and `specifiers` are all absent, the commit applies to all products. See Metronome's [specifiers](https://docs.metronome.com/api-reference/contracts/edit-a-contract#body-add-commits-items-specifiers).
            sig { returns(T.nilable(T::Array[Specifier])) }
            def specifiers; end
            # Tax details for the Stripe product created for this commit. If provided, `tax_code` is required.
            sig { returns(T.nilable(TaxDetails)) }
            def tax_details; end
            def self.inner_class_types
              @inner_class_types = {
                access_schedule: AccessSchedule,
                commit_options: CommitOptions,
                specifiers: Specifier,
                tax_details: TaxDetails,
              }
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {
                access_schedule: {
                  kind: :nullable,
                  inner: {
                    kind: :object,
                    fields: {
                      schedule_items: {
                        kind: :array,
                        element: {kind: :object, fields: {amount: :decimal_string}},
                      },
                    },
                  },
                },
                priority: {kind: :nullable, inner: :decimal_string},
                rollover_fraction: {kind: :nullable, inner: :decimal_string},
              }
            end
          end
          class PriceConfiguration < ::Stripe::StripeObject
            # The currency for this commit purchase, as an ISO 4217 lowercase string (for example, `usd`).
            sig { returns(String) }
            def currency; end
            # Specifies whether the price is considered inclusive or exclusive of taxes. When omitted and automatic tax is enabled, uses `tax_settings.defaults.tax_behavior`. If no default is set, the request returns an error.
            sig { returns(T.nilable(String)) }
            def tax_behavior; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The list of commits for this Metronome contract.
          sig { returns(T::Array[Commit]) }
          def commits; end
          # The Metronome contract ID associated with this checkout item.
          sig { returns(String) }
          def metronome_contract; end
          # The Metronome customer ID associated with this checkout item, resolved during validation.
          sig { returns(T.nilable(String)) }
          def metronome_customer; end
          # Attribute for field price_configuration
          sig { returns(PriceConfiguration) }
          def price_configuration; end
          def self.inner_class_types
            @inner_class_types = {commits: Commit, price_configuration: PriceConfiguration}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              commits: {
                kind: :array,
                element: {
                  kind: :object,
                  fields: {
                    access_schedule: {
                      kind: :nullable,
                      inner: {
                        kind: :object,
                        fields: {
                          schedule_items: {
                            kind: :array,
                            element: {kind: :object, fields: {amount: :decimal_string}},
                          },
                        },
                      },
                    },
                    priority: {kind: :nullable, inner: :decimal_string},
                    rollover_fraction: {kind: :nullable, inner: :decimal_string},
                  },
                },
              },
            }
          end
        end
        class OneTimePrice < ::Stripe::StripeObject
          class Item < ::Stripe::StripeObject
            class AdjustableQuantity < ::Stripe::StripeObject
              # Whether the quantity is adjustable.
              sig { returns(T::Boolean) }
              def enabled; end
              # The maximum quantity the customer can purchase.
              sig { returns(T.nilable(Integer)) }
              def maximum; end
              # The minimum quantity the customer can purchase.
              sig { returns(T.nilable(Integer)) }
              def minimum; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The adjustable quantity settings for this one-time price item.
            sig { returns(T.nilable(AdjustableQuantity)) }
            def adjustable_quantity; end
            # The price for this one-time price item.
            sig { returns(T.any(String, ::Stripe::Price)) }
            def price; end
            # The quantity for this one-time price item.
            sig { returns(Integer) }
            def quantity; end
            # The [tax rates](https://docs.stripe.com/api/tax_rates) which apply to this line item.
            sig { returns(T.nilable(T::Array[String])) }
            def tax_rates; end
            def self.inner_class_types
              @inner_class_types = {adjustable_quantity: AdjustableQuantity}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The description for the one-time price.
          sig { returns(T.nilable(String)) }
          def description; end
          # The items in the one-time price configuration.
          sig { returns(T::Array[Item]) }
          def items; end
          # Set of key-value pairs attached to the one-time price.
          sig { returns(T.nilable(T::Hash[String, String])) }
          def metadata; end
          def self.inner_class_types
            @inner_class_types = {items: Item}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Subscription < ::Stripe::StripeObject
          class Item < ::Stripe::StripeObject
            class AdjustableQuantity < ::Stripe::StripeObject
              # Whether the quantity is adjustable.
              sig { returns(T::Boolean) }
              def enabled; end
              # The maximum quantity the customer can purchase.
              sig { returns(T.nilable(Integer)) }
              def maximum; end
              # The minimum quantity the customer can purchase.
              sig { returns(T.nilable(Integer)) }
              def minimum; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class CurrentTrial < ::Stripe::StripeObject
              # The ID of the trial offer applied to this subscription item.
              sig { returns(String) }
              def trial_offer; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # The adjustable quantity settings for this subscription item.
            sig { returns(T.nilable(AdjustableQuantity)) }
            def adjustable_quantity; end
            # The trial offer applied to this subscription item.
            sig { returns(T.nilable(CurrentTrial)) }
            def current_trial; end
            # The price for this subscription item.
            sig { returns(T.any(String, ::Stripe::Price)) }
            def price; end
            # The quantity for this subscription item.
            sig { returns(T.nilable(Integer)) }
            def quantity; end
            # The [tax rates](https://docs.stripe.com/api/tax_rates) which apply to this line item.
            sig { returns(T.nilable(T::Array[String])) }
            def tax_rates; end
            def self.inner_class_types
              @inner_class_types = {
                adjustable_quantity: AdjustableQuantity,
                current_trial: CurrentTrial,
              }
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class PendingInvoiceItemInterval < ::Stripe::StripeObject
            # Specifies invoicing frequency. Either `day`, `week`, `month` or `year`.
            sig { returns(String) }
            def interval; end
            # The number of intervals between invoices. For example, `interval=month` and `interval_count=3` bills every 3 months. Maximum of one year interval allowed (1 year, 12 months, or 52 weeks).
            sig { returns(Integer) }
            def interval_count; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class TrialSettings < ::Stripe::StripeObject
            class EndBehavior < ::Stripe::StripeObject
              # Indicates how the subscription's billing cycle anchor is reset when a trial ends. If not set, the default is `now`.
              sig { returns(T.nilable(String)) }
              def billing_cycle_anchor; end
              # Indicates how the subscription should change when the trial ends if the user did not provide a payment method.
              sig { returns(String) }
              def missing_payment_method; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Defines how a subscription behaves when a free trial ends.
            sig { returns(EndBehavior) }
            def end_behavior; end
            def self.inner_class_types
              @inner_class_types = {end_behavior: EndBehavior}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The Unix timestamp marking the subscription's backdated start date.
          sig { returns(T.nilable(Integer)) }
          def backdate_start_date; end
          # The description for the subscription.
          sig { returns(T.nilable(String)) }
          def description; end
          # The items in the subscription.
          sig { returns(T::Array[Item]) }
          def items; end
          # Set of key-value pairs attached to the subscription.
          sig { returns(T.nilable(T::Hash[String, String])) }
          def metadata; end
          # Specifies an interval for how often to bill for any pending invoice items.
          sig { returns(T.nilable(PendingInvoiceItemInterval)) }
          def pending_invoice_item_interval; end
          # Determines how to handle prorations when the subscription is updated.
          sig { returns(T.nilable(String)) }
          def proration_behavior; end
          # The ID of the [Subscription](https://docs.stripe.com/api/subscriptions).
          sig { returns(T.nilable(T.any(String, ::Stripe::Subscription))) }
          def subscription; end
          # The Unix timestamp marking when the trial period ends.
          sig { returns(T.nilable(Integer)) }
          def trial_end; end
          # The number of trial period days before the customer is charged for the first time.
          sig { returns(T.nilable(Integer)) }
          def trial_period_days; end
          # Settings related to subscription trials.
          sig { returns(T.nilable(TrialSettings)) }
          def trial_settings; end
          def self.inner_class_types
            @inner_class_types = {
              items: Item,
              pending_invoice_item_interval: PendingInvoiceItemInterval,
              trial_settings: TrialSettings,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # The key of the item. Guaranteed to be a unique ID within this checkout session's items.
        sig { returns(String) }
        def key; end
        # Attribute for field metronome_commit
        sig { returns(T.nilable(MetronomeCommit)) }
        def metronome_commit; end
        # Attribute for field one_time_price
        sig { returns(T.nilable(OneTimePrice)) }
        def one_time_price; end
        # Attribute for field subscription
        sig { returns(T.nilable(Subscription)) }
        def subscription; end
        # The type of the item.
        sig { returns(String) }
        def type; end
        def self.inner_class_types
          @inner_class_types = {
            metronome_commit: MetronomeCommit,
            one_time_price: OneTimePrice,
            subscription: Subscription,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
        def self.field_encodings
          @field_encodings = {
            metronome_commit: {
              kind: :object,
              fields: {
                commits: {
                  kind: :array,
                  element: {
                    kind: :object,
                    fields: {
                      access_schedule: {
                        kind: :nullable,
                        inner: {
                          kind: :object,
                          fields: {
                            schedule_items: {
                              kind: :array,
                              element: {kind: :object, fields: {amount: :decimal_string}},
                            },
                          },
                        },
                      },
                      priority: {kind: :nullable, inner: :decimal_string},
                      rollover_fraction: {kind: :nullable, inner: :decimal_string},
                    },
                  },
                },
              },
            },
          }
        end
      end
      class ManagedPayments < ::Stripe::StripeObject
        # Set to `true` to enable [Managed Payments](https://docs.stripe.com/payments/managed-payments), Stripe's merchant of record solution, for this session.
        sig { returns(T::Boolean) }
        def enabled; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class MarketingAttribution < ::Stripe::StripeObject
        class AdConversion < ::Stripe::StripeObject
          # Whether the customer consented to sending conversion data to an advertising platform.
          sig { returns(T::Boolean) }
          def consent_collected; end
          # The URL of the web page where the customer converted.
          sig { returns(T.nilable(String)) }
          def source_url; end
          # The user agent of the browser where the customer converted.
          sig { returns(T.nilable(String)) }
          def user_agent; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field ad_conversion
        sig { returns(T.nilable(AdConversion)) }
        def ad_conversion; end
        # The advertising platform's click identifier.
        sig { returns(T.nilable(String)) }
        def click_id; end
        # The Unix timestamp when the advertising interaction occurred.
        sig { returns(T.nilable(Integer)) }
        def occurred_at; end
        # The advertising group ID from the `utm_adgroup` parameter.
        sig { returns(T.nilable(String)) }
        def utm_adgroup; end
        # The advertising content identifier from the `utm_content` parameter.
        sig { returns(T.nilable(String)) }
        def utm_content; end
        # The advertising campaign ID from the `utm_id` parameter.
        sig { returns(T.nilable(String)) }
        def utm_id; end
        # The marketing medium from the `utm_medium` parameter.
        sig { returns(T.nilable(String)) }
        def utm_medium; end
        # The referral source from the `utm_source` parameter.
        sig { returns(T.nilable(String)) }
        def utm_source; end
        # The paid search term from the `utm_term` parameter.
        sig { returns(T.nilable(String)) }
        def utm_term; end
        def self.inner_class_types
          @inner_class_types = {ad_conversion: AdConversion}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class NameCollection < ::Stripe::StripeObject
        class Business < ::Stripe::StripeObject
          # Indicates whether business name collection is enabled for the session
          sig { returns(T::Boolean) }
          def enabled; end
          # Whether the customer is required to complete the field before completing the Checkout Session. Defaults to `false`.
          sig { returns(T::Boolean) }
          def optional; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Individual < ::Stripe::StripeObject
          # Indicates whether individual name collection is enabled for the session
          sig { returns(T::Boolean) }
          def enabled; end
          # Whether the customer is required to complete the field before completing the Checkout Session. Defaults to `false`.
          sig { returns(T::Boolean) }
          def optional; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field business
        sig { returns(T.nilable(Business)) }
        def business; end
        # Attribute for field individual
        sig { returns(T.nilable(Individual)) }
        def individual; end
        def self.inner_class_types
          @inner_class_types = {business: Business, individual: Individual}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class OptionalItem < ::Stripe::StripeObject
        class AdjustableQuantity < ::Stripe::StripeObject
          # Set to true if the quantity can be adjusted to any non-negative integer.
          sig { returns(T::Boolean) }
          def enabled; end
          # The maximum quantity of this item the customer can purchase. By default this value is 99. You can specify a value up to 999999.
          sig { returns(T.nilable(Integer)) }
          def maximum; end
          # The minimum quantity of this item the customer must purchase, if they choose to purchase it. Because this item is optional, the customer will always be able to remove it from their order, even if the `minimum` configured here is greater than 0. By default this value is 0.
          sig { returns(T.nilable(Integer)) }
          def minimum; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field adjustable_quantity
        sig { returns(T.nilable(AdjustableQuantity)) }
        def adjustable_quantity; end
        # Attribute for field price
        sig { returns(String) }
        def price; end
        # Attribute for field quantity
        sig { returns(Integer) }
        def quantity; end
        def self.inner_class_types
          @inner_class_types = {adjustable_quantity: AdjustableQuantity}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PassThroughFeeCost < ::Stripe::StripeObject
        # The pass-through fee before tax.
        sig { returns(Integer) }
        def amount_subtotal; end
        # The tax on the pass-through fee. Pass-through fees aren't taxed, so this is always 0.
        sig { returns(Integer) }
        def amount_tax; end
        # The pass-through fee after tax.
        sig { returns(Integer) }
        def amount_total; end
        # The amount the provider calculated the fee on.
        sig { returns(Integer) }
        def calculation_basis_amount; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PaymentMethodConfigurationDetails < ::Stripe::StripeObject
        # ID of the payment method configuration used.
        sig { returns(String) }
        def id; end
        # ID of the parent payment method configuration used.
        sig { returns(T.nilable(String)) }
        def parent; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PaymentMethodOptions < ::Stripe::StripeObject
        class AcssDebit < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # A URL for custom mandate text
            sig { returns(T.nilable(String)) }
            def custom_mandate_url; end
            # List of Stripe products where this mandate can be selected automatically. Returned when the Session is in `setup` mode.
            sig { returns(T.nilable(T::Array[String])) }
            def default_for; end
            # Description of the interval. Only required if the 'payment_schedule' parameter is 'interval' or 'combined'.
            sig { returns(T.nilable(String)) }
            def interval_description; end
            # Payment schedule for the mandate.
            sig { returns(T.nilable(String)) }
            def payment_schedule; end
            # Transaction type of the mandate.
            sig { returns(T.nilable(String)) }
            def transaction_type; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Currency supported by the bank account. Returned when the Session is in `setup` mode.
          sig { returns(T.nilable(String)) }
          def currency; end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Controls when Stripe will attempt to debit the funds from the customer's account. The date must be a string in YYYY-MM-DD format. The date must be in the future and between 3 and 15 calendar days from now.
          sig { returns(T.nilable(String)) }
          def target_date; end
          # Bank account verification method. The default value is `automatic`.
          sig { returns(T.nilable(String)) }
          def verification_method; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Affirm < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class AfterpayClearpay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Alipay < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Alma < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class AmazonPay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class AuBecsDebit < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Controls when Stripe will attempt to debit the funds from the customer's account. The date must be a string in YYYY-MM-DD format. The date must be in the future and between 3 and 15 calendar days from now.
          sig { returns(T.nilable(String)) }
          def target_date; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class BacsDebit < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # Prefix used to generate the Mandate reference. Must be at most 12 characters long. Must consist of only uppercase letters, numbers, spaces, or the following special characters: '/', '_', '-', '&', '.'. Cannot begin with 'DDIC' or 'STRIPE'.
            sig { returns(T.nilable(String)) }
            def reference_prefix; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Controls when Stripe will attempt to debit the funds from the customer's account. The date must be a string in YYYY-MM-DD format. The date must be in the future and between 3 and 15 calendar days from now.
          sig { returns(T.nilable(String)) }
          def target_date; end
          # Attribute for field verification_method
          sig { returns(T.nilable(String)) }
          def verification_method; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Bancontact < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Billie < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Bizum < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Boleto < ::Stripe::StripeObject
          # The number of calendar days before a Boleto voucher expires. For example, if you create a Boleto voucher on Monday and you set expires_after_days to 2, the Boleto voucher will expire on Wednesday at 23:59 America/Sao_Paulo time.
          sig { returns(Integer) }
          def expires_after_days; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Card < ::Stripe::StripeObject
          class Installments < ::Stripe::StripeObject
            # Indicates if installments are enabled
            sig { returns(T.nilable(T::Boolean)) }
            def enabled; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class MandateOptions < ::Stripe::StripeObject
            # Maximum or fixed amount for future payments, in the mandate's currency.
            sig { returns(T.nilable(Integer)) }
            def amount; end
            # One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.
            sig { returns(T.nilable(String)) }
            def amount_type; end
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
            sig { returns(T.nilable(String)) }
            def currency; end
            # A description of the mandate or subscription that is meant to be displayed to the customer.
            sig { returns(T.nilable(String)) }
            def description; end
            # End date of the mandate or subscription. If not provided, the mandate will be active until canceled. If provided, end date should be after start date.
            sig { returns(T.nilable(Integer)) }
            def end_date; end
            # Specifies payment frequency. One of `day`, `week`, `month`, `year`, or `sporadic`.
            sig { returns(T.nilable(String)) }
            def interval; end
            # The number of intervals between payments. For example, `interval=month` and `interval_count=3` indicates one payment every three months. Maximum of one year interval allowed (1 year, 12 months, or 52 weeks). This parameter is optional when `interval=sporadic`.
            sig { returns(T.nilable(Integer)) }
            def interval_count; end
            # Unique identifier for the mandate or subscription.
            sig { returns(T.nilable(String)) }
            def reference; end
            # Start date of the mandate or subscription. Start date should not be lesser than yesterday.
            sig { returns(T.nilable(Integer)) }
            def start_date; end
            # Specifies the type of mandates supported. Possible values are `india`.
            sig { returns(T.nilable(T::Array[String])) }
            def supported_types; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Restrictions < ::Stripe::StripeObject
            # The card brands to block. If a customer enters or selects a card belonging to a blocked brand, they can't complete the payment.
            sig { returns(T.nilable(T::Array[String])) }
            def brands_blocked; end
            # Card funding types to block for this Checkout Session. Supported values are `credit`, `debit`, and `prepaid`.
            sig { returns(T.nilable(T::Array[String])) }
            def funding_types_blocked; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Attribute for field installments
          sig { returns(T.nilable(Installments)) }
          def installments; end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Request ability to [capture beyond the standard authorization validity window](/payments/extended-authorization) for this CheckoutSession.
          sig { returns(T.nilable(String)) }
          def request_decremental_authorization; end
          # Request ability to [capture beyond the standard authorization validity window](/payments/extended-authorization) for this CheckoutSession.
          sig { returns(T.nilable(String)) }
          def request_extended_authorization; end
          # Request ability to [increment the authorization](/payments/incremental-authorization) for this CheckoutSession.
          sig { returns(T.nilable(String)) }
          def request_incremental_authorization; end
          # Request ability to make [multiple captures](/payments/multicapture) for this CheckoutSession.
          sig { returns(T.nilable(String)) }
          def request_multicapture; end
          # Request ability to [overcapture](/payments/overcapture) for this CheckoutSession.
          sig { returns(T.nilable(String)) }
          def request_overcapture; end
          # We strongly recommend that you rely on our SCA Engine to automatically prompt your customers for authentication based on risk level and [other requirements](https://docs.stripe.com/strong-customer-authentication). However, if you wish to request 3D Secure based on logic from your own fraud engine, provide this option. If not provided, this value defaults to `automatic`. Read our guide on [manually requesting 3D Secure](https://docs.stripe.com/payments/3d-secure/authentication-flow#manual-three-ds) for more information on how this configuration interacts with Radar and our SCA Engine.
          sig { returns(String) }
          def request_three_d_secure; end
          # Attribute for field restrictions
          sig { returns(T.nilable(Restrictions)) }
          def restrictions; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Provides information about a card payment that customers see on their statements. Concatenated with the Kana prefix (shortened Kana descriptor) or Kana statement descriptor that’s set on the account to form the complete statement descriptor. Maximum 22 characters. On card statements, the *concatenation* of both prefix and suffix (including separators) will appear truncated to 22 characters.
          sig { returns(T.nilable(String)) }
          def statement_descriptor_suffix_kana; end
          # Provides information about a card payment that customers see on their statements. Concatenated with the Kanji prefix (shortened Kanji descriptor) or Kanji statement descriptor that’s set on the account to form the complete statement descriptor. Maximum 17 characters. On card statements, the *concatenation* of both prefix and suffix (including separators) will appear truncated to 17 characters.
          sig { returns(T.nilable(String)) }
          def statement_descriptor_suffix_kanji; end
          def self.inner_class_types
            @inner_class_types = {
              installments: Installments,
              mandate_options: MandateOptions,
              restrictions: Restrictions,
            }
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Cashapp < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class CustomerBalance < ::Stripe::StripeObject
          class BankTransfer < ::Stripe::StripeObject
            class EuBankTransfer < ::Stripe::StripeObject
              # The desired country code of the bank account information. Permitted values include: `DE`, `FR`, `IE`, or `NL`.
              sig { returns(String) }
              def country; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Attribute for field eu_bank_transfer
            sig { returns(T.nilable(EuBankTransfer)) }
            def eu_bank_transfer; end
            # List of address types that should be returned in the financial_addresses response. If not specified, all valid types will be returned.
            #
            # Permitted values include: `sort_code`, `zengin`, `iban`, or `spei`.
            sig { returns(T.nilable(T::Array[String])) }
            def requested_address_types; end
            # The bank transfer type that this PaymentIntent is allowed to use for funding Permitted values include: `eu_bank_transfer`, `gb_bank_transfer`, `jp_bank_transfer`, `mx_bank_transfer`, or `us_bank_transfer`.
            sig { returns(T.nilable(String)) }
            def type; end
            def self.inner_class_types
              @inner_class_types = {eu_bank_transfer: EuBankTransfer}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field bank_transfer
          sig { returns(T.nilable(BankTransfer)) }
          def bank_transfer; end
          # The funding method type to be used when there are not enough funds in the customer balance. Permitted values include: `bank_transfer`.
          sig { returns(T.nilable(String)) }
          def funding_type; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {bank_transfer: BankTransfer}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Eps < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Fpx < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Giropay < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Grabpay < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Ideal < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class KakaoPay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Klarna < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Konbini < ::Stripe::StripeObject
          # The number of calendar days (between 1 and 60) after which Konbini payment instructions will expire. For example, if a PaymentIntent is confirmed with Konbini and `expires_after_days` set to 2 on Monday JST, the instructions will expire on Wednesday 23:59:59 JST.
          sig { returns(T.nilable(Integer)) }
          def expires_after_days; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class KrCard < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Link < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Mobilepay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Multibanco < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class NaverPay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Oxxo < ::Stripe::StripeObject
          # The number of calendar days before an OXXO invoice expires. For example, if you create an OXXO invoice on Monday and you set expires_after_days to 2, the OXXO invoice will expire on Wednesday at 23:59 America/Mexico_City time.
          sig { returns(Integer) }
          def expires_after_days; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class P24 < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Payco < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Paynow < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Paypal < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Preferred locale of the PayPal checkout page that the customer is redirected to.
          sig { returns(T.nilable(String)) }
          def preferred_locale; end
          # A reference of the PayPal transaction visible to customer which is mapped to PayPal's invoice ID. This must be a globally unique ID if you have configured in your PayPal settings to block multiple payments per invoice ID.
          sig { returns(T.nilable(String)) }
          def reference; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # The Stripe connected account IDs of the sellers on the platform for this transaction (optional). Only allowed when [separate charges and transfers](https://stripe.com/docs/connect/separate-charges-and-transfers) are used.
          sig { returns(T.nilable(T::Array[String])) }
          def subsellers; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Paypay < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # A reference to the merchant subscription this payment corresponds to.
          sig { returns(T.nilable(String)) }
          def subscription_reference; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Payto < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # Amount that will be collected. It is required when `amount_type` is `fixed`.
            sig { returns(T.nilable(Integer)) }
            def amount; end
            # The type of amount that will be collected. The amount charged must be exact or up to the value of `amount` param for `fixed` or `maximum` type respectively. Defaults to `maximum`.
            sig { returns(T.nilable(String)) }
            def amount_type; end
            # Date, in YYYY-MM-DD format, after which payments will not be collected. Defaults to no end date.
            sig { returns(T.nilable(String)) }
            def end_date; end
            # The periodicity at which payments will be collected. Defaults to `adhoc`.
            sig { returns(T.nilable(String)) }
            def payment_schedule; end
            # The number of payments that will be made during a payment period. Defaults to 1 except for when `payment_schedule` is `adhoc`. In that case, it defaults to no limit.
            sig { returns(T.nilable(Integer)) }
            def payments_per_period; end
            # The purpose for which payments are made. Has a default value based on your merchant category code.
            sig { returns(T.nilable(String)) }
            def purpose; end
            # Date, in YYYY-MM-DD format, from which payments will be collected. Defaults to confirmation time.
            sig { returns(T.nilable(String)) }
            def start_date; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Pix < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # Amount to be charged for future payments.
            sig { returns(T.nilable(Integer)) }
            def amount; end
            # Determines if the amount includes the IOF tax.
            sig { returns(T.nilable(String)) }
            def amount_includes_iof; end
            # Type of amount.
            sig { returns(T.nilable(String)) }
            def amount_type; end
            # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase.
            sig { returns(T.nilable(String)) }
            def currency; end
            # Date when the mandate expires and no further payments will be charged, in `YYYY-MM-DD`.
            sig { returns(T.nilable(String)) }
            def end_date; end
            # Schedule at which the future payments will be charged.
            sig { returns(T.nilable(String)) }
            def payment_schedule; end
            # Subscription name displayed to buyers in their bank app.
            sig { returns(T.nilable(String)) }
            def reference; end
            # Start date of the mandate, in `YYYY-MM-DD`.
            sig { returns(T.nilable(String)) }
            def start_date; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Determines if the amount includes the IOF tax.
          sig { returns(T.nilable(String)) }
          def amount_includes_iof; end
          # The number of seconds after which Pix payment will expire.
          sig { returns(T.nilable(Integer)) }
          def expires_after_seconds; end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class RevolutPay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class SamsungPay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Satispay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Scalapay < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class SepaDebit < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # Prefix used to generate the Mandate reference. Must be at most 12 characters long. Must consist of only uppercase letters, numbers, spaces, or the following special characters: '/', '_', '-', '&', '.'. Cannot begin with 'STRIPE'.
            sig { returns(T.nilable(String)) }
            def reference_prefix; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Controls when Stripe will attempt to debit the funds from the customer's account. The date must be a string in YYYY-MM-DD format. The date must be in the future and between 3 and 15 calendar days from now.
          sig { returns(T.nilable(String)) }
          def target_date; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Sequra < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Sofort < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class StripeBalance < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Sunbit < ::Stripe::StripeObject
          # Controls when the funds will be captured from the customer's account.
          sig { returns(T.nilable(String)) }
          def capture_method; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Swish < ::Stripe::StripeObject
          # The order reference that will be displayed to customers in the Swish application. Defaults to the `id` of the Payment Intent.
          sig { returns(T.nilable(String)) }
          def reference; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Twint < ::Stripe::StripeObject
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class Upi < ::Stripe::StripeObject
          class MandateOptions < ::Stripe::StripeObject
            # Amount to be charged for future payments.
            sig { returns(T.nilable(Integer)) }
            def amount; end
            # One of `fixed` or `maximum`. If `fixed`, the `amount` param refers to the exact amount to be charged in future payments. If `maximum`, the amount charged can be up to the value passed for the `amount` param.
            sig { returns(T.nilable(String)) }
            def amount_type; end
            # A description of the mandate or subscription that is meant to be displayed to the customer.
            sig { returns(T.nilable(String)) }
            def description; end
            # End date of the mandate or subscription.
            sig { returns(T.nilable(Integer)) }
            def end_date; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field mandate_options
          sig { returns(T.nilable(MandateOptions)) }
          def mandate_options; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {mandate_options: MandateOptions}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class UsBankAccount < ::Stripe::StripeObject
          class FinancialConnections < ::Stripe::StripeObject
            class Filters < ::Stripe::StripeObject
              # The account subcategories to use to filter for possible accounts to link. Valid subcategories are `checking` and `savings`.
              sig { returns(T.nilable(T::Array[String])) }
              def account_subcategories; end
              # The institution to use to filter for possible accounts to link.
              sig { returns(T.nilable(String)) }
              def institution; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            class ManualEntry < ::Stripe::StripeObject
              # Settings for configuring manual entry of account details.
              sig { returns(T.nilable(String)) }
              def mode; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Attribute for field filters
            sig { returns(T.nilable(Filters)) }
            def filters; end
            # Attribute for field manual_entry
            sig { returns(T.nilable(ManualEntry)) }
            def manual_entry; end
            # The list of permissions to request. The `payment_method` permission must be included.
            sig { returns(T.nilable(T::Array[String])) }
            def permissions; end
            # Data features requested to be retrieved upon account creation.
            sig { returns(T.nilable(T::Array[String])) }
            def prefetch; end
            # For webview integrations only. Upon completing OAuth login in the native browser, the user will be redirected to this URL to return to your app.
            sig { returns(T.nilable(String)) }
            def return_url; end
            def self.inner_class_types
              @inner_class_types = {filters: Filters, manual_entry: ManualEntry}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field financial_connections
          sig { returns(T.nilable(FinancialConnections)) }
          def financial_connections; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          # Controls when Stripe will attempt to debit the funds from the customer's account. The date must be a string in YYYY-MM-DD format. The date must be in the future and between 3 and 15 calendar days from now.
          sig { returns(T.nilable(String)) }
          def target_date; end
          # Bank account verification method. The default value is `automatic`.
          sig { returns(T.nilable(String)) }
          def verification_method; end
          def self.inner_class_types
            @inner_class_types = {financial_connections: FinancialConnections}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class WechatPay < ::Stripe::StripeObject
          # The app ID registered with WeChat Pay. Only required when client is iOS or Android.
          sig { returns(T.nilable(String)) }
          def app_id; end
          # The client type that the end customer will pay from
          sig { returns(T.nilable(String)) }
          def client; end
          # Indicates that you intend to make future payments with this PaymentIntent's payment method.
          #
          # If you provide a Customer with the PaymentIntent, you can use this parameter to [attach the payment method](/payments/save-during-payment) to the Customer after the PaymentIntent is confirmed and the customer completes any required actions. If you don't provide a Customer, you can still [attach](/api/payment_methods/attach) the payment method to a Customer after the transaction completes.
          #
          # If the payment method is `card_present` and isn't a digital wallet, Stripe creates and attaches a [generated_card](/api/charges/object#charge_object-payment_method_details-card_present-generated_card) payment method representing the card to the Customer instead.
          #
          # When processing card payments, Stripe uses `setup_future_usage` to help you comply with regional legislation and network rules, such as [SCA](/strong-customer-authentication).
          sig { returns(T.nilable(String)) }
          def setup_future_usage; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field acss_debit
        sig { returns(T.nilable(AcssDebit)) }
        def acss_debit; end
        # Attribute for field affirm
        sig { returns(T.nilable(Affirm)) }
        def affirm; end
        # Attribute for field afterpay_clearpay
        sig { returns(T.nilable(AfterpayClearpay)) }
        def afterpay_clearpay; end
        # Attribute for field alipay
        sig { returns(T.nilable(Alipay)) }
        def alipay; end
        # Attribute for field alma
        sig { returns(T.nilable(Alma)) }
        def alma; end
        # Attribute for field amazon_pay
        sig { returns(T.nilable(AmazonPay)) }
        def amazon_pay; end
        # Attribute for field au_becs_debit
        sig { returns(T.nilable(AuBecsDebit)) }
        def au_becs_debit; end
        # Attribute for field bacs_debit
        sig { returns(T.nilable(BacsDebit)) }
        def bacs_debit; end
        # Attribute for field bancontact
        sig { returns(T.nilable(Bancontact)) }
        def bancontact; end
        # Attribute for field billie
        sig { returns(T.nilable(Billie)) }
        def billie; end
        # Attribute for field bizum
        sig { returns(T.nilable(Bizum)) }
        def bizum; end
        # Attribute for field boleto
        sig { returns(T.nilable(Boleto)) }
        def boleto; end
        # Attribute for field card
        sig { returns(T.nilable(Card)) }
        def card; end
        # Attribute for field cashapp
        sig { returns(T.nilable(Cashapp)) }
        def cashapp; end
        # Attribute for field customer_balance
        sig { returns(T.nilable(CustomerBalance)) }
        def customer_balance; end
        # Attribute for field eps
        sig { returns(T.nilable(Eps)) }
        def eps; end
        # Attribute for field fpx
        sig { returns(T.nilable(Fpx)) }
        def fpx; end
        # Attribute for field giropay
        sig { returns(T.nilable(Giropay)) }
        def giropay; end
        # Attribute for field grabpay
        sig { returns(T.nilable(Grabpay)) }
        def grabpay; end
        # Attribute for field ideal
        sig { returns(T.nilable(Ideal)) }
        def ideal; end
        # Attribute for field kakao_pay
        sig { returns(T.nilable(KakaoPay)) }
        def kakao_pay; end
        # Attribute for field klarna
        sig { returns(T.nilable(Klarna)) }
        def klarna; end
        # Attribute for field konbini
        sig { returns(T.nilable(Konbini)) }
        def konbini; end
        # Attribute for field kr_card
        sig { returns(T.nilable(KrCard)) }
        def kr_card; end
        # Attribute for field link
        sig { returns(T.nilable(Link)) }
        def link; end
        # Attribute for field mobilepay
        sig { returns(T.nilable(Mobilepay)) }
        def mobilepay; end
        # Attribute for field multibanco
        sig { returns(T.nilable(Multibanco)) }
        def multibanco; end
        # Attribute for field naver_pay
        sig { returns(T.nilable(NaverPay)) }
        def naver_pay; end
        # Attribute for field oxxo
        sig { returns(T.nilable(Oxxo)) }
        def oxxo; end
        # Attribute for field p24
        sig { returns(T.nilable(P24)) }
        def p24; end
        # Attribute for field payco
        sig { returns(T.nilable(Payco)) }
        def payco; end
        # Attribute for field paynow
        sig { returns(T.nilable(Paynow)) }
        def paynow; end
        # Attribute for field paypal
        sig { returns(T.nilable(Paypal)) }
        def paypal; end
        # Attribute for field paypay
        sig { returns(T.nilable(Paypay)) }
        def paypay; end
        # Attribute for field payto
        sig { returns(T.nilable(Payto)) }
        def payto; end
        # Attribute for field pix
        sig { returns(T.nilable(Pix)) }
        def pix; end
        # Attribute for field revolut_pay
        sig { returns(T.nilable(RevolutPay)) }
        def revolut_pay; end
        # Attribute for field samsung_pay
        sig { returns(T.nilable(SamsungPay)) }
        def samsung_pay; end
        # Attribute for field satispay
        sig { returns(T.nilable(Satispay)) }
        def satispay; end
        # Attribute for field scalapay
        sig { returns(T.nilable(Scalapay)) }
        def scalapay; end
        # Attribute for field sepa_debit
        sig { returns(T.nilable(SepaDebit)) }
        def sepa_debit; end
        # Attribute for field sequra
        sig { returns(T.nilable(Sequra)) }
        def sequra; end
        # Attribute for field sofort
        sig { returns(T.nilable(Sofort)) }
        def sofort; end
        # Attribute for field stripe_balance
        sig { returns(T.nilable(StripeBalance)) }
        def stripe_balance; end
        # Attribute for field sunbit
        sig { returns(T.nilable(Sunbit)) }
        def sunbit; end
        # Attribute for field swish
        sig { returns(T.nilable(Swish)) }
        def swish; end
        # Attribute for field twint
        sig { returns(T.nilable(Twint)) }
        def twint; end
        # Attribute for field upi
        sig { returns(T.nilable(Upi)) }
        def upi; end
        # Attribute for field us_bank_account
        sig { returns(T.nilable(UsBankAccount)) }
        def us_bank_account; end
        # Attribute for field wechat_pay
        sig { returns(T.nilable(WechatPay)) }
        def wechat_pay; end
        def self.inner_class_types
          @inner_class_types = {
            acss_debit: AcssDebit,
            affirm: Affirm,
            afterpay_clearpay: AfterpayClearpay,
            alipay: Alipay,
            alma: Alma,
            amazon_pay: AmazonPay,
            au_becs_debit: AuBecsDebit,
            bacs_debit: BacsDebit,
            bancontact: Bancontact,
            billie: Billie,
            bizum: Bizum,
            boleto: Boleto,
            card: Card,
            cashapp: Cashapp,
            customer_balance: CustomerBalance,
            eps: Eps,
            fpx: Fpx,
            giropay: Giropay,
            grabpay: Grabpay,
            ideal: Ideal,
            kakao_pay: KakaoPay,
            klarna: Klarna,
            konbini: Konbini,
            kr_card: KrCard,
            link: Link,
            mobilepay: Mobilepay,
            multibanco: Multibanco,
            naver_pay: NaverPay,
            oxxo: Oxxo,
            p24: P24,
            payco: Payco,
            paynow: Paynow,
            paypal: Paypal,
            paypay: Paypay,
            payto: Payto,
            pix: Pix,
            revolut_pay: RevolutPay,
            samsung_pay: SamsungPay,
            satispay: Satispay,
            scalapay: Scalapay,
            sepa_debit: SepaDebit,
            sequra: Sequra,
            sofort: Sofort,
            stripe_balance: StripeBalance,
            sunbit: Sunbit,
            swish: Swish,
            twint: Twint,
            upi: Upi,
            us_bank_account: UsBankAccount,
            wechat_pay: WechatPay,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PaymentSettings < ::Stripe::StripeObject
        class ApplicationFeeData < ::Stripe::StripeObject
          # The application fee amount, in the currency's smallest unit, applied to the initial payment.
          sig { returns(T.nilable(Integer)) }
          def initial_amount; end
          # The percentage of each payment collected as an application fee.
          sig { returns(T.nilable(BigDecimal)) }
          def percentage_decimal; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {percentage_decimal: {kind: :nullable, inner: :decimal_string}}
          end
        end
        class TransferData < ::Stripe::StripeObject
          class TransferAmount < ::Stripe::StripeObject
            # The amount, in the currency's smallest unit, transferred from the initial payment.
            sig { returns(T.nilable(Integer)) }
            def initial_amount; end
            # The percentage of each payment transferred to the destination account.
            sig { returns(T.nilable(BigDecimal)) }
            def percentage_decimal; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
            def self.field_encodings
              @field_encodings = {percentage_decimal: {kind: :nullable, inner: :decimal_string}}
            end
          end
          # The connected account that receives funds from payments created by this Checkout Session.
          sig { returns(String) }
          def destination; end
          # Configures the amount transferred to the destination account.
          sig { returns(T.nilable(TransferAmount)) }
          def transfer_amount; end
          def self.inner_class_types
            @inner_class_types = {transfer_amount: TransferAmount}
          end
          def self.field_remappings
            @field_remappings = {}
          end
          def self.field_encodings
            @field_encodings = {
              transfer_amount: {
                kind: :nullable,
                inner: {
                  kind: :object,
                  fields: {percentage_decimal: {kind: :nullable, inner: :decimal_string}},
                },
              },
            }
          end
        end
        # Configures an application fee transferred to the application owner's Stripe account.
        sig { returns(T.nilable(ApplicationFeeData)) }
        def application_fee_data; end
        # Controls when the funds will be captured from the customer's account.
        sig { returns(T.nilable(String)) }
        def capture_method; end
        # An arbitrary string attached to the object. Often useful for displaying to users.
        sig { returns(T.nilable(String)) }
        def description; end
        # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
        sig { returns(T.nilable(T::Hash[String, String])) }
        def metadata; end
        # Indicates that you intend to make future payments with the payment method collected by this Checkout Session.
        sig { returns(T.nilable(String)) }
        def setup_future_usage; end
        # Text that appears on the customer's statement as the statement descriptor for a non-card charge. This value overrides the account's default statement descriptor.
        sig { returns(T.nilable(String)) }
        def statement_descriptor; end
        # Configures automatic transfers to a connected account when payments succeed.
        sig { returns(T.nilable(TransferData)) }
        def transfer_data; end
        # A string that identifies the initial payment as part of a group.
        sig { returns(T.nilable(String)) }
        def transfer_group; end
        def self.inner_class_types
          @inner_class_types = {
            application_fee_data: ApplicationFeeData,
            transfer_data: TransferData,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
        def self.field_encodings
          @field_encodings = {
            application_fee_data: {
              kind: :nullable,
              inner: {
                kind: :object,
                fields: {percentage_decimal: {kind: :nullable, inner: :decimal_string}},
              },
            },
            transfer_data: {
              kind: :nullable,
              inner: {
                kind: :object,
                fields: {
                  transfer_amount: {
                    kind: :nullable,
                    inner: {
                      kind: :object,
                      fields: {percentage_decimal: {kind: :nullable, inner: :decimal_string}},
                    },
                  },
                },
              },
            },
          }
        end
      end
      class Permissions < ::Stripe::StripeObject
        class Update < ::Stripe::StripeObject
          # Determines which entity is allowed to update the line items.
          #
          # Default is `client_only`. Stripe Checkout client will automatically update the line items. If set to `server_only`, only your server is allowed to update the line items.
          #
          # When set to `server_only`, you must add the onLineItemsChange event handler when initializing the Stripe Checkout client and manually update the line items from your server using the Stripe API.
          sig { returns(T.nilable(String)) }
          def line_items; end
          # Determines which entity is allowed to update the shipping details.
          #
          # Default is `client_only`. Stripe Checkout client will automatically update the shipping details. If set to `server_only`, only your server is allowed to update the shipping details.
          #
          # This parameter is only supported when `ui_mode=elements`.
          sig { returns(T.nilable(String)) }
          def shipping_details; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Permissions for updating the Checkout Session.
        sig { returns(T.nilable(Update)) }
        def update; end
        # Determines which entity is allowed to update the line items.
        #
        # Default is `client_only`. Stripe Checkout client will automatically update the line items. If set to `server_only`, only your server is allowed to update the line items.
        #
        # When set to `server_only`, you must add the onLineItemsChange event handler when initializing the Stripe Checkout client and manually update the line items from your server using the Stripe API.
        sig { returns(T.nilable(String)) }
        def update_line_items; end
        # Determines which entity is allowed to update the shipping details.
        #
        # Default is `client_only`. Stripe Checkout client will automatically update the shipping details. If set to `server_only`, only your server is allowed to update the shipping details.
        #
        # This parameter is only supported when `ui_mode=elements`.
        sig { returns(T.nilable(String)) }
        def update_shipping_details; end
        def self.inner_class_types
          @inner_class_types = {update: Update}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PhoneNumberCollection < ::Stripe::StripeObject
        # Indicates whether phone number collection is enabled for the session
        sig { returns(T::Boolean) }
        def enabled; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class PresentmentDetails < ::Stripe::StripeObject
        # Amount intended to be collected by this payment, denominated in `presentment_currency`.
        sig { returns(Integer) }
        def presentment_amount; end
        # Currency presented to the customer during payment.
        sig { returns(String) }
        def presentment_currency; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class Redaction < ::Stripe::StripeObject
        # Indicates whether this object and its related objects have been redacted or not.
        sig { returns(String) }
        def status; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SavedPaymentMethodOptions < ::Stripe::StripeObject
        # Uses the `allow_redisplay` value of each saved payment method to filter the set presented to a returning customer. By default, only saved payment methods with ’allow_redisplay: ‘always’ are shown in Checkout.
        sig { returns(T.nilable(T::Array[String])) }
        def allow_redisplay_filters; end
        # The ID of a saved payment method to select when the Payment Element renders, for example `pm_1MqLiJLkdIwHu7ixUEgbFdYF`. Takes precedence over the customer's default payment method. If the ID doesn't match one of the payment methods the Element is displaying, the Element selects a payment method as it normally would and no error is returned. Preselecting a payment method never changes which payment methods the Element displays, and never modifies the payment method, the customer, or this session. The preselection is fixed once set. To preselect a different payment method, create a new session. An Element that's already on the page keeps its current selection.
        sig { returns(T.nilable(String)) }
        def payment_method_preselect; end
        # Enable customers to choose if they wish to remove their saved payment methods. Disabled by default.
        sig { returns(T.nilable(String)) }
        def payment_method_remove; end
        # Enable customers to choose if they wish to save their payment method for future use. Disabled by default.
        sig { returns(T.nilable(String)) }
        def payment_method_save; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ShippingAddressCollection < ::Stripe::StripeObject
        # An array of two-letter ISO country codes representing which countries Checkout should provide as options for
        # shipping locations. Unsupported country codes: `AS, CX, CC, CU, HM, IR, KP, MH, FM, NF, MP, PW, SY, UM, VI`.
        sig { returns(T::Array[String]) }
        def allowed_countries; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ShippingCost < ::Stripe::StripeObject
        class Tax < ::Stripe::StripeObject
          # Amount of tax applied for this rate.
          sig { returns(Integer) }
          def amount; end
          # Tax rates can be applied to [invoices](/invoicing/taxes/tax-rates), [subscriptions](/billing/taxes/tax-rates) and [Checkout Sessions](/payments/checkout/use-manual-tax-rates) to collect tax.
          #
          # Related guide: [Tax rates](/billing/taxes/tax-rates)
          sig { returns(::Stripe::TaxRate) }
          def rate; end
          # The reasoning behind this tax, for example, if the product is tax exempt. The possible values for this field may be extended as new tax rules are supported.
          sig { returns(T.nilable(String)) }
          def taxability_reason; end
          # The amount on which tax is calculated, in cents (or local equivalent).
          sig { returns(T.nilable(Integer)) }
          def taxable_amount; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Total shipping cost before any discounts or taxes are applied.
        sig { returns(Integer) }
        def amount_subtotal; end
        # Total tax amount applied due to shipping costs. If no tax was applied, defaults to 0.
        sig { returns(Integer) }
        def amount_tax; end
        # Total shipping cost after discounts and taxes are applied.
        sig { returns(Integer) }
        def amount_total; end
        # The ID of the ShippingRate for this order.
        sig { returns(T.nilable(T.any(String, ::Stripe::ShippingRate))) }
        def shipping_rate; end
        # The taxes applied to the shipping rate.
        sig { returns(T.nilable(T::Array[Tax])) }
        def taxes; end
        def self.inner_class_types
          @inner_class_types = {taxes: Tax}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class ShippingOption < ::Stripe::StripeObject
        # A non-negative integer in cents representing how much to charge.
        sig { returns(Integer) }
        def shipping_amount; end
        # The shipping rate.
        sig { returns(T.any(String, ::Stripe::ShippingRate)) }
        def shipping_rate; end
        # The tax rates applied to this shipping option.
        sig { returns(T.nilable(T::Array[String])) }
        def tax_rates; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class SurchargeCost < ::Stripe::StripeObject
        # Total surcharge cost before taxes are applied.
        sig { returns(Integer) }
        def amount_subtotal; end
        # Total tax amount applied due to surcharging. If no tax was applied, defaults to 0.
        sig { returns(Integer) }
        def amount_tax; end
        # Total surcharge cost after taxes are applied.
        sig { returns(Integer) }
        def amount_total; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class TaxIdCollection < ::Stripe::StripeObject
        # Indicates whether tax ID collection is enabled for the session
        sig { returns(T::Boolean) }
        def enabled; end
        # Indicates whether a tax ID is required on the payment page
        sig { returns(String) }
        def required; end
        def self.inner_class_types
          @inner_class_types = {}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class TotalDetails < ::Stripe::StripeObject
        class Breakdown < ::Stripe::StripeObject
          class Discount < ::Stripe::StripeObject
            # The amount discounted.
            sig { returns(Integer) }
            def amount; end
            # A discount represents the actual application of a [coupon](https://docs.stripe.com/api#coupons) or [promotion code](https://docs.stripe.com/api#promotion_codes).
            # It contains information about when the discount began, when it will end, and what it is applied to.
            #
            # Related guide: [Applying discounts to subscriptions](https://docs.stripe.com/billing/subscriptions/discounts)
            sig { returns(::Stripe::Discount) }
            def discount; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          class Tax < ::Stripe::StripeObject
            # Amount of tax applied for this rate.
            sig { returns(Integer) }
            def amount; end
            # Tax rates can be applied to [invoices](/invoicing/taxes/tax-rates), [subscriptions](/billing/taxes/tax-rates) and [Checkout Sessions](/payments/checkout/use-manual-tax-rates) to collect tax.
            #
            # Related guide: [Tax rates](/billing/taxes/tax-rates)
            sig { returns(::Stripe::TaxRate) }
            def rate; end
            # The reasoning behind this tax, for example, if the product is tax exempt. The possible values for this field may be extended as new tax rules are supported.
            sig { returns(T.nilable(String)) }
            def taxability_reason; end
            # The amount on which tax is calculated, in cents (or local equivalent).
            sig { returns(T.nilable(Integer)) }
            def taxable_amount; end
            def self.inner_class_types
              @inner_class_types = {}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # The aggregated discounts.
          sig { returns(T::Array[Discount]) }
          def discounts; end
          # The aggregated tax amounts by rate.
          sig { returns(T::Array[Tax]) }
          def taxes; end
          def self.inner_class_types
            @inner_class_types = {discounts: Discount, taxes: Tax}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # This is the sum of all the discounts.
        sig { returns(Integer) }
        def amount_discount; end
        # The pass-through fee added to the Checkout Session, before tax.
        sig { returns(T.nilable(Integer)) }
        def amount_pass_through_fee; end
        # This is the sum of all the shipping amounts.
        sig { returns(T.nilable(Integer)) }
        def amount_shipping; end
        # The surcharge amount that was applied to the Checkout Session.
        sig { returns(T.nilable(Integer)) }
        def amount_surcharge; end
        # This is the sum of all the tax amounts.
        sig { returns(Integer) }
        def amount_tax; end
        # Attribute for field breakdown
        sig { returns(T.nilable(Breakdown)) }
        def breakdown; end
        def self.inner_class_types
          @inner_class_types = {breakdown: Breakdown}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class WalletOptions < ::Stripe::StripeObject
        class Link < ::Stripe::StripeObject
          # Describes whether Checkout should display Link. Defaults to `auto`.
          sig { returns(T.nilable(String)) }
          def display; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field link
        sig { returns(T.nilable(Link)) }
        def link; end
        def self.inner_class_types
          @inner_class_types = {link: Link}
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      class CheckoutItem < ::Stripe::StripeObject
        class PricingPlanSubscriptionItem < ::Stripe::StripeObject
          class ComponentConfigurations < ::Stripe::StripeObject
            class LicenseFeeComponent < ::Stripe::StripeObject
              # Attribute for field quantity
              sig { returns(Integer) }
              def quantity; end
              def self.inner_class_types
                @inner_class_types = {}
              end
              def self.field_remappings
                @field_remappings = {}
              end
            end
            # Attribute for field type
            sig { returns(String) }
            def type; end
            # Attribute for field license_fee_component
            sig { returns(T.nilable(LicenseFeeComponent)) }
            def license_fee_component; end
            def self.inner_class_types
              @inner_class_types = {license_fee_component: LicenseFeeComponent}
            end
            def self.field_remappings
              @field_remappings = {}
            end
          end
          # Attribute for field pricing_plan
          sig { returns(String) }
          def pricing_plan; end
          # Attribute for field pricing_plan_version
          sig { returns(String) }
          def pricing_plan_version; end
          # Attribute for field metadata
          sig { returns(T::Hash[String, String]) }
          def metadata; end
          # Attribute for field component_configurations
          sig { returns(T::Hash[String, ComponentConfigurations]) }
          def component_configurations; end
          # Attribute for field pricing_plan_subscription
          sig { returns(T.nilable(String)) }
          def pricing_plan_subscription; end
          # Attribute for field billing_cadence
          sig { returns(T.nilable(String)) }
          def billing_cadence; end
          def self.inner_class_types
            @inner_class_types = {component_configurations: ComponentConfigurations}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        class RateCardSubscriptionItem < ::Stripe::StripeObject
          # Attribute for field rate_card
          sig { returns(String) }
          def rate_card; end
          # Attribute for field metadata
          sig { returns(T::Hash[String, String]) }
          def metadata; end
          # Attribute for field rate_card_version
          sig { returns(String) }
          def rate_card_version; end
          # Attribute for field billing_cadence
          sig { returns(T.nilable(String)) }
          def billing_cadence; end
          # Attribute for field rate_card_subscription
          sig { returns(T.nilable(String)) }
          def rate_card_subscription; end
          def self.inner_class_types
            @inner_class_types = {}
          end
          def self.field_remappings
            @field_remappings = {}
          end
        end
        # Attribute for field type
        sig { returns(String) }
        def type; end
        # Attribute for field rate_card_subscription_item
        sig { returns(T.nilable(RateCardSubscriptionItem)) }
        def rate_card_subscription_item; end
        # Attribute for field pricing_plan_subscription_item
        sig { returns(T.nilable(PricingPlanSubscriptionItem)) }
        def pricing_plan_subscription_item; end
        def self.inner_class_types
          @inner_class_types = {
            rate_card_subscription_item: RateCardSubscriptionItem,
            pricing_plan_subscription_item: PricingPlanSubscriptionItem,
          }
        end
        def self.field_remappings
          @field_remappings = {}
        end
      end
      # Settings for price localization with [Adaptive Pricing](https://docs.stripe.com/payments/checkout/adaptive-pricing).
      sig { returns(T.nilable(AdaptivePricing)) }
      def adaptive_pricing; end
      # When set, provides configuration for actions to take if this Checkout Session expires.
      sig { returns(T.nilable(AfterExpiration)) }
      def after_expiration; end
      # Enables user redeemable promotion codes.
      sig { returns(T.nilable(T::Boolean)) }
      def allow_promotion_codes; end
      # A list of the types of payment methods (e.g., `card`) this Checkout Session can accept.
      sig { returns(T.nilable(T::Array[String])) }
      def allowed_payment_method_types; end
      # Total of all items before discounts or taxes are applied.
      sig { returns(T.nilable(Integer)) }
      def amount_subtotal; end
      # Total of all items after discounts and taxes are applied.
      sig { returns(T.nilable(Integer)) }
      def amount_total; end
      # Determines whether the customer's attempt to pay must be manually approved.
      #
      # Default is `auto`, when the customer's attempt to pay is approved automatically with no action required on your server.
      #
      # When set to `manual`, you must approve the customer's attempt to pay by calling [approve](/api/checkout/sessions/approve) from your server.
      sig { returns(T.nilable(String)) }
      def approval_method; end
      # Attribute for field automatic_pass_through_fee
      sig { returns(T.nilable(AutomaticPassThroughFee)) }
      def automatic_pass_through_fee; end
      # Attribute for field automatic_surcharge
      sig { returns(T.nilable(AutomaticSurcharge)) }
      def automatic_surcharge; end
      # Attribute for field automatic_tax
      sig { returns(AutomaticTax) }
      def automatic_tax; end
      # Describes whether Checkout should collect the customer's billing address. Defaults to `auto`.
      sig { returns(T.nilable(String)) }
      def billing_address_collection; end
      # Attribute for field branding_settings
      sig { returns(T.nilable(BrandingSettings)) }
      def branding_settings; end
      # If set, Checkout displays a back button and customers will be directed to this URL if they decide to cancel payment and return to your website.
      sig { returns(T.nilable(String)) }
      def cancel_url; end
      # Attribute for field checkout_items
      sig { returns(T.nilable(T::Array[CheckoutItem])) }
      def checkout_items; end
      # A unique string to reference the Checkout Session. This can be a
      # customer ID, a cart ID, or similar, and can be used to reconcile the
      # Session with your internal systems.
      sig { returns(T.nilable(String)) }
      def client_reference_id; end
      # The client secret of your Checkout Session. Applies to Checkout Sessions with `ui_mode: embedded_page` or `ui_mode: elements`. For `ui_mode: embedded_page`, the client secret is to be used when initializing Stripe.js embedded checkout.
      #  For `ui_mode: elements`, use the client secret with [initCheckout](https://docs.stripe.com/js/custom_checkout/init) on your front end.
      sig { returns(T.nilable(String)) }
      def client_secret; end
      # Information about the customer collected within the Checkout Session.
      sig { returns(T.nilable(CollectedInformation)) }
      def collected_information; end
      # Results of `consent_collection` for this session.
      sig { returns(T.nilable(Consent)) }
      def consent; end
      # When set, provides configuration for the Checkout Session to gather active consent from customers.
      sig { returns(T.nilable(ConsentCollection)) }
      def consent_collection; end
      # Time at which the object was created. Measured in seconds since the Unix epoch.
      sig { returns(Integer) }
      def created; end
      # Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).
      sig { returns(T.nilable(String)) }
      def currency; end
      # Currency conversion details for [Adaptive Pricing](https://docs.stripe.com/payments/checkout/adaptive-pricing) sessions created before 2025-03-31.
      sig { returns(T.nilable(CurrencyConversion)) }
      def currency_conversion; end
      # The customer's pending attempt to pay that requires your approval. Contains information about the customer and their payment details.
      sig { returns(T.nilable(CurrentAttempt)) }
      def current_attempt; end
      # Collect additional information from your customer using custom fields. Up to 3 fields are supported. You can't set this parameter if `ui_mode` is `elements`.
      sig { returns(T::Array[CustomField]) }
      def custom_fields; end
      # A list of the types of [custom payment methods](https://docs.stripe.com/payments/payment-methods/custom-payment-methods) (e.g. cpmt_123) this Checkout
      # Session is allowed to accept.
      sig { returns(T.nilable(T::Array[String])) }
      def custom_payment_method_types; end
      # Attribute for field custom_text
      sig { returns(CustomText) }
      def custom_text; end
      # The ID of the customer for this Session.
      # For Checkout Sessions in `subscription` mode or Checkout Sessions with `customer_creation` set as `always` in `payment` mode, Checkout
      # will create a new customer object based on information provided
      # during the payment flow unless an existing customer was provided when
      # the Session was created.
      sig { returns(T.nilable(T.any(String, ::Stripe::Customer))) }
      def customer; end
      # The ID of the account for this Session.
      sig { returns(T.nilable(String)) }
      def customer_account; end
      # Configure whether a Checkout Session creates a Customer when the Checkout Session completes.
      sig { returns(T.nilable(String)) }
      def customer_creation; end
      # The customer details including the customer's tax exempt status and the customer's tax IDs. Customer's address details are not present on Sessions in `setup` mode.
      sig { returns(T.nilable(CustomerDetails)) }
      def customer_details; end
      # If provided, this value will be used when the Customer object is created.
      # If not provided, customers will be asked to enter their email address.
      # Use this parameter to prefill customer data if you already have an email
      # on file. To access information about the customer once the payment flow is
      # complete, use the `customer` attribute.
      sig { returns(T.nilable(String)) }
      def customer_email; end
      # List of coupons and promotion codes attached to the Checkout Session.
      sig { returns(T.nilable(T::Array[Discount])) }
      def discounts; end
      # A list of the types of payment methods (e.g., `card`) that should be excluded from this Checkout Session. This should only be used when payment methods for this Checkout Session are managed through the [Stripe Dashboard](https://dashboard.stripe.com/settings/payment_methods).
      sig { returns(T.nilable(T::Array[String])) }
      def excluded_payment_method_types; end
      # The timestamp at which the Checkout Session will expire.
      sig { returns(Integer) }
      def expires_at; end
      # Unique identifier for the object.
      sig { returns(String) }
      def id; end
      # The integration identifier for this Checkout Session. Multiple Checkout Sessions can have the same integration identifier.
      sig { returns(T.nilable(String)) }
      def integration_identifier; end
      # ID of the invoice created by the Checkout Session, if it exists.
      sig { returns(T.nilable(T.any(String, ::Stripe::Invoice))) }
      def invoice; end
      # Details on the state of invoice creation for the Checkout Session.
      sig { returns(T.nilable(InvoiceCreation)) }
      def invoice_creation; end
      # The items to be purchased by the customer.
      sig { returns(T.nilable(T::Array[Item])) }
      def items; end
      # The line items purchased by the customer. When expanded, this list includes only the first 10 items. Check `has_more` and use the [list line items endpoint](/api/checkout/sessions/line_items) to retrieve the remaining items.
      sig { returns(T.nilable(::Stripe::ListObject)) }
      def line_items; end
      # If the object exists in live mode, the value is `true`. Otherwise, the value is `false`, including for objects in a sandbox.
      sig { returns(T::Boolean) }
      def livemode; end
      # The IETF language tag of the locale Checkout is displayed in. If blank or `auto`, the browser's locale is used.
      sig { returns(T.nilable(String)) }
      def locale; end
      # Settings for Managed Payments for this Checkout Session and resulting [PaymentIntents](/api/payment_intents/object), [Invoices](/api/invoices/object), and [Subscriptions](/api/subscriptions/object).
      sig { returns(T.nilable(ManagedPayments)) }
      def managed_payments; end
      # Advertising attribution information for this Checkout Session.
      sig { returns(T.nilable(T::Array[MarketingAttribution])) }
      def marketing_attributions; end
      # Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.
      sig { returns(T.nilable(T::Hash[String, String])) }
      def metadata; end
      # The mode of the Checkout Session.
      sig { returns(String) }
      def mode; end
      # Attribute for field name_collection
      sig { returns(T.nilable(NameCollection)) }
      def name_collection; end
      # String representing the object's type. Objects of the same type share the same value.
      sig { returns(String) }
      def object; end
      # The account on behalf of which to charge. See the [Connect documentation](https://support.stripe.com/questions/sending-invoices-on-behalf-of-connected-accounts) for details.
      sig { returns(T.nilable(String)) }
      def on_behalf_of; end
      # The optional items presented to the customer at checkout.
      sig { returns(T.nilable(T::Array[OptionalItem])) }
      def optional_items; end
      # Where the user is coming from. This informs the optimizations that are applied to the session.
      sig { returns(T.nilable(String)) }
      def origin_context; end
      # Attribute for field pass_through_fee_cost
      sig { returns(T.nilable(PassThroughFeeCost)) }
      def pass_through_fee_cost; end
      # The ID of the PaymentIntent for Checkout Sessions in `payment` mode. You can't confirm or cancel the PaymentIntent for a Checkout Session. To cancel, [expire the Checkout Session](https://docs.stripe.com/api/checkout/sessions/expire) instead.
      sig { returns(T.nilable(T.any(String, ::Stripe::PaymentIntent))) }
      def payment_intent; end
      # The ID of the Payment Link that created this Session.
      sig { returns(T.nilable(T.any(String, ::Stripe::PaymentLink))) }
      def payment_link; end
      # Configure whether a Checkout Session should collect a payment method. Can only be set in `subscription` mode. Defaults to `always`.
      sig { returns(T.nilable(String)) }
      def payment_method_collection; end
      # Information about the payment method configuration used for this Checkout session if using dynamic payment methods.
      sig { returns(T.nilable(PaymentMethodConfigurationDetails)) }
      def payment_method_configuration_details; end
      # Payment-method-specific configuration for the PaymentIntent or SetupIntent of this CheckoutSession.
      sig { returns(T.nilable(PaymentMethodOptions)) }
      def payment_method_options; end
      # A list of the types of payment methods (e.g. card) this Checkout
      # Session is allowed to accept.
      sig { returns(T::Array[String]) }
      def payment_method_types; end
      # The [Payment Record](https://docs.stripe.com/api/payment-record) for this Checkout Session.
      sig { returns(T.nilable(T.any(String, ::Stripe::PaymentRecord))) }
      def payment_record; end
      # The ID of the Payment Reservation for this Checkout Session.
      sig { returns(T.nilable(String)) }
      def payment_reservation; end
      # Attribute for field payment_settings
      sig { returns(T.nilable(PaymentSettings)) }
      def payment_settings; end
      # The payment status of the Checkout Session, one of `paid`, `unpaid`, or `no_payment_required`.
      # You can use this value to decide when to fulfill your customer's order.
      sig { returns(String) }
      def payment_status; end
      # This property is used to set up permissions for various actions (e.g., update) on the CheckoutSession object.
      #
      # For specific permissions, please refer to their dedicated subsections, such as `permissions.update_shipping_details`.
      sig { returns(T.nilable(Permissions)) }
      def permissions; end
      # Attribute for field phone_number_collection
      sig { returns(T.nilable(PhoneNumberCollection)) }
      def phone_number_collection; end
      # Attribute for field presentment_details
      sig { returns(T.nilable(PresentmentDetails)) }
      def presentment_details; end
      # The ID of the pricing experiment assignment used to create this Checkout Session.
      sig { returns(T.nilable(String)) }
      def pricing_experiment_assignment; end
      # The ID of the original expired Checkout Session that triggered the recovery flow.
      sig { returns(T.nilable(String)) }
      def recovered_from; end
      # The redaction status of the Checkout Session. If the Session is not redacted, this field is null.
      sig { returns(T.nilable(Redaction)) }
      def redaction; end
      # This parameter applies to `ui_mode: embedded_page`. Learn more about the [redirect behavior](https://docs.stripe.com/payments/checkout/custom-success-page?payment-ui=embedded-form) of embedded sessions. Defaults to `always`.
      sig { returns(T.nilable(String)) }
      def redirect_on_completion; end
      # Applies to Checkout Sessions with `ui_mode: embedded_page` or `ui_mode: elements`. The URL to redirect your customer back to after they authenticate or cancel their payment on the payment method's app or site.
      sig { returns(T.nilable(String)) }
      def return_url; end
      # Controls saved payment method settings for the session. Only available in `payment` and `subscription` mode.
      sig { returns(T.nilable(SavedPaymentMethodOptions)) }
      def saved_payment_method_options; end
      # The ID of the SetupIntent for Checkout Sessions in `setup` mode. You can't confirm or cancel the SetupIntent for a Checkout Session. To cancel, [expire the Checkout Session](https://docs.stripe.com/api/checkout/sessions/expire) instead.
      sig { returns(T.nilable(T.any(String, ::Stripe::SetupIntent))) }
      def setup_intent; end
      # When set, provides configuration for Checkout to collect a shipping address from a customer.
      sig { returns(T.nilable(ShippingAddressCollection)) }
      def shipping_address_collection; end
      # The details of the customer cost of shipping, including the customer chosen ShippingRate.
      sig { returns(T.nilable(ShippingCost)) }
      def shipping_cost; end
      # The shipping rate options applied to this Session.
      sig { returns(T::Array[ShippingOption]) }
      def shipping_options; end
      # The status of the Checkout Session, one of `open`, `complete`, or `expired`.
      sig { returns(T.nilable(String)) }
      def status; end
      # Describes the type of transaction being performed by Checkout in order to customize
      # relevant text on the page, such as the submit button. `submit_type` can only be
      # specified on Checkout Sessions in `payment` or `subscription` mode. If blank or `auto`,
      # `pay` is used for `payment` mode sessions and `subscribe` for `subscription` mode sessions.
      sig { returns(T.nilable(String)) }
      def submit_type; end
      # The ID of the [Subscription](https://docs.stripe.com/api/subscriptions) for Checkout Sessions in `subscription` mode.
      sig { returns(T.nilable(T.any(String, ::Stripe::Subscription))) }
      def subscription; end
      # The URL the customer will be directed to after the payment or
      # subscription creation is successful.
      sig { returns(T.nilable(String)) }
      def success_url; end
      # Attribute for field surcharge_cost
      sig { returns(T.nilable(SurchargeCost)) }
      def surcharge_cost; end
      # Attribute for field tax_id_collection
      sig { returns(T.nilable(TaxIdCollection)) }
      def tax_id_collection; end
      # Tax and discount details for the computed total amount.
      sig { returns(T.nilable(TotalDetails)) }
      def total_details; end
      # The UI mode of the Session. Defaults to `hosted_page`.
      sig { returns(T.nilable(String)) }
      def ui_mode; end
      # The URL to the Checkout Session. Applies to Checkout Sessions with `ui_mode: hosted_page`. Redirect customers to this URL to take them to Checkout. If you’re using [Custom Domains](https://docs.stripe.com/payments/checkout/custom-domains), the URL will use your subdomain. Otherwise, it’ll use `checkout.stripe.com.`
      # This value is only present when the session is active.
      sig { returns(T.nilable(String)) }
      def url; end
      # Wallet-specific configuration for this Checkout Session.
      sig { returns(T.nilable(WalletOptions)) }
      def wallet_options; end
      # Approves a customer's attempt to pay for a Checkout Session with approval_method set to manual.
      sig {
        params(params: T.any(::Stripe::Checkout::SessionApproveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def approve(params = {}, opts = {}); end

      # Approves a customer's attempt to pay for a Checkout Session with approval_method set to manual.
      sig {
        params(session: String, params: T.any(::Stripe::Checkout::SessionApproveParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def self.approve(session, params = {}, opts = {}); end

      # Creates a Checkout Session object.
      #
      # Validate requests on your server and protect your application's Session-creation endpoint with access controls and limits on repeated creation. See [Protect your Session-creation endpoint](https://docs.stripe.com/payments/accept-a-payment?payment-ui=elements&api-integration=checkout#protect-session-creation).
      sig {
        params(params: T.any(::Stripe::Checkout::SessionCreateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def self.create(params = {}, opts = {}); end

      # A Checkout Session can be expired when it is in one of these statuses: open
      #
      # After it expires, a customer can't complete a Checkout Session and customers loading the Checkout Session see a message saying the Checkout Session is expired.
      sig {
        params(params: T.any(::Stripe::Checkout::SessionExpireParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def expire(params = {}, opts = {}); end

      # A Checkout Session can be expired when it is in one of these statuses: open
      #
      # After it expires, a customer can't complete a Checkout Session and customers loading the Checkout Session see a message saying the Checkout Session is expired.
      sig {
        params(session: String, params: T.any(::Stripe::Checkout::SessionExpireParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def self.expire(session, params = {}, opts = {}); end

      # Returns a list of Checkout Sessions.
      sig {
        params(params: T.any(::Stripe::Checkout::SessionListParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list(params = {}, opts = {}); end

      # When retrieving a Checkout Session, expanding line_items includes only the first 10 items. Check has_more and use this endpoint to retrieve the remaining items with pagination.
      sig {
        params(params: T.any(::Stripe::Checkout::SessionListLineItemsParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def list_line_items(params = {}, opts = {}); end

      # When retrieving a Checkout Session, expanding line_items includes only the first 10 items. Check has_more and use this endpoint to retrieve the remaining items with pagination.
      sig {
        params(session: String, params: T.any(::Stripe::Checkout::SessionListLineItemsParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::ListObject)
       }
      def self.list_line_items(session, params = {}, opts = {}); end

      # Updates a Checkout Session object.
      #
      # Related guide: [Dynamically update a Checkout Session](https://docs.stripe.com/payments/checkout/dynamic-updates)
      sig {
        params(session: String, params: T.any(::Stripe::Checkout::SessionUpdateParams, T::Hash[T.untyped, T.untyped]), opts: T.untyped).returns(::Stripe::Checkout::Session)
       }
      def self.update(session, params = {}, opts = {}); end
    end
  end
end