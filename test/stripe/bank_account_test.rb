# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)

module Stripe
  class BankAccountTest < Test::Unit::TestCase
    context "#resource_url" do
      should "return an external account URL" do
        bank_account = Stripe::BankAccount.construct_from(
          account: "acct_123",
          id: "ba_123"
        )
        assert_equal "/v1/accounts/acct_123/external_accounts/ba_123",
                     bank_account.resource_url
      end

      should "return a customer URL" do
        bank_account = Stripe::BankAccount.construct_from(
          customer: "cus_123",
          id: "ba_123"
        )
        assert_equal "/v1/customers/cus_123/sources/ba_123",
                     bank_account.resource_url
      end
    end

    context "#verify" do
      should "verify the account" do
        bank_account = Stripe::BankAccount.construct_from(customer: "cus_123",
                                                          id: "ba_123")
        bank_account = bank_account.verify(amounts: [1, 2])
        assert bank_account.is_a?(Stripe::BankAccount)
        assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_123/sources/ba_123/verify"
      end

      should "verify the account using the static method" do
        bank_account = Stripe::BankAccount.verify("cus_123",
                                                  "ba_123", amounts: [1, 2])
        assert bank_account.is_a?(Stripe::BankAccount)
        assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_123/sources/ba_123/verify"
      end

      should "keep the existing path for Symbol IDs" do
        bank_account = Stripe::BankAccount.verify(:cus_abc, :ba_abc, amounts: [1, 2])
        assert bank_account.is_a?(Stripe::BankAccount)
        assert_requested :post, "#{Stripe.api_base}/v1/customers/cus_abc/sources/ba_abc/verify"
      end

      # A reserved character in an ID must stay inside its path segment instead
      # of dropping the rest of the path (#), starting a query (?), or adding
      # segments (/).
      { "#" => "%23", "?" => "%3F", "/" => "%2F", "%" => "%25" }.each do |char, encoded|
        context "with #{char.inspect} in an ID" do
          should "escape the bank account ID" do
            url = "#{Stripe.api_base}/v1/customers/cus_123/sources/ba_123#{encoded}x/verify"
            stub_request(:post, url).to_return(body: JSON.generate(object: "bank_account"))

            Stripe::BankAccount.verify("cus_123", "ba_123#{char}x")
            Stripe::BankAccount.construct_from(customer: "cus_123", id: "ba_123#{char}x").verify

            assert_requested :post, url, times: 2
          end

          should "escape the customer ID" do
            url = "#{Stripe.api_base}/v1/customers/cus_123#{encoded}x/sources/ba_123/verify"
            stub_request(:post, url).to_return(body: JSON.generate(object: "bank_account"))

            Stripe::BankAccount.verify("cus_123#{char}x", "ba_123")
            Stripe::BankAccount.construct_from(customer: "cus_123#{char}x", id: "ba_123").verify

            assert_requested :post, url, times: 2
          end
        end
      end
    end
  end
end
