# File generated from our OpenAPI spec
# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)
require "bigdecimal"
module Stripe
  class CodegennedExampleTest < Test::Unit::TestCase
    should "Test account links post" do
      account_link = Stripe::AccountLink.create({
        account: "acct_xxxxxxxxxxxxx",
        refresh_url: "https://example.com/reauth",
        return_url: "https://example.com/return",
        type: "account_onboarding",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/account_links"
    end
    should "Test account links post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/account_links").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account_link = client.v1.account_links.create({
        account: "acct_xxxxxxxxxxxxx",
        refresh_url: "https://example.com/reauth",
        return_url: "https://example.com/return",
        type: "account_onboarding",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/account_links"
    end
    should "Test accounts capabilities get" do
      capabilities = Stripe::Account.list_capabilities("acct_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities"
    end
    should "Test accounts capabilities get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      capabilities = client.v1.accounts.capabilities.list("acct_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities"
    end
    should "Test accounts capabilities get 2" do
      capability = Stripe::Account.retrieve_capability("acct_xxxxxxxxxxxxx", "card_payments")
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
    end
    should "Test accounts capabilities get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      capability = client.v1.accounts.capabilities.retrieve("acct_xxxxxxxxxxxxx", "card_payments")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
    end
    should "Test accounts capabilities post" do
      capability = Stripe::Account.update_capability(
        "acct_xxxxxxxxxxxxx",
        "card_payments",
        { requested: true }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
    end
    should "Test accounts capabilities post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      capability = client.v1.accounts.capabilities.update(
        "acct_xxxxxxxxxxxxx",
        "card_payments",
        { requested: true }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/capabilities/card_payments"
    end
    should "Test accounts delete" do
      deleted = Stripe::Account.delete("acct_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.accounts.delete("acct_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts delete" do
      deleted = Stripe::Account.delete_external_account("acct_xxxxxxxxxxxxx", "ba_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.accounts.external_accounts.delete(
        "acct_xxxxxxxxxxxxx",
        "ba_xxxxxxxxxxxxx"
      )
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts delete 2" do
      deleted = Stripe::Account.delete_external_account("acct_xxxxxxxxxxxxx", "card_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts delete 2 (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.accounts.external_accounts.delete(
        "acct_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx"
      )
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts get" do
      external_accounts = Stripe::Account.list_external_accounts("acct_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?limit=3"
    end
    should "Test accounts external accounts get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.list("acct_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?limit=3"
    end
    should "Test accounts external accounts get 2" do
      external_accounts = Stripe::Account.list_external_accounts(
        "acct_xxxxxxxxxxxxx",
        {
          object: "bank_account",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=bank_account&limit=3"
    end
    should "Test accounts external accounts get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=bank_account&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.list(
        "acct_xxxxxxxxxxxxx",
        {
          object: "bank_account",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=bank_account&limit=3"
    end
    should "Test accounts external accounts get 3" do
      external_accounts = Stripe::Account.list_external_accounts(
        "acct_xxxxxxxxxxxxx",
        {
          object: "card",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=card&limit=3"
    end
    should "Test accounts external accounts get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=card&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.list(
        "acct_xxxxxxxxxxxxx",
        {
          object: "card",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts?object=card&limit=3"
    end
    should "Test accounts external accounts post" do
      external_account = Stripe::Account.create_external_account(
        "acct_xxxxxxxxxxxxx",
        { external_account: "btok_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
    end
    should "Test accounts external accounts post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.create(
        "acct_xxxxxxxxxxxxx",
        { external_account: "btok_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
    end
    should "Test accounts external accounts post 2" do
      external_account = Stripe::Account.create_external_account(
        "acct_xxxxxxxxxxxxx",
        { external_account: "tok_xxxx_debit" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
    end
    should "Test accounts external accounts post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.create(
        "acct_xxxxxxxxxxxxx",
        { external_account: "tok_xxxx_debit" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts"
    end
    should "Test accounts external accounts post 3" do
      external_account = Stripe::Account.update_external_account(
        "acct_xxxxxxxxxxxxx",
        "ba_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.update(
        "acct_xxxxxxxxxxxxx",
        "ba_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/ba_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts post 4" do
      external_account = Stripe::Account.update_external_account(
        "acct_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
    end
    should "Test accounts external accounts post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.accounts.external_accounts.update(
        "acct_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/external_accounts/card_xxxxxxxxxxxxx"
    end
    should "Test accounts get" do
      accounts = Stripe::Account.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/accounts?limit=3"
    end
    should "Test accounts get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      accounts = client.v1.accounts.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts?limit=3"
    end
    should "Test accounts get 2" do
      account = Stripe::Account.retrieve("acct_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.accounts.retrieve("acct_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts persons get" do
      persons = Stripe::Account.persons("acct_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/persons?limit=3"
    end
    should "Test accounts persons get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      persons = client.v1.accounts.persons.list("acct_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons?limit=3"
    end
    should "Test accounts persons get 2" do
      person = Stripe::Account.retrieve_person("acct_xxxxxxxxxxxxx", "person_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
    end
    should "Test accounts persons get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      person = client.v1.accounts.persons.retrieve("acct_xxxxxxxxxxxxx", "person_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
    end
    should "Test accounts persons post 2" do
      person = Stripe::Account.update_person(
        "acct_xxxxxxxxxxxxx",
        "person_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
    end
    should "Test accounts persons post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      person = client.v1.accounts.persons.update(
        "acct_xxxxxxxxxxxxx",
        "person_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/persons/person_xxxxxxxxxxxxx"
    end
    should "Test accounts post" do
      account = Stripe::Account.create({
        type: "custom",
        country: "US",
        email: "jenny.rosen@example.com",
        capabilities: {
          card_payments: { requested: true },
          transfers: { requested: true },
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/accounts"
    end
    should "Test accounts post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.accounts.create({
        type: "custom",
        country: "US",
        email: "jenny.rosen@example.com",
        capabilities: {
          card_payments: { requested: true },
          transfers: { requested: true },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts"
    end
    should "Test accounts post 2" do
      account = Stripe::Account.update("acct_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.accounts.update("acct_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx"
    end
    should "Test accounts reject post" do
      account = Stripe::Account.reject("acct_xxxxxxxxxxxxx", { reason: "fraud_other" })
      assert_requested :post, "#{Stripe.api_base}/v1/accounts/acct_xxxxxxxxxxxxx/reject"
    end
    should "Test accounts reject post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/reject"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.accounts.reject("acct_xxxxxxxxxxxxx", { reason: "fraud_other" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/accounts/acct_xxxxxxxxxxxxx/reject"
    end
    should "Test application fees get" do
      application_fees = Stripe::ApplicationFee.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/application_fees?limit=3"
    end
    should "Test application fees get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/application_fees?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      application_fees = client.v1.application_fees.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/application_fees?limit=3"
    end
    should "Test application fees get 2" do
      application_fee = Stripe::ApplicationFee.retrieve("fee_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/application_fees/fee_xxxxxxxxxxxxx"
    end
    should "Test application fees get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      application_fee = client.v1.application_fees.retrieve("fee_xxxxxxxxxxxxx")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx"
    end
    should "Test application fees refunds get" do
      application_fee_refunds = Stripe::ApplicationFee.list_refunds("fee_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get,  "#{Stripe.api_base}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds?limit=3"
    end
    should "Test application fees refunds get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      application_fee_refunds = client.v1.application_fees.refunds.list(
        "fee_xxxxxxxxxxxxx",
        { limit: 3 }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds?limit=3"
    end
    should "Test application fees refunds get 2" do
      application_fee_refund = Stripe::ApplicationFee.retrieve_refund(
        "fee_xxxxxxxxxxxxx",
        "fr_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe.api_base}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
    end
    should "Test application fees refunds get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      application_fee_refund = client.v1.application_fees.refunds.retrieve(
        "fee_xxxxxxxxxxxxx",
        "fr_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
    end
    should "Test application fees refunds post 2" do
      application_fee_refund = Stripe::ApplicationFee.update_refund(
        "fee_xxxxxxxxxxxxx",
        "fr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
    end
    should "Test application fees refunds post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      application_fee_refund = client.v1.application_fees.refunds.update(
        "fee_xxxxxxxxxxxxx",
        "fr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/application_fees/fee_xxxxxxxxxxxxx/refunds/fr_xxxxxxxxxxxxx"
    end
    should "Test apps secrets delete post" do
      secret = Stripe::Apps::Secret.delete_where({
        name: "my-api-key",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/apps/secrets/delete"
    end
    should "Test apps secrets delete post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets/delete").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      secret = client.v1.apps.secrets.delete_where({
        name: "my-api-key",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets/delete"
    end
    should "Test apps secrets find get" do
      secret = Stripe::Apps::Secret.find({
        name: "sec_123",
        scope: { type: "account" },
      })
      assert_requested :get, "#{Stripe.api_base}/v1/apps/secrets/find?name=sec_123&scope[type]=account"
    end
    should "Test apps secrets find get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets/find?name=sec_123&scope[type]=account"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      secret = client.v1.apps.secrets.find({
        name: "sec_123",
        scope: { type: "account" },
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets/find?name=sec_123&scope[type]=account"
    end
    should "Test apps secrets get" do
      secrets = Stripe::Apps::Secret.list({
        scope: { type: "account" },
        limit: 2,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/apps/secrets?scope[type]=account&limit=2"
    end
    should "Test apps secrets get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets?scope[type]=account&limit=2"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      secrets = client.v1.apps.secrets.list({
        scope: { type: "account" },
        limit: 2,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets?scope[type]=account&limit=2"
    end
    should "Test apps secrets get 2" do
      secrets = Stripe::Apps::Secret.list({
        scope: { type: "account" },
        limit: 2,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/apps/secrets?scope[type]=account&limit=2"
    end
    should "Test apps secrets get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets?scope[type]=account&limit=2"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      secrets = client.v1.apps.secrets.list({
        scope: { type: "account" },
        limit: 2,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets?scope[type]=account&limit=2"
    end
    should "Test apps secrets post" do
      secret = Stripe::Apps::Secret.create({
        name: "sec_123",
        payload: "very secret string",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/apps/secrets"
    end
    should "Test apps secrets post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      secret = client.v1.apps.secrets.create({
        name: "sec_123",
        payload: "very secret string",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets"
    end
    should "Test apps secrets post 2" do
      secret = Stripe::Apps::Secret.create({
        name: "my-api-key",
        payload: "secret_key_xxxxxx",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/apps/secrets"
    end
    should "Test apps secrets post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      secret = client.v1.apps.secrets.create({
        name: "my-api-key",
        payload: "secret_key_xxxxxx",
        scope: { type: "account" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/apps/secrets"
    end
    should "Test balance transactions get" do
      balance_transactions = Stripe::BalanceTransaction.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/balance_transactions?limit=3"
    end
    should "Test balance transactions get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/balance_transactions?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      balance_transactions = client.v1.balance_transactions.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/balance_transactions?limit=3"
    end
    should "Test balance transactions get 2" do
      balance_transaction = Stripe::BalanceTransaction.retrieve("txn_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/balance_transactions/txn_xxxxxxxxxxxxx"
    end
    should "Test balance transactions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/balance_transactions/txn_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      balance_transaction = client.v1.balance_transactions.retrieve("txn_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/balance_transactions/txn_xxxxxxxxxxxxx"
    end
    should "Test billing portal configurations get" do
      configurations = Stripe::BillingPortal::Configuration.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/billing_portal/configurations?limit=3"
    end
    should "Test billing portal configurations get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configurations = client.v1.billing_portal.configurations.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations?limit=3"
    end
    should "Test billing portal configurations get 2" do
      configuration = Stripe::BillingPortal::Configuration.retrieve("bpc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
    end
    should "Test billing portal configurations get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.billing_portal.configurations.retrieve("bpc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
    end
    should "Test billing portal configurations post" do
      configuration = Stripe::BillingPortal::Configuration.create({
        features: {
          customer_update: {
            allowed_updates: %w[email tax_id],
            enabled: true,
          },
          invoice_history: { enabled: true },
        },
        business_profile: {
          privacy_policy_url: "https://example.com/privacy",
          terms_of_service_url: "https://example.com/terms",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/billing_portal/configurations"
    end
    should "Test billing portal configurations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.billing_portal.configurations.create({
        features: {
          customer_update: {
            allowed_updates: %w[email tax_id],
            enabled: true,
          },
          invoice_history: { enabled: true },
        },
        business_profile: {
          privacy_policy_url: "https://example.com/privacy",
          terms_of_service_url: "https://example.com/terms",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations"
    end
    should "Test billing portal configurations post 2" do
      configuration = Stripe::BillingPortal::Configuration.update(
        "bpc_xxxxxxxxxxxxx",
        {
          business_profile: {
            privacy_policy_url: "https://example.com/privacy",
            terms_of_service_url: "https://example.com/terms",
          },
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
    end
    should "Test billing portal configurations post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.billing_portal.configurations.update(
        "bpc_xxxxxxxxxxxxx",
        {
          business_profile: {
            privacy_policy_url: "https://example.com/privacy",
            terms_of_service_url: "https://example.com/terms",
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/configurations/bpc_xxxxxxxxxxxxx"
    end
    should "Test billing portal sessions post" do
      session = Stripe::BillingPortal::Session.create({
        customer: "cus_xxxxxxxxxxxxx",
        return_url: "https://example.com/account",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/billing_portal/sessions"
    end
    should "Test billing portal sessions post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/sessions").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.billing_portal.sessions.create({
        customer: "cus_xxxxxxxxxxxxx",
        return_url: "https://example.com/account",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/billing_portal/sessions"
    end
    should "Test charges capture post" do
      charge = Stripe::Charge.capture("ch_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/charges/ch_xxxxxxxxxxxxx/capture"
    end
    should "Test charges capture post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx/capture"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      charge = client.v1.charges.capture("ch_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx/capture"
    end
    should "Test charges get" do
      charges = Stripe::Charge.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/charges?limit=3"
    end
    should "Test charges get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      charges = client.v1.charges.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/charges?limit=3"
    end
    should "Test charges get 2" do
      charge = Stripe::Charge.retrieve("ch_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/charges/ch_xxxxxxxxxxxxx"
    end
    should "Test charges get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      charge = client.v1.charges.retrieve("ch_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx"
    end
    should "Test charges post" do
      charge = Stripe::Charge.create({
        amount: 2000,
        currency: "usd",
        source: "tok_xxxx",
        description: "My First Test Charge (created for API docs at https://www.stripe.com/docs/api)",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/charges"
    end
    should "Test charges post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      charge = client.v1.charges.create({
        amount: 2000,
        currency: "usd",
        source: "tok_xxxx",
        description: "My First Test Charge (created for API docs at https://www.stripe.com/docs/api)",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/charges"
    end
    should "Test charges post 2" do
      charge = Stripe::Charge.update("ch_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/charges/ch_xxxxxxxxxxxxx"
    end
    should "Test charges post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      charge = client.v1.charges.update("ch_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/charges/ch_xxxxxxxxxxxxx"
    end
    should "Test charges search get" do
      charges = Stripe::Charge.search({ query: "amount>999 AND metadata['order_id']:'6735'" })
      assert_requested :get, "#{Stripe.api_base}/v1/charges/search?query=amount%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test charges search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/charges/search?query=amount%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      charges = client.v1.charges.search({ query: "amount>999 AND metadata['order_id']:'6735'" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/charges/search?query=amount%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test checkout sessions expire post" do
      session = Stripe::Checkout::Session.expire("sess_xyz")
      assert_requested :post, "#{Stripe.api_base}/v1/checkout/sessions/sess_xyz/expire"
    end
    should "Test checkout sessions expire post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/sess_xyz/expire"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.checkout.sessions.expire("sess_xyz")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/sess_xyz/expire"
    end
    should "Test checkout sessions expire post 2" do
      session = Stripe::Checkout::Session.expire("cs_test_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx/expire"
    end
    should "Test checkout sessions expire post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx/expire"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.checkout.sessions.expire("cs_test_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx/expire"
    end
    should "Test checkout sessions get" do
      sessions = Stripe::Checkout::Session.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/checkout/sessions?limit=3"
    end
    should "Test checkout sessions get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      sessions = client.v1.checkout.sessions.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions?limit=3"
    end
    should "Test checkout sessions get 2" do
      session = Stripe::Checkout::Session.retrieve("cs_test_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx"
    end
    should "Test checkout sessions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.checkout.sessions.retrieve("cs_test_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/cs_test_xxxxxxxxxxxxx"
    end
    should "Test checkout sessions line items get" do
      line_items = Stripe::Checkout::Session.list_line_items("sess_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/checkout/sessions/sess_xyz/line_items"
    end
    should "Test checkout sessions line items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/sess_xyz/line_items"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      line_items = client.v1.checkout.sessions.line_items.list("sess_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions/sess_xyz/line_items"
    end
    should "Test checkout sessions post" do
      session = Stripe::Checkout::Session.create({
        success_url: "https://example.com/success",
        cancel_url: "https://example.com/cancel",
        mode: "payment",
        shipping_options: [
          { shipping_rate: "shr_standard" },
          {
            shipping_rate_data: {
              display_name: "Standard",
              delivery_estimate: {
                minimum: {
                  unit: "day",
                  value: 5,
                },
                maximum: {
                  unit: "day",
                  value: 7,
                },
              },
            },
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/checkout/sessions"
    end
    should "Test checkout sessions post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.checkout.sessions.create({
        success_url: "https://example.com/success",
        cancel_url: "https://example.com/cancel",
        mode: "payment",
        shipping_options: [
          { shipping_rate: "shr_standard" },
          {
            shipping_rate_data: {
              display_name: "Standard",
              delivery_estimate: {
                minimum: {
                  unit: "day",
                  value: 5,
                },
                maximum: {
                  unit: "day",
                  value: 7,
                },
              },
            },
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions"
    end
    should "Test checkout sessions post 2" do
      session = Stripe::Checkout::Session.create({
        success_url: "https://example.com/success",
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 2,
          },
        ],
        mode: "payment",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/checkout/sessions"
    end
    should "Test checkout sessions post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.checkout.sessions.create({
        success_url: "https://example.com/success",
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 2,
          },
        ],
        mode: "payment",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/checkout/sessions"
    end
    should "Test core events get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events/ll_123").to_return(
        body: '{"object":"v2.core.event","changes":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"context":"context","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reason":{"request":{"client":{"api_key":{"id":"obj_123"},"dashboard_user":{"email":"email","ip_address":"ip_address","machine_identifier":"machine_identifier"},"stripe_action":{},"type":"api_key"},"id":"obj_123","idempotency_key":"idempotency_key"},"type":"request"},"snapshot_event":"snapshot_event","type":"type"}'
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event = client.v2.core.events.retrieve("ll_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events/ll_123"
    end
    should "Test country specs get" do
      country_specs = Stripe::CountrySpec.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/country_specs?limit=3"
    end
    should "Test country specs get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/country_specs?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      country_specs = client.v1.country_specs.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/country_specs?limit=3"
    end
    should "Test country specs get 2" do
      country_spec = Stripe::CountrySpec.retrieve("US")
      assert_requested :get, "#{Stripe.api_base}/v1/country_specs/US"
    end
    should "Test country specs get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/country_specs/US").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      country_spec = client.v1.country_specs.retrieve("US")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/country_specs/US"
    end
    should "Test coupons delete" do
      deleted = Stripe::Coupon.delete("Z4OV52SU")
      assert_requested :delete, "#{Stripe.api_base}/v1/coupons/Z4OV52SU"
    end
    should "Test coupons delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.coupons.delete("Z4OV52SU")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU"
    end
    should "Test coupons get" do
      coupons = Stripe::Coupon.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/coupons?limit=3"
    end
    should "Test coupons get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/coupons?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      coupons = client.v1.coupons.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/coupons?limit=3"
    end
    should "Test coupons get 2" do
      coupon = Stripe::Coupon.retrieve("Z4OV52SU")
      assert_requested :get, "#{Stripe.api_base}/v1/coupons/Z4OV52SU"
    end
    should "Test coupons get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      coupon = client.v1.coupons.retrieve("Z4OV52SU")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU"
    end
    should "Test coupons post" do
      coupon = Stripe::Coupon.create({
        percent_off: 25.5,
        duration: "once",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/coupons"
    end
    should "Test coupons post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      coupon = client.v1.coupons.create({
        percent_off: 25.5,
        duration: "once",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons"
    end
    should "Test coupons post 2" do
      coupon = Stripe::Coupon.update("Z4OV52SU", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/coupons/Z4OV52SU"
    end
    should "Test coupons post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      coupon = client.v1.coupons.update("Z4OV52SU", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/coupons/Z4OV52SU"
    end
    should "Test credit notes get" do
      credit_notes = Stripe::CreditNote.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/credit_notes?limit=3"
    end
    should "Test credit notes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      credit_notes = client.v1.credit_notes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes?limit=3"
    end
    should "Test credit notes post" do
      credit_note = Stripe::CreditNote.create({
        invoice: "in_xxxxxxxxxxxxx",
        lines: [
          {
            type: "invoice_line_item",
            invoice_line_item: "il_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/credit_notes"
    end
    should "Test credit notes post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      credit_note = client.v1.credit_notes.create({
        invoice: "in_xxxxxxxxxxxxx",
        lines: [
          {
            type: "invoice_line_item",
            invoice_line_item: "il_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes"
    end
    should "Test credit notes void post" do
      credit_note = Stripe::CreditNote.void_credit_note("cn_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/credit_notes/cn_xxxxxxxxxxxxx/void"
    end
    should "Test credit notes void post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes/cn_xxxxxxxxxxxxx/void"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      credit_note = client.v1.credit_notes.void_credit_note("cn_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/credit_notes/cn_xxxxxxxxxxxxx/void"
    end
    should "Test customer sessions post" do
      customer_session = Stripe::CustomerSession.create({
        customer: "cus_123",
        components: { buy_button: { enabled: true } },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/customer_sessions"
    end
    should "Test customer sessions post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/customer_sessions").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_session = client.v1.customer_sessions.create({
        customer: "cus_123",
        components: { buy_button: { enabled: true } },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customer_sessions"
    end
    should "Test customers balance transactions get" do
      customer_balance_transactions = Stripe::Customer.list_balance_transactions(
        "cus_xxxxxxxxxxxxx",
        { limit: 3 }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions?limit=3"
    end
    should "Test customers balance transactions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_balance_transactions = client.v1.customers.balance_transactions.list(
        "cus_xxxxxxxxxxxxx",
        { limit: 3 }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions?limit=3"
    end
    should "Test customers balance transactions get 2" do
      customer_balance_transaction = Stripe::Customer.retrieve_balance_transaction(
        "cus_xxxxxxxxxxxxx",
        "cbtxn_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
    end
    should "Test customers balance transactions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_balance_transaction = client.v1.customers.balance_transactions.retrieve(
        "cus_xxxxxxxxxxxxx",
        "cbtxn_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
    end
    should "Test customers balance transactions post 2" do
      customer_balance_transaction = Stripe::Customer.update_balance_transaction(
        "cus_xxxxxxxxxxxxx",
        "cbtxn_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
    end
    should "Test customers balance transactions post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_balance_transaction = client.v1.customers.balance_transactions.update(
        "cus_xxxxxxxxxxxxx",
        "cbtxn_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/balance_transactions/cbtxn_xxxxxxxxxxxxx"
    end
    should "Test customers cash balance get" do
      cash_balance = Stripe::Customer.retrieve_cash_balance("cus_123")
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_123/cash_balance"
    end
    should "Test customers cash balance get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      cash_balance = client.v1.customers.cash_balance.retrieve("cus_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance"
    end
    should "Test customers cash balance post" do
      cash_balance = Stripe::Customer.update_cash_balance(
        "cus_123",
        { settings: { reconciliation_mode: "manual" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_123/cash_balance"
    end
    should "Test customers cash balance post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      cash_balance = client.v1.customers.cash_balance.update(
        "cus_123",
        { settings: { reconciliation_mode: "manual" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance"
    end
    should "Test customers cash balance transactions get" do
      customer_cash_balance_transactions = Stripe::Customer.list_cash_balance_transactions(
        "cus_123",
        { limit: 3 }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_123/cash_balance_transactions?limit=3"
    end
    should "Test customers cash balance transactions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance_transactions?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_cash_balance_transactions = client.v1.customers.cash_balance_transactions.list(
        "cus_123",
        { limit: 3 }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/cash_balance_transactions?limit=3"
    end
    should "Test customers delete" do
      deleted = Stripe::Customer.delete("cus_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.customers.delete("cus_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers funding instructions post" do
      funding_instructions = Stripe::Customer.create_funding_instructions(
        "cus_123",
        {
          bank_transfer: {
            requested_address_types: ["zengin"],
            type: "jp_bank_transfer",
          },
          currency: "usd",
          funding_type: "bank_transfer",
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_123/funding_instructions"
    end
    should "Test customers funding instructions post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/funding_instructions"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      funding_instructions = client.v1.customers.funding_instructions.create(
        "cus_123",
        {
          bank_transfer: {
            requested_address_types: ["zengin"],
            type: "jp_bank_transfer",
          },
          currency: "usd",
          funding_type: "bank_transfer",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/funding_instructions"
    end
    should "Test customers get" do
      customers = Stripe::Customer.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/customers?limit=3"
    end
    should "Test customers get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/customers?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customers = client.v1.customers.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers?limit=3"
    end
    should "Test customers get 2" do
      customers = Stripe::Customer.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/customers?limit=3"
    end
    should "Test customers get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/customers?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customers = client.v1.customers.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers?limit=3"
    end
    should "Test customers get 3" do
      customer = Stripe::Customer.retrieve("cus_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers get 3 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      customer = client.v1.customers.retrieve("cus_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers payment methods get" do
      payment_methods = Stripe::Customer.list_payment_methods("cus_xyz", { type: "card" })
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xyz/payment_methods?type=card"
    end
    should "Test customers payment methods get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xyz/payment_methods?type=card"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_methods = client.v1.customers.payment_methods.list("cus_xyz", { type: "card" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xyz/payment_methods?type=card"
    end
    should "Test customers payment methods get 2" do
      payment_methods = Stripe::Customer.list_payment_methods("cus_xxxxxxxxxxxxx", { type: "card" })
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/payment_methods?type=card"
    end
    should "Test customers payment methods get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/payment_methods?type=card"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_methods = client.v1.customers.payment_methods.list(
        "cus_xxxxxxxxxxxxx",
        { type: "card" }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/payment_methods?type=card"
    end
    should "Test customers post" do
      customer = Stripe::Customer.create({
        description: "My First Test Customer (created for API docs at https://www.stripe.com/docs/api)",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/customers"
    end
    should "Test customers post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/customers").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer = client.v1.customers.create({
        description: "My First Test Customer (created for API docs at https://www.stripe.com/docs/api)",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers"
    end
    should "Test customers post 2" do
      customer = Stripe::Customer.update("cus_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      customer = client.v1.customers.update("cus_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx"
    end
    should "Test customers search get" do
      customers = Stripe::Customer.search({
        query: "name:'fakename' AND metadata['foo']:'bar'",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
    end
    should "Test customers search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customers = client.v1.customers.search({
        query: "name:'fakename' AND metadata['foo']:'bar'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
    end
    should "Test customers search get 2" do
      customers = Stripe::Customer.search({
        query: "name:'fakename' AND metadata['foo']:'bar'",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
    end
    should "Test customers search get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customers = client.v1.customers.search({
        query: "name:'fakename' AND metadata['foo']:'bar'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/search?query=name%3A%27fakename%27%20AND%20metadata%5B%27foo%27%5D%3A%27bar%27"
    end
    should "Test customers sources delete" do
      payment_source = Stripe::Customer.delete_source("cus_xxxxxxxxxxxxx", "ba_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.sources.detach("cus_xxxxxxxxxxxxx", "ba_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources delete 2" do
      payment_source = Stripe::Customer.delete_source("cus_xxxxxxxxxxxxx", "card_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers sources delete 2 (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.sources.detach("cus_xxxxxxxxxxxxx", "card_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers sources get" do
      payment_sources = Stripe::Customer.list_sources(
        "cus_xxxxxxxxxxxxx",
        {
          object: "bank_account",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=bank_account&limit=3"
    end
    should "Test customers sources get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=bank_account&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.list(
        "cus_xxxxxxxxxxxxx",
        {
          object: "bank_account",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=bank_account&limit=3"
    end
    should "Test customers sources get 2" do
      payment_sources = Stripe::Customer.list_sources(
        "cus_xxxxxxxxxxxxx",
        {
          object: "card",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=card&limit=3"
    end
    should "Test customers sources get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=card&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.list(
        "cus_xxxxxxxxxxxxx",
        {
          object: "card",
          limit: 3,
        }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources?object=card&limit=3"
    end
    should "Test customers sources get 3" do
      payment_source = Stripe::Customer.retrieve_source("cus_xxxxxxxxxxxxx", "ba_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.retrieve("cus_xxxxxxxxxxxxx", "ba_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources get 4" do
      payment_source = Stripe::Customer.retrieve_source("cus_xxxxxxxxxxxxx", "card_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers sources get 4 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.retrieve(
        "cus_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers sources post" do
      payment_source = Stripe::Customer.update_source("cus_123", "card_123", { name: "Kamil" })
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_123/sources/card_123"
    end
    should "Test customers sources post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/sources/card_123"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.update("cus_123", "card_123", { name: "Kamil" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_123/sources/card_123"
    end
    should "Test customers sources post 2" do
      payment_source = Stripe::Customer.create_source(
        "cus_xxxxxxxxxxxxx",
        { source: "btok_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources"
    end
    should "Test customers sources post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.create(
        "cus_xxxxxxxxxxxxx",
        { source: "btok_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources"
    end
    should "Test customers sources post 3" do
      payment_source = Stripe::Customer.create_source("cus_xxxxxxxxxxxxx", { source: "tok_xxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources"
    end
    should "Test customers sources post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.create("cus_xxxxxxxxxxxxx", { source: "tok_xxxx" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources"
    end
    should "Test customers sources post 4" do
      payment_source = Stripe::Customer.update_source(
        "cus_xxxxxxxxxxxxx",
        "ba_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.update(
        "cus_xxxxxxxxxxxxx",
        "ba_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/ba_xxxxxxxxxxxxx"
    end
    should "Test customers sources post 5" do
      payment_source = Stripe::Customer.update_source(
        "cus_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx",
        { name: "Jenny Rosen" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers sources post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      result = client.v1.customers.payment_sources.update(
        "cus_xxxxxxxxxxxxx",
        "card_xxxxxxxxxxxxx",
        { name: "Jenny Rosen" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/sources/card_xxxxxxxxxxxxx"
    end
    should "Test customers tax ids delete" do
      deleted = Stripe::Customer.delete_tax_id("cus_xxxxxxxxxxxxx", "txi_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
    end
    should "Test customers tax ids delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.customers.tax_ids.delete("cus_xxxxxxxxxxxxx", "txi_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
    end
    should "Test customers tax ids get" do
      tax_ids = Stripe::Customer.list_tax_ids("cus_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids?limit=3"
    end
    should "Test customers tax ids get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_ids = client.v1.customers.tax_ids.list("cus_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids?limit=3"
    end
    should "Test customers tax ids get 2" do
      tax_id = Stripe::Customer.retrieve_tax_id("cus_xxxxxxxxxxxxx", "txi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
    end
    should "Test customers tax ids get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_id = client.v1.customers.tax_ids.retrieve("cus_xxxxxxxxxxxxx", "txi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/customers/cus_xxxxxxxxxxxxx/tax_ids/txi_xxxxxxxxxxxxx"
    end
    should "Test disputes close post" do
      dispute = Stripe::Dispute.close("dp_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/disputes/dp_xxxxxxxxxxxxx/close"
    end
    should "Test disputes close post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx/close"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.disputes.close("dp_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx/close"
    end
    should "Test disputes get" do
      disputes = Stripe::Dispute.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/disputes?limit=3"
    end
    should "Test disputes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/disputes?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      disputes = client.v1.disputes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/disputes?limit=3"
    end
    should "Test disputes get 2" do
      dispute = Stripe::Dispute.retrieve("dp_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/disputes/dp_xxxxxxxxxxxxx"
    end
    should "Test disputes get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.disputes.retrieve("dp_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx"
    end
    should "Test disputes post" do
      dispute = Stripe::Dispute.update("dp_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/disputes/dp_xxxxxxxxxxxxx"
    end
    should "Test disputes post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.disputes.update("dp_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/disputes/dp_xxxxxxxxxxxxx"
    end
    should "Test events get" do
      events = Stripe::Event.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/events?limit=3"
    end
    should "Test events get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/events?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      events = client.v1.events.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/events?limit=3"
    end
    should "Test events get 2" do
      event = Stripe::Event.retrieve("evt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/events/evt_xxxxxxxxxxxxx"
    end
    should "Test events get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/events/evt_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event = client.v1.events.retrieve("evt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/events/evt_xxxxxxxxxxxxx"
    end
    should "Test file links get" do
      file_links = Stripe::FileLink.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/file_links?limit=3"
    end
    should "Test file links get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/file_links?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      file_links = client.v1.file_links.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/file_links?limit=3"
    end
    should "Test file links get 2" do
      file_link = Stripe::FileLink.retrieve("link_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/file_links/link_xxxxxxxxxxxxx"
    end
    should "Test file links get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/file_links/link_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      file_link = client.v1.file_links.retrieve("link_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/file_links/link_xxxxxxxxxxxxx"
    end
    should "Test file links post" do
      file_link = Stripe::FileLink.create({ file: "file_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/file_links"
    end
    should "Test file links post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/file_links").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      file_link = client.v1.file_links.create({ file: "file_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/file_links"
    end
    should "Test file links post 2" do
      file_link = Stripe::FileLink.update("link_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/file_links/link_xxxxxxxxxxxxx"
    end
    should "Test file links post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/file_links/link_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      file_link = client.v1.file_links.update("link_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/file_links/link_xxxxxxxxxxxxx"
    end
    should "Test files get" do
      files = Stripe::File.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/files?limit=3"
    end
    should "Test files get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/files?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      files = client.v1.files.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/files?limit=3"
    end
    should "Test files get 2" do
      file = Stripe::File.retrieve("file_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/files/file_xxxxxxxxxxxxx"
    end
    should "Test files get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/files/file_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      file = client.v1.files.retrieve("file_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/files/file_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts disconnect post" do
      account = Stripe::FinancialConnections::Account.disconnect("fca_xyz")
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xyz/disconnect"
    end
    should "Test financial connections accounts disconnect post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/disconnect"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.disconnect("fca_xyz")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/disconnect"
    end
    should "Test financial connections accounts disconnect post 2" do
      account = Stripe::FinancialConnections::Account.disconnect("fca_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/disconnect"
    end
    should "Test financial connections accounts disconnect post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/disconnect"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.disconnect("fca_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/disconnect"
    end
    should "Test financial connections accounts get" do
      accounts = Stripe::FinancialConnections::Account.list
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts"
    end
    should "Test financial connections accounts get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      accounts = client.v1.financial_connections.accounts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts"
    end
    should "Test financial connections accounts get 2" do
      account = Stripe::FinancialConnections::Account.retrieve("fca_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xyz"
    end
    should "Test financial connections accounts get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.retrieve("fca_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz"
    end
    should "Test financial connections accounts get 3" do
      accounts = Stripe::FinancialConnections::Account.list({
        account_holder: { customer: "cus_xxxxxxxxxxxxx" },
      })
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts?account_holder[customer]=cus_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts?account_holder[customer]=cus_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      accounts = client.v1.financial_connections.accounts.list({
        account_holder: { customer: "cus_xxxxxxxxxxxxx" },
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts?account_holder[customer]=cus_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts get 4" do
      account = Stripe::FinancialConnections::Account.retrieve("fca_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts get 4 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.retrieve("fca_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts owners get" do
      account_owners = Stripe::FinancialConnections::Account.list_owners(
        "fca_xyz",
        { ownership: "fcaowns_xyz" }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xyz/owners?ownership=fcaowns_xyz"
    end
    should "Test financial connections accounts owners get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/owners?ownership=fcaowns_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account_owners = client.v1.financial_connections.accounts.owners.list(
        "fca_xyz",
        { ownership: "fcaowns_xyz" }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/owners?ownership=fcaowns_xyz"
    end
    should "Test financial connections accounts owners get 2" do
      account_owners = Stripe::FinancialConnections::Account.list_owners(
        "fca_xxxxxxxxxxxxx",
        {
          limit: 3,
          ownership: "fcaowns_xxxxxxxxxxxxx",
        }
      )
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/owners?limit=3&ownership=fcaowns_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts owners get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/owners?limit=3&ownership=fcaowns_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account_owners = client.v1.financial_connections.accounts.owners.list(
        "fca_xxxxxxxxxxxxx",
        {
          limit: 3,
          ownership: "fcaowns_xxxxxxxxxxxxx",
        }
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xxxxxxxxxxxxx/owners?limit=3&ownership=fcaowns_xxxxxxxxxxxxx"
    end
    should "Test financial connections accounts refresh post" do
      account = Stripe::FinancialConnections::Account.refresh_account(
        "fca_xyz",
        { features: ["balance"] }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/accounts/fca_xyz/refresh"
    end
    should "Test financial connections accounts refresh post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/refresh"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.refresh("fca_xyz", { features: ["balance"] })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fca_xyz/refresh"
    end
    should "Test financial connections accounts subscribe post" do
      account = Stripe::FinancialConnections::Account.subscribe(
        "fa_123",
        { features: ["transactions"] }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/accounts/fa_123/subscribe"
    end
    should "Test financial connections accounts subscribe post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fa_123/subscribe"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.subscribe(
        "fa_123",
        { features: ["transactions"] }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fa_123/subscribe"
    end
    should "Test financial connections accounts unsubscribe post" do
      account = Stripe::FinancialConnections::Account.unsubscribe(
        "fa_123",
        { features: ["transactions"] }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/accounts/fa_123/unsubscribe"
    end
    should "Test financial connections accounts unsubscribe post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fa_123/unsubscribe"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v1.financial_connections.accounts.unsubscribe(
        "fa_123",
        { features: ["transactions"] }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/accounts/fa_123/unsubscribe"
    end
    should "Test financial connections sessions get" do
      session = Stripe::FinancialConnections::Session.retrieve("fcsess_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/sessions/fcsess_xyz"
    end
    should "Test financial connections sessions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions/fcsess_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.financial_connections.sessions.retrieve("fcsess_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions/fcsess_xyz"
    end
    should "Test financial connections sessions get 2" do
      session = Stripe::FinancialConnections::Session.retrieve("fcsess_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/sessions/fcsess_xxxxxxxxxxxxx"
    end
    should "Test financial connections sessions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions/fcsess_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.financial_connections.sessions.retrieve("fcsess_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions/fcsess_xxxxxxxxxxxxx"
    end
    should "Test financial connections sessions post" do
      session = Stripe::FinancialConnections::Session.create({
        account_holder: {
          type: "customer",
          customer: "cus_123",
        },
        permissions: ["balances"],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/sessions"
    end
    should "Test financial connections sessions post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.financial_connections.sessions.create({
        account_holder: {
          type: "customer",
          customer: "cus_123",
        },
        permissions: ["balances"],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions"
    end
    should "Test financial connections sessions post 2" do
      session = Stripe::FinancialConnections::Session.create({
        account_holder: {
          type: "customer",
          customer: "cus_xxxxxxxxxxxxx",
        },
        permissions: %w[payment_method balances],
        filters: { country: "US" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/financial_connections/sessions"
    end
    should "Test financial connections sessions post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      session = client.v1.financial_connections.sessions.create({
        account_holder: {
          type: "customer",
          customer: "cus_xxxxxxxxxxxxx",
        },
        permissions: %w[payment_method balances],
        filters: { country: "US" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/sessions"
    end
    should "Test financial connections transactions get" do
      transaction = Stripe::FinancialConnections::Transaction.retrieve("tr_123")
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/transactions/tr_123"
    end
    should "Test financial connections transactions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/transactions/tr_123"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.financial_connections.transactions.retrieve("tr_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/transactions/tr_123"
    end
    should "Test financial connections transactions get 2" do
      transactions = Stripe::FinancialConnections::Transaction.list({ account: "fca_xyz" })
      assert_requested :get, "#{Stripe.api_base}/v1/financial_connections/transactions?account=fca_xyz"
    end
    should "Test financial connections transactions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/transactions?account=fca_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transactions = client.v1.financial_connections.transactions.list({ account: "fca_xyz" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/financial_connections/transactions?account=fca_xyz"
    end
    should "Test identity verification reports get" do
      verification_reports = Stripe::Identity::VerificationReport.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/identity/verification_reports?limit=3"
    end
    should "Test identity verification reports get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_reports?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_reports = client.v1.identity.verification_reports.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_reports?limit=3"
    end
    should "Test identity verification reports get 2" do
      verification_report = Stripe::Identity::VerificationReport.retrieve("vr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/identity/verification_reports/vr_xxxxxxxxxxxxx"
    end
    should "Test identity verification reports get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_reports/vr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_report = client.v1.identity.verification_reports.retrieve("vr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_reports/vr_xxxxxxxxxxxxx"
    end
    should "Test identity verification sessions cancel post" do
      verification_session = Stripe::Identity::VerificationSession.cancel("vs_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/cancel"
    end
    should "Test identity verification sessions cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_session = client.v1.identity.verification_sessions.cancel("vs_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/cancel"
    end
    should "Test identity verification sessions get" do
      verification_sessions = Stripe::Identity::VerificationSession.list({ limit: 3 })
      assert_requested :get,  "#{Stripe.api_base}/v1/identity/verification_sessions?limit=3"
    end
    should "Test identity verification sessions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_sessions = client.v1.identity.verification_sessions.list({ limit: 3 })
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions?limit=3"
    end
    should "Test identity verification sessions get 2" do
      verification_session = Stripe::Identity::VerificationSession.retrieve("vs_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
    end
    should "Test identity verification sessions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_session = client.v1.identity.verification_sessions.retrieve("vs_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
    end
    should "Test identity verification sessions post" do
      verification_session = Stripe::Identity::VerificationSession.create({ type: "document" })
      assert_requested :post, "#{Stripe.api_base}/v1/identity/verification_sessions"
    end
    should "Test identity verification sessions post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_session = client.v1.identity.verification_sessions.create({ type: "document" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions"
    end
    should "Test identity verification sessions post 2" do
      verification_session = Stripe::Identity::VerificationSession.update(
        "vs_xxxxxxxxxxxxx",
        { type: "id_number" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
    end
    should "Test identity verification sessions post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_session = client.v1.identity.verification_sessions.update(
        "vs_xxxxxxxxxxxxx",
        { type: "id_number" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx"
    end
    should "Test identity verification sessions redact post" do
      verification_session = Stripe::Identity::VerificationSession.redact("vs_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/redact"
    end
    should "Test identity verification sessions redact post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/redact"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      verification_session = client.v1.identity.verification_sessions.redact("vs_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/identity/verification_sessions/vs_xxxxxxxxxxxxx/redact"
    end
    should "Test invoiceitems delete" do
      deleted = Stripe::InvoiceItem.delete("ii_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoiceitems delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.invoice_items.delete("ii_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoiceitems get" do
      invoice_items = Stripe::InvoiceItem.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/invoiceitems?limit=3"
    end
    should "Test invoiceitems get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice_items = client.v1.invoice_items.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems?limit=3"
    end
    should "Test invoiceitems get 2" do
      invoice_item = Stripe::InvoiceItem.retrieve("ii_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoiceitems get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice_item = client.v1.invoice_items.retrieve("ii_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoiceitems post" do
      invoice_item = Stripe::InvoiceItem.create({ customer: "cus_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/invoiceitems"
    end
    should "Test invoiceitems post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice_item = client.v1.invoice_items.create({ customer: "cus_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems"
    end
    should "Test invoiceitems post 2" do
      invoice_item = Stripe::InvoiceItem.update("ii_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoiceitems post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice_item = client.v1.invoice_items.update(
        "ii_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoiceitems/ii_xxxxxxxxxxxxx"
    end
    should "Test invoices delete" do
      deleted = Stripe::Invoice.delete("in_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.invoices.delete("in_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices finalize post" do
      invoice = Stripe::Invoice.finalize_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx/finalize"
    end
    should "Test invoices finalize post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/finalize"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.finalize_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/finalize"
    end
    should "Test invoices get" do
      invoices = Stripe::Invoice.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/invoices?limit=3"
    end
    should "Test invoices get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoices = client.v1.invoices.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices?limit=3"
    end
    should "Test invoices get 2" do
      invoice = Stripe::Invoice.retrieve("in_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.retrieve("in_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices get 3" do
      invoice = Stripe::Invoice.retrieve({
        expand: ["customer"],
        id: "in_xxxxxxxxxxxxx",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx?expand[]=customer"
    end
    should "Test invoices get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx?expand[]=customer"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.retrieve("in_xxxxxxxxxxxxx", { expand: ["customer"] })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx?expand[]=customer"
    end
    should "Test invoices mark uncollectible post" do
      invoice = Stripe::Invoice.mark_uncollectible("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx/mark_uncollectible"
    end
    should "Test invoices mark uncollectible post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/mark_uncollectible"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.mark_uncollectible("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/mark_uncollectible"
    end
    should "Test invoices pay post" do
      invoice = Stripe::Invoice.pay("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx/pay"
    end
    should "Test invoices pay post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/pay").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.pay("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/pay"
    end
    should "Test invoices post" do
      invoice = Stripe::Invoice.create({ customer: "cus_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/invoices"
    end
    should "Test invoices post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.create({ customer: "cus_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices"
    end
    should "Test invoices post 2" do
      invoice = Stripe::Invoice.update("in_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.update("in_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx"
    end
    should "Test invoices search get" do
      invoices = Stripe::Invoice.search({ query: "total>999 AND metadata['order_id']:'6735'" })
      assert_requested :get, "#{Stripe.api_base}/v1/invoices/search?query=total%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test invoices search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/search?query=total%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoices = client.v1.invoices.search({ query: "total>999 AND metadata['order_id']:'6735'" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/search?query=total%3E999%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test invoices send post" do
      invoice = Stripe::Invoice.send_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx/send"
    end
    should "Test invoices send post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/send"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.send_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/send"
    end
    should "Test invoices void post" do
      invoice = Stripe::Invoice.void_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/invoices/in_xxxxxxxxxxxxx/void"
    end
    should "Test invoices void post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/void"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      invoice = client.v1.invoices.void_invoice("in_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/invoices/in_xxxxxxxxxxxxx/void"
    end
    should "Test issuing authorizations approve post" do
      authorization = Stripe::Issuing::Authorization.approve("iauth_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/approve"
    end
    should "Test issuing authorizations approve post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/approve"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.issuing.authorizations.approve("iauth_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/approve"
    end
    should "Test issuing authorizations decline post" do
      authorization = Stripe::Issuing::Authorization.decline("iauth_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/decline"
    end
    should "Test issuing authorizations decline post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/decline"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.issuing.authorizations.decline("iauth_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx/decline"
    end
    should "Test issuing authorizations get" do
      authorizations = Stripe::Issuing::Authorization.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/authorizations?limit=3"
    end
    should "Test issuing authorizations get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      authorizations = client.v1.issuing.authorizations.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations?limit=3"
    end
    should "Test issuing authorizations get 2" do
      authorization = Stripe::Issuing::Authorization.retrieve("iauth_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
    end
    should "Test issuing authorizations get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.issuing.authorizations.retrieve("iauth_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
    end
    should "Test issuing authorizations post" do
      authorization = Stripe::Issuing::Authorization.update(
        "iauth_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
    end
    should "Test issuing authorizations post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.issuing.authorizations.update(
        "iauth_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/authorizations/iauth_xxxxxxxxxxxxx"
    end
    should "Test issuing cardholders get" do
      cardholders = Stripe::Issuing::Cardholder.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/cardholders?limit=3"
    end
    should "Test issuing cardholders get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      cardholders = client.v1.issuing.cardholders.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders?limit=3"
    end
    should "Test issuing cardholders get 2" do
      cardholder = Stripe::Issuing::Cardholder.retrieve("ich_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
    end
    should "Test issuing cardholders get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      cardholder = client.v1.issuing.cardholders.retrieve("ich_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
    end
    should "Test issuing cardholders post" do
      cardholder = Stripe::Issuing::Cardholder.create({
        type: "individual",
        name: "Jenny Rosen",
        email: "jenny.rosen@example.com",
        phone_number: "+18888675309",
        billing: {
          address: {
            line1: "1234 Main Street",
            city: "San Francisco",
            state: "CA",
            country: "US",
            postal_code: "94111",
          },
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/cardholders"
    end
    should "Test issuing cardholders post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      cardholder = client.v1.issuing.cardholders.create({
        type: "individual",
        name: "Jenny Rosen",
        email: "jenny.rosen@example.com",
        phone_number: "+18888675309",
        billing: {
          address: {
            line1: "1234 Main Street",
            city: "San Francisco",
            state: "CA",
            country: "US",
            postal_code: "94111",
          },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders"
    end
    should "Test issuing cardholders post 2" do
      cardholder = Stripe::Issuing::Cardholder.update(
        "ich_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
    end
    should "Test issuing cardholders post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      cardholder = client.v1.issuing.cardholders.update(
        "ich_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cardholders/ich_xxxxxxxxxxxxx"
    end
    should "Test issuing cards get" do
      cards = Stripe::Issuing::Card.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/cards?limit=3"
    end
    should "Test issuing cards get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      cards = client.v1.issuing.cards.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards?limit=3"
    end
    should "Test issuing cards get 2" do
      card = Stripe::Issuing::Card.retrieve("ic_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/cards/ic_xxxxxxxxxxxxx"
    end
    should "Test issuing cards get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards/ic_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.issuing.cards.retrieve("ic_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards/ic_xxxxxxxxxxxxx"
    end
    should "Test issuing cards post" do
      card = Stripe::Issuing::Card.create({
        cardholder: "ich_xxxxxxxxxxxxx",
        currency: "usd",
        type: "virtual",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/cards"
    end
    should "Test issuing cards post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.issuing.cards.create({
        cardholder: "ich_xxxxxxxxxxxxx",
        currency: "usd",
        type: "virtual",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards"
    end
    should "Test issuing cards post 2" do
      card = Stripe::Issuing::Card.update("ic_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/cards/ic_xxxxxxxxxxxxx"
    end
    should "Test issuing cards post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards/ic_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.issuing.cards.update("ic_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/cards/ic_xxxxxxxxxxxxx"
    end
    should "Test issuing disputes get" do
      disputes = Stripe::Issuing::Dispute.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/disputes?limit=3"
    end
    should "Test issuing disputes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      disputes = client.v1.issuing.disputes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes?limit=3"
    end
    should "Test issuing disputes get 2" do
      dispute = Stripe::Issuing::Dispute.retrieve("idp_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/disputes/idp_xxxxxxxxxxxxx"
    end
    should "Test issuing disputes get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes/idp_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.issuing.disputes.retrieve("idp_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes/idp_xxxxxxxxxxxxx"
    end
    should "Test issuing disputes post" do
      dispute = Stripe::Issuing::Dispute.create({
        transaction: "ipi_xxxxxxxxxxxxx",
        evidence: {
          reason: "fraudulent",
          fraudulent: { explanation: "Purchase was unrecognized." },
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/disputes"
    end
    should "Test issuing disputes post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.issuing.disputes.create({
        transaction: "ipi_xxxxxxxxxxxxx",
        evidence: {
          reason: "fraudulent",
          fraudulent: { explanation: "Purchase was unrecognized." },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes"
    end
    should "Test issuing disputes submit post" do
      dispute = Stripe::Issuing::Dispute.submit("idp_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/disputes/idp_xxxxxxxxxxxxx/submit"
    end
    should "Test issuing disputes submit post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes/idp_xxxxxxxxxxxxx/submit"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v1.issuing.disputes.submit("idp_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/disputes/idp_xxxxxxxxxxxxx/submit"
    end
    should "Test issuing personalization designs get" do
      personalization_designs = Stripe::Issuing::PersonalizationDesign.list
      assert_requested :get,  "#{Stripe.api_base}/v1/issuing/personalization_designs"
    end
    should "Test issuing personalization designs get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_designs = client.v1.issuing.personalization_designs.list
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs"
    end
    should "Test issuing personalization designs get 2" do
      personalization_design = Stripe::Issuing::PersonalizationDesign.retrieve("pd_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/personalization_designs/pd_xyz"
    end
    should "Test issuing personalization designs get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs/pd_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.issuing.personalization_designs.retrieve("pd_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs/pd_xyz"
    end
    should "Test issuing personalization designs post" do
      personalization_design = Stripe::Issuing::PersonalizationDesign.create({
        physical_bundle: "pb_xyz",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/personalization_designs"
    end
    should "Test issuing personalization designs post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.issuing.personalization_designs.create({
        physical_bundle: "pb_xyz",
      })
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs"
    end
    should "Test issuing personalization designs post 2" do
      personalization_design = Stripe::Issuing::PersonalizationDesign.update("pd_xyz")
      assert_requested :post,  "#{Stripe.api_base}/v1/issuing/personalization_designs/pd_xyz"
    end
    should "Test issuing personalization designs post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs/pd_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.issuing.personalization_designs.update("pd_xyz")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/issuing/personalization_designs/pd_xyz"
    end
    should "Test issuing physical bundles get" do
      physical_bundles = Stripe::Issuing::PhysicalBundle.list
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/physical_bundles"
    end
    should "Test issuing physical bundles get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/physical_bundles").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      physical_bundles = client.v1.issuing.physical_bundles.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/physical_bundles"
    end
    should "Test issuing physical bundles get 2" do
      physical_bundle = Stripe::Issuing::PhysicalBundle.retrieve("pb_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/physical_bundles/pb_xyz"
    end
    should "Test issuing physical bundles get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/physical_bundles/pb_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      physical_bundle = client.v1.issuing.physical_bundles.retrieve("pb_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/physical_bundles/pb_xyz"
    end
    should "Test issuing transactions get" do
      transactions = Stripe::Issuing::Transaction.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/transactions?limit=3"
    end
    should "Test issuing transactions get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transactions = client.v1.issuing.transactions.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions?limit=3"
    end
    should "Test issuing transactions get 2" do
      transaction = Stripe::Issuing::Transaction.retrieve("ipi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
    end
    should "Test issuing transactions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.issuing.transactions.retrieve("ipi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
    end
    should "Test issuing transactions post" do
      transaction = Stripe::Issuing::Transaction.update(
        "ipi_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
    end
    should "Test issuing transactions post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.issuing.transactions.update(
        "ipi_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/issuing/transactions/ipi_xxxxxxxxxxxxx"
    end
    should "Test mandates get" do
      mandate = Stripe::Mandate.retrieve("mandate_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/mandates/mandate_xxxxxxxxxxxxx"
    end
    should "Test mandates get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/mandates/mandate_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      mandate = client.v1.mandates.retrieve("mandate_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/mandates/mandate_xxxxxxxxxxxxx"
    end
    should "Test payment intents apply customer balance post" do
      payment_intent = Stripe::PaymentIntent.apply_customer_balance("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/apply_customer_balance"
    end
    should "Test payment intents apply customer balance post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/apply_customer_balance"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.apply_customer_balance("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/apply_customer_balance"
    end
    should "Test payment intents cancel post" do
      payment_intent = Stripe::PaymentIntent.cancel("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/cancel"
    end
    should "Test payment intents cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.cancel("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/cancel"
    end
    should "Test payment intents capture post" do
      payment_intent = Stripe::PaymentIntent.capture("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/capture"
    end
    should "Test payment intents capture post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/capture"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.capture("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/capture"
    end
    should "Test payment intents confirm post" do
      payment_intent = Stripe::PaymentIntent.confirm(
        "pi_xxxxxxxxxxxxx",
        { payment_method: "pm_card_visa" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/confirm"
    end
    should "Test payment intents confirm post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/confirm"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.confirm(
        "pi_xxxxxxxxxxxxx",
        { payment_method: "pm_card_visa" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/confirm"
    end
    should "Test payment intents get" do
      payment_intents = Stripe::PaymentIntent.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/payment_intents?limit=3"
    end
    should "Test payment intents get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intents = client.v1.payment_intents.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents?limit=3"
    end
    should "Test payment intents get 2" do
      payment_intent = Stripe::PaymentIntent.retrieve("pi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx"
    end
    should "Test payment intents get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.retrieve("pi_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx"
    end
    should "Test payment intents increment authorization post" do
      payment_intent = Stripe::PaymentIntent.increment_authorization(
        "pi_xxxxxxxxxxxxx",
        { amount: 2099 }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/increment_authorization"
    end
    should "Test payment intents increment authorization post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/increment_authorization"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.increment_authorization(
        "pi_xxxxxxxxxxxxx",
        { amount: 2099 }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/increment_authorization"
    end
    should "Test payment intents post" do
      payment_intent = Stripe::PaymentIntent.create({
        amount: 1099,
        currency: "eur",
        automatic_payment_methods: { enabled: true },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents"
    end
    should "Test payment intents post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.create({
        amount: 1099,
        currency: "eur",
        automatic_payment_methods: { enabled: true },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents"
    end
    should "Test payment intents post 2" do
      payment_intent = Stripe::PaymentIntent.create({
        amount: 2000,
        currency: "usd",
        automatic_payment_methods: { enabled: true },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents"
    end
    should "Test payment intents post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.create({
        amount: 2000,
        currency: "usd",
        automatic_payment_methods: { enabled: true },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents"
    end
    should "Test payment intents post 3" do
      payment_intent = Stripe::PaymentIntent.update(
        "pi_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx"
    end
    should "Test payment intents post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.update(
        "pi_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx"
    end
    should "Test payment intents post 4" do
      payment_intent = Stripe::PaymentIntent.create({
        amount: 200,
        currency: "usd",
        payment_method_data: {
          type: "p24",
          p24: { bank: "blik" },
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents"
    end
    should "Test payment intents post 4 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.create({
        amount: 200,
        currency: "usd",
        payment_method_data: {
          type: "p24",
          p24: { bank: "blik" },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents"
    end
    should "Test payment intents search get" do
      payment_intents = Stripe::PaymentIntent.search({
        query: "status:'succeeded' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/payment_intents/search?query=status%3A%27succeeded%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test payment intents search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/search?query=status%3A%27succeeded%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intents = client.v1.payment_intents.search({
        query: "status:'succeeded' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/search?query=status%3A%27succeeded%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test payment intents verify microdeposits post" do
      payment_intent = Stripe::PaymentIntent.verify_microdeposits("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test payment intents verify microdeposits post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.verify_microdeposits("pi_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test payment intents verify microdeposits post 2" do
      payment_intent = Stripe::PaymentIntent.verify_microdeposits(
        "pi_xxxxxxxxxxxxx",
        { amounts: [32, 45] }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test payment intents verify microdeposits post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_intent = client.v1.payment_intents.verify_microdeposits(
        "pi_xxxxxxxxxxxxx",
        { amounts: [32, 45] }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_intents/pi_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test payment links get" do
      payment_link = Stripe::PaymentLink.retrieve("pl_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_links/pl_xyz"
    end
    should "Test payment links get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/pl_xyz").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_link = client.v1.payment_links.retrieve("pl_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/pl_xyz"
    end
    should "Test payment links get 2" do
      payment_links = Stripe::PaymentLink.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/payment_links?limit=3"
    end
    should "Test payment links get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_links = client.v1.payment_links.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links?limit=3"
    end
    should "Test payment links get 3" do
      payment_link = Stripe::PaymentLink.retrieve("plink_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_links/plink_xxxxxxxxxxxxx"
    end
    should "Test payment links get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/plink_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_link = client.v1.payment_links.retrieve("plink_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/plink_xxxxxxxxxxxxx"
    end
    should "Test payment links line items get" do
      line_items = Stripe::PaymentLink.list_line_items("pl_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_links/pl_xyz/line_items"
    end
    should "Test payment links line items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/pl_xyz/line_items"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      line_items = client.v1.payment_links.line_items.list("pl_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/pl_xyz/line_items"
    end
    should "Test payment links post" do
      payment_link = Stripe::PaymentLink.create({
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_links"
    end
    should "Test payment links post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_link = client.v1.payment_links.create({
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links"
    end
    should "Test payment links post 2" do
      payment_link = Stripe::PaymentLink.create({
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_links"
    end
    should "Test payment links post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_link = client.v1.payment_links.create({
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 1,
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links"
    end
    should "Test payment links post 3" do
      payment_link = Stripe::PaymentLink.update("plink_xxxxxxxxxxxxx", { active: false })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_links/plink_xxxxxxxxxxxxx"
    end
    should "Test payment links post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/plink_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_link = client.v1.payment_links.update("plink_xxxxxxxxxxxxx", { active: false })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_links/plink_xxxxxxxxxxxxx"
    end
    should "Test payment method configurations get" do
      payment_method_configurations = Stripe::PaymentMethodConfiguration.list({ application: "foo" })
      assert_requested :get, "#{Stripe.api_base}/v1/payment_method_configurations?application=foo"
    end
    should "Test payment method configurations get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations?application=foo"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method_configurations = client.v1.payment_method_configurations.list({
        application: "foo",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations?application=foo"
    end
    should "Test payment method configurations get 2" do
      payment_method_configuration = Stripe::PaymentMethodConfiguration.retrieve("foo")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_method_configurations/foo"
    end
    should "Test payment method configurations get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations/foo"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method_configuration = client.v1.payment_method_configurations.retrieve("foo")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations/foo"
    end
    should "Test payment method configurations post" do
      payment_method_configuration = Stripe::PaymentMethodConfiguration.create({
        acss_debit: { display_preference: { preference: "none" } },
        affirm: { display_preference: { preference: "none" } },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_method_configurations"
    end
    should "Test payment method configurations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method_configuration = client.v1.payment_method_configurations.create({
        acss_debit: { display_preference: { preference: "none" } },
        affirm: { display_preference: { preference: "none" } },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations"
    end
    should "Test payment method configurations post 2" do
      payment_method_configuration = Stripe::PaymentMethodConfiguration.update(
        "foo",
        { acss_debit: { display_preference: { preference: "on" } } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_method_configurations/foo"
    end
    should "Test payment method configurations post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations/foo"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method_configuration = client.v1.payment_method_configurations.update(
        "foo",
        { acss_debit: { display_preference: { preference: "on" } } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_method_configurations/foo"
    end
    should "Test payment methods attach post" do
      payment_method = Stripe::PaymentMethod.attach(
        "pm_xxxxxxxxxxxxx",
        { customer: "cus_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_methods/pm_xxxxxxxxxxxxx/attach"
    end
    should "Test payment methods attach post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx/attach"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method = client.v1.payment_methods.attach(
        "pm_xxxxxxxxxxxxx",
        { customer: "cus_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx/attach"
    end
    should "Test payment methods detach post" do
      payment_method = Stripe::PaymentMethod.detach("pm_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payment_methods/pm_xxxxxxxxxxxxx/detach"
    end
    should "Test payment methods detach post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx/detach"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method = client.v1.payment_methods.detach("pm_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx/detach"
    end
    should "Test payment methods get" do
      payment_methods = Stripe::PaymentMethod.list({
        customer: "cus_xxxxxxxxxxxxx",
        type: "card",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/payment_methods?customer=cus_xxxxxxxxxxxxx&type=card"
    end
    should "Test payment methods get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods?customer=cus_xxxxxxxxxxxxx&type=card"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_methods = client.v1.payment_methods.list({
        customer: "cus_xxxxxxxxxxxxx",
        type: "card",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods?customer=cus_xxxxxxxxxxxxx&type=card"
    end
    should "Test payment methods get 2" do
      payment_method = Stripe::PaymentMethod.retrieve("pm_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/payment_methods/pm_xxxxxxxxxxxxx"
    end
    should "Test payment methods get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method = client.v1.payment_methods.retrieve("pm_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx"
    end
    should "Test payment methods post" do
      payment_method = Stripe::PaymentMethod.create({
        type: "card",
        card: {
          number: "4242424242424242",
          exp_month: 8,
          exp_year: 2024,
          cvc: "314",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payment_methods"
    end
    should "Test payment methods post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method = client.v1.payment_methods.create({
        type: "card",
        card: {
          number: "4242424242424242",
          exp_month: 8,
          exp_year: 2024,
          cvc: "314",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods"
    end
    should "Test payment methods post 2" do
      payment_method = Stripe::PaymentMethod.update(
        "pm_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/payment_methods/pm_xxxxxxxxxxxxx"
    end
    should "Test payment methods post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method = client.v1.payment_methods.update(
        "pm_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payment_methods/pm_xxxxxxxxxxxxx"
    end
    should "Test payouts cancel post" do
      payout = Stripe::Payout.cancel("po_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payouts/po_xxxxxxxxxxxxx/cancel"
    end
    should "Test payouts cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payout = client.v1.payouts.cancel("po_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx/cancel"
    end
    should "Test payouts get" do
      payouts = Stripe::Payout.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/payouts?limit=3"
    end
    should "Test payouts get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/payouts?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payouts = client.v1.payouts.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payouts?limit=3"
    end
    should "Test payouts get 2" do
      payout = Stripe::Payout.retrieve("po_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/payouts/po_xxxxxxxxxxxxx"
    end
    should "Test payouts get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout = client.v1.payouts.retrieve("po_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx"
    end
    should "Test payouts post" do
      payout = Stripe::Payout.create({
        amount: 1100,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/payouts"
    end
    should "Test payouts post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payout = client.v1.payouts.create({
        amount: 1100,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts"
    end
    should "Test payouts post 2" do
      payout = Stripe::Payout.update("po_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/payouts/po_xxxxxxxxxxxxx"
    end
    should "Test payouts post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout = client.v1.payouts.update("po_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx"
    end
    should "Test payouts reverse post" do
      payout = Stripe::Payout.reverse("po_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/payouts/po_xxxxxxxxxxxxx/reverse"
    end
    should "Test payouts reverse post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx/reverse"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      payout = client.v1.payouts.reverse("po_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/payouts/po_xxxxxxxxxxxxx/reverse"
    end
    should "Test plans delete" do
      deleted = Stripe::Plan.delete("price_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test plans delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.plans.delete("price_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test plans get" do
      plans = Stripe::Plan.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/plans?limit=3"
    end
    should "Test plans get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/plans?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      plans = client.v1.plans.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/plans?limit=3"
    end
    should "Test plans get 2" do
      plan = Stripe::Plan.retrieve("price_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test plans get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      plan = client.v1.plans.retrieve("price_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test plans post" do
      plan = Stripe::Plan.create({
        amount: 2000,
        currency: "usd",
        interval: "month",
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/plans"
    end
    should "Test plans post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/plans").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      plan = client.v1.plans.create({
        amount: 2000,
        currency: "usd",
        interval: "month",
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/plans"
    end
    should "Test plans post 2" do
      plan = Stripe::Plan.create({
        amount: 2000,
        currency: "usd",
        interval: "month",
        product: { name: "My product" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/plans"
    end
    should "Test plans post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/plans").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      plan = client.v1.plans.create({
        amount: 2000,
        currency: "usd",
        interval: "month",
        product: { name: "My product" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/plans"
    end
    should "Test plans post 3" do
      plan = Stripe::Plan.update("price_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test plans post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      plan = client.v1.plans.update("price_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/plans/price_xxxxxxxxxxxxx"
    end
    should "Test prices get" do
      prices = Stripe::Price.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/prices?limit=3"
    end
    should "Test prices get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/prices?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      prices = client.v1.prices.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/prices?limit=3"
    end
    should "Test prices get 2" do
      price = Stripe::Price.retrieve("price_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/prices/price_xxxxxxxxxxxxx"
    end
    should "Test prices get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/prices/price_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      price = client.v1.prices.retrieve("price_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/prices/price_xxxxxxxxxxxxx"
    end
    should "Test prices post" do
      price = Stripe::Price.create({
        unit_amount: 2000,
        currency: "usd",
        currency_options: {
          uah: { unit_amount: 5000 },
          eur: { unit_amount: 1800 },
        },
        recurring: { interval: "month" },
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/prices"
    end
    should "Test prices post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/prices").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      price = client.v1.prices.create({
        unit_amount: 2000,
        currency: "usd",
        currency_options: {
          uah: { unit_amount: 5000 },
          eur: { unit_amount: 1800 },
        },
        recurring: { interval: "month" },
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/prices"
    end
    should "Test prices post 2" do
      price = Stripe::Price.create({
        unit_amount: 2000,
        currency: "usd",
        recurring: { interval: "month" },
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/prices"
    end
    should "Test prices post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/prices").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      price = client.v1.prices.create({
        unit_amount: 2000,
        currency: "usd",
        recurring: { interval: "month" },
        product: "prod_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/prices"
    end
    should "Test prices post 3" do
      price = Stripe::Price.update("price_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/prices/price_xxxxxxxxxxxxx"
    end
    should "Test prices post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/prices/price_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      price = client.v1.prices.update("price_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/prices/price_xxxxxxxxxxxxx"
    end
    should "Test prices search get" do
      prices = Stripe::Price.search({ query: "active:'true' AND metadata['order_id']:'6735'" })
      assert_requested :get, "#{Stripe.api_base}/v1/prices/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test prices search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/prices/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      prices = client.v1.prices.search({
        query: "active:'true' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/prices/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test products delete" do
      deleted = Stripe::Product.delete("prod_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.products.delete("prod_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products get" do
      products = Stripe::Product.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/products?limit=3"
    end
    should "Test products get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      products = client.v1.products.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/products?limit=3"
    end
    should "Test products get 2" do
      product = Stripe::Product.retrieve("prod_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      product = client.v1.products.retrieve("prod_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products post" do
      product = Stripe::Product.create({ name: "Gold Special" })
      assert_requested :post, "#{Stripe.api_base}/v1/products"
    end
    should "Test products post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/products").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      product = client.v1.products.create({ name: "Gold Special" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/products"
    end
    should "Test products post 2" do
      product = Stripe::Product.update("prod_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      product = client.v1.products.update("prod_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/products/prod_xxxxxxxxxxxxx"
    end
    should "Test products search get" do
      products = Stripe::Product.search({
        query: "active:'true' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/products/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test products search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/products/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      products = client.v1.products.search({
        query: "active:'true' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/products/search?query=active%3A%27true%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test promotion codes get" do
      promotion_codes = Stripe::PromotionCode.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/promotion_codes?limit=3"
    end
    should "Test promotion codes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      promotion_codes = client.v1.promotion_codes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes?limit=3"
    end
    should "Test promotion codes get 2" do
      promotion_code = Stripe::PromotionCode.retrieve("promo_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
    end
    should "Test promotion codes get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      promotion_code = client.v1.promotion_codes.retrieve("promo_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
    end
    should "Test promotion codes post" do
      promotion_code = Stripe::PromotionCode.create({
        promotion: {
          type: "coupon",
          coupon: "Z4OV52SU",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/promotion_codes"
    end
    should "Test promotion codes post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      promotion_code = client.v1.promotion_codes.create({
        promotion: {
          type: "coupon",
          coupon: "Z4OV52SU",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes"
    end
    should "Test promotion codes post 2" do
      promotion_code = Stripe::PromotionCode.update(
        "promo_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
    end
    should "Test promotion codes post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      promotion_code = client.v1.promotion_codes.update(
        "promo_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/promotion_codes/promo_xxxxxxxxxxxxx"
    end
    should "Test quotes accept post" do
      quote = Stripe::Quote.accept("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx/accept"
    end
    should "Test quotes accept post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/accept"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.accept("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/accept"
    end
    should "Test quotes cancel post" do
      quote = Stripe::Quote.cancel("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx/cancel"
    end
    should "Test quotes cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.cancel("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/cancel"
    end
    should "Test quotes finalize post" do
      quote = Stripe::Quote.finalize_quote("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx/finalize"
    end
    should "Test quotes finalize post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/finalize"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.finalize_quote("qt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/finalize"
    end
    should "Test quotes get" do
      quotes = Stripe::Quote.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/quotes?limit=3"
    end
    should "Test quotes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/quotes?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      quotes = client.v1.quotes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/quotes?limit=3"
    end
    should "Test quotes get 2" do
      quote = Stripe::Quote.retrieve("qt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx"
    end
    should "Test quotes get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.retrieve("qt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx"
    end
    should "Test quotes line items get" do
      line_items = Stripe::Quote.list_line_items("qt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx/line_items"
    end
    should "Test quotes line items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/line_items"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      line_items = client.v1.quotes.line_items.list("qt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/line_items"
    end
    should "Test quotes pdf get" do
      block_handler = {}
      file = Stripe::Quote.pdf("qt_xxxxxxxxxxxxx", &block_handler)
      assert_requested :get, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx/pdf"
    end
    should "Test quotes pdf get (service)" do
      block_handler = {}
      stub_request(:get, "#{Stripe::DEFAULT_UPLOAD_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/pdf").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      t_untyped = client.v1.quotes.pdf("qt_xxxxxxxxxxxxx", &block_handler)
      assert_requested :get, "#{Stripe::DEFAULT_UPLOAD_BASE}/v1/quotes/qt_xxxxxxxxxxxxx/pdf"
    end
    should "Test quotes post" do
      quote = Stripe::Quote.create({
        customer: "cus_xxxxxxxxxxxxx",
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 2,
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/quotes"
    end
    should "Test quotes post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.create({
        customer: "cus_xxxxxxxxxxxxx",
        line_items: [
          {
            price: "price_xxxxxxxxxxxxx",
            quantity: 2,
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes"
    end
    should "Test quotes post 2" do
      quote = Stripe::Quote.update("qt_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/quotes/qt_xxxxxxxxxxxxx"
    end
    should "Test quotes post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      quote = client.v1.quotes.update("qt_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/quotes/qt_xxxxxxxxxxxxx"
    end
    should "Test radar early fraud warnings get" do
      early_fraud_warnings = Stripe::Radar::EarlyFraudWarning.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/radar/early_fraud_warnings?limit=3"
    end
    should "Test radar early fraud warnings get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/early_fraud_warnings?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      early_fraud_warnings = client.v1.radar.early_fraud_warnings.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/early_fraud_warnings?limit=3"
    end
    should "Test radar early fraud warnings get 2" do
      early_fraud_warning = Stripe::Radar::EarlyFraudWarning.retrieve("issfr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/radar/early_fraud_warnings/issfr_xxxxxxxxxxxxx"
    end
    should "Test radar early fraud warnings get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/early_fraud_warnings/issfr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      early_fraud_warning = client.v1.radar.early_fraud_warnings.retrieve("issfr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/early_fraud_warnings/issfr_xxxxxxxxxxxxx"
    end
    should "Test radar value list items delete" do
      deleted = Stripe::Radar::ValueListItem.delete("rsli_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
    end
    should "Test radar value list items delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.radar.value_list_items.delete("rsli_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
    end
    should "Test radar value list items get" do
      value_list_items = Stripe::Radar::ValueListItem.list({
        limit: 3,
        value_list: "rsl_xxxxxxxxxxxxx",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/radar/value_list_items?limit=3&value_list=rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value list items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items?limit=3&value_list=rsl_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      value_list_items = client.v1.radar.value_list_items.list({
        limit: 3,
        value_list: "rsl_xxxxxxxxxxxxx",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items?limit=3&value_list=rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value list items get 2" do
      value_list_item = Stripe::Radar::ValueListItem.retrieve("rsli_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
    end
    should "Test radar value list items get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      value_list_item = client.v1.radar.value_list_items.retrieve("rsli_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items/rsli_xxxxxxxxxxxxx"
    end
    should "Test radar value list items post" do
      value_list_item = Stripe::Radar::ValueListItem.create({
        value_list: "rsl_xxxxxxxxxxxxx",
        value: "1.2.3.4",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/radar/value_list_items"
    end
    should "Test radar value list items post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      value_list_item = client.v1.radar.value_list_items.create({
        value_list: "rsl_xxxxxxxxxxxxx",
        value: "1.2.3.4",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_list_items"
    end
    should "Test radar value lists delete" do
      deleted = Stripe::Radar::ValueList.delete("rsl_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value lists delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.radar.value_lists.delete("rsl_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value lists get" do
      value_lists = Stripe::Radar::ValueList.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/radar/value_lists?limit=3"
    end
    should "Test radar value lists get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      value_lists = client.v1.radar.value_lists.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists?limit=3"
    end
    should "Test radar value lists get 2" do
      value_list = Stripe::Radar::ValueList.retrieve("rsl_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value lists get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      value_list = client.v1.radar.value_lists.retrieve("rsl_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value lists post" do
      value_list = Stripe::Radar::ValueList.create({
        alias: "custom_ip_xxxxxxxxxxxxx",
        name: "Custom IP Blocklist",
        item_type: "ip_address",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/radar/value_lists"
    end
    should "Test radar value lists post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      value_list = client.v1.radar.value_lists.create({
        alias: "custom_ip_xxxxxxxxxxxxx",
        name: "Custom IP Blocklist",
        item_type: "ip_address",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists"
    end
    should "Test radar value lists post 2" do
      value_list = Stripe::Radar::ValueList.update(
        "rsl_xxxxxxxxxxxxx",
        { name: "Updated IP Block List" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test radar value lists post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      value_list = client.v1.radar.value_lists.update(
        "rsl_xxxxxxxxxxxxx",
        { name: "Updated IP Block List" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/radar/value_lists/rsl_xxxxxxxxxxxxx"
    end
    should "Test refunds cancel post" do
      refund = Stripe::Refund.cancel("re_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/refunds/re_xxxxxxxxxxxxx/cancel"
    end
    should "Test refunds cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      refund = client.v1.refunds.cancel("re_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx/cancel"
    end
    should "Test refunds get" do
      refunds = Stripe::Refund.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/refunds?limit=3"
    end
    should "Test refunds get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/refunds?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      refunds = client.v1.refunds.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/refunds?limit=3"
    end
    should "Test refunds get 2" do
      refund = Stripe::Refund.retrieve("re_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/refunds/re_xxxxxxxxxxxxx"
    end
    should "Test refunds get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      refund = client.v1.refunds.retrieve("re_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx"
    end
    should "Test refunds post" do
      refund = Stripe::Refund.create({ charge: "ch_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/refunds"
    end
    should "Test refunds post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/refunds").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      refund = client.v1.refunds.create({ charge: "ch_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/refunds"
    end
    should "Test refunds post 2" do
      refund = Stripe::Refund.update("re_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/refunds/re_xxxxxxxxxxxxx"
    end
    should "Test refunds post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      refund = client.v1.refunds.update("re_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/refunds/re_xxxxxxxxxxxxx"
    end
    should "Test reporting report runs get" do
      report_runs = Stripe::Reporting::ReportRun.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/reporting/report_runs?limit=3"
    end
    should "Test reporting report runs get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_runs = client.v1.reporting.report_runs.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs?limit=3"
    end
    should "Test reporting report runs get 2" do
      report_run = Stripe::Reporting::ReportRun.retrieve("frr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/reporting/report_runs/frr_xxxxxxxxxxxxx"
    end
    should "Test reporting report runs get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs/frr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v1.reporting.report_runs.retrieve("frr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs/frr_xxxxxxxxxxxxx"
    end
    should "Test reporting report runs post" do
      report_run = Stripe::Reporting::ReportRun.create({
        report_type: "balance.summary.1",
        parameters: {
          interval_start: 1_522_540_800,
          interval_end: 1_525_132_800,
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/reporting/report_runs"
    end
    should "Test reporting report runs post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v1.reporting.report_runs.create({
        report_type: "balance.summary.1",
        parameters: {
          interval_start: 1_522_540_800,
          interval_end: 1_525_132_800,
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_runs"
    end
    should "Test reporting report types get" do
      report_types = Stripe::Reporting::ReportType.list
      assert_requested :get, "#{Stripe.api_base}/v1/reporting/report_types"
    end
    should "Test reporting report types get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_types").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_types = client.v1.reporting.report_types.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_types"
    end
    should "Test reporting report types get 2" do
      report_type = Stripe::Reporting::ReportType.retrieve("balance.summary.1")
      assert_requested :get, "#{Stripe.api_base}/v1/reporting/report_types/balance.summary.1"
    end
    should "Test reporting report types get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_types/balance.summary.1"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      report_type = client.v1.reporting.report_types.retrieve("balance.summary.1")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reporting/report_types/balance.summary.1"
    end
    should "Test reviews approve post" do
      review = Stripe::Review.approve("prv_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/reviews/prv_xxxxxxxxxxxxx/approve"
    end
    should "Test reviews approve post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/reviews/prv_xxxxxxxxxxxxx/approve"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      review = client.v1.reviews.approve("prv_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/reviews/prv_xxxxxxxxxxxxx/approve"
    end
    should "Test reviews get" do
      reviews = Stripe::Review.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/reviews?limit=3"
    end
    should "Test reviews get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/reviews?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reviews = client.v1.reviews.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reviews?limit=3"
    end
    should "Test reviews get 2" do
      review = Stripe::Review.retrieve("prv_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/reviews/prv_xxxxxxxxxxxxx"
    end
    should "Test reviews get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/reviews/prv_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      review = client.v1.reviews.retrieve("prv_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/reviews/prv_xxxxxxxxxxxxx"
    end
    should "Test setup attempts get" do
      setup_attempts = Stripe::SetupAttempt.list({
        limit: 3,
        setup_intent: "si_xyz",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/setup_attempts?limit=3&setup_intent=si_xyz"
    end
    should "Test setup attempts get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_attempts?limit=3&setup_intent=si_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_attempts = client.v1.setup_attempts.list({
        limit: 3,
        setup_intent: "si_xyz",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/setup_attempts?limit=3&setup_intent=si_xyz"
    end
    should "Test setup intents cancel post" do
      setup_intent = Stripe::SetupIntent.cancel("seti_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx/cancel"
    end
    should "Test setup intents cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.cancel("seti_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/cancel"
    end
    should "Test setup intents confirm post" do
      setup_intent = Stripe::SetupIntent.confirm(
        "seti_xxxxxxxxxxxxx",
        { payment_method: "pm_card_visa" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx/confirm"
    end
    should "Test setup intents confirm post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/confirm"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.confirm(
        "seti_xxxxxxxxxxxxx",
        { payment_method: "pm_card_visa" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/confirm"
    end
    should "Test setup intents get" do
      setup_intents = Stripe::SetupIntent.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/setup_intents?limit=3"
    end
    should "Test setup intents get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intents = client.v1.setup_intents.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents?limit=3"
    end
    should "Test setup intents get 2" do
      setup_intent = Stripe::SetupIntent.retrieve("seti_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx"
    end
    should "Test setup intents get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.retrieve("seti_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx"
    end
    should "Test setup intents post" do
      setup_intent = Stripe::SetupIntent.create({ allowed_payment_method_types: ["card"] })
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents"
    end
    should "Test setup intents post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.create({ allowed_payment_method_types: ["card"] })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents"
    end
    should "Test setup intents post 2" do
      setup_intent = Stripe::SetupIntent.update(
        "seti_xxxxxxxxxxxxx",
        { metadata: { user_id: "3435453" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx"
    end
    should "Test setup intents post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.update(
        "seti_xxxxxxxxxxxxx",
        { metadata: { user_id: "3435453" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx"
    end
    should "Test setup intents verify microdeposits post" do
      setup_intent = Stripe::SetupIntent.verify_microdeposits("seti_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test setup intents verify microdeposits post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.verify_microdeposits("seti_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test setup intents verify microdeposits post 2" do
      setup_intent = Stripe::SetupIntent.verify_microdeposits(
        "seti_xxxxxxxxxxxxx",
        { amounts: [32, 45] }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test setup intents verify microdeposits post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      setup_intent = client.v1.setup_intents.verify_microdeposits(
        "seti_xxxxxxxxxxxxx",
        { amounts: [32, 45] }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/setup_intents/seti_xxxxxxxxxxxxx/verify_microdeposits"
    end
    should "Test shipping rates get" do
      shipping_rates = Stripe::ShippingRate.list
      assert_requested :get, "#{Stripe.api_base}/v1/shipping_rates"
    end
    should "Test shipping rates get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rates = client.v1.shipping_rates.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates"
    end
    should "Test shipping rates get 2" do
      shipping_rates = Stripe::ShippingRate.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/shipping_rates?limit=3"
    end
    should "Test shipping rates get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rates = client.v1.shipping_rates.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates?limit=3"
    end
    should "Test shipping rates get 3" do
      shipping_rate = Stripe::ShippingRate.retrieve("shr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
    end
    should "Test shipping rates get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rate = client.v1.shipping_rates.retrieve("shr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
    end
    should "Test shipping rates post" do
      shipping_rate = Stripe::ShippingRate.create({
        display_name: "Sample Shipper",
        fixed_amount: {
          currency: "usd",
          amount: 400,
        },
        type: "fixed_amount",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/shipping_rates"
    end
    should "Test shipping rates post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rate = client.v1.shipping_rates.create({
        display_name: "Sample Shipper",
        fixed_amount: {
          currency: "usd",
          amount: 400,
        },
        type: "fixed_amount",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates"
    end
    should "Test shipping rates post 2" do
      shipping_rate = Stripe::ShippingRate.create({
        display_name: "Ground shipping",
        type: "fixed_amount",
        fixed_amount: {
          amount: 500,
          currency: "usd",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/shipping_rates"
    end
    should "Test shipping rates post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rate = client.v1.shipping_rates.create({
        display_name: "Ground shipping",
        type: "fixed_amount",
        fixed_amount: {
          amount: 500,
          currency: "usd",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates"
    end
    should "Test shipping rates post 3" do
      shipping_rate = Stripe::ShippingRate.update(
        "shr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
    end
    should "Test shipping rates post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      shipping_rate = client.v1.shipping_rates.update(
        "shr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/shipping_rates/shr_xxxxxxxxxxxxx"
    end
    should "Test sigma scheduled query runs get" do
      scheduled_query_runs = Stripe::Sigma::ScheduledQueryRun.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/sigma/scheduled_query_runs?limit=3"
    end
    should "Test sigma scheduled query runs get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/sigma/scheduled_query_runs?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      scheduled_query_runs = client.v1.sigma.scheduled_query_runs.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/sigma/scheduled_query_runs?limit=3"
    end
    should "Test sigma scheduled query runs get 2" do
      scheduled_query_run = Stripe::Sigma::ScheduledQueryRun.retrieve("sqr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/sigma/scheduled_query_runs/sqr_xxxxxxxxxxxxx"
    end
    should "Test sigma scheduled query runs get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/sigma/scheduled_query_runs/sqr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      scheduled_query_run = client.v1.sigma.scheduled_query_runs.retrieve("sqr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/sigma/scheduled_query_runs/sqr_xxxxxxxxxxxxx"
    end
    should "Test sources get" do
      source = Stripe::Source.retrieve("src_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test sources get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      source = client.v1.sources.retrieve("src_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test sources get 2" do
      source = Stripe::Source.retrieve("src_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test sources get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      source = client.v1.sources.retrieve("src_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test sources post" do
      source = Stripe::Source.update("src_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test sources post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      source = client.v1.sources.update("src_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/sources/src_xxxxxxxxxxxxx"
    end
    should "Test subscription items delete" do
      deleted = Stripe::SubscriptionItem.delete("si_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription items delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.subscription_items.delete("si_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription items get" do
      subscription_items = Stripe::SubscriptionItem.list({ subscription: "sub_xxxxxxxxxxxxx" })
      assert_requested :get, "#{Stripe.api_base}/v1/subscription_items?subscription=sub_xxxxxxxxxxxxx"
    end
    should "Test subscription items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items?subscription=sub_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_items = client.v1.subscription_items.list({ subscription: "sub_xxxxxxxxxxxxx" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items?subscription=sub_xxxxxxxxxxxxx"
    end
    should "Test subscription items get 2" do
      subscription_item = Stripe::SubscriptionItem.retrieve("si_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription items get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_item = client.v1.subscription_items.retrieve("si_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription items post" do
      subscription_item = Stripe::SubscriptionItem.create({
        subscription: "sub_xxxxxxxxxxxxx",
        price: "price_xxxxxxxxxxxxx",
        quantity: 2,
      })
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_items"
    end
    should "Test subscription items post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_item = client.v1.subscription_items.create({
        subscription: "sub_xxxxxxxxxxxxx",
        price: "price_xxxxxxxxxxxxx",
        quantity: 2,
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items"
    end
    should "Test subscription items post 2" do
      subscription_item = Stripe::SubscriptionItem.update(
        "si_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription items post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_item = client.v1.subscription_items.update(
        "si_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_items/si_xxxxxxxxxxxxx"
    end
    should "Test subscription schedules cancel post" do
      subscription_schedule = Stripe::SubscriptionSchedule.cancel("sub_sched_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/cancel"
    end
    should "Test subscription schedules cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedule = client.v1.subscription_schedules.cancel("sub_sched_xxxxxxxxxxxxx")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/cancel"
    end
    should "Test subscription schedules get" do
      subscription_schedules = Stripe::SubscriptionSchedule.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/subscription_schedules?limit=3"
    end
    should "Test subscription schedules get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedules = client.v1.subscription_schedules.list({ limit: 3 })
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules?limit=3"
    end
    should "Test subscription schedules get 2" do
      subscription_schedule = Stripe::SubscriptionSchedule.retrieve("sub_sched_xxxxxxxxxxxxx")
      assert_requested :get,  "#{Stripe.api_base}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
    end
    should "Test subscription schedules get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedule = client.v1.subscription_schedules.retrieve("sub_sched_xxxxxxxxxxxxx")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
    end
    should "Test subscription schedules post" do
      subscription_schedule = Stripe::SubscriptionSchedule.create({
        customer: "cus_xxxxxxxxxxxxx",
        start_date: 1_676_070_661,
        end_behavior: "release",
        phases: [
          {
            items: [
              {
                price: "price_xxxxxxxxxxxxx",
                quantity: 1,
              },
            ],
          },
        ],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_schedules"
    end
    should "Test subscription schedules post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedule = client.v1.subscription_schedules.create({
        customer: "cus_xxxxxxxxxxxxx",
        start_date: 1_676_070_661,
        end_behavior: "release",
        phases: [
          {
            items: [
              {
                price: "price_xxxxxxxxxxxxx",
                quantity: 1,
              },
            ],
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules"
    end
    should "Test subscription schedules post 2" do
      subscription_schedule = Stripe::SubscriptionSchedule.update(
        "sub_sched_xxxxxxxxxxxxx",
        { end_behavior: "release" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
    end
    should "Test subscription schedules post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedule = client.v1.subscription_schedules.update(
        "sub_sched_xxxxxxxxxxxxx",
        { end_behavior: "release" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx"
    end
    should "Test subscription schedules release post" do
      subscription_schedule = Stripe::SubscriptionSchedule.release("sub_sched_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/release"
    end
    should "Test subscription schedules release post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/release"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription_schedule = client.v1.subscription_schedules.release("sub_sched_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscription_schedules/sub_sched_xxxxxxxxxxxxx/release"
    end
    should "Test subscriptions discount delete" do
      deleted = Stripe::Subscription.delete_discount("sub_xyz")
      assert_requested :delete, "#{Stripe.api_base}/v1/subscriptions/sub_xyz/discount"
    end
    should "Test subscriptions discount delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xyz/discount"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      discount = client.v1.subscriptions.delete_discount("sub_xyz")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xyz/discount"
    end
    should "Test subscriptions get" do
      subscriptions = Stripe::Subscription.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/subscriptions?limit=3"
    end
    should "Test subscriptions get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      subscriptions = client.v1.subscriptions.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions?limit=3"
    end
    should "Test subscriptions get 2" do
      subscription = Stripe::Subscription.retrieve("sub_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/subscriptions/sub_xxxxxxxxxxxxx"
    end
    should "Test subscriptions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription = client.v1.subscriptions.retrieve("sub_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xxxxxxxxxxxxx"
    end
    should "Test subscriptions post" do
      subscription = Stripe::Subscription.create({
        customer: "cus_xxxxxxxxxxxxx",
        items: [{ price: "price_xxxxxxxxxxxxx" }],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/subscriptions"
    end
    should "Test subscriptions post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription = client.v1.subscriptions.create({
        customer: "cus_xxxxxxxxxxxxx",
        items: [{ price: "price_xxxxxxxxxxxxx" }],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions"
    end
    should "Test subscriptions post 2" do
      subscription = Stripe::Subscription.update(
        "sub_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/subscriptions/sub_xxxxxxxxxxxxx"
    end
    should "Test subscriptions post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscription = client.v1.subscriptions.update(
        "sub_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/sub_xxxxxxxxxxxxx"
    end
    should "Test subscriptions search get" do
      subscriptions = Stripe::Subscription.search({
        query: "status:'active' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe.api_base}/v1/subscriptions/search?query=status%3A%27active%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test subscriptions search get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/search?query=status%3A%27active%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      subscriptions = client.v1.subscriptions.search({
        query: "status:'active' AND metadata['order_id']:'6735'",
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/subscriptions/search?query=status%3A%27active%27%20AND%20metadata%5B%27order_id%27%5D%3A%276735%27"
    end
    should "Test tax calculations line items get" do
      calculation_line_items = Stripe::Tax::Calculation.list_line_items("xxx")
      assert_requested :get, "#{Stripe.api_base}/v1/tax/calculations/xxx/line_items"
    end
    should "Test tax calculations line items get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/tax/calculations/xxx/line_items"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      calculation_line_items = client.v1.tax.calculations.line_items.list("xxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax/calculations/xxx/line_items"
    end
    should "Test tax calculations post" do
      calculation = Stripe::Tax::Calculation.create({
        currency: "usd",
        line_items: [
          {
            amount: 1000,
            reference: "L1",
          },
        ],
        customer_details: {
          address: {
            line1: "354 Oyster Point Blvd",
            city: "South San Francisco",
            state: "CA",
            postal_code: "94080",
            country: "US",
          },
          address_source: "shipping",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tax/calculations"
    end
    should "Test tax calculations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/calculations").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      calculation = client.v1.tax.calculations.create({
        currency: "usd",
        line_items: [
          {
            amount: 1000,
            reference: "L1",
          },
        ],
        customer_details: {
          address: {
            line1: "354 Oyster Point Blvd",
            city: "South San Francisco",
            state: "CA",
            postal_code: "94080",
            country: "US",
          },
          address_source: "shipping",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/calculations"
    end
    should "Test tax codes get" do
      tax_codes = Stripe::TaxCode.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/tax_codes?limit=3"
    end
    should "Test tax codes get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_codes?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_codes = client.v1.tax_codes.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_codes?limit=3"
    end
    should "Test tax codes get 2" do
      tax_code = Stripe::TaxCode.retrieve("txcd_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/tax_codes/txcd_xxxxxxxxxxxxx"
    end
    should "Test tax codes get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_codes/txcd_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      tax_code = client.v1.tax_codes.retrieve("txcd_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_codes/txcd_xxxxxxxxxxxxx"
    end
    should "Test tax ids delete" do
      deleted = Stripe::TaxId.delete("taxid_123")
      assert_requested :delete, "#{Stripe.api_base}/v1/tax_ids/taxid_123"
    end
    should "Test tax ids delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids/taxid_123").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.tax_ids.delete("taxid_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids/taxid_123"
    end
    should "Test tax ids get" do
      tax_ids = Stripe::TaxId.list
      assert_requested :get, "#{Stripe.api_base}/v1/tax_ids"
    end
    should "Test tax ids get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_ids = client.v1.tax_ids.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids"
    end
    should "Test tax ids get 2" do
      tax_id = Stripe::TaxId.retrieve("taxid_123")
      assert_requested :get, "#{Stripe.api_base}/v1/tax_ids/taxid_123"
    end
    should "Test tax ids get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids/taxid_123").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_id = client.v1.tax_ids.retrieve("taxid_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids/taxid_123"
    end
    should "Test tax ids post" do
      tax_id = Stripe::TaxId.create({
        type: "eu_vat",
        value: "123",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tax_ids"
    end
    should "Test tax ids post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_id = client.v1.tax_ids.create({
        type: "eu_vat",
        value: "123",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_ids"
    end
    should "Test tax rates get" do
      tax_rates = Stripe::TaxRate.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/tax_rates?limit=3"
    end
    should "Test tax rates get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_rates = client.v1.tax_rates.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates?limit=3"
    end
    should "Test tax rates get 2" do
      tax_rate = Stripe::TaxRate.retrieve("txr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/tax_rates/txr_xxxxxxxxxxxxx"
    end
    should "Test tax rates get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates/txr_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      tax_rate = client.v1.tax_rates.retrieve("txr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates/txr_xxxxxxxxxxxxx"
    end
    should "Test tax rates post" do
      tax_rate = Stripe::TaxRate.create({
        display_name: "VAT",
        description: "VAT Germany",
        jurisdiction: "DE",
        percentage: 16,
        inclusive: false,
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tax_rates"
    end
    should "Test tax rates post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      tax_rate = client.v1.tax_rates.create({
        display_name: "VAT",
        description: "VAT Germany",
        jurisdiction: "DE",
        percentage: 16,
        inclusive: false,
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates"
    end
    should "Test tax rates post 2" do
      tax_rate = Stripe::TaxRate.update("txr_xxxxxxxxxxxxx", { active: false })
      assert_requested :post, "#{Stripe.api_base}/v1/tax_rates/txr_xxxxxxxxxxxxx"
    end
    should "Test tax rates post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates/txr_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      tax_rate = client.v1.tax_rates.update("txr_xxxxxxxxxxxxx", { active: false })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax_rates/txr_xxxxxxxxxxxxx"
    end
    should "Test tax registrations get" do
      registrations = Stripe::Tax::Registration.list({ status: "all" })
      assert_requested :get, "#{Stripe.api_base}/v1/tax/registrations?status=all"
    end
    should "Test tax registrations get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations?status=all").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      registrations = client.v1.tax.registrations.list({ status: "all" })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations?status=all"
    end
    should "Test tax registrations post" do
      registration = Stripe::Tax::Registration.create({
        country: "IE",
        country_options: { ie: { type: "oss_union" } },
        active_from: "now",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tax/registrations"
    end
    should "Test tax registrations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      registration = client.v1.tax.registrations.create({
        country: "IE",
        country_options: { ie: { type: "oss_union" } },
        active_from: "now",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations"
    end
    should "Test tax registrations post 2" do
      registration = Stripe::Tax::Registration.update("taxreg_xxxxxxxxxxxxx", { expires_at: "now" })
      assert_requested :post, "#{Stripe.api_base}/v1/tax/registrations/taxreg_xxxxxxxxxxxxx"
    end
    should "Test tax registrations post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations/taxreg_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      registration = client.v1.tax.registrations.update("taxreg_xxxxxxxxxxxxx", { expires_at: "now" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/registrations/taxreg_xxxxxxxxxxxxx"
    end
    should "Test tax settings get" do
      settings = Stripe::Tax::Settings.retrieve
      assert_requested :get, "#{Stripe.api_base}/v1/tax/settings"
    end
    should "Test tax settings get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tax/settings").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      settings = client.v1.tax.settings.retrieve
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tax/settings"
    end
    should "Test tax settings post" do
      settings = Stripe::Tax::Settings.update({ defaults: { tax_code: "txcd_10000000" } })
      assert_requested :post, "#{Stripe.api_base}/v1/tax/settings"
    end
    should "Test tax settings post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/settings").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      settings = client.v1.tax.settings.update({ defaults: { tax_code: "txcd_10000000" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/settings"
    end
    should "Test tax transactions create from calculation post" do
      transaction = Stripe::Tax::Transaction.create_from_calculation({
        calculation: "xxx",
        reference: "yyy",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tax/transactions/create_from_calculation"
    end
    should "Test tax transactions create from calculation post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/tax/transactions/create_from_calculation"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.tax.transactions.create_from_calculation({
        calculation: "xxx",
        reference: "yyy",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tax/transactions/create_from_calculation"
    end
    should "Test terminal configurations delete" do
      deleted = Stripe::Terminal::Configuration.delete("uc_123")
      assert_requested :delete, "#{Stripe.api_base}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.terminal.configurations.delete("uc_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations delete 2" do
      deleted = Stripe::Terminal::Configuration.delete("tmc_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal configurations delete 2 (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.terminal.configurations.delete("tmc_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal configurations get" do
      configurations = Stripe::Terminal::Configuration.list
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/configurations"
    end
    should "Test terminal configurations get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      configurations = client.v1.terminal.configurations.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations"
    end
    should "Test terminal configurations get 2" do
      configuration = Stripe::Terminal::Configuration.retrieve("uc_123")
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.retrieve("uc_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations get 3" do
      configurations = Stripe::Terminal::Configuration.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/configurations?limit=3"
    end
    should "Test terminal configurations get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configurations = client.v1.terminal.configurations.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations?limit=3"
    end
    should "Test terminal configurations get 4" do
      configuration = Stripe::Terminal::Configuration.retrieve("tmc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal configurations get 4 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.retrieve("tmc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal configurations post" do
      configuration = Stripe::Terminal::Configuration.create
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/configurations"
    end
    should "Test terminal configurations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations"
    end
    should "Test terminal configurations post 2" do
      configuration = Stripe::Terminal::Configuration.update(
        "uc_123",
        { tipping: { usd: { fixed_amounts: [10] } } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.update(
        "uc_123",
        { tipping: { usd: { fixed_amounts: [10] } } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/uc_123"
    end
    should "Test terminal configurations post 3" do
      configuration = Stripe::Terminal::Configuration.create({
        bbpos_wisepos_e: { splashscreen: "file_xxxxxxxxxxxxx" },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/configurations"
    end
    should "Test terminal configurations post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.create({
        bbpos_wisepos_e: { splashscreen: "file_xxxxxxxxxxxxx" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations"
    end
    should "Test terminal configurations post 4" do
      configuration = Stripe::Terminal::Configuration.update(
        "tmc_xxxxxxxxxxxxx",
        { bbpos_wisepos_e: { splashscreen: "file_xxxxxxxxxxxxx" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal configurations post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      configuration = client.v1.terminal.configurations.update(
        "tmc_xxxxxxxxxxxxx",
        { bbpos_wisepos_e: { splashscreen: "file_xxxxxxxxxxxxx" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/configurations/tmc_xxxxxxxxxxxxx"
    end
    should "Test terminal connection tokens post" do
      connection_token = Stripe::Terminal::ConnectionToken.create
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/connection_tokens"
    end
    should "Test terminal connection tokens post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/connection_tokens").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      connection_token = client.v1.terminal.connection_tokens.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/connection_tokens"
    end
    should "Test terminal locations delete" do
      deleted = Stripe::Terminal::Location.delete("tml_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal locations delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.terminal.locations.delete("tml_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal locations get" do
      locations = Stripe::Terminal::Location.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/locations?limit=3"
    end
    should "Test terminal locations get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      locations = client.v1.terminal.locations.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations?limit=3"
    end
    should "Test terminal locations get 2" do
      location = Stripe::Terminal::Location.retrieve("tml_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal locations get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      location = client.v1.terminal.locations.retrieve("tml_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal locations post" do
      location = Stripe::Terminal::Location.create({
        display_name: "My First Store",
        address: {
          line1: "1234 Main Street",
          city: "San Francisco",
          postal_code: "94111",
          state: "CA",
          country: "US",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/locations"
    end
    should "Test terminal locations post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      location = client.v1.terminal.locations.create({
        display_name: "My First Store",
        address: {
          line1: "1234 Main Street",
          city: "San Francisco",
          postal_code: "94111",
          state: "CA",
          country: "US",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations"
    end
    should "Test terminal locations post 2" do
      location = Stripe::Terminal::Location.update(
        "tml_xxxxxxxxxxxxx",
        { display_name: "My First Store" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal locations post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      location = client.v1.terminal.locations.update(
        "tml_xxxxxxxxxxxxx",
        { display_name: "My First Store" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/locations/tml_xxxxxxxxxxxxx"
    end
    should "Test terminal readers cancel action post" do
      reader = Stripe::Terminal::Reader.cancel_action("tmr_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/cancel_action"
    end
    should "Test terminal readers cancel action post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/cancel_action"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.cancel_action("tmr_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/cancel_action"
    end
    should "Test terminal readers delete" do
      deleted = Stripe::Terminal::Reader.delete("tmr_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.terminal.readers.delete("tmr_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers get" do
      readers = Stripe::Terminal::Reader.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/readers?limit=3"
    end
    should "Test terminal readers get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      readers = client.v1.terminal.readers.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers?limit=3"
    end
    should "Test terminal readers get 2" do
      reader = Stripe::Terminal::Reader.retrieve("tmr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.retrieve("tmr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers post" do
      reader = Stripe::Terminal::Reader.create({
        registration_code: "puppies-plug-could",
        label: "Blue Rabbit",
        location: "tml_1234",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/readers"
    end
    should "Test terminal readers post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.create({
        registration_code: "puppies-plug-could",
        label: "Blue Rabbit",
        location: "tml_1234",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers"
    end
    should "Test terminal readers post 2" do
      reader = Stripe::Terminal::Reader.update("tmr_xxxxxxxxxxxxx", { label: "Blue Rabbit" })
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.update("tmr_xxxxxxxxxxxxx", { label: "Blue Rabbit" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx"
    end
    should "Test terminal readers process payment intent post" do
      reader = Stripe::Terminal::Reader.process_payment_intent(
        "tmr_xxxxxxxxxxxxx",
        { payment_intent: "pi_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_payment_intent"
    end
    should "Test terminal readers process payment intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_payment_intent"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.process_payment_intent(
        "tmr_xxxxxxxxxxxxx",
        { payment_intent: "pi_xxxxxxxxxxxxx" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_payment_intent"
    end
    should "Test terminal readers process setup intent post" do
      reader = Stripe::Terminal::Reader.process_setup_intent(
        "tmr_xxxxxxxxxxxxx",
        {
          setup_intent: "seti_xxxxxxxxxxxxx",
          allow_redisplay: "always",
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_setup_intent"
    end
    should "Test terminal readers process setup intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_setup_intent"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      reader = client.v1.terminal.readers.process_setup_intent(
        "tmr_xxxxxxxxxxxxx",
        {
          setup_intent: "seti_xxxxxxxxxxxxx",
          allow_redisplay: "always",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/terminal/readers/tmr_xxxxxxxxxxxxx/process_setup_intent"
    end
    should "Test test helpers customers fund cash balance post" do
      customer_cash_balance_transaction = Stripe::Customer::TestHelpers.fund_cash_balance(
        "cus_123",
        {
          amount: 30,
          currency: "eur",
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/customers/cus_123/fund_cash_balance"
    end
    should "Test test helpers customers fund cash balance post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/customers/cus_123/fund_cash_balance"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      customer_cash_balance_transaction = client.v1.test_helpers.customers.fund_cash_balance(
        "cus_123",
        {
          amount: 30,
          currency: "eur",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/customers/cus_123/fund_cash_balance"
    end
    should "Test test helpers issuing authorizations capture post" do
      authorization = Stripe::Issuing::Authorization::TestHelpers.capture(
        "example_authorization",
        {
          capture_amount: 100,
          close_authorization: true,
          purchase_details: {
            flight: {
              departure_at: 1_633_651_200,
              passenger_name: "John Doe",
              refundable: true,
              segments: [
                {
                  arrival_airport_code: "SFO",
                  carrier: "Delta",
                  departure_airport_code: "LAX",
                  flight_number: "DL100",
                  service_class: "Economy",
                  stopover_allowed: true,
                },
              ],
              travel_agency: "Orbitz",
            },
            fuel: {
              type: "diesel",
              unit: "liter",
              unit_cost_decimal: BigDecimal("3.5"),
              quantity_decimal: BigDecimal("10"),
            },
            lodging: {
              check_in_at: 1_633_651_200,
              nights: 2,
            },
            receipt: [
              {
                description: "Room charge",
                quantity: BigDecimal("1"),
                total: 200,
                unit_cost: 200,
              },
            ],
            reference: "foo",
          },
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/authorizations/example_authorization/capture"
    end
    should "Test test helpers issuing authorizations capture post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/capture"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.test_helpers.issuing.authorizations.capture(
        "example_authorization",
        {
          capture_amount: 100,
          close_authorization: true,
          purchase_details: {
            flight: {
              departure_at: 1_633_651_200,
              passenger_name: "John Doe",
              refundable: true,
              segments: [
                {
                  arrival_airport_code: "SFO",
                  carrier: "Delta",
                  departure_airport_code: "LAX",
                  flight_number: "DL100",
                  service_class: "Economy",
                  stopover_allowed: true,
                },
              ],
              travel_agency: "Orbitz",
            },
            fuel: {
              type: "diesel",
              unit: "liter",
              unit_cost_decimal: "3.5",
              quantity_decimal: "10",
            },
            lodging: {
              check_in_at: 1_633_651_200,
              nights: 2,
            },
            receipt: [
              {
                description: "Room charge",
                quantity: "1",
                total: 200,
                unit_cost: 200,
              },
            ],
            reference: "foo",
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/capture"
    end
    should "Test test helpers issuing authorizations expire post" do
      authorization = Stripe::Issuing::Authorization::TestHelpers.expire("example_authorization")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/authorizations/example_authorization/expire"
    end
    should "Test test helpers issuing authorizations expire post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/expire"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.test_helpers.issuing.authorizations.expire("example_authorization")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/expire"
    end
    should "Test test helpers issuing authorizations increment post" do
      authorization = Stripe::Issuing::Authorization::TestHelpers.increment(
        "example_authorization",
        {
          increment_amount: 50,
          is_amount_controllable: true,
        }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/authorizations/example_authorization/increment"
    end
    should "Test test helpers issuing authorizations increment post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/increment"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.test_helpers.issuing.authorizations.increment(
        "example_authorization",
        {
          increment_amount: 50,
          is_amount_controllable: true,
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/increment"
    end
    should "Test test helpers issuing authorizations post" do
      authorization = Stripe::Issuing::Authorization::TestHelpers.create({
        amount: 100,
        amount_details: {
          atm_fee: 10,
          cashback_amount: 5,
        },
        authorization_method: "chip",
        card: "foo",
        currency: "usd",
        is_amount_controllable: true,
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "bar",
          name: "foo",
          network_id: "bar",
          postal_code: "foo",
          state: "bar",
          terminal_id: "foo",
        },
        network_data: { acquiring_institution_id: "foo" },
        verification_data: {
          address_line1_check: "mismatch",
          address_postal_code_check: "match",
          cvc_check: "match",
          expiry_check: "mismatch",
        },
        wallet: "apple_pay",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/authorizations"
    end
    should "Test test helpers issuing authorizations post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.test_helpers.issuing.authorizations.create({
        amount: 100,
        amount_details: {
          atm_fee: 10,
          cashback_amount: 5,
        },
        authorization_method: "chip",
        card: "foo",
        currency: "usd",
        is_amount_controllable: true,
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "bar",
          name: "foo",
          network_id: "bar",
          postal_code: "foo",
          state: "bar",
          terminal_id: "foo",
        },
        network_data: { acquiring_institution_id: "foo" },
        verification_data: {
          address_line1_check: "mismatch",
          address_postal_code_check: "match",
          cvc_check: "match",
          expiry_check: "mismatch",
        },
        wallet: "apple_pay",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations"
    end
    should "Test test helpers issuing authorizations reverse post" do
      authorization = Stripe::Issuing::Authorization::TestHelpers.reverse(
        "example_authorization",
        { reverse_amount: 20 }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/authorizations/example_authorization/reverse"
    end
    should "Test test helpers issuing authorizations reverse post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/reverse"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      authorization = client.v1.test_helpers.issuing.authorizations.reverse(
        "example_authorization",
        { reverse_amount: 20 }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/authorizations/example_authorization/reverse"
    end
    should "Test test helpers issuing cards shipping deliver post" do
      card = Stripe::Issuing::Card::TestHelpers.deliver_card("card_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/cards/card_123/shipping/deliver"
    end
    should "Test test helpers issuing cards shipping deliver post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/deliver"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.test_helpers.issuing.cards.deliver_card("card_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/deliver"
    end
    should "Test test helpers issuing cards shipping fail post" do
      card = Stripe::Issuing::Card::TestHelpers.fail_card("card_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/cards/card_123/shipping/fail"
    end
    should "Test test helpers issuing cards shipping fail post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/fail"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.test_helpers.issuing.cards.fail_card("card_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/fail"
    end
    should "Test test helpers issuing cards shipping return post" do
      card = Stripe::Issuing::Card::TestHelpers.return_card("card_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/cards/card_123/shipping/return"
    end
    should "Test test helpers issuing cards shipping return post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/return"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.test_helpers.issuing.cards.return_card("card_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/return"
    end
    should "Test test helpers issuing cards shipping ship post" do
      card = Stripe::Issuing::Card::TestHelpers.ship_card("card_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/cards/card_123/shipping/ship"
    end
    should "Test test helpers issuing cards shipping ship post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/ship"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      card = client.v1.test_helpers.issuing.cards.ship_card("card_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/cards/card_123/shipping/ship"
    end
    should "Test test helpers issuing personalization designs activate post" do
      personalization_design = Stripe::Issuing::PersonalizationDesign::TestHelpers.activate("pd_xyz")
      assert_requested :post,  "#{Stripe.api_base}/v1/test_helpers/issuing/personalization_designs/pd_xyz/activate"
    end
    should "Test test helpers issuing personalization designs activate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/activate"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.test_helpers.issuing.personalization_designs.activate("pd_xyz")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/activate"
    end
    should "Test test helpers issuing personalization designs deactivate post" do
      personalization_design = Stripe::Issuing::PersonalizationDesign::TestHelpers.deactivate("pd_xyz")
      assert_requested :post,  "#{Stripe.api_base}/v1/test_helpers/issuing/personalization_designs/pd_xyz/deactivate"
    end
    should "Test test helpers issuing personalization designs deactivate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/deactivate"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.test_helpers.issuing.personalization_designs.deactivate("pd_xyz")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/deactivate"
    end
    should "Test test helpers issuing personalization designs reject post" do
      personalization_design = Stripe::Issuing::PersonalizationDesign::TestHelpers.reject(
        "pd_xyz",
        { rejection_reasons: { card_logo: ["geographic_location"] } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/personalization_designs/pd_xyz/reject"
    end
    should "Test test helpers issuing personalization designs reject post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/reject"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      personalization_design = client.v1.test_helpers.issuing.personalization_designs.reject(
        "pd_xyz",
        { rejection_reasons: { card_logo: ["geographic_location"] } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/personalization_designs/pd_xyz/reject"
    end
    should "Test test helpers issuing transactions create force capture post" do
      transaction = Stripe::Issuing::Transaction::TestHelpers.create_force_capture({
        amount: 100,
        card: "foo",
        currency: "usd",
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "US",
          name: "foo",
          network_id: "bar",
          postal_code: "10001",
          state: "NY",
          terminal_id: "foo",
        },
        purchase_details: {
          flight: {
            departure_at: 1_633_651_200,
            passenger_name: "John Doe",
            refundable: true,
            segments: [
              {
                arrival_airport_code: "SFO",
                carrier: "Delta",
                departure_airport_code: "LAX",
                flight_number: "DL100",
                service_class: "Economy",
                stopover_allowed: true,
              },
            ],
            travel_agency: "Orbitz",
          },
          fuel: {
            type: "diesel",
            unit: "liter",
            unit_cost_decimal: BigDecimal("3.5"),
            quantity_decimal: BigDecimal("10"),
          },
          lodging: {
            check_in_at: 1_533_651_200,
            nights: 2,
          },
          receipt: [
            {
              description: "Room charge",
              quantity: BigDecimal("1"),
              total: 200,
              unit_cost: 200,
            },
          ],
          reference: "foo",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/transactions/create_force_capture"
    end
    should "Test test helpers issuing transactions create force capture post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/create_force_capture"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.test_helpers.issuing.transactions.create_force_capture({
        amount: 100,
        card: "foo",
        currency: "usd",
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "US",
          name: "foo",
          network_id: "bar",
          postal_code: "10001",
          state: "NY",
          terminal_id: "foo",
        },
        purchase_details: {
          flight: {
            departure_at: 1_633_651_200,
            passenger_name: "John Doe",
            refundable: true,
            segments: [
              {
                arrival_airport_code: "SFO",
                carrier: "Delta",
                departure_airport_code: "LAX",
                flight_number: "DL100",
                service_class: "Economy",
                stopover_allowed: true,
              },
            ],
            travel_agency: "Orbitz",
          },
          fuel: {
            type: "diesel",
            unit: "liter",
            unit_cost_decimal: "3.5",
            quantity_decimal: "10",
          },
          lodging: {
            check_in_at: 1_533_651_200,
            nights: 2,
          },
          receipt: [
            {
              description: "Room charge",
              quantity: "1",
              total: 200,
              unit_cost: 200,
            },
          ],
          reference: "foo",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/create_force_capture"
    end
    should "Test test helpers issuing transactions create unlinked refund post" do
      transaction = Stripe::Issuing::Transaction::TestHelpers.create_unlinked_refund({
        amount: 100,
        card: "foo",
        currency: "usd",
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "bar",
          name: "foo",
          network_id: "bar",
          postal_code: "foo",
          state: "bar",
          terminal_id: "foo",
        },
        purchase_details: {
          flight: {
            departure_at: 1_533_651_200,
            passenger_name: "John Doe",
            refundable: true,
            segments: [
              {
                arrival_airport_code: "SFO",
                carrier: "Delta",
                departure_airport_code: "LAX",
                flight_number: "DL100",
                service_class: "Economy",
                stopover_allowed: true,
              },
            ],
            travel_agency: "Orbitz",
          },
          fuel: {
            type: "diesel",
            unit: "liter",
            unit_cost_decimal: BigDecimal("3.5"),
            quantity_decimal: BigDecimal("10"),
          },
          lodging: {
            check_in_at: 1_533_651_200,
            nights: 2,
          },
          receipt: [
            {
              description: "Room charge",
              quantity: BigDecimal("1"),
              total: 200,
              unit_cost: 200,
            },
          ],
          reference: "foo",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/transactions/create_unlinked_refund"
    end
    should "Test test helpers issuing transactions create unlinked refund post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/create_unlinked_refund"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.test_helpers.issuing.transactions.create_unlinked_refund({
        amount: 100,
        card: "foo",
        currency: "usd",
        merchant_data: {
          category: "ac_refrigeration_repair",
          city: "foo",
          country: "bar",
          name: "foo",
          network_id: "bar",
          postal_code: "foo",
          state: "bar",
          terminal_id: "foo",
        },
        purchase_details: {
          flight: {
            departure_at: 1_533_651_200,
            passenger_name: "John Doe",
            refundable: true,
            segments: [
              {
                arrival_airport_code: "SFO",
                carrier: "Delta",
                departure_airport_code: "LAX",
                flight_number: "DL100",
                service_class: "Economy",
                stopover_allowed: true,
              },
            ],
            travel_agency: "Orbitz",
          },
          fuel: {
            type: "diesel",
            unit: "liter",
            unit_cost_decimal: "3.5",
            quantity_decimal: "10",
          },
          lodging: {
            check_in_at: 1_533_651_200,
            nights: 2,
          },
          receipt: [
            {
              description: "Room charge",
              quantity: "1",
              total: 200,
              unit_cost: 200,
            },
          ],
          reference: "foo",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/create_unlinked_refund"
    end
    should "Test test helpers issuing transactions refund post" do
      transaction = Stripe::Issuing::Transaction::TestHelpers.refund(
        "example_transaction",
        { refund_amount: 50 }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/issuing/transactions/example_transaction/refund"
    end
    should "Test test helpers issuing transactions refund post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/example_transaction/refund"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.test_helpers.issuing.transactions.refund(
        "example_transaction",
        { refund_amount: 50 }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/issuing/transactions/example_transaction/refund"
    end
    should "Test test helpers refunds expire post" do
      refund = Stripe::Refund::TestHelpers.expire("re_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/refunds/re_123/expire"
    end
    should "Test test helpers refunds expire post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/refunds/re_123/expire"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      refund = client.v1.test_helpers.refunds.expire("re_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/refunds/re_123/expire"
    end
    should "Test test helpers test clocks advance post" do
      test_clock = Stripe::TestHelpers::TestClock.advance("clock_xyz", { frozen_time: 142 })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xyz/advance"
    end
    should "Test test helpers test clocks advance post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz/advance"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.advance("clock_xyz", { frozen_time: 142 })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz/advance"
    end
    should "Test test helpers test clocks advance post 2" do
      test_clock = Stripe::TestHelpers::TestClock.advance(
        "clock_xxxxxxxxxxxxx",
        { frozen_time: 1_675_552_261 }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx/advance"
    end
    should "Test test helpers test clocks advance post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx/advance"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.advance(
        "clock_xxxxxxxxxxxxx",
        { frozen_time: 1_675_552_261 }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx/advance"
    end
    should "Test test helpers test clocks delete" do
      deleted = Stripe::TestHelpers::TestClock.delete("clock_xyz")
      assert_requested :delete, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xyz"
    end
    should "Test test helpers test clocks delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.test_helpers.test_clocks.delete("clock_xyz")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz"
    end
    should "Test test helpers test clocks delete 2" do
      deleted = Stripe::TestHelpers::TestClock.delete("clock_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
    end
    should "Test test helpers test clocks delete 2 (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.test_helpers.test_clocks.delete("clock_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
    end
    should "Test test helpers test clocks get" do
      test_clocks = Stripe::TestHelpers::TestClock.list
      assert_requested :get, "#{Stripe.api_base}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers test clocks get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      test_clocks = client.v1.test_helpers.test_clocks.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers test clocks get 2" do
      test_clock = Stripe::TestHelpers::TestClock.retrieve("clock_xyz")
      assert_requested :get, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xyz"
    end
    should "Test test helpers test clocks get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.retrieve("clock_xyz")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xyz"
    end
    should "Test test helpers test clocks get 3" do
      test_clocks = Stripe::TestHelpers::TestClock.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/test_helpers/test_clocks?limit=3"
    end
    should "Test test helpers test clocks get 3 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      test_clocks = client.v1.test_helpers.test_clocks.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks?limit=3"
    end
    should "Test test helpers test clocks get 4" do
      test_clock = Stripe::TestHelpers::TestClock.retrieve("clock_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
    end
    should "Test test helpers test clocks get 4 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.retrieve("clock_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks/clock_xxxxxxxxxxxxx"
    end
    should "Test test helpers test clocks post" do
      test_clock = Stripe::TestHelpers::TestClock.create({
        frozen_time: 123,
        name: "cogsworth",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers test clocks post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.create({
        frozen_time: 123,
        name: "cogsworth",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers test clocks post 2" do
      test_clock = Stripe::TestHelpers::TestClock.create({ frozen_time: 1_577_836_800 })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers test clocks post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      test_clock = client.v1.test_helpers.test_clocks.create({ frozen_time: 1_577_836_800 })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/test_clocks"
    end
    should "Test test helpers treasury inbound transfers fail post" do
      inbound_transfer = Stripe::Treasury::InboundTransfer::TestHelpers.fail(
        "ibt_123",
        { failure_details: { code: "account_closed" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/inbound_transfers/ibt_123/fail"
    end
    should "Test test helpers treasury inbound transfers fail post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/fail"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.test_helpers.treasury.inbound_transfers.fail(
        "ibt_123",
        { failure_details: { code: "account_closed" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/fail"
    end
    should "Test test helpers treasury inbound transfers return post" do
      inbound_transfer = Stripe::Treasury::InboundTransfer::TestHelpers.return_inbound_transfer("ibt_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/inbound_transfers/ibt_123/return"
    end
    should "Test test helpers treasury inbound transfers return post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/return"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.test_helpers.treasury.inbound_transfers.return_inbound_transfer("ibt_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/return"
    end
    should "Test test helpers treasury inbound transfers succeed post" do
      inbound_transfer = Stripe::Treasury::InboundTransfer::TestHelpers.succeed("ibt_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/inbound_transfers/ibt_123/succeed"
    end
    should "Test test helpers treasury inbound transfers succeed post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/succeed"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.test_helpers.treasury.inbound_transfers.succeed("ibt_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/inbound_transfers/ibt_123/succeed"
    end
    should "Test test helpers treasury outbound transfers fail post" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer::TestHelpers.fail("obt_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/outbound_transfers/obt_123/fail"
    end
    should "Test test helpers treasury outbound transfers fail post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/fail"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.test_helpers.treasury.outbound_transfers.fail("obt_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/fail"
    end
    should "Test test helpers treasury outbound transfers post post" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer::TestHelpers.post("obt_123")
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/outbound_transfers/obt_123/post"
    end
    should "Test test helpers treasury outbound transfers post post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/post"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.test_helpers.treasury.outbound_transfers.post("obt_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/post"
    end
    should "Test test helpers treasury outbound transfers return post" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer::TestHelpers.return_outbound_transfer(
        "obt_123",
        { returned_details: { code: "account_closed" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/outbound_transfers/obt_123/return"
    end
    should "Test test helpers treasury outbound transfers return post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/return"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.test_helpers.treasury.outbound_transfers.return_outbound_transfer(
        "obt_123",
        { returned_details: { code: "account_closed" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/outbound_transfers/obt_123/return"
    end
    should "Test test helpers treasury received credits post" do
      received_credit = Stripe::Treasury::ReceivedCredit::TestHelpers.create({
        financial_account: "fa_123",
        network: "ach",
        amount: 1234,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/received_credits"
    end
    should "Test test helpers treasury received credits post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/received_credits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_credit = client.v1.test_helpers.treasury.received_credits.create({
        financial_account: "fa_123",
        network: "ach",
        amount: 1234,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/received_credits"
    end
    should "Test test helpers treasury received debits post" do
      received_debit = Stripe::Treasury::ReceivedDebit::TestHelpers.create({
        financial_account: "fa_123",
        network: "ach",
        amount: 1234,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/test_helpers/treasury/received_debits"
    end
    should "Test test helpers treasury received debits post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/received_debits"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit = client.v1.test_helpers.treasury.received_debits.create({
        financial_account: "fa_123",
        network: "ach",
        amount: 1234,
        currency: "usd",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/test_helpers/treasury/received_debits"
    end
    should "Test tokens get" do
      token = Stripe::Token.retrieve("tok_xxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/tokens/tok_xxxx"
    end
    should "Test tokens get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/tokens/tok_xxxx").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.retrieve("tok_xxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/tokens/tok_xxxx"
    end
    should "Test tokens post" do
      token = Stripe::Token.create({
        card: {
          number: "4242424242424242",
          exp_month: "5",
          exp_year: "2023",
          cvc: "314",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({
        card: {
          number: "4242424242424242",
          exp_month: "5",
          exp_year: "2023",
          cvc: "314",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test tokens post 2" do
      token = Stripe::Token.create({
        bank_account: {
          country: "US",
          currency: "usd",
          account_holder_name: "Jenny Rosen",
          account_holder_type: "individual",
          routing_number: "110000000",
          account_number: "000123456789",
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({
        bank_account: {
          country: "US",
          currency: "usd",
          account_holder_name: "Jenny Rosen",
          account_holder_type: "individual",
          routing_number: "110000000",
          account_number: "000123456789",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test tokens post 3" do
      token = Stripe::Token.create({ pii: { id_number: "000000000" } })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({ pii: { id_number: "000000000" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test tokens post 4" do
      token = Stripe::Token.create({
        account: {
          individual: {
            first_name: "Jane",
            last_name: "Doe",
          },
          tos_shown_and_accepted: true,
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post 4 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({
        account: {
          individual: {
            first_name: "Jane",
            last_name: "Doe",
          },
          tos_shown_and_accepted: true,
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test tokens post 5" do
      token = Stripe::Token.create({
        person: {
          first_name: "Jane",
          last_name: "Doe",
          relationship: { owner: true },
        },
      })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post 5 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({
        person: {
          first_name: "Jane",
          last_name: "Doe",
          relationship: { owner: true },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test tokens post 6" do
      token = Stripe::Token.create({ cvc_update: { cvc: "123" } })
      assert_requested :post, "#{Stripe.api_base}/v1/tokens"
    end
    should "Test tokens post 6 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      token = client.v1.tokens.create({ cvc_update: { cvc: "123" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/tokens"
    end
    should "Test topups cancel post" do
      topup = Stripe::Topup.cancel("tu_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/topups/tu_xxxxxxxxxxxxx/cancel"
    end
    should "Test topups cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      topup = client.v1.topups.cancel("tu_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx/cancel"
    end
    should "Test topups get" do
      topups = Stripe::Topup.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/topups?limit=3"
    end
    should "Test topups get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/topups?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      topups = client.v1.topups.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/topups?limit=3"
    end
    should "Test topups get 2" do
      topup = Stripe::Topup.retrieve("tu_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/topups/tu_xxxxxxxxxxxxx"
    end
    should "Test topups get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      topup = client.v1.topups.retrieve("tu_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx"
    end
    should "Test topups post" do
      topup = Stripe::Topup.create({
        amount: 2000,
        currency: "usd",
        description: "Top-up for Jenny Rosen",
        statement_descriptor: "Top-up",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/topups"
    end
    should "Test topups post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/topups").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      topup = client.v1.topups.create({
        amount: 2000,
        currency: "usd",
        description: "Top-up for Jenny Rosen",
        statement_descriptor: "Top-up",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/topups"
    end
    should "Test topups post 2" do
      topup = Stripe::Topup.update("tu_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/topups/tu_xxxxxxxxxxxxx"
    end
    should "Test topups post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      topup = client.v1.topups.update("tu_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/topups/tu_xxxxxxxxxxxxx"
    end
    should "Test transfers get" do
      transfers = Stripe::Transfer.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/transfers?limit=3"
    end
    should "Test transfers get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers?limit=3").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transfers = client.v1.transfers.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers?limit=3"
    end
    should "Test transfers get 2" do
      transfer = Stripe::Transfer.retrieve("tr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/transfers/tr_xxxxxxxxxxxxx"
    end
    should "Test transfers get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transfer = client.v1.transfers.retrieve("tr_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx"
    end
    should "Test transfers post" do
      transfer = Stripe::Transfer.create({
        amount: 400,
        currency: "usd",
        destination: "acct_xxxxxxxxxxxxx",
        transfer_group: "ORDER_95",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/transfers"
    end
    should "Test transfers post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/transfers").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transfer = client.v1.transfers.create({
        amount: 400,
        currency: "usd",
        destination: "acct_xxxxxxxxxxxxx",
        transfer_group: "ORDER_95",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/transfers"
    end
    should "Test transfers post 2" do
      transfer = Stripe::Transfer.update("tr_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe.api_base}/v1/transfers/tr_xxxxxxxxxxxxx"
    end
    should "Test transfers post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transfer = client.v1.transfers.update("tr_xxxxxxxxxxxxx", { metadata: { order_id: "6735" } })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx"
    end
    should "Test transfers reversals get" do
      transfer_reversals = Stripe::Transfer.list_reversals("tr_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/transfers/tr_xxxxxxxxxxxxx/reversals?limit=3"
    end
    should "Test transfers reversals get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transfer_reversals = client.v1.transfers.reversals.list("tr_xxxxxxxxxxxxx", { limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals?limit=3"
    end
    should "Test transfers reversals get 2" do
      transfer_reversal = Stripe::Transfer.retrieve_reversal(
        "tr_xxxxxxxxxxxxx",
        "trr_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe.api_base}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
    end
    should "Test transfers reversals get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transfer_reversal = client.v1.transfers.reversals.retrieve(
        "tr_xxxxxxxxxxxxx",
        "trr_xxxxxxxxxxxxx"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
    end
    should "Test transfers reversals post 2" do
      transfer_reversal = Stripe::Transfer.update_reversal(
        "tr_xxxxxxxxxxxxx",
        "trr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
    end
    should "Test transfers reversals post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transfer_reversal = client.v1.transfers.reversals.update(
        "tr_xxxxxxxxxxxxx",
        "trr_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/transfers/tr_xxxxxxxxxxxxx/reversals/trr_xxxxxxxxxxxxx"
    end
    should "Test treasury credit reversals get" do
      credit_reversals = Stripe::Treasury::CreditReversal.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/credit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury credit reversals get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      credit_reversals = client.v1.treasury.credit_reversals.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury credit reversals get 2" do
      credit_reversal = Stripe::Treasury::CreditReversal.retrieve("credrev_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/credit_reversals/credrev_xxxxxxxxxxxxx"
    end
    should "Test treasury credit reversals get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals/credrev_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      credit_reversal = client.v1.treasury.credit_reversals.retrieve("credrev_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals/credrev_xxxxxxxxxxxxx"
    end
    should "Test treasury credit reversals post" do
      credit_reversal = Stripe::Treasury::CreditReversal.create({
        received_credit: "rc_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/credit_reversals"
    end
    should "Test treasury credit reversals post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      credit_reversal = client.v1.treasury.credit_reversals.create({
        received_credit: "rc_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/credit_reversals"
    end
    should "Test treasury debit reversals get" do
      debit_reversals = Stripe::Treasury::DebitReversal.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/debit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury debit reversals get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      debit_reversals = client.v1.treasury.debit_reversals.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury debit reversals get 2" do
      debit_reversal = Stripe::Treasury::DebitReversal.retrieve("debrev_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/debit_reversals/debrev_xxxxxxxxxxxxx"
    end
    should "Test treasury debit reversals get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals/debrev_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      debit_reversal = client.v1.treasury.debit_reversals.retrieve("debrev_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals/debrev_xxxxxxxxxxxxx"
    end
    should "Test treasury debit reversals post" do
      debit_reversal = Stripe::Treasury::DebitReversal.create({ received_debit: "rd_xxxxxxxxxxxxx" })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/debit_reversals"
    end
    should "Test treasury debit reversals post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      debit_reversal = client.v1.treasury.debit_reversals.create({
        received_debit: "rd_xxxxxxxxxxxxx",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/debit_reversals"
    end
    should "Test treasury financial accounts features get" do
      financial_account_features = Stripe::Treasury::FinancialAccount.retrieve_features("fa_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx/features"
    end
    should "Test treasury financial accounts features get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx/features"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account_features = client.v1.treasury.financial_accounts.features.retrieve("fa_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx/features"
    end
    should "Test treasury financial accounts get" do
      financial_accounts = Stripe::Treasury::FinancialAccount.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/financial_accounts?limit=3"
    end
    should "Test treasury financial accounts get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts?limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      financial_accounts = client.v1.treasury.financial_accounts.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts?limit=3"
    end
    should "Test treasury financial accounts get 2" do
      financial_account = Stripe::Treasury::FinancialAccount.retrieve("fa_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
    end
    should "Test treasury financial accounts get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v1.treasury.financial_accounts.retrieve("fa_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
    end
    should "Test treasury financial accounts post" do
      financial_account = Stripe::Treasury::FinancialAccount.create({
        supported_currencies: ["usd"],
        features: {},
      })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/financial_accounts"
    end
    should "Test treasury financial accounts post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v1.treasury.financial_accounts.create({
        supported_currencies: ["usd"],
        features: {},
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts"
    end
    should "Test treasury financial accounts post 2" do
      financial_account = Stripe::Treasury::FinancialAccount.update(
        "fa_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
    end
    should "Test treasury financial accounts post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v1.treasury.financial_accounts.update(
        "fa_xxxxxxxxxxxxx",
        { metadata: { order_id: "6735" } }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/financial_accounts/fa_xxxxxxxxxxxxx"
    end
    should "Test treasury inbound transfers cancel post" do
      inbound_transfer = Stripe::Treasury::InboundTransfer.cancel("ibt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury inbound transfers cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.treasury.inbound_transfers.cancel("ibt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury inbound transfers get" do
      inbound_transfers = Stripe::Treasury::InboundTransfer.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/inbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury inbound transfers get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfers = client.v1.treasury.inbound_transfers.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury inbound transfers get 2" do
      inbound_transfer = Stripe::Treasury::InboundTransfer.retrieve("ibt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx"
    end
    should "Test treasury inbound transfers get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.treasury.inbound_transfers.retrieve("ibt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers/ibt_xxxxxxxxxxxxx"
    end
    should "Test treasury inbound transfers post" do
      inbound_transfer = Stripe::Treasury::InboundTransfer.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        amount: 10_000,
        currency: "usd",
        origin_payment_method: "pm_xxxxxxxxxxxxx",
        description: "InboundTransfer from my bank account",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/inbound_transfers"
    end
    should "Test treasury inbound transfers post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v1.treasury.inbound_transfers.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        amount: 10_000,
        currency: "usd",
        origin_payment_method: "pm_xxxxxxxxxxxxx",
        description: "InboundTransfer from my bank account",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/inbound_transfers"
    end
    should "Test treasury outbound payments cancel post" do
      outbound_payment = Stripe::Treasury::OutboundPayment.cancel("bot_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury outbound payments cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v1.treasury.outbound_payments.cancel("bot_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury outbound payments get" do
      outbound_payments = Stripe::Treasury::OutboundPayment.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/outbound_payments?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury outbound payments get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payments = client.v1.treasury.outbound_payments.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury outbound payments get 2" do
      outbound_payment = Stripe::Treasury::OutboundPayment.retrieve("bot_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx"
    end
    should "Test treasury outbound payments get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v1.treasury.outbound_payments.retrieve("bot_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments/bot_xxxxxxxxxxxxx"
    end
    should "Test treasury outbound payments post" do
      outbound_payment = Stripe::Treasury::OutboundPayment.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        amount: 10_000,
        currency: "usd",
        customer: "cus_xxxxxxxxxxxxx",
        destination_payment_method: "pm_xxxxxxxxxxxxx",
        description: "OutboundPayment to a 3rd party",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/outbound_payments"
    end
    should "Test treasury outbound payments post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v1.treasury.outbound_payments.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        amount: 10_000,
        currency: "usd",
        customer: "cus_xxxxxxxxxxxxx",
        destination_payment_method: "pm_xxxxxxxxxxxxx",
        description: "OutboundPayment to a 3rd party",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_payments"
    end
    should "Test treasury outbound transfers cancel post" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer.cancel("obt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury outbound transfers cancel post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx/cancel"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.treasury.outbound_transfers.cancel("obt_xxxxxxxxxxxxx")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx/cancel"
    end
    should "Test treasury outbound transfers get" do
      outbound_transfers = Stripe::Treasury::OutboundTransfer.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/outbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury outbound transfers get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfers = client.v1.treasury.outbound_transfers.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury outbound transfers get 2" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer.retrieve("obt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx"
    end
    should "Test treasury outbound transfers get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.treasury.outbound_transfers.retrieve("obt_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers/obt_xxxxxxxxxxxxx"
    end
    should "Test treasury outbound transfers post" do
      outbound_transfer = Stripe::Treasury::OutboundTransfer.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        destination_payment_method: "pm_xxxxxxxxxxxxx",
        amount: 500,
        currency: "usd",
        description: "OutboundTransfer to my external bank account",
      })
      assert_requested :post, "#{Stripe.api_base}/v1/treasury/outbound_transfers"
    end
    should "Test treasury outbound transfers post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v1.treasury.outbound_transfers.create({
        financial_account: "fa_xxxxxxxxxxxxx",
        destination_payment_method: "pm_xxxxxxxxxxxxx",
        amount: 500,
        currency: "usd",
        description: "OutboundTransfer to my external bank account",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/outbound_transfers"
    end
    should "Test treasury received credits get" do
      received_credits = Stripe::Treasury::ReceivedCredit.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/received_credits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury received credits get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_credits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_credits = client.v1.treasury.received_credits.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_credits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury received credits get 2" do
      received_credit = Stripe::Treasury::ReceivedCredit.retrieve("rc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/received_credits/rc_xxxxxxxxxxxxx"
    end
    should "Test treasury received credits get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_credits/rc_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_credit = client.v1.treasury.received_credits.retrieve("rc_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_credits/rc_xxxxxxxxxxxxx"
    end
    should "Test treasury received debits get" do
      received_debits = Stripe::Treasury::ReceivedDebit.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/received_debits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury received debits get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_debits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_debits = client.v1.treasury.received_debits.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_debits?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury received debits get 2" do
      received_debit = Stripe::Treasury::ReceivedDebit.retrieve("rd_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/received_debits/rd_xxxxxxxxxxxxx"
    end
    should "Test treasury received debits get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_debits/rd_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit = client.v1.treasury.received_debits.retrieve("rd_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/received_debits/rd_xxxxxxxxxxxxx"
    end
    should "Test treasury transaction entries get" do
      transaction_entries = Stripe::Treasury::TransactionEntry.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/transaction_entries?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury transaction entries get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transaction_entries?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction_entries = client.v1.treasury.transaction_entries.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transaction_entries?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury transaction entries get 2" do
      transaction_entry = Stripe::Treasury::TransactionEntry.retrieve("trxne_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/transaction_entries/trxne_xxxxxxxxxxxxx"
    end
    should "Test treasury transaction entries get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transaction_entries/trxne_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction_entry = client.v1.treasury.transaction_entries.retrieve("trxne_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transaction_entries/trxne_xxxxxxxxxxxxx"
    end
    should "Test treasury transactions get" do
      transactions = Stripe::Treasury::Transaction.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/transactions?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury transactions get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transactions?financial_account=fa_xxxxxxxxxxxxx&limit=3"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transactions = client.v1.treasury.transactions.list({
        financial_account: "fa_xxxxxxxxxxxxx",
        limit: 3,
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transactions?financial_account=fa_xxxxxxxxxxxxx&limit=3"
    end
    should "Test treasury transactions get 2" do
      transaction = Stripe::Treasury::Transaction.retrieve("trxn_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/treasury/transactions/trxn_xxxxxxxxxxxxx"
    end
    should "Test treasury transactions get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transactions/trxn_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v1.treasury.transactions.retrieve("trxn_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/treasury/transactions/trxn_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints delete" do
      deleted = Stripe::WebhookEndpoint.delete("we_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe.api_base}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v1.webhook_endpoints.delete("we_xxxxxxxxxxxxx")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints get" do
      webhook_endpoints = Stripe::WebhookEndpoint.list({ limit: 3 })
      assert_requested :get, "#{Stripe.api_base}/v1/webhook_endpoints?limit=3"
    end
    should "Test webhook endpoints get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints?limit=3").to_return(
        body: "{}"
      )
      client = Stripe::StripeClient.new("sk_test_123")

      webhook_endpoints = client.v1.webhook_endpoints.list({ limit: 3 })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints?limit=3"
    end
    should "Test webhook endpoints get 2" do
      webhook_endpoint = Stripe::WebhookEndpoint.retrieve("we_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe.api_base}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      webhook_endpoint = client.v1.webhook_endpoints.retrieve("we_xxxxxxxxxxxxx")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints post" do
      webhook_endpoint = Stripe::WebhookEndpoint.create({
        url: "https://example.com/my/webhook/endpoint",
        enabled_events: ["charge.failed", "charge.succeeded"],
      })
      assert_requested :post, "#{Stripe.api_base}/v1/webhook_endpoints"
    end
    should "Test webhook endpoints post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints").to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      webhook_endpoint = client.v1.webhook_endpoints.create({
        url: "https://example.com/my/webhook/endpoint",
        enabled_events: ["charge.failed", "charge.succeeded"],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints"
    end
    should "Test webhook endpoints post 2" do
      webhook_endpoint = Stripe::WebhookEndpoint.update(
        "we_xxxxxxxxxxxxx",
        { url: "https://example.com/new_endpoint" }
      )
      assert_requested :post, "#{Stripe.api_base}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test webhook endpoints post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
      ).to_return(body: "{}")
      client = Stripe::StripeClient.new("sk_test_123")

      webhook_endpoint = client.v1.webhook_endpoints.update(
        "we_xxxxxxxxxxxxx",
        { url: "https://example.com/new_endpoint" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v1/webhook_endpoints/we_xxxxxxxxxxxxx"
    end
    should "Test v2 billing bill setting get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings").to_return(
        body: '{"data":[{"object":"v2.billing.bill_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_settings = client.v2.billing.bill_settings.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings"
    end
    should "Test v2 billing bill setting post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings").to_return(
        body: '{"object":"v2.billing.bill_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_setting = client.v2.billing.bill_settings.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings"
    end
    should "Test v2 billing bill setting get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/id_123").to_return(
        body: '{"object":"v2.billing.bill_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_setting = client.v2.billing.bill_settings.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/id_123"
    end
    should "Test v2 billing bill setting post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/id_123").to_return(
        body: '{"object":"v2.billing.bill_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_setting = client.v2.billing.bill_settings.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/id_123"
    end
    should "Test v2 billing bill settings version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/bill_setting_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.bill_setting_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_setting_versions = client.v2.billing.bill_settings.versions.list("bill_setting_id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/bill_setting_id_123/versions"
    end
    should "Test v2 billing bill settings version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/bill_setting_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.bill_setting_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      bill_setting_version = client.v2.billing.bill_settings.versions.retrieve(
        "bill_setting_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/bill_settings/bill_setting_id_123/versions/id_123"
    end
    should "Test v2 billing collection setting get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings").to_return(
        body: '{"data":[{"object":"v2.billing.collection_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_settings = client.v2.billing.collection_settings.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings"
    end
    should "Test v2 billing collection setting post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings").to_return(
        body: '{"object":"v2.billing.collection_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_setting = client.v2.billing.collection_settings.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings"
    end
    should "Test v2 billing collection setting get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/id_123"
      ).to_return(
        body: '{"object":"v2.billing.collection_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_setting = client.v2.billing.collection_settings.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/id_123"
    end
    should "Test v2 billing collection setting post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/id_123"
      ).to_return(
        body: '{"object":"v2.billing.collection_setting","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","live_version":"live_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_setting = client.v2.billing.collection_settings.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/id_123"
    end
    should "Test v2 billing collection settings version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/collection_setting_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.collection_setting_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_setting_versions = client.v2.billing.collection_settings.versions.list("collection_setting_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/collection_setting_id_123/versions"
    end
    should "Test v2 billing collection settings version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/collection_setting_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.collection_setting_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      collection_setting_version = client.v2.billing.collection_settings.versions.retrieve(
        "collection_setting_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/collection_settings/collection_setting_id_123/versions/id_123"
    end
    should "Test v2 billing contract get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts").to_return(
        body: '{"data":[{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contracts = client.v2.billing.contracts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts"
    end
    should "Test v2 billing contract post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts").to_return(
        body: '{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract = client.v2.billing.contracts.create({
        contract_number: "contract_number",
        currency: "usd",
        customer: "customer",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts"
    end
    should "Test v2 billing contract delete (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123").to_return(
        body: '{"id":"abc_123","object":"some.object.tag"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.billing.contracts.delete("id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123"
    end
    should "Test v2 billing contract get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123").to_return(
        body: '{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract = client.v2.billing.contracts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123"
    end
    should "Test v2 billing contract post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123").to_return(
        body: '{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract = client.v2.billing.contracts.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123"
    end
    should "Test v2 billing contract post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123/activate"
      ).to_return(
        body: '{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract = client.v2.billing.contracts.activate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123/activate"
    end
    should "Test v2 billing contract post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.billing.contract","collection_status":"unpaid","collection_status_transitions":{},"contract_number":"contract_number","created":"1970-01-12T21:42:34.472Z","currency":"usd","customer":"customer","id":"obj_123","livemode":true,"status":"draft"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract = client.v2.billing.contracts.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123/cancel"
    end
    should "Test v2 billing contracts term get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.contract_term","id":"obj_123","livemode":true,"type":"pricing_override"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract_terms = client.v2.billing.contracts.terms.list_contract_terms("contract_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms"
    end
    should "Test v2 billing contracts term get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms/id_123"
      ).to_return(
        body: '{"object":"v2.billing.contract_term","id":"obj_123","livemode":true,"type":"pricing_override"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract_term = client.v2.billing.contracts.terms.retrieve_contract_term(
        "contract_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms/id_123"
    end
    should "Test v2 billing contracts terms quantity change get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms/term_123/quantity_changes"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.contract_term_quantity_change","contract":"contract","created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","livemode":true,"quantity":"856669432.6666666","term":"term"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      contract_term_quantity_changes = client.v2.billing.contracts.terms.quantity_changes.list_contract_term_quantity_changes(
        "contract_id_123",
        "term_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/contract_id_123/terms/term_123/quantity_changes"
    end
    should "Test v2 billing custom pricing unit get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units").to_return(
        body: '{"data":[{"object":"v2.billing.custom_pricing_unit","active":true,"created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      custom_pricing_units = client.v2.billing.custom_pricing_units.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units"
    end
    should "Test v2 billing custom pricing unit post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units").to_return(
        body: '{"object":"v2.billing.custom_pricing_unit","active":true,"created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      custom_pricing_unit = client.v2.billing.custom_pricing_units.create({
        display_name: "display_name",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units"
    end
    should "Test v2 billing custom pricing unit get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units/id_123"
      ).to_return(
        body: '{"object":"v2.billing.custom_pricing_unit","active":true,"created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      custom_pricing_unit = client.v2.billing.custom_pricing_units.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units/id_123"
    end
    should "Test v2 billing custom pricing unit post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units/id_123"
      ).to_return(
        body: '{"object":"v2.billing.custom_pricing_unit","active":true,"created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      custom_pricing_unit = client.v2.billing.custom_pricing_units.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/custom_pricing_units/id_123"
    end
    should "Test v2 billing group get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups").to_return(
        body: '{"data":[{"object":"v2.billing.group","created":"1970-01-12T21:42:34.472Z","customer":"customer","grouping_behavior":{"type":"by_cadence"},"id":"obj_123","livemode":true,"status":"active","status_transitions":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      groups = client.v2.billing.groups.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups"
    end
    should "Test v2 billing group post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups").to_return(
        body: '{"object":"v2.billing.group","created":"1970-01-12T21:42:34.472Z","customer":"customer","grouping_behavior":{"type":"by_cadence"},"id":"obj_123","livemode":true,"status":"active","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group = client.v2.billing.groups.create({ customer: "customer" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups"
    end
    should "Test v2 billing group get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123").to_return(
        body: '{"object":"v2.billing.group","created":"1970-01-12T21:42:34.472Z","customer":"customer","grouping_behavior":{"type":"by_cadence"},"id":"obj_123","livemode":true,"status":"active","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group = client.v2.billing.groups.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123"
    end
    should "Test v2 billing group post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123").to_return(
        body: '{"object":"v2.billing.group","created":"1970-01-12T21:42:34.472Z","customer":"customer","grouping_behavior":{"type":"by_cadence"},"id":"obj_123","livemode":true,"status":"active","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group = client.v2.billing.groups.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123"
    end
    should "Test v2 billing group post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123/cancel").to_return(
        body: '{"object":"v2.billing.group","created":"1970-01-12T21:42:34.472Z","customer":"customer","grouping_behavior":{"type":"by_cadence"},"id":"obj_123","livemode":true,"status":"active","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group = client.v2.billing.groups.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123/cancel"
    end
    should "Test v2 billing groups invoice post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123/invoices"
      ).to_return(
        body: '{"object":"v2.billing.group_invoice","created":"1970-01-12T21:42:34.472Z","id":"obj_123","invoice_id":"invoice_id","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group_invoice = client.v2.billing.groups.invoices.create("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/id_123/invoices"
    end
    should "Test v2 billing groups spend modifier rule get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/group_id_123/spend_modifier_rules"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.group_spend_modifier","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"max_billing_period_spend"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group_spend_modifiers = client.v2.billing.groups.spend_modifier_rules.list("group_id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/group_id_123/spend_modifier_rules"
    end
    should "Test v2 billing groups spend modifier rule get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/group_id_123/spend_modifier_rules/id_123"
      ).to_return(
        body: '{"object":"v2.billing.group_spend_modifier","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"max_billing_period_spend"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      group_spend_modifier = client.v2.billing.groups.spend_modifier_rules.retrieve(
        "group_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/groups/group_id_123/spend_modifier_rules/id_123"
    end
    should "Test v2 billing intent get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents").to_return(
        body: '{"data":[{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intents = client.v2.billing.intents.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents"
    end
    should "Test v2 billing intent post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents").to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.create({
        actions: [
          {
            apply: {
              discount: {
                coupon: "coupon",
                promotion_code: "promotion_code",
                type: "coupon",
              },
              effective_at: {
                timestamp: "1970-01-01T15:18:46.294Z",
                type: "current_billing_period_end",
              },
              invoice_discount_rule: {
                applies_to: "cadence",
                percent_off: {
                  maximum_applications: { type: "indefinite" },
                  percent_off: "991934883.3333334",
                },
                type: "percent_off",
              },
              spend_modifier_rule: {
                applies_to: "cadence",
                max_billing_period_spend: {
                  amount: {
                    custom_pricing_unit: {
                      id: "obj_123",
                      value: "value",
                    },
                    type: "custom_pricing_unit",
                  },
                  custom_pricing_unit_overage_rate: { id: "obj_123" },
                },
                type: "max_billing_period_spend",
              },
              type: "discount",
            },
            deactivate: {
              cancellation_details: {
                comment: "comment",
                feedback: "other",
              },
              collect_at: "next_billing_date",
              effective_at: {
                timestamp: "1970-01-01T15:18:46.294Z",
                type: "on_reserve",
              },
              pricing_plan_subscription_details: {
                overrides: {
                  partial_period_behaviors: [
                    {
                      license_fee: { credit_proration_behavior: "prorated" },
                      type: "license_fee",
                    },
                  ],
                },
                pricing_plan_subscription: "pricing_plan_subscription",
              },
              type: "pricing_plan_subscription_details",
            },
            modify: {
              collect_at: "next_billing_date",
              effective_at: {
                timestamp: "1970-01-01T15:18:46.294Z",
                type: "current_billing_period_start",
              },
              pricing_plan_subscription_details: {
                component_configurations: [
                  {
                    lookup_key: "lookup_key",
                    pricing_plan_component: "pricing_plan_component",
                    quantity: 1_285_004_149,
                  },
                ],
                new_pricing_plan: "new_pricing_plan",
                new_pricing_plan_version: "new_pricing_plan_version",
                overrides: {
                  partial_period_behaviors: [
                    {
                      license_fee: {
                        credit_proration_behavior: "prorated",
                        debit_proration_behavior: "none",
                      },
                      recurring_credit_grant: { create_behavior: "none" },
                      type: "license_fee",
                    },
                  ],
                },
                pricing_plan_subscription: "pricing_plan_subscription",
              },
              type: "pricing_plan_subscription_details",
            },
            remove: {
              effective_at: { type: "current_billing_period_end" },
              invoice_discount_rule: "invoice_discount_rule",
              spend_modifier_rule: "spend_modifier_rule",
              type: "invoice_discount_rule",
            },
            subscribe: {
              collect_at: "next_billing_date",
              effective_at: {
                timestamp: "1970-01-01T15:18:46.294Z",
                type: "current_billing_period_start",
              },
              pricing_plan_subscription_details: {
                component_configurations: [
                  {
                    lookup_key: "lookup_key",
                    pricing_plan_component: "pricing_plan_component",
                    quantity: 1_285_004_149,
                  },
                ],
                metadata: { key: "metadata" },
                overrides: {
                  partial_period_behaviors: [
                    {
                      license_fee: { debit_proration_behavior: "none" },
                      recurring_credit_grant: { create_behavior: "none" },
                      type: "license_fee",
                    },
                  ],
                },
                pricing_plan: "pricing_plan",
                pricing_plan_version: "pricing_plan_version",
              },
              subscription_details: {
                description: "description",
                items: [
                  {
                    metadata: { key: "metadata" },
                    price: "price",
                    quantity: 1_285_004_149,
                  },
                ],
                metadata: { key: "metadata" },
              },
              type: "pricing_plan_subscription_details",
            },
            type: "apply",
          },
        ],
        currency: "usd",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents"
    end
    should "Test v2 billing intent get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123").to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123"
    end
    should "Test v2 billing intent post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/cancel").to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/cancel"
    end
    should "Test v2 billing intent post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/commit").to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.commit("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/commit"
    end
    should "Test v2 billing intent post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/release_reservation"
      ).to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.release_reservation("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/release_reservation"
    end
    should "Test v2 billing intent post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/reserve"
      ).to_return(
        body: '{"object":"v2.billing.intent","amount_details":{"amount_due":"amount_due","currency":"usd","customer_balance_applied":"customer_balance_applied","discount":"discount","shipping":"shipping","subtotal":"subtotal","tax":"tax","total":"total"},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"status":"draft","status_transitions":{"expires_at":"1970-01-10T15:36:51.170Z"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent = client.v2.billing.intents.reserve("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/id_123/reserve"
    end
    should "Test v2 billing intents action get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/intent_id_123/actions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.intent_action","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"apply"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent_actions = client.v2.billing.intents.actions.list("intent_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/intent_id_123/actions"
    end
    should "Test v2 billing intents action get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/intent_id_123/actions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.intent_action","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"apply"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      intent_action = client.v2.billing.intents.actions.retrieve("intent_id_123", "id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/intents/intent_id_123/actions/id_123"
    end
    should "Test v2 billing license fee get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees?lookup_keys[0]=lookup_keys"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.license_fee","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","licensed_item":{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive","tiers":[{}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fees = client.v2.billing.license_fees.list({ lookup_keys: ["lookup_keys"] })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees?lookup_keys[0]=lookup_keys"
    end
    should "Test v2 billing license fee post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees").to_return(
        body: '{"object":"v2.billing.license_fee","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","licensed_item":{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive","tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fee = client.v2.billing.license_fees.create({
        currency: "usd",
        display_name: "display_name",
        licensed_item: "licensed_item",
        service_interval: "month",
        service_interval_count: 1_375_336_415,
        tax_behavior: "exclusive",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees"
    end
    should "Test v2 billing license fee get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/id_123").to_return(
        body: '{"object":"v2.billing.license_fee","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","licensed_item":{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive","tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fee = client.v2.billing.license_fees.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/id_123"
    end
    should "Test v2 billing license fee post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/id_123").to_return(
        body: '{"object":"v2.billing.license_fee","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","licensed_item":{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive","tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fee = client.v2.billing.license_fees.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/id_123"
    end
    should "Test v2 billing license fees version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/license_fee_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.license_fee_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","license_fee_id":"license_fee_id","livemode":true,"tiers":[{}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fee_versions = client.v2.billing.license_fees.versions.list("license_fee_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/license_fee_id_123/versions"
    end
    should "Test v2 billing license fees version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/license_fee_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.license_fee_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","license_fee_id":"license_fee_id","livemode":true,"tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      license_fee_version = client.v2.billing.license_fees.versions.retrieve(
        "license_fee_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/license_fees/license_fee_id_123/versions/id_123"
    end
    should "Test v2 billing licensed item get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items").to_return(
        body: '{"data":[{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      licensed_items = client.v2.billing.licensed_items.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items"
    end
    should "Test v2 billing licensed item post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items").to_return(
        body: '{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      licensed_item = client.v2.billing.licensed_items.create({ display_name: "display_name" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items"
    end
    should "Test v2 billing licensed item get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items/id_123").to_return(
        body: '{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      licensed_item = client.v2.billing.licensed_items.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items/id_123"
    end
    should "Test v2 billing licensed item post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items/id_123").to_return(
        body: '{"object":"v2.billing.licensed_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      licensed_item = client.v2.billing.licensed_items.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/licensed_items/id_123"
    end
    should "Test v2 billing meter event post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_events").to_return(
        body: '{"object":"v2.billing.meter_event","created":"1970-01-12T21:42:34.472Z","event_name":"event_name","identifier":"identifier","livemode":true,"payload":{"key":"payload"},"timestamp":"1970-01-01T15:18:46.294Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      meter_event = client.v2.billing.meter_events.create({
        event_name: "event_name",
        payload: { key: "payload" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_events"
    end
    should "Test v2 billing meter event adjustment post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_event_adjustments"
      ).to_return(
        body: '{"object":"v2.billing.meter_event_adjustment","cancel":{"identifier":"identifier"},"created":"1970-01-12T21:42:34.472Z","event_name":"event_name","id":"obj_123","livemode":true,"status":"complete","type":"cancel"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      meter_event_adjustment = client.v2.billing.meter_event_adjustments.create({
        cancel: { identifier: "identifier" },
        event_name: "event_name",
        type: "cancel",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_event_adjustments"
    end
    should "Test v2 billing meter event session post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_event_session").to_return(
        body: '{"object":"v2.billing.meter_event_session","authentication_token":"authentication_token","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      meter_event_session = client.v2.billing.meter_event_session.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/meter_event_session"
    end
    should "Test v2 billing meter event stream post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_METER_EVENTS_BASE}/v2/billing/meter_event_stream"
      ).to_return(body: "{}", status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      empty_object = client.v2.billing.meter_event_stream.create({
        events: [
          {
            event_name: "event_name",
            identifier: "identifier",
            payload: { key: "payload" },
            timestamp: "1970-01-01T15:18:46.294Z",
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_METER_EVENTS_BASE}/v2/billing/meter_event_stream"
    end
    should "Test v2 billing metered item get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items").to_return(
        body: '{"data":[{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      metered_items = client.v2.billing.metered_items.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items"
    end
    should "Test v2 billing metered item post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items").to_return(
        body: '{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      metered_item = client.v2.billing.metered_items.create({
        display_name: "display_name",
        meter: "meter",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items"
    end
    should "Test v2 billing metered item get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items/id_123").to_return(
        body: '{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      metered_item = client.v2.billing.metered_items.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items/id_123"
    end
    should "Test v2 billing metered item post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items/id_123").to_return(
        body: '{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      metered_item = client.v2.billing.metered_items.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/metered_items/id_123"
    end
    should "Test v2 billing one time item get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items").to_return(
        body: '{"data":[{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      one_time_items = client.v2.billing.one_time_items.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items"
    end
    should "Test v2 billing one time item post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items").to_return(
        body: '{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      one_time_item = client.v2.billing.one_time_items.create({ display_name: "display_name" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items"
    end
    should "Test v2 billing one time item get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items/id_123").to_return(
        body: '{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      one_time_item = client.v2.billing.one_time_items.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items/id_123"
    end
    should "Test v2 billing one time item post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items/id_123").to_return(
        body: '{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      one_time_item = client.v2.billing.one_time_items.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/one_time_items/id_123"
    end
    should "Test v2 billing pricing plan get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans").to_return(
        body: '{"data":[{"object":"v2.billing.pricing_plan","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","livemode":true,"tax_behavior":"exclusive"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plans = client.v2.billing.pricing_plans.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans"
    end
    should "Test v2 billing pricing plan post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans").to_return(
        body: '{"object":"v2.billing.pricing_plan","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","livemode":true,"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan = client.v2.billing.pricing_plans.create({
        currency: "usd",
        display_name: "display_name",
        tax_behavior: "exclusive",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans"
    end
    should "Test v2 billing pricing plan get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/id_123").to_return(
        body: '{"object":"v2.billing.pricing_plan","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","livemode":true,"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan = client.v2.billing.pricing_plans.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/id_123"
    end
    should "Test v2 billing pricing plan post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/id_123").to_return(
        body: '{"object":"v2.billing.pricing_plan","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","livemode":true,"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan = client.v2.billing.pricing_plans.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/id_123"
    end
    should "Test v2 billing pricing plans component get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.pricing_plan_component","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","type":"license_fee"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_components = client.v2.billing.pricing_plans.components.list("pricing_plan_id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components"
    end
    should "Test v2 billing pricing plans component post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_component","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","type":"license_fee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_component = client.v2.billing.pricing_plans.components.create(
        "pricing_plan_id_123",
        { type: "license_fee" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components"
    end
    should "Test v2 billing pricing plans component delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.billing.pricing_plans.components.delete("pricing_plan_id_123", "id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
    end
    should "Test v2 billing pricing plans component get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_component","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","type":"license_fee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_component = client.v2.billing.pricing_plans.components.retrieve(
        "pricing_plan_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
    end
    should "Test v2 billing pricing plans component post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_component","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","type":"license_fee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_component = client.v2.billing.pricing_plans.components.update(
        "pricing_plan_id_123",
        "id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/components/id_123"
    end
    should "Test v2 billing pricing plans version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.pricing_plan_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","start_date":"1970-01-19T05:07:09.589Z"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_versions = client.v2.billing.pricing_plans.versions.list("pricing_plan_id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/versions"
    end
    should "Test v2 billing pricing plans version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","start_date":"1970-01-19T05:07:09.589Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_version = client.v2.billing.pricing_plans.versions.retrieve(
        "pricing_plan_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plans/pricing_plan_id_123/versions/id_123"
    end
    should "Test v2 billing pricing plan subscription get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.pricing_plan_subscription","billing_group":"billing_group","collection_status":"past_due","collection_status_transitions":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","servicing_status":"pending","servicing_status_transitions":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_subscriptions = client.v2.billing.pricing_plan_subscriptions.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions"
    end
    should "Test v2 billing pricing plan subscription get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_subscription","billing_group":"billing_group","collection_status":"past_due","collection_status_transitions":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","servicing_status":"pending","servicing_status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_subscription = client.v2.billing.pricing_plan_subscriptions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123"
    end
    should "Test v2 billing pricing plan subscription post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_subscription","billing_group":"billing_group","collection_status":"past_due","collection_status_transitions":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","servicing_status":"pending","servicing_status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_subscription = client.v2.billing.pricing_plan_subscriptions.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123"
    end
    should "Test v2 billing pricing plan subscription post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123/remove_discounts"
      ).to_return(
        body: '{"object":"v2.billing.pricing_plan_subscription","billing_group":"billing_group","collection_status":"past_due","collection_status_transitions":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pricing_plan":"pricing_plan","pricing_plan_version":"pricing_plan_version","servicing_status":"pending","servicing_status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      pricing_plan_subscription = client.v2.billing.pricing_plan_subscriptions.remove_discounts("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/pricing_plan_subscriptions/id_123/remove_discounts"
    end
    should "Test v2 billing profile get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles?lookup_keys[0]=lookup_keys"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.profile","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      profiles = client.v2.billing.profiles.list({ lookup_keys: ["lookup_keys"] })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles?lookup_keys[0]=lookup_keys"
    end
    should "Test v2 billing profile post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles").to_return(
        body: '{"object":"v2.billing.profile","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      profile = client.v2.billing.profiles.create({ customer: "customer" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles"
    end
    should "Test v2 billing profile get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles/id_123").to_return(
        body: '{"object":"v2.billing.profile","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      profile = client.v2.billing.profiles.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles/id_123"
    end
    should "Test v2 billing profile post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles/id_123").to_return(
        body: '{"object":"v2.billing.profile","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      profile = client.v2.billing.profiles.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/profiles/id_123"
    end
    should "Test v2 billing rate card get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards").to_return(
        body: '{"data":[{"object":"v2.billing.rate_card","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_cards = client.v2.billing.rate_cards.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards"
    end
    should "Test v2 billing rate card post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards").to_return(
        body: '{"object":"v2.billing.rate_card","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card = client.v2.billing.rate_cards.create({
        currency: "usd",
        display_name: "display_name",
        service_interval: "month",
        service_interval_count: 1_375_336_415,
        tax_behavior: "exclusive",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards"
    end
    should "Test v2 billing rate card get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123").to_return(
        body: '{"object":"v2.billing.rate_card","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card = client.v2.billing.rate_cards.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123"
    end
    should "Test v2 billing rate card post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123").to_return(
        body: '{"object":"v2.billing.rate_card","active":true,"created":"1970-01-12T21:42:34.472Z","currency":"usd","display_name":"display_name","id":"obj_123","live_version":"live_version","livemode":true,"service_cycle":{"interval":"month","interval_count":797691627},"tax_behavior":"exclusive"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card = client.v2.billing.rate_cards.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123"
    end
    should "Test v2 billing rate card post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123/modify_rates"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card_id":"rate_card_id"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_version = client.v2.billing.rate_cards.modify_rates(
        "id_123",
        {
          rates_to_create: [
            {
              metadata: { key: "metadata" },
              metered_item: "metered_item",
              metered_item_data: {
                display_name: "display_name",
                lookup_key: "lookup_key",
                meter: "meter",
                meter_segment_conditions: [
                  {
                    dimension: "dimension",
                    value: "value",
                  },
                ],
                unit_label: "unit_label",
              },
              tiering_mode: "graduated",
              tiers: [
                {
                  flat_amount: "flat_amount",
                  unit_amount: "unit_amount",
                  up_to_decimal: "1387931359.3333333",
                  up_to_inf: "inf",
                },
              ],
              transform_quantity: {
                divide_by: "1592560163",
                round: "down",
              },
              unit_amount: "unit_amount",
            },
          ],
          rates_to_delete: [{ id: "obj_123" }],
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/id_123/modify_rates"
    end
    should "Test v2 billing rate cards custom pricing unit overage rate get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.rate_card_custom_pricing_unit_overage_rate","created":"1970-01-12T21:42:34.472Z","custom_pricing_unit":"custom_pricing_unit","id":"obj_123","livemode":true,"one_time_item":{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"rate_card":"rate_card","rate_card_version":"rate_card_version","unit_amount":"unit_amount"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_custom_pricing_unit_overage_rates = client.v2.billing.rate_cards.custom_pricing_unit_overage_rates.list("rate_card_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates"
    end
    should "Test v2 billing rate cards custom pricing unit overage rate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_custom_pricing_unit_overage_rate","created":"1970-01-12T21:42:34.472Z","custom_pricing_unit":"custom_pricing_unit","id":"obj_123","livemode":true,"one_time_item":{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"rate_card":"rate_card","rate_card_version":"rate_card_version","unit_amount":"unit_amount"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_custom_pricing_unit_overage_rate = client.v2.billing.rate_cards.custom_pricing_unit_overage_rates.create(
        "rate_card_id_123",
        {
          custom_pricing_unit: "custom_pricing_unit",
          one_time_item: "one_time_item",
          unit_amount: "unit_amount",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates"
    end
    should "Test v2 billing rate cards custom pricing unit overage rate delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.billing.rate_cards.custom_pricing_unit_overage_rates.delete(
        "rate_card_id_123",
        "id_123"
      )
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates/id_123"
    end
    should "Test v2 billing rate cards custom pricing unit overage rate get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates/id_123"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_custom_pricing_unit_overage_rate","created":"1970-01-12T21:42:34.472Z","custom_pricing_unit":"custom_pricing_unit","id":"obj_123","livemode":true,"one_time_item":{"object":"v2.billing.one_time_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","livemode":true},"rate_card":"rate_card","rate_card_version":"rate_card_version","unit_amount":"unit_amount"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_custom_pricing_unit_overage_rate = client.v2.billing.rate_cards.custom_pricing_unit_overage_rates.retrieve(
        "rate_card_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/custom_pricing_unit_overage_rates/id_123"
    end
    should "Test v2 billing rate cards rate get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.rate_card_rate","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metered_item":{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]},"rate_card":"rate_card","rate_card_version":"rate_card_version","tiers":[{}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_rates = client.v2.billing.rate_cards.rates.list("rate_card_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates"
    end
    should "Test v2 billing rate cards rate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_rate","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metered_item":{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]},"rate_card":"rate_card","rate_card_version":"rate_card_version","tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_rate = client.v2.billing.rate_cards.rates.create(
        "rate_card_id_123",
        { metered_item: "metered_item" }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates"
    end
    should "Test v2 billing rate cards rate delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.billing.rate_cards.rates.delete("rate_card_id_123", "id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates/id_123"
    end
    should "Test v2 billing rate cards rate get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates/id_123"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_rate","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metered_item":{"object":"v2.billing.metered_item","created":"1970-01-12T21:42:34.472Z","display_name":"display_name","id":"obj_123","invoice_presentation_dimensions":["invoice_presentation_dimensions"],"livemode":true,"meter":"meter","meter_segment_conditions":[{"dimension":"dimension","value":"value"}]},"rate_card":"rate_card","rate_card_version":"rate_card_version","tiers":[{}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_rate = client.v2.billing.rate_cards.rates.retrieve("rate_card_id_123", "id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/rates/id_123"
    end
    should "Test v2 billing rate cards version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.rate_card_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card_id":"rate_card_id"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_versions = client.v2.billing.rate_cards.versions.list("rate_card_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/versions"
    end
    should "Test v2 billing rate cards version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_version","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card_id":"rate_card_id"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_version = client.v2.billing.rate_cards.versions.retrieve(
        "rate_card_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_cards/rate_card_id_123/versions/id_123"
    end
    should "Test v2 billing rate card subscription get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions"
      ).to_return(
        body: '{"data":[{"object":"v2.billing.rate_card_subscription","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card":"rate_card","rate_card_version":"rate_card_version"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_subscriptions = client.v2.billing.rate_card_subscriptions.list
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions"
    end
    should "Test v2 billing rate card subscription post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_subscription","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card":"rate_card","rate_card_version":"rate_card_version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_subscription = client.v2.billing.rate_card_subscriptions.create({
        billing_group: "billing_group",
        rate_card: "rate_card",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions"
    end
    should "Test v2 billing rate card subscription get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_subscription","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card":"rate_card","rate_card_version":"rate_card_version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_subscription = client.v2.billing.rate_card_subscriptions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123"
    end
    should "Test v2 billing rate card subscription post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_subscription","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card":"rate_card","rate_card_version":"rate_card_version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_subscription = client.v2.billing.rate_card_subscriptions.update("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123"
    end
    should "Test v2 billing rate card subscription post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.billing.rate_card_subscription","billing_group":"billing_group","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"rate_card":"rate_card","rate_card_version":"rate_card_version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      rate_card_subscription = client.v2.billing.rate_card_subscriptions.cancel("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/billing/rate_card_subscriptions/id_123/cancel"
    end
    should "Test v2 billing service action post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions").to_return(
        body: '{"object":"v2.billing.service_action","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"service_interval":"month","service_interval_count":1375336415,"type":"credit_grant"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      service_action = client.v2.billing.service_actions.create({
        service_interval: "month",
        service_interval_count: 1_375_336_415,
        type: "credit_grant",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions"
    end
    should "Test v2 billing service action get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions/id_123").to_return(
        body: '{"object":"v2.billing.service_action","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"service_interval":"month","service_interval_count":1375336415,"type":"credit_grant"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      service_action = client.v2.billing.service_actions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions/id_123"
    end
    should "Test v2 billing service action post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions/id_123"
      ).to_return(
        body: '{"object":"v2.billing.service_action","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"service_interval":"month","service_interval_count":1375336415,"type":"credit_grant"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      service_action = client.v2.billing.service_actions.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/service_actions/id_123"
    end
    should "Test v2 commerce product catalog import get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports"
      ).to_return(
        body: '{"data":[{"object":"v2.commerce.product_catalog_import","created":"1970-01-12T21:42:34.472Z","feed_type":"pricing","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"mode":"upsert","status":"awaiting_upload"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      product_catalog_imports = client.v2.commerce.product_catalog.imports.list
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports"
    end
    should "Test v2 commerce product catalog import post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports"
      ).to_return(
        body: '{"object":"v2.commerce.product_catalog_import","created":"1970-01-12T21:42:34.472Z","feed_type":"pricing","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"mode":"upsert","status":"awaiting_upload"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      product_catalog_import = client.v2.commerce.product_catalog.imports.create({
        feed_type: "pricing",
        metadata: { key: "metadata" },
        mode: "upsert",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports"
    end
    should "Test v2 commerce product catalog import get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports/id_123"
      ).to_return(
        body: '{"object":"v2.commerce.product_catalog_import","created":"1970-01-12T21:42:34.472Z","feed_type":"pricing","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"mode":"upsert","status":"awaiting_upload"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      product_catalog_import = client.v2.commerce.product_catalog.imports.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/commerce/product_catalog/imports/id_123"
    end
    should "Test v2 core account get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts").to_return(
        body: '{"data":[{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      accounts = client.v2.core.accounts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts"
    end
    should "Test v2 core account post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts"
    end
    should "Test v2 core account get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123"
    end
    should "Test v2 core account post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123"
    end
    should "Test v2 core account post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/close").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.close("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/close"
    end
    should "Test v2 core account post 4 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/reject").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.reject("id_123", { reason: "fraud_no_intent_to_fulfill" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/reject"
    end
    should "Test v2 core account post 5 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/unreject").to_return(
        body: '{"object":"v2.core.account","applied_configurations":["money_manager"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account = client.v2.core.accounts.unreject("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/unreject"
    end
    should "Test v2 core account post 6 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/update_tax_information_requirements"
      ).to_return(
        body: '{"object":"v2.core.account_tax_information_requirements_update_result","livemode":true,"success":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_tax_information_requirements_update_result = client.v2.core.accounts.update_tax_information_requirements("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/id_123/update_tax_information_requirements"
    end
    should "Test v2 core accounts merge post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/merges"
      ).to_return(
        body: '{"object":"v2.core.account_merge","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"populate_null_target_fields_from_source":true,"source":{"customer":"customer","type":"customer"},"status":"reverted"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_merge = client.v2.core.accounts.merges.create(
        "account_id_123",
        {
          source: {
            customer: "customer",
            type: "customer",
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/merges"
    end
    should "Test v2 core accounts merge get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/merges/id_123"
      ).to_return(
        body: '{"object":"v2.core.account_merge","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"populate_null_target_fields_from_source":true,"source":{"customer":"customer","type":"customer"},"status":"reverted"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_merge = client.v2.core.accounts.merges.retrieve("account_id_123", "id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/merges/id_123"
    end
    should "Test v2 core accounts person get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons"
      ).to_return(
        body: '{"data":[{"object":"v2.core.account_person","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"updated":"1970-01-03T17:07:10.277Z"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_people = client.v2.core.accounts.persons.list("account_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons"
    end
    should "Test v2 core accounts person post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons"
      ).to_return(
        body: '{"object":"v2.core.account_person","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_person = client.v2.core.accounts.persons.create("account_id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons"
    end
    should "Test v2 core accounts person delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.core.accounts.persons.delete("account_id_123", "id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
    end
    should "Test v2 core accounts person get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
      ).to_return(
        body: '{"object":"v2.core.account_person","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_person = client.v2.core.accounts.persons.retrieve("account_id_123", "id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
    end
    should "Test v2 core accounts person post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
      ).to_return(
        body: '{"object":"v2.core.account_person","account":"account","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_person = client.v2.core.accounts.persons.update("account_id_123", "id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/persons/id_123"
    end
    should "Test v2 core accounts person token post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/person_tokens"
      ).to_return(
        body: '{"object":"v2.core.account_person_token","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"used":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_person_token = client.v2.core.accounts.person_tokens.create("account_id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/person_tokens"
    end
    should "Test v2 core accounts person token get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/person_tokens/id_123"
      ).to_return(
        body: '{"object":"v2.core.account_person_token","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"used":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_person_token = client.v2.core.accounts.person_tokens.retrieve(
        "account_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/accounts/account_id_123/person_tokens/id_123"
    end
    should "Test v2 core account evaluation post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_evaluations").to_return(
        body: '{"object":"v2.core.account_evaluation","created":"1970-01-12T21:42:34.472Z","evaluations_triggered":["user_multi_accounting"],"id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_evaluation = client.v2.core.account_evaluations.create({ signals: ["user_affinity"] })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_evaluations"
    end
    should "Test v2 core account link post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_links").to_return(
        body: '{"object":"v2.core.account_link","account":"account","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","livemode":true,"url":"url","use_case":{"type":"account_dashboard"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_link = client.v2.core.account_links.create({
        account: "account",
        use_case: {
          account_dashboard: { refresh_url: "refresh_url" },
          account_onboarding: {
            collection_options: {
              fields: "eventually_due",
              future_requirements: "include",
            },
            refresh_url: "refresh_url",
            return_url: "return_url",
          },
          account_update: {
            collection_options: {
              fields: "eventually_due",
              future_requirements: "include",
            },
            refresh_url: "refresh_url",
            return_url: "return_url",
          },
          recipient_onboarding: {
            collection_options: {
              fields: "eventually_due",
              future_requirements: "include",
            },
            refresh_url: "refresh_url",
            return_url: "return_url",
          },
          recipient_update: {
            collection_options: {
              fields: "eventually_due",
              future_requirements: "include",
            },
            refresh_url: "refresh_url",
            return_url: "return_url",
          },
          type: "account_dashboard",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_links"
    end
    should "Test v2 core account session post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_sessions").to_return(
        body: '{"object":"v2.core.account_session","account":"account","client_secret":"client_secret","components":{"account_management":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"account_onboarding":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"agentic_commerce_settings":{"enabled":true,"scopes":{}},"app_install":{"enabled":true,"scopes":{"allowed_stripe_app_ids":["allowed_stripe_app_ids"]}},"app_viewport":{"enabled":true,"scopes":{"allowed_stripe_app_ids":["allowed_stripe_app_ids"]}},"balance_report":{"enabled":true,"scopes":{}},"balances":{"enabled":true,"scopes":{"create_payout_schedule":"enabled","create_standard_payouts":"disabled","disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"bills":{"enabled":true,"scopes":{"create_outbound_payments":"enabled","disable_stripe_user_authentication":"enabled","manage_bills":"disabled"}},"business_profile_management":{"enabled":true,"scopes":{}},"capital_financing":{"enabled":true,"scopes":{}},"capital_financing_application":{"enabled":true,"scopes":{}},"capital_financing_promotion":{"enabled":true,"scopes":{}},"check_scanning":{"enabled":true,"scopes":{"create_us_paper_check_on_application":"disabled"}},"disputes_list":{"enabled":true,"scopes":{"capture_payments":"disabled","manage_destination_on_behalf_of_charges":"enabled","manage_payment_disputes":"disabled","manage_refund_payments":"disabled","manage_smart_disputes":"enabled"}},"documents":{"enabled":true,"scopes":{}},"export_tax_transactions":{"enabled":true,"scopes":{}},"financial_account_rewards":{"enabled":true,"scopes":{}},"financial_accounts":{"enabled":true,"scopes":{"create_outbound_payments":"enabled","create_payout_schedule":"enabled","disable_stripe_user_authentication":"enabled","manage_bills":"disabled","manage_issuing_cards":"disabled","manage_payout_methods":"enabled"}},"financial_accounts_transactions":{"enabled":true,"scopes":{"capture_payments":"disabled","manage_destination_on_behalf_of_charges":"enabled","manage_issuing_cards":"disabled","manage_issuing_disputes":"disabled","manage_payment_disputes":"disabled","manage_refund_payments":"disabled"}},"instant_payouts_promotion":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"invoice_history":{"enabled":true,"scopes":{}},"issuing_card":{"enabled":true,"scopes":{"manage_issuing_cardholders":"disabled","manage_issuing_cards":"disabled","manage_issuing_disputes":"disabled","manage_issuing_spending_controls":"disabled"}},"issuing_cards_list":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled","manage_issuing_cardholders":"disabled","manage_issuing_cards":"disabled","manage_issuing_disputes":"disabled","manage_issuing_spending_controls":"disabled"}},"network_cost_passthrough_report":{"enabled":true,"scopes":{}},"notification_banner":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"payment_details":{"enabled":true,"scopes":{"capture_payments":"disabled","manage_destination_on_behalf_of_charges":"enabled","manage_payment_disputes":"disabled","manage_refund_payments":"disabled","manage_smart_disputes":"enabled"}},"payment_disputes":{"enabled":true,"scopes":{"manage_destination_on_behalf_of_charges":"enabled","manage_payment_disputes":"disabled","manage_refund_payments":"disabled","manage_smart_disputes":"enabled"}},"payment_method_settings":{"enabled":true,"scopes":{"disable_stripe_user_authentication":"enabled"}},"payments":{"enabled":true,"scopes":{"capture_payments":"disabled","manage_destination_on_behalf_of_charges":"enabled","manage_payment_disputes":"disabled","manage_refund_payments":"disabled","manage_smart_disputes":"enabled"}},"payout_details":{"enabled":true,"scopes":{}},"payout_reconciliation_report":{"enabled":true,"scopes":{}},"payouts":{"enabled":true,"scopes":{"create_payout_schedule":"enabled","create_standard_payouts":"disabled","disable_stripe_user_authentication":"enabled","manage_payout_methods":"enabled"}},"payouts_list":{"enabled":true,"scopes":{}},"product_tax_code_selector":{"enabled":true,"scopes":{}},"reporting_chart":{"enabled":true,"scopes":{}},"tax_registrations":{"enabled":true,"scopes":{}},"tax_settings":{"enabled":true,"scopes":{}},"tax_threshold_monitoring":{"enabled":true,"scopes":{}},"terminal_hardware_orders":{"enabled":true,"scopes":{}},"terminal_hardware_shop":{"enabled":true,"scopes":{}}},"created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_session = client.v2.core.account_sessions.create({
        account: "account",
        components: {
          account_management: { enabled: true },
          account_onboarding: { enabled: true },
          agentic_commerce_settings: { enabled: true },
          app_install: { enabled: true },
          app_viewport: { enabled: true },
          balance_report: { enabled: true },
          balances: { enabled: true },
          bills: { enabled: true },
          business_profile_management: { enabled: true },
          capital_financing: { enabled: true },
          capital_financing_application: { enabled: true },
          capital_financing_promotion: { enabled: true },
          check_scanning: { enabled: true },
          disputes_list: { enabled: true },
          documents: { enabled: true },
          export_tax_transactions: { enabled: true },
          financial_account_rewards: { enabled: true },
          financial_accounts: { enabled: true },
          financial_accounts_transactions: { enabled: true },
          instant_payouts_promotion: { enabled: true },
          invoice_history: { enabled: true },
          issuing_card: { enabled: true },
          issuing_cards_list: { enabled: true },
          network_cost_passthrough_report: { enabled: true },
          notification_banner: { enabled: true },
          payment_details: { enabled: true },
          payment_disputes: { enabled: true },
          payment_method_settings: { enabled: true },
          payments: { enabled: true },
          payout_details: { enabled: true },
          payout_reconciliation_report: { enabled: true },
          payouts: { enabled: true },
          payouts_list: { enabled: true },
          product_tax_code_selector: { enabled: true },
          reporting_chart: { enabled: true },
          tax_registrations: { enabled: true },
          tax_settings: { enabled: true },
          tax_threshold_monitoring: { enabled: true },
          terminal_hardware_orders: { enabled: true },
          terminal_hardware_shop: { enabled: true },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_sessions"
    end
    should "Test v2 core account token post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_tokens").to_return(
        body: '{"object":"v2.core.account_token","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"used":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_token = client.v2.core.account_tokens.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_tokens"
    end
    should "Test v2 core account token get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_tokens/id_123").to_return(
        body: '{"object":"v2.core.account_token","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"used":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_token = client.v2.core.account_tokens.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/account_tokens/id_123"
    end
    should "Test v2 core approval request get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests").to_return(
        body: '{"data":[{"object":"v2.core.approval_request","action":"refund.create","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"requested_by":{"type":"api_key"},"status":"failed"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      approval_requests = client.v2.core.approval_requests.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests"
    end
    should "Test v2 core approval request get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123").to_return(
        body: '{"object":"v2.core.approval_request","action":"refund.create","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"requested_by":{"type":"api_key"},"status":"failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      approval_request = client.v2.core.approval_requests.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123"
    end
    should "Test v2 core approval request post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123").to_return(
        body: '{"object":"v2.core.approval_request","action":"refund.create","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"requested_by":{"type":"api_key"},"status":"failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      approval_request = client.v2.core.approval_requests.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123"
    end
    should "Test v2 core approval request post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.core.approval_request","action":"refund.create","created":"1970-01-12T21:42:34.472Z","expires_at":"1970-01-10T15:36:51.170Z","id":"obj_123","livemode":true,"requested_by":{"type":"api_key"},"status":"failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      approval_request = client.v2.core.approval_requests.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/approval_requests/id_123/cancel"
    end
    should "Test v2 core batch job post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs").to_return(
        body: '{"object":"v2.core.batch_job","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"skip_validation":true,"status":"batch_failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      batch_job = client.v2.core.batch_jobs.create({
        endpoint: {
          http_method: "delete",
          path: "/v1/products",
        },
        skip_validation: true,
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs"
    end
    should "Test v2 core batch job get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs/id_123").to_return(
        body: '{"object":"v2.core.batch_job","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"skip_validation":true,"status":"batch_failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      batch_job = client.v2.core.batch_jobs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs/id_123"
    end
    should "Test v2 core batch job post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs/id_123/cancel").to_return(
        body: '{"object":"v2.core.batch_job","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"skip_validation":true,"status":"batch_failed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      batch_job = client.v2.core.batch_jobs.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/batch_jobs/id_123/cancel"
    end
    should "Test v2 core claimable sandbox post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes").to_return(
        body: '{"object":"v2.core.claimable_sandbox","channel":"testing","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"prefill":{"country":"country","email":"email","name":"name"},"sandbox_details":{"account":"account"},"status":"live"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      claimable_sandbox = client.v2.core.claimable_sandboxes.create({
        enable_mcp_access: true,
        onboarding_link_details: {
          refresh_url: "refresh_url",
          return_url: "return_url",
        },
        prefill: {
          country: "country",
          email: "email",
          name: "name",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes"
    end
    should "Test v2 core claimable sandbox get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes/id_123"
      ).to_return(
        body: '{"object":"v2.core.claimable_sandbox","channel":"testing","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"prefill":{"country":"country","email":"email","name":"name"},"sandbox_details":{"account":"account"},"status":"live"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      claimable_sandbox = client.v2.core.claimable_sandboxes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes/id_123"
    end
    should "Test v2 core claimable sandbox post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes/id_123/renew_onboarding_link"
      ).to_return(
        body: '{"object":"v2.core.claimable_sandbox","channel":"testing","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"prefill":{"country":"country","email":"email","name":"name"},"sandbox_details":{"account":"account"},"status":"live"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      claimable_sandbox = client.v2.core.claimable_sandboxes.renew_onboarding_link("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/claimable_sandboxes/id_123/renew_onboarding_link"
    end
    should "Test v2 core connection session post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/connection_sessions").to_return(
        body: '{"object":"v2.core.connection_session","account":"account","client_secret":"client_secret","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      connection_session = client.v2.core.connection_sessions.create({ account: "account" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/connection_sessions"
    end
    should "Test v2 core connection session get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/connection_sessions/id_123"
      ).to_return(
        body: '{"object":"v2.core.connection_session","account":"account","client_secret":"client_secret","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      connection_session = client.v2.core.connection_sessions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/connection_sessions/id_123"
    end
    should "Test v2 core event get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events").to_return(
        body: '{"data":[{"object":"v2.core.event","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"type"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      events = client.v2.core.events.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events"
    end
    should "Test v2 core event get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events/id_123").to_return(
        body: '{"object":"v2.core.event","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"type"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event = client.v2.core.events.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/events/id_123"
    end
    should "Test v2 core event destination get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations").to_return(
        body: '{"data":[{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destinations = client.v2.core.event_destinations.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations"
    end
    should "Test v2 core event destination post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations").to_return(
        body: '{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destination = client.v2.core.event_destinations.create({
        enabled_events: ["enabled_events"],
        event_payload: "thin",
        name: "name",
        type: "amazon_eventbridge",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations"
    end
    should "Test v2 core event destination delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.core.event_destinations.delete("id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123"
    end
    should "Test v2 core event destination get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123").to_return(
        body: '{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destination = client.v2.core.event_destinations.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123"
    end
    should "Test v2 core event destination post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123"
      ).to_return(
        body: '{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destination = client.v2.core.event_destinations.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123"
    end
    should "Test v2 core event destination post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/disable"
      ).to_return(
        body: '{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destination = client.v2.core.event_destinations.disable("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/disable"
    end
    should "Test v2 core event destination post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/enable"
      ).to_return(
        body: '{"object":"v2.core.event_destination","created":"1970-01-12T21:42:34.472Z","description":"description","enabled_events":["enabled_events"],"event_filters":{"key":{"language":"typescript","typescript":{"source":"source"}}},"event_payload":"thin","id":"obj_123","livemode":true,"name":"name","status":"disabled","type":"amazon_eventbridge","updated":"1970-01-03T17:07:10.277Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event_destination = client.v2.core.event_destinations.enable("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/enable"
    end
    should "Test v2 core event destination post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/ping"
      ).to_return(
        body: '{"object":"v2.core.event","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"type"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      event = client.v2.core.event_destinations.ping("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/event_destinations/id_123/ping"
    end
    should "Test v2 core fee batch get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_batches").to_return(
        body: '{"data":[{"object":"v2.core.fee_batch","amount":{"currency":"usd","value":"value"},"collected_by":{"type":"shared_payment_token_issuer"},"collection_records":[{"amount":{"currency":"usd","value":"value"},"type":"balance_transaction"}],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"billed","status_transitions":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      fee_batches = client.v2.core.fee_batches.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_batches"
    end
    should "Test v2 core fee batch get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_batches/id_123").to_return(
        body: '{"object":"v2.core.fee_batch","amount":{"currency":"usd","value":"value"},"collected_by":{"type":"shared_payment_token_issuer"},"collection_records":[{"amount":{"currency":"usd","value":"value"},"type":"balance_transaction"}],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"billed","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      fee_batch = client.v2.core.fee_batches.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_batches/id_123"
    end
    should "Test v2 core fee entry get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_entries").to_return(
        body: '{"data":[{"object":"v2.core.fee_entry","amount":{"currency":"usd","value":"value"},"charged_by":{"type":"shared_payment_token_issuer"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","incurred_by":{"id":"obj_123","type":"type"},"livemode":true,"reason":"reprice","status":"assessed","type":"referral_fee"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      fee_entries = client.v2.core.fee_entries.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_entries"
    end
    should "Test v2 core fee entry get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_entries/id_123").to_return(
        body: '{"object":"v2.core.fee_entry","amount":{"currency":"usd","value":"value"},"charged_by":{"type":"shared_payment_token_issuer"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","incurred_by":{"id":"obj_123","type":"type"},"livemode":true,"reason":"reprice","status":"assessed","type":"referral_fee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      fee_entry = client.v2.core.fee_entries.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/fee_entries/id_123"
    end
    should "Test v2 core health alert get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts").to_return(
        body: '{"data":[{"object":"v2.core.health.alert","created":"1970-01-12T21:42:34.472Z","documentation_links":[{"label":"label","url":"url"}],"grouping_key":"grouping_key","grouping_type":"incident","id":"obj_123","livemode":true,"severity":"non_critical","started_at":"1970-01-19T03:34:50.959Z","status":"open","summary":"summary","type":"meter_event_summaries_delayed"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      alerts = client.v2.core.health.alerts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts"
    end
    should "Test v2 core health alert get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts/id_123").to_return(
        body: '{"object":"v2.core.health.alert","created":"1970-01-12T21:42:34.472Z","documentation_links":[{"label":"label","url":"url"}],"grouping_key":"grouping_key","grouping_type":"incident","id":"obj_123","livemode":true,"severity":"non_critical","started_at":"1970-01-19T03:34:50.959Z","status":"open","summary":"summary","type":"meter_event_summaries_delayed"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      alert = client.v2.core.health.alerts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts/id_123"
    end
    should "Test v2 core health alerts history get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts/id_123/history"
      ).to_return(
        body: '{"data":[{"object":"v2.core.health.alert_history_entry","at":"1970-01-01T00:00:03.123Z","id":"obj_123","livemode":true,"transition":"impact_updated","type":"meter_event_summaries_delayed"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      alert_history_entries = client.v2.core.health.alerts.history.list("id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/core/health/alerts/id_123/history"
    end
    should "Test v2 core vault gb bank account get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts").to_return(
        body: '{"data":[{"object":"v2.core.vault.gb_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","confirmation_of_payee":{"result":{"created":"1970-01-12T21:42:34.472Z","match_result":"unavailable","matched":{},"message":"message","provided":{"business_type":"personal","name":"name"}},"status":"awaiting_acknowledgement"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      gb_bank_accounts = client.v2.core.vault.gb_bank_accounts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts"
    end
    should "Test v2 core vault gb bank account post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts").to_return(
        body: '{"object":"v2.core.vault.gb_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","confirmation_of_payee":{"result":{"created":"1970-01-12T21:42:34.472Z","match_result":"unavailable","matched":{},"message":"message","provided":{"business_type":"personal","name":"name"}},"status":"awaiting_acknowledgement"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      gb_bank_account = client.v2.core.vault.gb_bank_accounts.create({ currency: "usd" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts"
    end
    should "Test v2 core vault gb bank account get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.gb_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","confirmation_of_payee":{"result":{"created":"1970-01-12T21:42:34.472Z","match_result":"unavailable","matched":{},"message":"message","provided":{"business_type":"personal","name":"name"}},"status":"awaiting_acknowledgement"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      gb_bank_account = client.v2.core.vault.gb_bank_accounts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123"
    end
    should "Test v2 core vault gb bank account post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/archive"
      ).to_return(
        body: '{"object":"v2.core.vault.gb_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","confirmation_of_payee":{"result":{"created":"1970-01-12T21:42:34.472Z","match_result":"unavailable","matched":{},"message":"message","provided":{"business_type":"personal","name":"name"}},"status":"awaiting_acknowledgement"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      gb_bank_account = client.v2.core.vault.gb_bank_accounts.archive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/archive"
    end
    should "Test v2 core vault gb bank account post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/unarchive"
      ).to_return(
        body: '{"object":"v2.core.vault.gb_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","confirmation_of_payee":{"result":{"created":"1970-01-12T21:42:34.472Z","match_result":"unavailable","matched":{},"message":"message","provided":{"business_type":"personal","name":"name"}},"status":"awaiting_acknowledgement"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      gb_bank_account = client.v2.core.vault.gb_bank_accounts.unarchive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/unarchive"
    end
    should "Test v2 core vault network token post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens").to_return(
        body: '{"object":"v2.core.vault.network_token","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"card_on_file","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      network_token = client.v2.core.vault.network_tokens.create({ type: "card" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens"
    end
    should "Test v2 core vault network token post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/create_from_credential"
      ).to_return(
        body: '{"object":"v2.core.vault.network_token","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"card_on_file","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      network_token = client.v2.core.vault.network_tokens.create_from_credential({ type: "card" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/create_from_credential"
    end
    should "Test v2 core vault network token get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.network_token","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"card_on_file","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      network_token = client.v2.core.vault.network_tokens.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/id_123"
    end
    should "Test v2 core vault network token post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/id_123/generate_cryptogram"
      ).to_return(
        body: '{"object":"v2.core.vault.network_token","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"card_on_file","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      network_token = client.v2.core.vault.network_tokens.generate_cryptogram("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens/id_123/generate_cryptogram"
    end
    should "Test v2 core vault outbound route get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes").to_return(
        body: '{"data":[{"object":"v2.core.vault.outbound_route","content_type":"FORM_URLENCODED","created":"1970-01-12T21:42:34.472Z","host":"host","id":"obj_123","livemode":true,"name":"name","operation":{"type":"POST"},"proxy_url":"proxy_url"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_routes = client.v2.core.vault.outbound_routes.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes"
    end
    should "Test v2 core vault outbound route post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes").to_return(
        body: '{"object":"v2.core.vault.outbound_route","content_type":"FORM_URLENCODED","created":"1970-01-12T21:42:34.472Z","host":"host","id":"obj_123","livemode":true,"name":"name","operation":{"type":"POST"},"proxy_url":"proxy_url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_route = client.v2.core.vault.outbound_routes.create({
        content_type: "FORM_URLENCODED",
        host: "host",
        name: "name",
        operation: { type: "POST" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes"
    end
    should "Test v2 core vault outbound route delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.core.vault.outbound_routes.delete("id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
    end
    should "Test v2 core vault outbound route get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.outbound_route","content_type":"FORM_URLENCODED","created":"1970-01-12T21:42:34.472Z","host":"host","id":"obj_123","livemode":true,"name":"name","operation":{"type":"POST"},"proxy_url":"proxy_url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_route = client.v2.core.vault.outbound_routes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
    end
    should "Test v2 core vault outbound route post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.outbound_route","content_type":"FORM_URLENCODED","created":"1970-01-12T21:42:34.472Z","host":"host","id":"obj_123","livemode":true,"name":"name","operation":{"type":"POST"},"proxy_url":"proxy_url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_route = client.v2.core.vault.outbound_routes.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/outbound_routes/id_123"
    end
    should "Test v2 core vault us bank account get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts").to_return(
        body: '{"data":[{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_accounts = client.v2.core.vault.us_bank_accounts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts"
    end
    should "Test v2 core vault us bank account post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts").to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.create({
        account_number: "account_number",
        currency: "usd",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts"
    end
    should "Test v2 core vault us bank account get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123"
    end
    should "Test v2 core vault us bank account post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123"
    end
    should "Test v2 core vault us bank account post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/archive"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.archive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/archive"
    end
    should "Test v2 core vault us bank account post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.confirm_microdeposits("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
    end
    should "Test v2 core vault us bank account post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/send_microdeposits"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.send_microdeposits("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/send_microdeposits"
    end
    should "Test v2 core vault us bank account post 6 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/unarchive"
      ).to_return(
        body: '{"object":"v2.core.vault.us_bank_account","archived":true,"bank_account_type":"savings","bank_name":"bank_name","created":"1970-01-12T21:42:34.472Z","id":"obj_123","last4":"last4","livemode":true,"restricted":true,"supported_currencies":["supported_currencies"],"verification":{"status":"verification_failed"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      us_bank_account = client.v2.core.vault.us_bank_accounts.unarchive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/unarchive"
    end
    should "Test v2 data analytics metric query post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/analytics/metric_query").to_return(
        body: '{"object":"v2.data.analytics.metric_query_result","created":"1970-01-12T21:42:34.472Z","data":[{"dimensions":{"key":"dimensions"},"id":"obj_123","results":[{"metric":"metric","name":"name","value":"111972721"}],"timestamp":"1970-01-01T15:18:46.294Z"}],"id":"obj_123","livemode":true,"refreshed_at":"1970-01-01T11:25:45.896Z"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      metric_query_result = client.v2.data.analytics.metric_query.create({
        ends_at: "1970-01-19T14:12:09.638Z",
        granularity: "week",
        metrics: [
          {
            id: "obj_123",
            name: "name",
          },
        ],
        starts_at: "1970-01-25T15:13:01.215Z",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/analytics/metric_query"
    end
    should "Test v2 data operation search post required (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/operations/search").to_return(
        body: '{"object":"v2.data.search_result_list","context":{"business_concepts":[{"definition":"definition","term":"term"}],"domain":"domain","guidance":"guidance"},"data":[{"description":"description","execution_spec":{"execution_url":"execution_url","http_method":"GET","id":"obj_123"},"extended_description":"extended_description","id":"obj_123","name":"name","object_type":"object_type","reference_url":"reference_url","refreshed_at":"1970-01-01T11:25:45.896Z","relevance_score":"1104594632","catalog":"schemas","schemas":{"columns":[{"description":"description","foreign_keys_from":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"foreign_keys_to":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"is_primary_key":true,"name":"name","type":"bigint"}],"dataset":"analytical","relevant_reports":[{"description":"description","id":"obj_123","name":"name","reference_url":"reference_url"}]}}],"livemode":true,"next_page_url":"next_page_url","previous_page_url":"previous_page_url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      search_result_list = client.v2.data.operations.search({ query: "query" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/operations/search"
    end
    should "Test v2 data operation search post all (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/operations/search").to_return(
        body: '{"object":"v2.data.search_result_list","context":{"business_concepts":[{"definition":"definition","term":"term"}],"domain":"domain","guidance":"guidance"},"data":[{"description":"description","execution_spec":{"execution_url":"execution_url","http_method":"GET","id":"obj_123"},"extended_description":"extended_description","id":"obj_123","name":"name","object_type":"object_type","reference_url":"reference_url","refreshed_at":"1970-01-01T11:25:45.896Z","relevance_score":"1104594632","catalog":"schemas","schemas":{"columns":[{"description":"description","foreign_keys_from":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"foreign_keys_to":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"is_primary_key":true,"name":"name","type":"bigint"}],"dataset":"analytical","relevant_reports":[{"description":"description","id":"obj_123","name":"name","reference_url":"reference_url"}]}}],"livemode":true,"next_page_url":"next_page_url","previous_page_url":"previous_page_url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      search_result_list = client.v2.data.operations.search({
        catalogs: ["schemas"],
        limit: 102_976_443,
        page: "page",
        query: "query",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/operations/search"
    end
    should "Test v2 data query run post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/query_runs").to_return(
        body: '{"object":"v2.data.query_run","created":"1970-01-12T21:42:34.472Z","dataset":"analytical","format":"csv","id":"obj_123","livemode":true,"query":{},"status":"running"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      query_run = client.v2.data.query_runs.create({
        dataset: "analytical",
        format: "csv",
        query: { sql: "sql" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/query_runs"
    end
    should "Test v2 data query run get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/query_runs/id_123").to_return(
        body: '{"object":"v2.data.query_run","created":"1970-01-12T21:42:34.472Z","dataset":"analytical","format":"csv","id":"obj_123","livemode":true,"query":{},"status":"running"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      query_run = client.v2.data.query_runs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/query_runs/id_123"
    end
    should "Test v2 data report get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/reports").to_return(
        body: '{"data":[{"object":"v2.data.report","description":"description","id":"obj_123","livemode":true,"name":"name"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reports = client.v2.data.reports.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/reports"
    end
    should "Test v2 data report get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/reports/id_123").to_return(
        body: '{"object":"v2.data.report","description":"description","id":"obj_123","livemode":true,"name":"name"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report = client.v2.data.reports.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/reports/id_123"
    end
    should "Test v2 data report run post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/report_runs").to_return(
        body: '{"object":"v2.data.report_run","created":"1970-01-12T21:42:34.472Z","format":"csv","id":"obj_123","livemode":true,"name":"name","parameters":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"report":"report","status":"running"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v2.data.report_runs.create({
        format: "csv",
        parameters: {
          int_key: 123,
          string_key: "value",
          boolean_key: true,
          object_key: {
            object_int_key: 123,
            object_string_key: "value",
            object_boolean_key: true,
          },
          array_key: [1, 2, 3],
        },
        report: {
          id: "obj_123",
          name: "name",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/report_runs"
    end
    should "Test v2 data report run get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/report_runs/id_123").to_return(
        body: '{"object":"v2.data.report_run","created":"1970-01-12T21:42:34.472Z","format":"csv","id":"obj_123","livemode":true,"name":"name","parameters":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"report":"report","status":"running"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v2.data.report_runs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/report_runs/id_123"
    end
    should "Test v2 data reporting query run post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/data/reporting/query_runs").to_return(
        body: '{"object":"v2.data.reporting.query_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"sql":"sql","status":"failed","status_details":{"key":{}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      query_run = client.v2.data.reporting.query_runs.create({ sql: "sql" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/data/reporting/query_runs"
    end
    should "Test v2 data reporting query run get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/data/reporting/query_runs/id_123"
      ).to_return(
        body: '{"object":"v2.data.reporting.query_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"sql":"sql","status":"failed","status_details":{"key":{}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      query_run = client.v2.data.reporting.query_runs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/reporting/query_runs/id_123"
    end
    should "Test v2 data schema get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/schemas").to_return(
        body: '{"data":[{"object":"v2.data.schema","columns":[{"description":"description","foreign_keys_from":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"foreign_keys_to":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"is_primary_key":true,"name":"name","type":"bigint"}],"dataset":"analytical","description":"description","id":"obj_123","livemode":true,"name":"name","refreshed_at":"1970-01-01T11:25:45.896Z","relevant_reports":[{"description":"description","id":"obj_123","name":"name"}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      schemas = client.v2.data.schemas.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/schemas"
    end
    should "Test v2 data schema get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/data/schemas/id_123").to_return(
        body: '{"object":"v2.data.schema","columns":[{"description":"description","foreign_keys_from":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"foreign_keys_to":[{"column":"column","schema":"schema","schema_name":"schema_name"}],"is_primary_key":true,"name":"name","type":"bigint"}],"dataset":"analytical","description":"description","id":"obj_123","livemode":true,"name":"name","refreshed_at":"1970-01-01T11:25:45.896Z","relevant_reports":[{"description":"description","id":"obj_123","name":"name"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      schema = client.v2.data.schemas.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/data/schemas/id_123"
    end
    should "Test v2 extend extension get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions").to_return(
        body: '{"data":[{"object":"v2.extend.extension","created":"1970-01-12T21:42:34.472Z","id":"obj_123","in_use":true,"interface_id":"interface_id","livemode":true,"name":"name"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      extensions = client.v2.extend.extensions.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions"
    end
    should "Test v2 extend extension get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123"
      ).to_return(
        body: '{"object":"v2.extend.extension","created":"1970-01-12T21:42:34.472Z","id":"obj_123","in_use":true,"interface_id":"interface_id","livemode":true,"name":"name"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      extension = client.v2.extend.extensions.retrieve("extension_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123"
    end
    should "Test v2 extend extensions version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.extend.extension_version","created":"1970-01-12T21:42:34.472Z","extension":"extension","id":"obj_123","in_use":true,"livemode":true,"parent_details":{"id":"obj_123","interface_id":"interface_id","name":"name"},"schemas":{"configuration":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"},"input":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"},"output":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"}},"status":"archived","version":"version"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      extension_versions = client.v2.extend.extensions.versions.list("extension_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions"
    end
    should "Test v2 extend extensions version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions/extension_version_id_123"
      ).to_return(
        body: '{"object":"v2.extend.extension_version","created":"1970-01-12T21:42:34.472Z","extension":"extension","id":"obj_123","in_use":true,"livemode":true,"parent_details":{"id":"obj_123","interface_id":"interface_id","name":"name"},"schemas":{"configuration":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"},"input":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"},"output":{"json_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"json_schema"}},"status":"archived","version":"version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      extension_version = client.v2.extend.extensions.versions.retrieve(
        "extension_id_123",
        "extension_version_id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions/extension_version_id_123"
    end
    should "Test v2 extend extensions version post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions/extension_version_id_123/invoke"
      ).to_return(
        body: '{"object":"v2.extend.extension_run","account":"account","completed_at":"1970-01-05T17:45:46.073Z","created":"1970-01-12T21:42:34.472Z","extension_version":"extension_version","id":"obj_123","input":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"livemode":true,"started_at":"1970-01-19T03:34:50.959Z","status":"failed","status_details":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      extension_run = client.v2.extend.extensions.versions.invoke(
        "extension_id_123",
        "extension_version_id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/extend/extensions/extension_id_123/versions/extension_version_id_123/invoke"
    end
    should "Test v2 extend object definition get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions").to_return(
        body: '{"data":[{"object":"v2.extend.object_definition","api_name_plural":"api_name_plural","api_name_singular":"api_name_singular","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      object_definitions = client.v2.extend.object_definitions.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions"
    end
    should "Test v2 extend object definition get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/id_123"
      ).to_return(
        body: '{"object":"v2.extend.object_definition","api_name_plural":"api_name_plural","api_name_singular":"api_name_singular","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_version":"latest_version","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      object_definition = client.v2.extend.object_definitions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/id_123"
    end
    should "Test v2 extend object definitions version get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/object_definition_id_123/versions"
      ).to_return(
        body: '{"data":[{"object":"v2.extend.object_definition_version","created":"1970-01-12T21:42:34.472Z","display_name_plural":"display_name_plural","display_name_singular":"display_name_singular","id":"obj_123","livemode":true,"object_definition":"object_definition","parent_details":{"api_name_plural":"api_name_plural","api_name_singular":"api_name_singular","id":"obj_123"},"properties":{"key":{"type":"array"}},"version":"version"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      object_definition_versions = client.v2.extend.object_definitions.versions.list("object_definition_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/object_definition_id_123/versions"
    end
    should "Test v2 extend object definitions version get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/object_definition_id_123/versions/id_123"
      ).to_return(
        body: '{"object":"v2.extend.object_definition_version","created":"1970-01-12T21:42:34.472Z","display_name_plural":"display_name_plural","display_name_singular":"display_name_singular","id":"obj_123","livemode":true,"object_definition":"object_definition","parent_details":{"api_name_plural":"api_name_plural","api_name_singular":"api_name_singular","id":"obj_123"},"properties":{"key":{"type":"array"}},"version":"version"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      object_definition_version = client.v2.extend.object_definitions.versions.retrieve(
        "object_definition_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/object_definitions/object_definition_id_123/versions/id_123"
    end
    should "Test v2 extend workflow get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows").to_return(
        body: '{"data":[{"object":"v2.extend.workflow","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"draft","title":"title","triggers":[{"type":"event_trigger"}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      workflows = client.v2.extend.workflows.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows"
    end
    should "Test v2 extend workflow get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows/id_123").to_return(
        body: '{"object":"v2.extend.workflow","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"draft","title":"title","triggers":[{"type":"event_trigger"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      workflow = client.v2.extend.workflows.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows/id_123"
    end
    should "Test v2 extend workflow post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows/id_123/invoke"
      ).to_return(
        body: '{"object":"v2.extend.workflow_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"failed","status_transitions":{},"trigger":{"type":"event_trigger"},"workflow":"workflow"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      workflow_run = client.v2.extend.workflows.invoke(
        "id_123",
        {
          input_parameters: {
            int_key: 123,
            string_key: "value",
            boolean_key: true,
            object_key: {
              object_int_key: 123,
              object_string_key: "value",
              object_boolean_key: true,
            },
            array_key: [1, 2, 3],
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflows/id_123/invoke"
    end
    should "Test v2 extend workflow run get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflow_runs").to_return(
        body: '{"data":[{"object":"v2.extend.workflow_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"failed","status_transitions":{},"trigger":{"type":"event_trigger"},"workflow":"workflow"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      workflow_runs = client.v2.extend.workflow_runs.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflow_runs"
    end
    should "Test v2 extend workflow run get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflow_runs/id_123").to_return(
        body: '{"object":"v2.extend.workflow_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"failed","status_transitions":{},"trigger":{"type":"event_trigger"},"workflow":"workflow"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      workflow_run = client.v2.extend.workflow_runs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/extend/workflow_runs/id_123"
    end
    should "Test v2 iam activity log get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/activity_logs").to_return(
        body: '{"data":[{"object":"v2.iam.activity_log","actor":{"type":"api_key"},"context":"context","created":"1970-01-12T21:42:34.472Z","details":{"type":"scim"},"id":"obj_123","livemode":true,"type":"anomaly_detection_settings_updated"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      activity_logs = client.v2.iam.activity_logs.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/activity_logs"
    end
    should "Test v2 iam activity log get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/activity_logs/id_123").to_return(
        body: '{"object":"v2.iam.activity_log","actor":{"type":"api_key"},"context":"context","created":"1970-01-12T21:42:34.472Z","details":{"type":"scim"},"id":"obj_123","livemode":true,"type":"anomaly_detection_settings_updated"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      activity_log = client.v2.iam.activity_logs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/activity_logs/id_123"
    end
    should "Test v2 iam api key get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys").to_return(
        body: '{"data":[{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_keys = client.v2.iam.api_keys.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys"
    end
    should "Test v2 iam api key post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys").to_return(
        body: '{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_key = client.v2.iam.api_keys.create({ type: "publishable_key" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys"
    end
    should "Test v2 iam api key get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123").to_return(
        body: '{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_key = client.v2.iam.api_keys.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123"
    end
    should "Test v2 iam api key post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123").to_return(
        body: '{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_key = client.v2.iam.api_keys.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123"
    end
    should "Test v2 iam api key post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123/expire").to_return(
        body: '{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_key = client.v2.iam.api_keys.expire("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123/expire"
    end
    should "Test v2 iam api key post 4 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123/rotate").to_return(
        body: '{"object":"v2.iam.api_key","created":"1970-01-12T21:42:34.472Z","id":"obj_123","ip_allowlist":["ip_allowlist"],"livemode":true,"status":"active","type":"publishable_key"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      api_key = client.v2.iam.api_keys.rotate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/iam/api_keys/id_123/rotate"
    end
    should "Test v2 money management adjustment get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/adjustments").to_return(
        body: '{"data":[{"object":"v2.money_management.adjustment","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      adjustments = client.v2.money_management.adjustments.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/adjustments"
    end
    should "Test v2 money management adjustment get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/adjustments/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.adjustment","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      adjustment = client.v2.money_management.adjustments.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/adjustments/id_123"
    end
    should "Test v2 money management currency conversion get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.currency_conversion","balance_type":"payments","base_rate":"base_rate","created":"1970-01-12T21:42:34.472Z","from":{"amount":{"currency":"USD","value":96}},"id":"obj_123","livemode":true,"to":{"amount":{"currency":"USD","value":96}}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      currency_conversions = client.v2.money_management.currency_conversions.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
    end
    should "Test v2 money management currency conversion post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
      ).to_return(
        body: '{"object":"v2.money_management.currency_conversion","balance_type":"payments","base_rate":"base_rate","created":"1970-01-12T21:42:34.472Z","from":{"amount":{"currency":"USD","value":96}},"id":"obj_123","livemode":true,"to":{"amount":{"currency":"USD","value":96}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      currency_conversion = client.v2.money_management.currency_conversions.create({
        from: {
          amount: {
            currency: "USD",
            value: 96,
          },
          currency: "usd",
        },
        to: {
          amount: {
            currency: "USD",
            value: 96,
          },
          currency: "usd",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
    end
    should "Test v2 money management currency conversion get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.currency_conversion","balance_type":"payments","base_rate":"base_rate","created":"1970-01-12T21:42:34.472Z","from":{"amount":{"currency":"USD","value":96}},"id":"obj_123","livemode":true,"to":{"amount":{"currency":"USD","value":96}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      currency_conversion = client.v2.money_management.currency_conversions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions/id_123"
    end
    should "Test v2 money management debit dispute get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.debit_dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"received_debit":"received_debit","status":"failed","type":"bank_transfer"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      debit_disputes = client.v2.money_management.debit_disputes.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes"
    end
    should "Test v2 money management debit dispute post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes"
      ).to_return(
        body: '{"object":"v2.money_management.debit_dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"received_debit":"received_debit","status":"failed","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      debit_dispute = client.v2.money_management.debit_disputes.create({
        received_debit: "received_debit",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes"
    end
    should "Test v2 money management debit dispute get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.debit_dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"received_debit":"received_debit","status":"failed","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      debit_dispute = client.v2.money_management.debit_disputes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/debit_disputes/id_123"
    end
    should "Test v2 money management dispute get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes").to_return(
        body: '{"data":[{"object":"v2.money_management.dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"reason":"other","status":"lost","target":{"type":"received_debit"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      disputes = client.v2.money_management.disputes.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes"
    end
    should "Test v2 money management dispute post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes").to_return(
        body: '{"object":"v2.money_management.dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"reason":"other","status":"lost","target":{"type":"received_debit"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v2.money_management.disputes.create({
        reason: "other",
        target: {
          received_debit: "received_debit",
          type: "received_debit",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes"
    end
    should "Test v2 money management dispute get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.dispute","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"reason":"other","status":"lost","target":{"type":"received_debit"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute = client.v2.money_management.disputes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/disputes/id_123"
    end
    should "Test v2 money management dispute adjustment get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/dispute_adjustments"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.dispute_adjustment","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"related_dispute":{"type":"dispute"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute_adjustments = client.v2.money_management.dispute_adjustments.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/dispute_adjustments"
    end
    should "Test v2 money management dispute adjustment get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/dispute_adjustments/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.dispute_adjustment","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"related_dispute":{"type":"dispute"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      dispute_adjustment = client.v2.money_management.dispute_adjustments.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/dispute_adjustments/id_123"
    end
    should "Test v2 money management earned credit get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/earned_credits"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.earned_credit","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"succeeded","status_transitions":{},"type":"interest"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      earned_credits = client.v2.money_management.earned_credits.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/earned_credits"
    end
    should "Test v2 money management earned credit get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/earned_credits/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.earned_credit","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"succeeded","status_transitions":{},"type":"interest"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      earned_credit = client.v2.money_management.earned_credits.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/earned_credits/id_123"
    end
    should "Test v2 money management financial account get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.financial_account","balance":{"available":{"key":{"currency":"USD","value":35}},"inbound_pending":{"key":{"currency":"USD","value":11}},"outbound_pending":{"key":{"currency":"USD","value":60}}},"country":"country","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"closed","type":"other"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_accounts = client.v2.money_management.financial_accounts.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
    end
    should "Test v2 money management financial account post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account","balance":{"available":{"key":{"currency":"USD","value":35}},"inbound_pending":{"key":{"currency":"USD","value":11}},"outbound_pending":{"key":{"currency":"USD","value":60}}},"country":"country","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"closed","type":"other"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v2.money_management.financial_accounts.create({ type: "credit" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
    end
    should "Test v2 money management financial account get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account","balance":{"available":{"key":{"currency":"USD","value":35}},"inbound_pending":{"key":{"currency":"USD","value":11}},"outbound_pending":{"key":{"currency":"USD","value":60}}},"country":"country","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"closed","type":"other"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v2.money_management.financial_accounts.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123"
    end
    should "Test v2 money management financial account post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account","balance":{"available":{"key":{"currency":"USD","value":35}},"inbound_pending":{"key":{"currency":"USD","value":11}},"outbound_pending":{"key":{"currency":"USD","value":60}}},"country":"country","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"closed","type":"other"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v2.money_management.financial_accounts.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123"
    end
    should "Test v2 money management financial account post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/close"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account","balance":{"available":{"key":{"currency":"USD","value":35}},"inbound_pending":{"key":{"currency":"USD","value":11}},"outbound_pending":{"key":{"currency":"USD","value":60}}},"country":"country","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"closed","type":"other"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account = client.v2.money_management.financial_accounts.close("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/close"
    end
    should "Test v2 money management financial accounts statement get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/financial_account_id_123/statements"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.financial_account_statement","created":"1970-01-12T21:42:34.472Z","ending_balance":{"key":{"currency":"USD","value":40}},"financial_account":"financial_account","id":"obj_123","livemode":true,"period":{"end_date":"end_date","start_date":"start_date"},"starting_balance":{"key":{"currency":"USD","value":33}},"status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account_statements = client.v2.money_management.financial_accounts.statements.list("financial_account_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/financial_account_id_123/statements"
    end
    should "Test v2 money management financial accounts statement get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/financial_account_id_123/statements/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account_statement","created":"1970-01-12T21:42:34.472Z","ending_balance":{"key":{"currency":"USD","value":40}},"financial_account":"financial_account","id":"obj_123","livemode":true,"period":{"end_date":"end_date","start_date":"start_date"},"starting_balance":{"key":{"currency":"USD","value":33}},"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account_statement = client.v2.money_management.financial_accounts.statements.retrieve(
        "financial_account_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/financial_account_id_123/statements/id_123"
    end
    should "Test v2 money management financial accounts wallet export get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/wallet_export"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account_wallet_export","financial_account":"financial_account","livemode":true,"status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account_wallet_export = client.v2.money_management.financial_accounts.wallet_export.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/wallet_export"
    end
    should "Test v2 money management financial accounts wallet export post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/wallet_export/export_credentials"
      ).to_return(
        body: '{"object":"v2.money_management.financial_account_wallet_export_credentials","credentials_available_until":"1970-01-18T02:11:26.629Z","livemode":true,"wallets":[{"address":"address","credentials_encrypted":{"ciphertext":"ciphertext","encapsulated_key":"encapsulated_key","type":"hpke"},"currency_networks":{"key":"tempo"},"network_type":"ethereum"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_account_wallet_export_credentials = client.v2.money_management.financial_accounts.wallet_export.export_credentials(
        "id_123",
        {
          encryption: {
            recipient_public_key: "recipient_public_key",
            type: "hpke",
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/wallet_export/export_credentials"
    end
    should "Test v2 money management financial address get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.financial_address","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"settlement_currency":"usd","status":"failed","type":"bank_account"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_addresses = client.v2.money_management.financial_addresses.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
    end
    should "Test v2 money management financial address post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
      ).to_return(
        body: '{"object":"v2.money_management.financial_address","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"settlement_currency":"usd","status":"failed","type":"bank_account"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_address = client.v2.money_management.financial_addresses.create({
        financial_account: "financial_account",
        type: "bank_account",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
    end
    should "Test v2 money management financial address get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.financial_address","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"settlement_currency":"usd","status":"failed","type":"bank_account"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_address = client.v2.money_management.financial_addresses.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses/id_123"
    end
    should "Test v2 money management funding intent get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intents = client.v2.money_management.funding_intents.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
    end
    should "Test v2 money management funding intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
      ).to_return(
        body: '{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intent = client.v2.money_management.funding_intents.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        to: {
          currency: "usd",
          financial_account: "financial_account",
        },
        type: "check",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
    end
    should "Test v2 money management funding intent get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intent = client.v2.money_management.funding_intents.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123"
    end
    should "Test v2 money management funding intent post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intent = client.v2.money_management.funding_intents.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123"
    end
    should "Test v2 money management funding intent post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intent = client.v2.money_management.funding_intents.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123/cancel"
    end
    should "Test v2 money management funding intent post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123/confirm"
      ).to_return(
        body: '{"object":"v2.money_management.funding_intent","amount":{"currency":"USD","value":96},"cancelable":true,"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"canceled","status_transitions":{},"to":{"currency":"usd","financial_account":"financial_account"},"type":"check"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_intent = client.v2.money_management.funding_intents.confirm("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents/id_123/confirm"
    end
    should "Test v2 money management funding session post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_sessions"
      ).to_return(
        body: '{"object":"v2.money_management.funding_session","account":"account","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","financial_address_options":{},"financial_address_types":["bank_account"],"id":"obj_123","livemode":true,"return_url":"return_url","url":"url"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      funding_session = client.v2.money_management.funding_sessions.create({
        account: "account",
        financial_account: "financial_account",
        financial_address_options: { crypto_wallet: { settlement_currency: "usd" } },
        financial_address_types: ["bank_account"],
        return_url: "return_url",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_sessions"
    end
    should "Test v2 money management inbound funding get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_fundings"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.inbound_funding","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"check_failed"}],"id":"obj_123","livemode":true,"status":"failed","to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_fundings = client.v2.money_management.inbound_fundings.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_fundings"
    end
    should "Test v2 money management inbound funding get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_fundings/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_funding","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"check_failed"}],"id":"obj_123","livemode":true,"status":"failed","to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_funding = client.v2.money_management.inbound_fundings.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_fundings/id_123"
    end
    should "Test v2 money management inbound transfer get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.inbound_transfer","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"},"transfer_history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"bank_debit_failed"}]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfers = client.v2.money_management.inbound_transfers.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers"
    end
    should "Test v2 money management inbound transfer post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"},"transfer_history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"bank_debit_failed"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v2.money_management.inbound_transfers.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        from: {
          currency: "usd",
          payment_method: "payment_method",
        },
        to: {
          currency: "usd",
          financial_account: "financial_account",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers"
    end
    should "Test v2 money management inbound transfer get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"},"transfer_history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"bank_debit_failed"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v2.money_management.inbound_transfers.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfers/id_123"
    end
    should "Test v2 money management inbound transfer mandate get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.inbound_transfer_mandate","created":"1970-01-12T21:42:34.472Z","credential":"credential","id":"obj_123","livemode":true,"status":"expired","status_details":{},"status_transitions":{},"type":"nz_becs","user_accepted_details":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer_mandates = client.v2.money_management.inbound_transfer_mandates.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates"
    end
    should "Test v2 money management inbound transfer mandate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer_mandate","created":"1970-01-12T21:42:34.472Z","credential":"credential","id":"obj_123","livemode":true,"status":"expired","status_details":{},"status_transitions":{},"type":"nz_becs","user_accepted_details":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer_mandate = client.v2.money_management.inbound_transfer_mandates.create({
        credential: "credential",
        type: "nz_becs",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates"
    end
    should "Test v2 money management inbound transfer mandate get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer_mandate","created":"1970-01-12T21:42:34.472Z","credential":"credential","id":"obj_123","livemode":true,"status":"expired","status_details":{},"status_transitions":{},"type":"nz_becs","user_accepted_details":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer_mandate = client.v2.money_management.inbound_transfer_mandates.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates/id_123"
    end
    should "Test v2 money management inbound transfer mandate post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer_mandate","created":"1970-01-12T21:42:34.472Z","credential":"credential","id":"obj_123","livemode":true,"status":"expired","status_details":{},"status_transitions":{},"type":"nz_becs","user_accepted_details":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer_mandate = client.v2.money_management.inbound_transfer_mandates.cancel("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/money_management/inbound_transfer_mandates/id_123/cancel"
    end
    should "Test v2 money management outbound payment get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.outbound_payment","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"recipient_notification":{"setting":"configured"},"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"recipient":"recipient"},"trace_id":{"status":"pending"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payments = client.v2.money_management.outbound_payments.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
    end
    should "Test v2 money management outbound payment post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_payment","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"recipient_notification":{"setting":"configured"},"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"recipient":"recipient"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v2.money_management.outbound_payments.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        from: {
          currency: "usd",
          financial_account: "financial_account",
        },
        to: {
          currency: "usd",
          payout_method: "payout_method",
          payout_method_options: {
            bank_account: {
              preferred_network_options: {
                ach: {
                  addenda: "addenda",
                  submission: "next_day",
                  transaction_purpose: "payroll",
                },
              },
              preferred_networks: ["sepa_instant"],
            },
            check_send: {
              attachment_file: "attachment_file",
              memo: "memo",
              shipping_speed: "priority",
              signature: "signature",
            },
          },
          recipient: "recipient",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
    end
    should "Test v2 money management outbound payment get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_payment","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"recipient_notification":{"setting":"configured"},"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"recipient":"recipient"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v2.money_management.outbound_payments.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123"
    end
    should "Test v2 money management outbound payment post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_payment","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"recipient_notification":{"setting":"configured"},"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"recipient":"recipient"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment = client.v2.money_management.outbound_payments.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
    end
    should "Test v2 money management outbound payment quote post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payment_quotes"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_payment_quote","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","estimated_fees":[{"amount":{"currency":"USD","value":96},"type":"instant_payout_fee"}],"from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"fx_quote":{"lock_duration":"five_minutes","lock_status":"active","rates":{"key":{"exchange_rate":"exchange_rate"}},"to_currency":"usd"},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method","recipient":"recipient"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment_quote = client.v2.money_management.outbound_payment_quotes.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        from: {
          currency: "usd",
          financial_account: "financial_account",
        },
        to: {
          currency: "usd",
          payout_method: "payout_method",
          payout_method_options: {
            bank_account: {
              preferred_network_options: {
                ach: {
                  addenda: "addenda",
                  submission: "next_day",
                  transaction_purpose: "payroll",
                },
              },
              preferred_networks: ["sepa_instant"],
            },
          },
          recipient: "recipient",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payment_quotes"
    end
    should "Test v2 money management outbound payment quote get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payment_quotes/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_payment_quote","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","estimated_fees":[{"amount":{"currency":"USD","value":96},"type":"instant_payout_fee"}],"from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"fx_quote":{"lock_duration":"five_minutes","lock_status":"active","rates":{"key":{"exchange_rate":"exchange_rate"}},"to_currency":"usd"},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method","recipient":"recipient"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_payment_quote = client.v2.money_management.outbound_payment_quotes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payment_quotes/id_123"
    end
    should "Test v2 money management outbound setup intent get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intents = client.v2.money_management.outbound_setup_intents.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
    end
    should "Test v2 money management outbound setup intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.create
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
    end
    should "Test v2 money management outbound setup intent post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/create_from_financial_connections"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.create_from_financial_connections
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/create_from_financial_connections"
    end
    should "Test v2 money management outbound setup intent post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/create_from_token"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.create_from_token({
        token: "token",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/create_from_token"
    end
    should "Test v2 money management outbound setup intent get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.retrieve("id_123")
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123"
    end
    should "Test v2 money management outbound setup intent post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123"
    end
    should "Test v2 money management outbound setup intent post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_setup_intent","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"status":"requires_payout_method","usage_intent":"payment"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_setup_intent = client.v2.money_management.outbound_setup_intents.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents/id_123/cancel"
    end
    should "Test v2 money management outbound transfer get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.outbound_transfer","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method"},"trace_id":{"status":"pending"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfers = client.v2.money_management.outbound_transfers.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers"
    end
    should "Test v2 money management outbound transfer post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_transfer","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v2.money_management.outbound_transfers.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        from: {
          currency: "usd",
          financial_account: "financial_account",
        },
        to: {
          currency: "usd",
          payout_method: "payout_method",
          payout_method_options: {
            bank_account: {
              preferred_network_options: { ach: { addenda: "addenda" } },
              preferred_networks: ["sepa_instant"],
            },
          },
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers"
    end
    should "Test v2 money management outbound transfer get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_transfer","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v2.money_management.outbound_transfers.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers/id_123"
    end
    should "Test v2 money management outbound transfer post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.outbound_transfer","amount":{"currency":"USD","value":96},"cancelable":true,"created":"1970-01-12T21:42:34.472Z","from":{"debited":{"currency":"USD","value":55},"financial_account":"financial_account"},"id":"obj_123","livemode":true,"statement_descriptor":"statement_descriptor","status":"canceled","to":{"credited":{"currency":"USD","value":68},"payout_method":"payout_method"},"trace_id":{"status":"pending"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      outbound_transfer = client.v2.money_management.outbound_transfers.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_transfers/id_123/cancel"
    end
    should "Test v2 money management payout intent get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intents = client.v2.money_management.payout_intents.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents"
    end
    should "Test v2 money management payout intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        from: {
          currency: "usd",
          financial_account: "financial_account",
        },
        to: {
          currency: "usd",
          payout_method: "payout_method",
          payout_method_options: {
            bank_account: {
              preferred_network_options: {
                ach: {
                  addenda: "addenda",
                  submission: "next_day",
                  transaction_purpose: "payroll",
                },
              },
              preferred_networks: ["sepa_instant"],
            },
            check_send: {
              attachment_file: "attachment_file",
              memo: "memo",
              shipping_speed: "priority",
              signature: "signature",
            },
          },
          recipient: "recipient",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents"
    end
    should "Test v2 money management payout intent get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123"
    end
    should "Test v2 money management payout intent post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123"
    end
    should "Test v2 money management payout intent post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/cancel"
    end
    should "Test v2 money management payout intent post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/confirm"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.confirm("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/confirm"
    end
    should "Test v2 money management payout intent post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/refresh_fx_quote"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.refresh_fx_quote("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/refresh_fx_quote"
    end
    should "Test v2 money management payout intent post 6 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/refresh_recipient_verification"
      ).to_return(
        body: '{"object":"v2.money_management.payout_intent","amount":{"currency":"USD","value":96},"confirmation_method":"manual","created":"1970-01-12T21:42:34.472Z","from":{"currency":"usd","financial_account":"financial_account"},"id":"obj_123","livemode":true,"status":"canceled","to":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_intent = client.v2.money_management.payout_intents.refresh_recipient_verification("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/refresh_recipient_verification"
    end
    should "Test v2 money management payout method get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.payout_method","archived":true,"available_payout_speeds":["standard"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"restricted":true,"type":"check_send","usage_status":{"payments":"invalid","transfers":"invalid"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_methods = client.v2.money_management.payout_methods.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods"
    end
    should "Test v2 money management payout method get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.payout_method","archived":true,"available_payout_speeds":["standard"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"restricted":true,"type":"check_send","usage_status":{"payments":"invalid","transfers":"invalid"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_method = client.v2.money_management.payout_methods.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123"
    end
    should "Test v2 money management payout method post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/archive"
      ).to_return(
        body: '{"object":"v2.money_management.payout_method","archived":true,"available_payout_speeds":["standard"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"restricted":true,"type":"check_send","usage_status":{"payments":"invalid","transfers":"invalid"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_method = client.v2.money_management.payout_methods.archive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/archive"
    end
    should "Test v2 money management payout method post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/disable"
      ).to_return(
        body: '{"object":"v2.money_management.payout_method","archived":true,"available_payout_speeds":["standard"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"restricted":true,"type":"check_send","usage_status":{"payments":"invalid","transfers":"invalid"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_method = client.v2.money_management.payout_methods.disable("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/disable"
    end
    should "Test v2 money management payout method post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/unarchive"
      ).to_return(
        body: '{"object":"v2.money_management.payout_method","archived":true,"available_payout_speeds":["standard"],"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"restricted":true,"type":"check_send","usage_status":{"payments":"invalid","transfers":"invalid"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_method = client.v2.money_management.payout_methods.unarchive("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods/id_123/unarchive"
    end
    should "Test v2 money management payout methods bank account spec get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods_bank_account_spec"
      ).to_return(
        body: '{"object":"v2.money_management.payout_methods_bank_account_spec","countries":{"key":{"fields":[{"local_name":"local_name","local_name_human":{"content":"content","localization_key":"localization_key"},"max_length":1111390753,"min_length":711577229,"placeholder":"placeholder","stripe_name":"stripe_name","validation_regex":"validation_regex"}]}},"livemode":true}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payout_methods_bank_account_spec = client.v2.money_management.payout_methods_bank_account_spec.retrieve
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_methods_bank_account_spec"
    end
    should "Test v2 money management received credit get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_credits"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.received_credit","amount":{"currency":"USD","value":96},"amount_received":{"currency":"USD","value":60},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"returned","type":"crypto_wallet_transfer"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_credits = client.v2.money_management.received_credits.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_credits"
    end
    should "Test v2 money management received credit get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_credits/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.received_credit","amount":{"currency":"USD","value":96},"amount_received":{"currency":"USD","value":60},"created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"returned","type":"crypto_wallet_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_credit = client.v2.money_management.received_credits.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_credits/id_123"
    end
    should "Test v2 money management received debit get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debits"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.received_debit","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","disputed":true,"financial_account":"financial_account","id":"obj_123","livemode":true,"status":"canceled","type":"balance_transfer"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_debits = client.v2.money_management.received_debits.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debits"
    end
    should "Test v2 money management received debit get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debits/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.received_debit","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","disputed":true,"financial_account":"financial_account","id":"obj_123","livemode":true,"status":"canceled","type":"balance_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit = client.v2.money_management.received_debits.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debits/id_123"
    end
    should "Test v2 money management received debit mandate get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.received_debit_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit_mandates = client.v2.money_management.received_debit_mandates.list
      assert_requested :get,  "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates"
    end
    should "Test v2 money management received debit mandate get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.received_debit_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit_mandate = client.v2.money_management.received_debit_mandates.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates/id_123"
    end
    should "Test v2 money management received debit mandate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.received_debit_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      received_debit_mandate = client.v2.money_management.received_debit_mandates.cancel("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/money_management/received_debit_mandates/id_123/cancel"
    end
    should "Test v2 money management recipient verification post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications"
      ).to_return(
        body: '{"object":"v2.money_management.recipient_verification","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"match_result":"unavailable","match_result_details":{"message":"message","provided_name":"provided_name"},"payout_method":"payout_method","status":"acknowledged","verification_type":"confirmation_of_payee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      recipient_verification = client.v2.money_management.recipient_verifications.create({
        payout_method: "payout_method",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications"
    end
    should "Test v2 money management recipient verification get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.recipient_verification","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"match_result":"unavailable","match_result_details":{"message":"message","provided_name":"provided_name"},"payout_method":"payout_method","status":"acknowledged","verification_type":"confirmation_of_payee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      recipient_verification = client.v2.money_management.recipient_verifications.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications/id_123"
    end
    should "Test v2 money management recipient verification post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications/id_123/acknowledge"
      ).to_return(
        body: '{"object":"v2.money_management.recipient_verification","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"match_result":"unavailable","match_result_details":{"message":"message","provided_name":"provided_name"},"payout_method":"payout_method","status":"acknowledged","verification_type":"confirmation_of_payee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      recipient_verification = client.v2.money_management.recipient_verifications.acknowledge("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/money_management/recipient_verifications/id_123/acknowledge"
    end
    should "Test v2 money management reward program get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_programs = client.v2.money_management.reward_programs.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs"
    end
    should "Test v2 money management reward program post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program = client.v2.money_management.reward_programs.create({
        fulfilled_by: "application",
        name: "name",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs"
    end
    should "Test v2 money management reward program get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program = client.v2.money_management.reward_programs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123"
    end
    should "Test v2 money management reward program post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program = client.v2.money_management.reward_programs.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123"
    end
    should "Test v2 money management reward program post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123/activate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program = client.v2.money_management.reward_programs.activate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123/activate"
    end
    should "Test v2 money management reward program post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123/deactivate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program","created":"1970-01-12T21:42:34.472Z","fulfilled_by":"application","id":"obj_123","livemode":true,"name":"name","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program = client.v2.money_management.reward_programs.deactivate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/id_123/deactivate"
    end
    should "Test v2 money management reward programs rule get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rules = client.v2.money_management.reward_programs.rules.list("reward_program_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules"
    end
    should "Test v2 money management reward programs rule post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rule = client.v2.money_management.reward_programs.rules.create(
        "reward_program_id_123",
        {
          name: "name",
          reward: { cashback: { rate: "2328725.3333333335" } },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules"
    end
    should "Test v2 money management reward programs rule get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rule = client.v2.money_management.reward_programs.rules.retrieve(
        "reward_program_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123"
    end
    should "Test v2 money management reward programs rule post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rule = client.v2.money_management.reward_programs.rules.update(
        "reward_program_id_123",
        "id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123"
    end
    should "Test v2 money management reward programs rule post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123/activate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rule = client.v2.money_management.reward_programs.rules.activate(
        "reward_program_id_123",
        "id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123/activate"
    end
    should "Test v2 money management reward programs rule post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123/deactivate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_rule","condition":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name","reward":{"cashback":{"rate":"2328725.3333333335"}},"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_rule = client.v2.money_management.reward_programs.rules.deactivate(
        "reward_program_id_123",
        "id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_programs/reward_program_id_123/rules/id_123/deactivate"
    end
    should "Test v2 money management reward program enrollment get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.reward_program_enrollment","account":"account","card_spend":{"issuer_program":"issuer_program"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reward_program":"reward_program","status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_enrollments = client.v2.money_management.reward_program_enrollments.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments"
    end
    should "Test v2 money management reward program enrollment post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_enrollment","account":"account","card_spend":{"issuer_program":"issuer_program"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_enrollment = client.v2.money_management.reward_program_enrollments.create({
        account: "account",
        card_spend: { issuer_program: "issuer_program" },
        reward_program: "reward_program",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments"
    end
    should "Test v2 money management reward program enrollment get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_enrollment","account":"account","card_spend":{"issuer_program":"issuer_program"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_enrollment = client.v2.money_management.reward_program_enrollments.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123"
    end
    should "Test v2 money management reward program enrollment post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123/activate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_enrollment","account":"account","card_spend":{"issuer_program":"issuer_program"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_enrollment = client.v2.money_management.reward_program_enrollments.activate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123/activate"
    end
    should "Test v2 money management reward program enrollment post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123/deactivate"
      ).to_return(
        body: '{"object":"v2.money_management.reward_program_enrollment","account":"account","card_spend":{"issuer_program":"issuer_program"},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"reward_program":"reward_program","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      reward_program_enrollment = client.v2.money_management.reward_program_enrollments.deactivate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/reward_program_enrollments/id_123/deactivate"
    end
    should "Test v2 money management spending mandate get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.spending_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      spending_mandates = client.v2.money_management.spending_mandates.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates"
    end
    should "Test v2 money management spending mandate post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates"
      ).to_return(
        body: '{"object":"v2.money_management.spending_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      spending_mandate = client.v2.money_management.spending_mandates.create({
        financial_account: "financial_account",
        type: "bank_transfer",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates"
    end
    should "Test v2 money management spending mandate get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.spending_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      spending_mandate = client.v2.money_management.spending_mandates.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123"
    end
    should "Test v2 money management spending mandate post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.spending_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      spending_mandate = client.v2.money_management.spending_mandates.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123"
    end
    should "Test v2 money management spending mandate post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.money_management.spending_mandate","created":"1970-01-12T21:42:34.472Z","currency":"usd","financial_account":"financial_account","id":"obj_123","livemode":true,"status":"expired","type":"bank_transfer"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      spending_mandate = client.v2.money_management.spending_mandates.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/spending_mandates/id_123/cancel"
    end
    should "Test v2 money management test helper post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/earned_credits"
      ).to_return(
        body: '{"object":"v2.money_management.earned_credit_simulation","livemode":true,"status":"accepted"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      earned_credit_simulation = client.v2.money_management.test_helpers.earned_credits({
        amount: {
          currency: "USD",
          value: 96,
        },
        financial_account: "financial_account",
        type: "interest",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/earned_credits"
    end
    should "Test v2 money management test helpers financial address post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/credit"
      ).to_return(
        body: '{"object":"v2.money_management.financial_address_credit_simulation","livemode":true,"status":"status"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_address_credit_simulation = client.v2.money_management.test_helpers.financial_addresses.credit(
        "id_123",
        {
          amount: {
            currency: "USD",
            value: 96,
          },
          network: "fedwire",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/credit"
    end
    should "Test v2 money management test helpers financial address post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/debit"
      ).to_return(
        body: '{"object":"v2.money_management.financial_address_debit_simulation","livemode":true,"status":"status"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_address_debit_simulation = client.v2.money_management.test_helpers.financial_addresses.debit(
        "id_123",
        {
          amount: {
            currency: "USD",
            value: 96,
          },
          network: "sepa",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/debit"
    end
    should "Test v2 money management test helpers financial address post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/generate_microdeposits"
      ).to_return(
        body: '{"object":"v2.money_management.financial_address_generated_microdeposits","amounts":[{"currency":"USD","value":1}],"livemode":true,"status":"accepted"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      financial_address_generated_microdeposits = client.v2.money_management.test_helpers.financial_addresses.generate_microdeposits("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/test_helpers/financial_addresses/id_123/generate_microdeposits"
    end
    should "Test v2 money management transaction get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions").to_return(
        body: '{"data":[{"object":"v2.money_management.transaction","amount":{"currency":"USD","value":96},"balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"category":"platform_earning_refund","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"regulatory_receipt":{"status":"pending"},"status":"pending","status_transitions":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transactions = client.v2.money_management.transactions.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions"
    end
    should "Test v2 money management transaction get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.transaction","amount":{"currency":"USD","value":96},"balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"category":"platform_earning_refund","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"regulatory_receipt":{"status":"pending"},"status":"pending","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v2.money_management.transactions.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123"
    end
    should "Test v2 money management transaction post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.transaction","amount":{"currency":"USD","value":96},"balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"category":"platform_earning_refund","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"regulatory_receipt":{"status":"pending"},"status":"pending","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v2.money_management.transactions.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123"
    end
    should "Test v2 money management transaction post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123/refresh_regulatory_receipt"
      ).to_return(
        body: '{"object":"v2.money_management.transaction","amount":{"currency":"USD","value":96},"balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"category":"platform_earning_refund","created":"1970-01-12T21:42:34.472Z","financial_account":"financial_account","id":"obj_123","livemode":true,"regulatory_receipt":{"status":"pending"},"status":"pending","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transaction = client.v2.money_management.transactions.refresh_regulatory_receipt("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transactions/id_123/refresh_regulatory_receipt"
    end
    should "Test v2 money management transaction entry get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transaction_entries"
      ).to_return(
        body: '{"data":[{"object":"v2.money_management.transaction_entry","balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","livemode":true,"transaction":"transaction","transaction_details":{"category":"platform_earning_refund","financial_account":"financial_account"}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transaction_entries = client.v2.money_management.transaction_entries.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transaction_entries"
    end
    should "Test v2 money management transaction entry get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transaction_entries/id_123"
      ).to_return(
        body: '{"object":"v2.money_management.transaction_entry","balance_impact":{"available":{"currency":"USD","value":35},"inbound_pending":{"currency":"USD","value":11},"outbound_pending":{"currency":"USD","value":60}},"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","livemode":true,"transaction":"transaction","transaction_details":{"category":"platform_earning_refund","financial_account":"financial_account"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      transaction_entry = client.v2.money_management.transaction_entries.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/transaction_entries/id_123"
    end
    should "Test v2 network business profile get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/network/business_profiles/me").to_return(
        body: '{"object":"v2.network.business_profile","display_name":"display_name","id":"obj_123","livemode":true,"username":"username"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      business_profile = client.v2.network.business_profiles.me
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/network/business_profiles/me"
    end
    should "Test v2 network business profile get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/network/business_profiles/id_123"
      ).to_return(
        body: '{"object":"v2.network.business_profile","display_name":"display_name","id":"obj_123","livemode":true,"username":"username"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      business_profile = client.v2.network.business_profiles.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/network/business_profiles/id_123"
    end
    should "Test v2 orchestrated commerce agreement get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements"
      ).to_return(
        body: '{"data":[{"object":"v2.orchestrated_commerce.agreement","created":"1970-01-12T21:42:34.472Z","id":"obj_123","initiated_by":"seller","livemode":true,"orchestrator_details":{"name":"name","network_business_profile":"network_business_profile"},"seller_details":{"network_business_profile":"network_business_profile"},"status":"partially_confirmed","status_transitions":{}}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      agreements = client.v2.orchestrated_commerce.agreements.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements"
    end
    should "Test v2 orchestrated commerce agreement post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements"
      ).to_return(
        body: '{"object":"v2.orchestrated_commerce.agreement","created":"1970-01-12T21:42:34.472Z","id":"obj_123","initiated_by":"seller","livemode":true,"orchestrator_details":{"name":"name","network_business_profile":"network_business_profile"},"seller_details":{"network_business_profile":"network_business_profile"},"status":"partially_confirmed","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      agreement = client.v2.orchestrated_commerce.agreements.create({ orchestrator: "orchestrator" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements"
    end
    should "Test v2 orchestrated commerce agreement get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123"
      ).to_return(
        body: '{"object":"v2.orchestrated_commerce.agreement","created":"1970-01-12T21:42:34.472Z","id":"obj_123","initiated_by":"seller","livemode":true,"orchestrator_details":{"name":"name","network_business_profile":"network_business_profile"},"seller_details":{"network_business_profile":"network_business_profile"},"status":"partially_confirmed","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      agreement = client.v2.orchestrated_commerce.agreements.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123"
    end
    should "Test v2 orchestrated commerce agreement post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123/confirm"
      ).to_return(
        body: '{"object":"v2.orchestrated_commerce.agreement","created":"1970-01-12T21:42:34.472Z","id":"obj_123","initiated_by":"seller","livemode":true,"orchestrator_details":{"name":"name","network_business_profile":"network_business_profile"},"seller_details":{"network_business_profile":"network_business_profile"},"status":"partially_confirmed","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      agreement = client.v2.orchestrated_commerce.agreements.confirm("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123/confirm"
    end
    should "Test v2 orchestrated commerce agreement post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123/terminate"
      ).to_return(
        body: '{"object":"v2.orchestrated_commerce.agreement","created":"1970-01-12T21:42:34.472Z","id":"obj_123","initiated_by":"seller","livemode":true,"orchestrator_details":{"name":"name","network_business_profile":"network_business_profile"},"seller_details":{"network_business_profile":"network_business_profile"},"status":"partially_confirmed","status_transitions":{}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      agreement = client.v2.orchestrated_commerce.agreements.terminate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/orchestrated_commerce/agreements/id_123/terminate"
    end
    should "Test v2 payments off session payment get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments").to_return(
        body: '{"data":[{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payments = client.v2.payments.off_session_payments.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments"
    end
    should "Test v2 payments off session payment post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments").to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.create({
        retries: {
          enabled: true,
          retry_policy: "retry_policy",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments"
    end
    should "Test v2 payments off session payment get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123"
      ).to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123"
    end
    should "Test v2 payments off session payment post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123"
      ).to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123"
    end
    should "Test v2 payments off session payment post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/cancel"
    end
    should "Test v2 payments off session payment post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/pause"
      ).to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.pause("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/pause"
    end
    should "Test v2 payments off session payment post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/resume"
      ).to_return(
        body: '{"object":"v2.payments.off_session_payment","amount_total":{"currency":"USD","value":93},"created":"1970-01-12T21:42:34.472Z","currency":"usd","id":"obj_123","livemode":true,"metadata":{"key":"metadata"},"payment_method":"payment_method","payments_orchestration":{"enabled":true},"retries":{"attempts":542738246,"enabled":true},"status":"paused"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      off_session_payment = client.v2.payments.off_session_payments.resume("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/off_session_payments/id_123/resume"
    end
    should "Test v2 payments settlement allocation intent get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents"
      ).to_return(
        body: '{"data":[{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intents = client.v2.payments.settlement_allocation_intents.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents"
    end
    should "Test v2 payments settlement allocation intent post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent = client.v2.payments.settlement_allocation_intents.create({
        amount: {
          currency: "USD",
          value: 96,
        },
        expected_settlement_date: "1970-01-22T14:14:13.629Z",
        financial_account: "financial_account",
        reference: "reference",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents"
    end
    should "Test v2 payments settlement allocation intent get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent = client.v2.payments.settlement_allocation_intents.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123"
    end
    should "Test v2 payments settlement allocation intent post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent = client.v2.payments.settlement_allocation_intents.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123"
    end
    should "Test v2 payments settlement allocation intent post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent = client.v2.payments.settlement_allocation_intents.cancel("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123/cancel"
    end
    should "Test v2 payments settlement allocation intent post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123/submit"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","expected_settlement_date":"1970-01-22T14:14:13.629Z","financial_account":"financial_account","id":"obj_123","linked_credits":["linked_credits"],"livemode":true,"reference":"reference","status":"canceled"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent = client.v2.payments.settlement_allocation_intents.submit("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/id_123/submit"
    end
    should "Test v2 payments settlement allocation intents split get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits"
      ).to_return(
        body: '{"data":[{"object":"v2.payments.settlement_allocation_intent_split","account":"account","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"settlement_allocation_intent":"settlement_allocation_intent","status":"canceled","type":"credit"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent_splits = client.v2.payments.settlement_allocation_intents.splits.list("settlement_allocation_intent_id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits"
    end
    should "Test v2 payments settlement allocation intents split post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent_split","account":"account","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"settlement_allocation_intent":"settlement_allocation_intent","status":"canceled","type":"credit"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent_split = client.v2.payments.settlement_allocation_intents.splits.create(
        "settlement_allocation_intent_id_123",
        {
          account: "account",
          amount: {
            currency: "USD",
            value: 96,
          },
          type: "credit",
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits"
    end
    should "Test v2 payments settlement allocation intents split get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits/id_123"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent_split","account":"account","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"settlement_allocation_intent":"settlement_allocation_intent","status":"canceled","type":"credit"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent_split = client.v2.payments.settlement_allocation_intents.splits.retrieve(
        "settlement_allocation_intent_id_123",
        "id_123"
      )
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits/id_123"
    end
    should "Test v2 payments settlement allocation intents split post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.payments.settlement_allocation_intent_split","account":"account","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"settlement_allocation_intent":"settlement_allocation_intent","status":"canceled","type":"credit"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      settlement_allocation_intent_split = client.v2.payments.settlement_allocation_intents.splits.cancel(
        "settlement_allocation_intent_id_123",
        "id_123"
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/payments/settlement_allocation_intents/settlement_allocation_intent_id_123/splits/id_123/cancel"
    end
    should "Test v2 provisioning catalog provider get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/catalog/providers").to_return(
        body: '{"data":[{"object":"v2.provisioning.provider","capabilities":["capabilities"],"categories":["categories"],"configuration_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"created":"1970-01-12T21:42:34.472Z","deep_link_purposes":["deep_link_purposes"],"description":"description","development":true,"id":"obj_123","livemode":true,"name":"name"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      providers = client.v2.provisioning.catalog.providers.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/catalog/providers"
    end
    should "Test v2 provisioning catalog service get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/catalog/services").to_return(
        body: '{"data":[{"object":"v2.provisioning.provider_service_detail","allowed_updates":[{"direction":"down","service":"service"}],"availability":"not_in_country","categories":["categories"],"configuration_schema":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"constraints":[{"type":"count"}],"created":"1970-01-12T21:42:34.472Z","description":"description","development":true,"id":"obj_123","kind":"deployable","livemode":true,"pricing":{"component":{"options":[{"paid":{"type":"free"},"parent_services":["parent_services"],"type":"free"}]},"paid":{"type":"free"},"paid_pricing":[{"configuration":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"type":"free"}],"type":"component"},"provider":"provider","provider_name":"provider_name","scope":"account","service_id":"service_id","updateable_to":["updateable_to"]}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_service_details = client.v2.provisioning.catalog.services.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/catalog/services"
    end
    should "Test v2 provisioning eligibility get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/eligibility").to_return(
        body: '{"object":"v2.provisioning.eligibility","is_eligible":true,"livemode":true,"requirements":["requirements"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      eligibility = client.v2.provisioning.eligibility.retrieve
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/eligibility"
    end
    should "Test v2 provisioning payment method request post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_method_requests"
      ).to_return(
        body: '{"object":"v2.provisioning.payment_method_request","checkout_session_url":"checkout_session_url","livemode":true,"status":"checkout_initiated"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_method_request = client.v2.provisioning.payment_method_requests.create
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_method_requests"
    end
    should "Test v2 provisioning payment profile get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_profile").to_return(
        body: '{"object":"v2.provisioning.payment_profile","card_last4":"card_last4","livemode":true,"providers":[{"provider":"provider"}],"shared_with_providers":["shared_with_providers"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_profile = client.v2.provisioning.payment_profile.retrieve
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_profile"
    end
    should "Test v2 provisioning payment profile post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_profile/update_limit"
      ).to_return(
        body: '{"object":"v2.provisioning.payment_profile","card_last4":"card_last4","livemode":true,"providers":[{"provider":"provider"}],"shared_with_providers":["shared_with_providers"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_profile = client.v2.provisioning.payment_profile.update_limit({
        usage_limits: {
          currency: "usd",
          max_amount: "803901331",
          recurring_interval: "year",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/payment_profile/update_limit"
    end
    should "Test v2 provisioning project post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/projects").to_return(
        body: '{"object":"v2.provisioning.project","catalog":"testing","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"name":"name"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      project = client.v2.provisioning.projects.create({ name: "name" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/projects"
    end
    should "Test v2 provisioning provider connection get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connections"
      ).to_return(
        body: '{"data":[{"object":"v2.provisioning.provider_connection","id":"obj_123","livemode":true,"provider":"provider","status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_connections = client.v2.provisioning.provider_connections.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connections"
    end
    should "Test v2 provisioning provider connection post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connections/id_123/unlink"
      ).to_return(
        body: '{"object":"v2.provisioning.provider_connection","id":"obj_123","livemode":true,"provider":"provider","status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_connection = client.v2.provisioning.provider_connections.unlink("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connections/id_123/unlink"
    end
    should "Test v2 provisioning provider connection request post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests"
      ).to_return(
        body: '{"object":"v2.provisioning.provider_connection_request","id":"obj_123","livemode":true,"provider":"provider","request_status":"error","scopes":["scopes"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_connection_request = client.v2.provisioning.provider_connection_requests.create({
        configuration: {
          int_key: 123,
          string_key: "value",
          boolean_key: true,
          object_key: {
            object_int_key: 123,
            object_string_key: "value",
            object_boolean_key: true,
          },
          array_key: [1, 2, 3],
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests"
    end
    should "Test v2 provisioning provider connection request get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests/id_123"
      ).to_return(
        body: '{"object":"v2.provisioning.provider_connection_request","id":"obj_123","livemode":true,"provider":"provider","request_status":"error","scopes":["scopes"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_connection_request = client.v2.provisioning.provider_connection_requests.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests/id_123"
    end
    should "Test v2 provisioning provider connection request post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests/id_123/submit_information"
      ).to_return(
        body: '{"object":"v2.provisioning.provider_connection_request","id":"obj_123","livemode":true,"provider":"provider","request_status":"error","scopes":["scopes"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      provider_connection_request = client.v2.provisioning.provider_connection_requests.submit_information(
        "id_123",
        {
          information: {
            int_key: 123,
            string_key: "value",
            boolean_key: true,
            object_key: {
              object_int_key: 123,
              object_string_key: "value",
              object_boolean_key: true,
            },
            array_key: [1, 2, 3],
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/provider_connection_requests/id_123/submit_information"
    end
    should "Test v2 provisioning resource post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources").to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.create({
        configuration: {
          int_key: 123,
          string_key: "value",
          boolean_key: true,
          object_key: {
            object_int_key: 123,
            object_string_key: "value",
            object_boolean_key: true,
          },
          array_key: [1, 2, 3],
        },
        provider: "provider",
        service_ref: "service_ref",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources"
    end
    should "Test v2 provisioning resource post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/link").to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.link({
        provider: "provider",
        service_ref: "service_ref",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/link"
    end
    should "Test v2 provisioning resource get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123").to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123"
    end
    should "Test v2 provisioning resource post 3 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123").to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123"
    end
    should "Test v2 provisioning resource post 4 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/remove"
      ).to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.remove("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/remove"
    end
    should "Test v2 provisioning resource post 5 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/reveal_access_configuration"
      ).to_return(
        body: '{"object":"v2.provisioning.resource_access_configuration","configuration":{"key":"configuration"},"created":"1970-01-12T21:42:34.472Z","livemode":true,"resource":"resource"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource_access_configuration = client.v2.provisioning.resources.reveal_access_configuration("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/reveal_access_configuration"
    end
    should "Test v2 provisioning resource post 6 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/rotate_credentials"
      ).to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.rotate_credentials("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/rotate_credentials"
    end
    should "Test v2 provisioning resource post 7 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/submit_information"
      ).to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.submit_information(
        "id_123",
        {
          submitted_information: {
            int_key: 123,
            string_key: "value",
            boolean_key: true,
            object_key: {
              object_int_key: 123,
              object_string_key: "value",
              object_boolean_key: true,
            },
            array_key: [1, 2, 3],
          },
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/submit_information"
    end
    should "Test v2 provisioning resource post 8 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/unlink"
      ).to_return(
        body: '{"object":"v2.provisioning.resource","created":"1970-01-12T21:42:34.472Z","environment":"prod","id":"obj_123","livemode":true,"provider":"provider","service_ref":"service_ref","status":"complete"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      resource = client.v2.provisioning.resources.unlink("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/provisioning/resources/id_123/unlink"
    end
    should "Test v2 reporting report get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/reports/id_123").to_return(
        body: '{"object":"v2.reporting.report","id":"obj_123","livemode":true,"name":"name","parameters":{"key":{"description":"description","required":true,"type":"string"}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report = client.v2.reporting.reports.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/reports/id_123"
    end
    should "Test v2 reporting report run post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/report_runs").to_return(
        body: '{"object":"v2.reporting.report_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"report":"report","report_name":"report_name","report_parameters":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"status":"failed","status_details":{"key":{}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v2.reporting.report_runs.create({
        report: "report",
        report_parameters: {
          int_key: 123,
          string_key: "value",
          boolean_key: true,
          object_key: {
            object_int_key: 123,
            object_string_key: "value",
            object_boolean_key: true,
          },
          array_key: [1, 2, 3],
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/report_runs"
    end
    should "Test v2 reporting report run get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/report_runs/id_123").to_return(
        body: '{"object":"v2.reporting.report_run","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"report":"report","report_name":"report_name","report_parameters":{"int_key":123,"string_key":"value","boolean_key":true,"object_key":{"object_int_key":123,"object_string_key":"value","object_boolean_key":true},"array_key":[1,2,3]},"status":"failed","status_details":{"key":{}}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      report_run = client.v2.reporting.report_runs.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/reporting/report_runs/id_123"
    end
    should "Test v2 risk evaluation outcome get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/risk/evaluation_outcomes?account_details[account]=account"
      ).to_return(
        body: '{"data":[{"object":"v2.risk.evaluation_outcome","account_details":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"rule_outcome","type":"delinquency"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      evaluation_outcomes = client.v2.risk.evaluation_outcomes.list({
        account_details: { account: "account" },
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/risk/evaluation_outcomes?account_details[account]=account"
    end
    should "Test v2 risk evaluation outcome get 2 (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/risk/evaluation_outcomes/id_123"
      ).to_return(
        body: '{"object":"v2.risk.evaluation_outcome","account_details":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"origin":"rule_outcome","type":"delinquency"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      evaluation_outcome = client.v2.risk.evaluation_outcomes.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/risk/evaluation_outcomes/id_123"
    end
    should "Test v2 risk form get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/risk/forms/id_123").to_return(
        body: '{"object":"v2.risk.form","closed_at":"1970-01-06T13:53:35.258Z","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"opened_at":"1970-01-18T22:56:33.737Z","status":"closed","type":"appeal"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      form = client.v2.risk.forms.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/risk/forms/id_123"
    end
    should "Test v2 risk form post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/risk/forms/id_123").to_return(
        body: '{"object":"v2.risk.form","closed_at":"1970-01-06T13:53:35.258Z","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"opened_at":"1970-01-18T22:56:33.737Z","status":"closed","type":"appeal"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      form = client.v2.risk.forms.update("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/risk/forms/id_123"
    end
    should "Test v2 signals account activity post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities").to_return(
        body: '{"object":"v2.signals.account_activity","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"occurred_at":"1970-01-10T01:49:44.717Z","type":"mfa_addition"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_activity = client.v2.signals.account_activities.create({ type: "mfa_addition" })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities"
    end
    should "Test v2 signals account activity delete (service)" do
      stub_request(
        :delete,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities/id_123"
      ).to_return(body: '{"id":"abc_123","object":"some.object.tag"}', status: 200)
      client = Stripe::StripeClient.new("sk_test_123")

      deleted = client.v2.signals.account_activities.delete("id_123")
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities/id_123"
    end
    should "Test v2 signals account activity get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities/id_123"
      ).to_return(
        body: '{"object":"v2.signals.account_activity","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"occurred_at":"1970-01-10T01:49:44.717Z","type":"mfa_addition"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_activity = client.v2.signals.account_activities.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_activities/id_123"
    end
    should "Test v2 signals account evaluation post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_evaluations").to_return(
        body: '{"object":"v2.signals.account_evaluation","account_details":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pending_signals":["user_affinity"],"requested_signals":["user_account_sharing"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_evaluation = client.v2.signals.account_evaluations.create({
        account_details: {
          account: "account",
          customer: "customer",
          data: {
            contact_email: "contact_email",
            defaults: {
              profile: {
                business_url: "business_url",
                doing_business_as: "doing_business_as",
                product_description: "product_description",
              },
            },
            identity: { business_details: { registered_name: "registered_name" } },
          },
        },
        requested_signals: ["user_account_sharing"],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_evaluations"
    end
    should "Test v2 signals account evaluation get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_evaluations/id_123"
      ).to_return(
        body: '{"object":"v2.signals.account_evaluation","account_details":{},"created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"pending_signals":["user_affinity"],"requested_signals":["user_account_sharing"]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_evaluation = client.v2.signals.account_evaluations.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_evaluations/id_123"
    end
    should "Test v2 signals account signal get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_signals?account_details[account]=account&account_details[customer]=customer&type[0]=account_takeover"
      ).to_return(
        body: '{"data":[{"object":"v2.signals.account_signal","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"account_takeover"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_signals = client.v2.signals.account_signals.list({
        account_details: {
          account: "account",
          customer: "customer",
        },
        type: ["account_takeover"],
      })
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_signals?account_details[account]=account&account_details[customer]=customer&type[0]=account_takeover"
    end
    should "Test v2 signals account signal get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_signals/id_123").to_return(
        body: '{"object":"v2.signals.account_signal","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"type":"account_takeover"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      account_signal = client.v2.signals.account_signals.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/account_signals/id_123"
    end
    should "Test v2 signals payment retry evaluation post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations"
      ).to_return(
        body: '{"object":"v2.signals.payment_retry_evaluation","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_signal":{"object":"v2.signals.payment_retry_signal","created":"1970-01-12T21:42:34.472Z","evaluation":"evaluation","id":"obj_123","livemode":true,"recommendation":{"action":"wait","reason":"reason"}},"livemode":true,"status":"expired"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_retry_evaluation = client.v2.signals.payment_retry_evaluations.create
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations"
    end
    should "Test v2 signals payment retry evaluation get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123"
      ).to_return(
        body: '{"object":"v2.signals.payment_retry_evaluation","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_signal":{"object":"v2.signals.payment_retry_signal","created":"1970-01-12T21:42:34.472Z","evaluation":"evaluation","id":"obj_123","livemode":true,"recommendation":{"action":"wait","reason":"reason"}},"livemode":true,"status":"expired"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_retry_evaluation = client.v2.signals.payment_retry_evaluations.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123"
    end
    should "Test v2 signals payment retry evaluation post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123"
      ).to_return(
        body: '{"object":"v2.signals.payment_retry_evaluation","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_signal":{"object":"v2.signals.payment_retry_signal","created":"1970-01-12T21:42:34.472Z","evaluation":"evaluation","id":"obj_123","livemode":true,"recommendation":{"action":"wait","reason":"reason"}},"livemode":true,"status":"expired"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_retry_evaluation = client.v2.signals.payment_retry_evaluations.update("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123"
    end
    should "Test v2 signals payment retry evaluation post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123/cancel"
      ).to_return(
        body: '{"object":"v2.signals.payment_retry_evaluation","created":"1970-01-12T21:42:34.472Z","id":"obj_123","latest_signal":{"object":"v2.signals.payment_retry_signal","created":"1970-01-12T21:42:34.472Z","evaluation":"evaluation","id":"obj_123","livemode":true,"recommendation":{"action":"wait","reason":"reason"}},"livemode":true,"status":"expired"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_retry_evaluation = client.v2.signals.payment_retry_evaluations.cancel("id_123")
      assert_requested :post,  "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_evaluations/id_123/cancel"
    end
    should "Test v2 signals payment retry signal get (service)" do
      stub_request(
        :get,
        "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_signals/id_123"
      ).to_return(
        body: '{"object":"v2.signals.payment_retry_signal","created":"1970-01-12T21:42:34.472Z","evaluation":"evaluation","id":"obj_123","livemode":true,"recommendation":{"action":"wait","reason":"reason"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      payment_retry_signal = client.v2.signals.payment_retry_signals.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/signals/payment_retry_signals/id_123"
    end
    should "Test v2 tax integration configuration get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/integration_configurations").to_return(
        body: '{"object":"v2.tax.integration_configuration","checkout_sessions":{"automatic_tax_default_value":"enabled_when_possible"},"invoices":{"automatic_tax_default_value":"enabled_when_possible"},"livemode":true,"subscriptions":{"automatic_tax_default_value":"enabled_when_possible"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      integration_configuration = client.v2.tax.integration_configurations.retrieve
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/integration_configurations"
    end
    should "Test v2 tax integration configuration post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/tax/integration_configurations"
      ).to_return(
        body: '{"object":"v2.tax.integration_configuration","checkout_sessions":{"automatic_tax_default_value":"enabled_when_possible"},"invoices":{"automatic_tax_default_value":"enabled_when_possible"},"livemode":true,"subscriptions":{"automatic_tax_default_value":"enabled_when_possible"}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      integration_configuration = client.v2.tax.integration_configurations.update
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/integration_configurations"
    end
    should "Test v2 tax manual rule get (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules").to_return(
        body: '{"data":[{"object":"v2.tax.manual_rule","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"products":[{"type":"licensed_item"}],"scheduled_tax_rates":[{"rates":[{"display_name":"display_name","percentage":"614555204"}]}],"status":"active"}],"next_page_url":null,"previous_page_url":null}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      manual_rules = client.v2.tax.manual_rules.list
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules"
    end
    should "Test v2 tax manual rule post (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules").to_return(
        body: '{"object":"v2.tax.manual_rule","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"products":[{"type":"licensed_item"}],"scheduled_tax_rates":[{"rates":[{"display_name":"display_name","percentage":"614555204"}]}],"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      manual_rule = client.v2.tax.manual_rules.create({
        scheduled_tax_rates: [
          {
            rates: [
              {
                country: "country",
                description: "description",
                display_name: "display_name",
                jurisdiction: "jurisdiction",
                percentage: "614555204",
                state: "state",
              },
            ],
            starts_at: "1970-01-25T15:13:01.215Z",
          },
        ],
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules"
    end
    should "Test v2 tax manual rule get 2 (service)" do
      stub_request(:get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123").to_return(
        body: '{"object":"v2.tax.manual_rule","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"products":[{"type":"licensed_item"}],"scheduled_tax_rates":[{"rates":[{"display_name":"display_name","percentage":"614555204"}]}],"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      manual_rule = client.v2.tax.manual_rules.retrieve("id_123")
      assert_requested :get, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123"
    end
    should "Test v2 tax manual rule post 2 (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123").to_return(
        body: '{"object":"v2.tax.manual_rule","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"products":[{"type":"licensed_item"}],"scheduled_tax_rates":[{"rates":[{"display_name":"display_name","percentage":"614555204"}]}],"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      manual_rule = client.v2.tax.manual_rules.update(
        "id_123",
        {
          scheduled_tax_rates: [
            {
              rates: [
                {
                  country: "country",
                  description: "description",
                  display_name: "display_name",
                  jurisdiction: "jurisdiction",
                  percentage: "614555204",
                  state: "state",
                },
              ],
              starts_at: "1970-01-25T15:13:01.215Z",
            },
          ],
        }
      )
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123"
    end
    should "Test v2 tax manual rule post 3 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123/deactivate"
      ).to_return(
        body: '{"object":"v2.tax.manual_rule","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"products":[{"type":"licensed_item"}],"scheduled_tax_rates":[{"rates":[{"display_name":"display_name","percentage":"614555204"}]}],"status":"active"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      manual_rule = client.v2.tax.manual_rules.deactivate("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/manual_rules/id_123/deactivate"
    end
    should "Test v2 tax operation resolve address post required (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/tax/operations/resolve_address"
      ).to_return(
        body: '{"object":"v2.tax.operations_resolve_address_result","address":{"city":"city","country":"country","line1":"line1","postal_code":"postal_code","state":"state"},"livemode":true,"precision":"none","precision_details":{"issues":[{"code":"required_for_improved_precision","field":"country"}]}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      operations_resolve_address_result = client.v2.tax.operations.resolve_address({
        address: { country: "country" },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/operations/resolve_address"
    end
    should "Test v2 tax operation resolve address post all (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/tax/operations/resolve_address"
      ).to_return(
        body: '{"object":"v2.tax.operations_resolve_address_result","address":{"city":"city","country":"country","line1":"line1","postal_code":"postal_code","state":"state"},"livemode":true,"precision":"none","precision_details":{"issues":[{"code":"required_for_improved_precision","field":"country"}]}}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      operations_resolve_address_result = client.v2.tax.operations.resolve_address({
        address: {
          city: "city",
          country: "country",
          line1: "line1",
          postal_code: "postal_code",
          state: "state",
        },
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/tax/operations/resolve_address"
    end
    should "Test v2 test helpers money management post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/recipient_verifications"
      ).to_return(
        body: '{"object":"v2.money_management.recipient_verification","created":"1970-01-12T21:42:34.472Z","id":"obj_123","livemode":true,"match_result":"unavailable","match_result_details":{"message":"message","provided_name":"provided_name"},"payout_method":"payout_method","status":"acknowledged","verification_type":"confirmation_of_payee"}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      recipient_verification = client.v2.test_helpers.money_management.recipient_verifications({
        match_result: "unavailable",
        payout_method: "payout_method",
      })
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/recipient_verifications"
    end
    should "Test v2 test helpers money management inbound transfer post (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/inbound_transfers/id_123/fail"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"},"transfer_history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"bank_debit_failed"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v2.test_helpers.money_management.inbound_transfers.fail("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/inbound_transfers/id_123/fail"
    end
    should "Test v2 test helpers money management inbound transfer post 2 (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/inbound_transfers/id_123/succeed"
      ).to_return(
        body: '{"object":"v2.money_management.inbound_transfer","amount":{"currency":"USD","value":96},"created":"1970-01-12T21:42:34.472Z","description":"description","from":{"debited":{"currency":"USD","value":55},"payment_method":{"type":"type"}},"id":"obj_123","livemode":true,"to":{"credited":{"currency":"USD","value":68},"financial_account":"financial_account"},"transfer_history":[{"created":"1970-01-12T21:42:34.472Z","effective_at":"1970-01-03T20:38:28.043Z","id":"obj_123","type":"bank_debit_failed"}]}',
        status: 200
      )
      client = Stripe::StripeClient.new("sk_test_123")

      inbound_transfer = client.v2.test_helpers.money_management.inbound_transfers.succeed("id_123")
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/test_helpers/money_management/inbound_transfers/id_123/succeed"
    end
    should "Test already canceled error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
      ).to_return(
        body: '{"error":{"type":"already_canceled","code":"outbound_payment_already_canceled"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::AlreadyCanceledError do
        outbound_payment = client.v2.money_management.outbound_payments.cancel("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
    end
    should "Test already exists error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts").to_return(
        body: '{"error":{"type":"already_exists","code":"already_exists"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::AlreadyExistsError do
        contract = client.v2.billing.contracts.create({
          contract_number: "contract_number",
          currency: "usd",
          customer: "customer",
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts"
    end
    should "Test blocked by stripe error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts").to_return(
        body: '{"error":{"type":"blocked_by_stripe","code":"blocked_gb_bank_account"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::BlockedByStripeError do
        gb_bank_account = client.v2.core.vault.gb_bank_accounts.create({ currency: "usd" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts"
    end
    should "Test cannot proceed error (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123").to_return(
        body: '{"error":{"type":"cannot_proceed","code":"card_brand_not_supported"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::CannotProceedError do
        deleted = client.v2.billing.contracts.delete("id_123")
      end
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123"
    end
    should "Test capability not enabled error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
      ).to_return(
        body: '{"error":{"type":"capability_not_enabled","code":"outbound_flow_from_closed_financial_account_not_supported"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::CapabilityNotEnabledError do
        funding_intent = client.v2.money_management.funding_intents.create({
          amount: {
            currency: "USD",
            value: 96,
          },
          to: {
            currency: "usd",
            financial_account: "financial_account",
          },
          type: "check",
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/funding_intents"
    end
    should "Test controlled by alternate resource error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/archive"
      ).to_return(
        body: '{"error":{"type":"controlled_by_alternate_resource","code":"gb_bank_account_cannot_be_archived"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::ControlledByAlternateResourceError do
        gb_bank_account = client.v2.core.vault.gb_bank_accounts.archive("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts/id_123/archive"
    end
    should "Test feature not enabled error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
      ).to_return(
        body: '{"error":{"type":"feature_not_enabled","code":"funding_intent_settlement_timing_not_available_for_account_type"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::FeatureNotEnabledError do
        financial_account = client.v2.money_management.financial_accounts.create({ type: "credit" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts"
    end
    should "Test financial account not open error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
      ).to_return(
        body: '{"error":{"type":"financial_account_not_open","code":"financial_account_not_in_open_status"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::FinancialAccountNotOpenError do
        financial_address = client.v2.money_management.financial_addresses.create({
          financial_account: "financial_account",
          type: "bank_account",
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_addresses"
    end
    should "Test fx quote expired error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
      ).to_return(
        body: '{"error":{"type":"fx_quote_expired","code":"currency_conversion_fx_quote_expired"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::FxQuoteExpiredError do
        currency_conversion = client.v2.money_management.currency_conversions.create({
          from: {},
          to: {},
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/currency_conversions"
    end
    should "Test fx quote needs refresh error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/confirm"
      ).to_return(
        body: '{"error":{"type":"fx_quote_needs_refresh","code":"payout_intent_fx_quote_expired"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::FxQuoteNeedsRefreshError do
        payout_intent = client.v2.money_management.payout_intents.confirm("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/payout_intents/id_123/confirm"
    end
    should "Test insufficient funds error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
      ).to_return(
        body: '{"error":{"type":"insufficient_funds","code":"insufficient_funds"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::InsufficientFundsError do
        outbound_payment = client.v2.money_management.outbound_payments.create({
          amount: {
            currency: "USD",
            value: 96,
          },
          from: {
            currency: "usd",
            financial_account: "financial_account",
          },
          to: { recipient: "recipient" },
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
    end
    should "Test invalid payment method error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts").to_return(
        body: '{"error":{"type":"invalid_payment_method","code":"invalid_us_bank_account"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::InvalidPaymentMethodError do
        us_bank_account = client.v2.core.vault.us_bank_accounts.create({
          account_number: "account_number",
          currency: "usd",
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts"
    end
    should "Test invalid payout method error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
      ).to_return(
        body: '{"error":{"type":"invalid_payout_method","code":"invalid_payout_method"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::InvalidPayoutMethodError do
        outbound_setup_intent = client.v2.money_management.outbound_setup_intents.create
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_setup_intents"
    end
    should "Test invalid vaulted credential error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts").to_return(
        body: '{"error":{"type":"invalid_vaulted_credential","code":"invalid_gb_bank_account"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::InvalidVaultedCredentialError do
        gb_bank_account = client.v2.core.vault.gb_bank_accounts.create({ currency: "usd" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts"
    end
    should "Test merchant not gated error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens").to_return(
        body: '{"error":{"type":"merchant_not_gated","code":"permission_denied"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::MerchantNotGatedError do
        network_token = client.v2.core.vault.network_tokens.create({ type: "card" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens"
    end
    should "Test non zero balance error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/close"
      ).to_return(
        body: '{"error":{"type":"non_zero_balance","code":"closing_financial_account_with_non_zero_balances"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::NonZeroBalanceError do
        financial_account = client.v2.money_management.financial_accounts.close("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/financial_accounts/id_123/close"
    end
    should "Test not cancelable error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
      ).to_return(
        body: '{"error":{"type":"not_cancelable","code":"outbound_payment_not_cancelable"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::NotCancelableError do
        outbound_payment = client.v2.money_management.outbound_payments.cancel("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments/id_123/cancel"
    end
    should "Test quota exceeded error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts").to_return(
        body: '{"error":{"type":"quota_exceeded","code":"limit_gb_bank_account"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::QuotaExceededError do
        gb_bank_account = client.v2.core.vault.gb_bank_accounts.create({ currency: "usd" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/gb_bank_accounts"
    end
    should "Test rate limit error (service)" do
      stub_request(:delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123").to_return(
        body: '{"error":{"type":"rate_limit","code":"account_rate_limit_exceeded"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::RateLimitError do
        deleted = client.v2.billing.contracts.delete("id_123")
      end
      assert_requested :delete, "#{Stripe::DEFAULT_API_BASE}/v2/billing/contracts/id_123"
    end
    should "Test recipient not notifiable error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
      ).to_return(
        body: '{"error":{"type":"recipient_not_notifiable","code":"recipient_email_does_not_exist"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::RecipientNotNotifiableError do
        outbound_payment = client.v2.money_management.outbound_payments.create({
          amount: {
            currency: "USD",
            value: 96,
          },
          from: {
            currency: "usd",
            financial_account: "financial_account",
          },
          to: { recipient: "recipient" },
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/money_management/outbound_payments"
    end
    should "Test service unavailable error (service)" do
      stub_request(:post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens").to_return(
        body: '{"error":{"type":"service_unavailable","code":"financial_account_wallet_export_temporarily_unavailable"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::ServiceUnavailableError do
        network_token = client.v2.core.vault.network_tokens.create({ type: "card" })
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/network_tokens"
    end
    should "Test temporary session expired error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_METER_EVENTS_BASE}/v2/billing/meter_event_stream"
      ).to_return(
        body: '{"error":{"type":"temporary_session_expired","code":"billing_meter_event_session_expired"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::TemporarySessionExpiredError do
        empty_object = client.v2.billing.meter_event_stream.create({
          events: [
            {
              event_name: "event_name",
              payload: { key: "payload" },
            },
          ],
        })
      end
      assert_requested :post, "#{Stripe::DEFAULT_METER_EVENTS_BASE}/v2/billing/meter_event_stream"
    end
    should "Test verification attempt failed error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
      ).to_return(
        body: '{"error":{"type":"verification_attempt_failed","code":"us_bank_account_confirm_microdeposits_failure"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::VerificationAttemptFailedError do
        us_bank_account = client.v2.core.vault.us_bank_accounts.confirm_microdeposits("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
    end
    should "Test verification expired error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
      ).to_return(
        body: '{"error":{"type":"verification_expired","code":"us_bank_account_microdeposits_timed_out"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::VerificationExpiredError do
        us_bank_account = client.v2.core.vault.us_bank_accounts.confirm_microdeposits("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
    end
    should "Test verification not initiated error (service)" do
      stub_request(
        :post,
        "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
      ).to_return(
        body: '{"error":{"type":"verification_not_initiated","code":"us_bank_account_microdeposits_not_sent_before_confirming"}}',
        status: 400
      )
      client = Stripe::StripeClient.new("sk_test_123")

      assert_raises Stripe::VerificationNotInitiatedError do
        us_bank_account = client.v2.core.vault.us_bank_accounts.confirm_microdeposits("id_123")
      end
      assert_requested :post, "#{Stripe::DEFAULT_API_BASE}/v2/core/vault/us_bank_accounts/id_123/confirm_microdeposits"
    end
  end
end
