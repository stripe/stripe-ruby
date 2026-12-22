# frozen_string_literal: true

require File.expand_path("../test_helper", __dir__)
require "yaml"

module Stripe
  class RawRequestDeserializeTest < Test::Unit::TestCase
    REQUEST_OPTS = {
      stripe_account: "acct_request",
      stripe_context: "ctx_request",
      api_key: "sk_test_request",
    }.freeze
    INVOICE = { id: "in_123", object: "invoice" }.freeze
    CUSTOMER = { id: "cus_1", object: "customer" }.freeze

    setup do
      @requests = []
      @client = StripeClient.new("sk_test_client", api_base: Stripe.api_base)
      stub_api("/v1/invoices/in_123") { INVOICE }
      stub_api("/v1/invoices/in_123/pay") { INVOICE }
      stub_api("/v1/customers/cus_2") { CUSTOMER }
      stub_api("/v1/customers") do |request|
        has_more = !request.uri.query_values.to_h.key?("starting_after")
        { object: "list", url: "/v1/customers", has_more: has_more, data: [CUSTOMER] }
      end
      stub_api("/v1/customers/search") do
        { object: "search_result", url: "/v1/customers/search", has_more: true, next_page: "page_2", data: [CUSTOMER] }
      end
      stub_api("/v2/core/accounts") do
        { data: [{ id: "acct_1", object: "v2.core.account" }], next_page_url: "/v2/core/accounts?page=page_2" }
      end
    end

    context "deserialize with a raw_request response" do
      should "send the request's account, context and key on object follow-ups" do
        resp = @client.raw_request(:get, "/v1/invoices/in_123", opts: REQUEST_OPTS)
        invoice = @client.deserialize(resp)
        invoice.refresh
        invoice.save
        invoice.pay
        invoice.delete

        assert_kind_of Invoice, invoice
        assert_equal(
          %w[GET /v1/invoices/in_123 GET /v1/invoices/in_123 POST /v1/invoices/in_123
             POST /v1/invoices/in_123/pay DELETE /v1/invoices/in_123],
          @requests.flat_map { |r| [r.method.to_s.upcase, r.uri.path] }
        )
        assert_request_scope @requests
      end

      should "send the request's scope and filters from list follow-ups" do
        resp = @client.raw_request(:get, "/v1/customers", params: { email: "a@b.c", limit: 1 }, opts: REQUEST_OPTS)
        list = @client.deserialize(resp)
        list.next_page
        list.previous_page
        list.retrieve("cus_2")
        list.create(email: "b@c.d")

        assert_kind_of ListObject, list
        assert_equal(
          [
            { "email" => "a@b.c", "limit" => "1", "starting_after" => "cus_1" },
            { "email" => "a@b.c", "limit" => "1", "ending_before" => "cus_1" },
          ],
          @requests[1, 2].map { |r| r.uri.query_values }
        )
        assert_equal(%w[/v1/customers/cus_2 /v1/customers], @requests[3, 2].map { |r| r.uri.path })
        assert_request_scope @requests
      end

      should "send the request's scope and filters while auto-paging a list" do
        resp = @client.raw_request(:get, "/v1/customers", params: { email: "a@b.c" }, opts: REQUEST_OPTS)
        customers = @client.deserialize(resp).auto_paging_each.to_a
        customers.last.refresh

        assert_equal 2, customers.length
        assert_equal({ "email" => "a@b.c", "starting_after" => "cus_1" }, @requests[1].uri.query_values)
        assert_request_scope @requests
      end

      should "keep filters from the request URL and handle nil params" do
        @client.deserialize(@client.raw_request(:get, "/v1/customers?email=a@b.c", params: { limit: 1 })).next_page
        @client.deserialize(@client.raw_request(:get, "/v1/customers", params: nil)).next_page

        assert_equal(
          [{ "email" => "a@b.c", "limit" => "1", "starting_after" => "cus_1" }, { "starting_after" => "cus_1" }],
          [@requests[1], @requests[3]].map { |r| r.uri.query_values }
        )
      end

      should "send a V2 search's params on the next page" do
        stub_api("/v2/test/search") do
          { object: "v2.search_result", data: [{ id: "acct_1", object: "v2.core.account" }],
            next_page_url: "/v2/test/search?page=page_2", }
        end
        resp = @client.raw_request(:post, "/v2/test/search?limit=1", params: { query: "q" }, opts: REQUEST_OPTS)
        result = @client.deserialize(resp)
        result.fetch_next_page

        assert_kind_of V2::SearchResultObject, result
        assert_equal "/v2/test/search?page=page_2", @requests.last.uri.request_uri
        assert_equal({ "query" => "q" }, JSON.parse(@requests.last.body))
        assert_request_scope @requests
      end

      should "send the request's scope and query on the next search result page" do
        resp = @client.raw_request(:get, "/v1/customers/search", params: { query: "email:'a@b.c'" }, opts: REQUEST_OPTS)
        result = @client.deserialize(resp)
        result.next_search_result_page

        assert_kind_of SearchResultObject, result
        assert_equal({ "query" => "email:'a@b.c'", "page" => "page_2" }, @requests.last.uri.query_values)
        assert_request_scope @requests
      end

      should "infer V2 from the request path and send the request's scope on the next page" do
        resp = @client.raw_request(:get, "/v2/core/accounts", opts: REQUEST_OPTS)
        list = @client.deserialize(resp)
        list.fetch_next_page

        assert_kind_of V2::ListObject, list
        assert_kind_of V2::Core::Account, list.data.first
        assert_equal({ "page" => "page_2" }, @requests.last.uri.query_values)
        assert_request_scope @requests
      end

      should "use an explicit api_mode over the one inferred from the request path" do
        resp = @client.raw_request(:get, "/v2/core/accounts", opts: REQUEST_OPTS)

        assert_instance_of StripeObject, @client.deserialize(resp, api_mode: :v1)
      end

      should "send header-form account and context options on follow-ups, as sent on the request" do
        opts = { stripe_account: "acct_option", "Stripe-Account": "acct_header", "Stripe-Context": "ctx_header" }
        @client.deserialize(@client.raw_request(:get, "/v1/invoices/in_123", opts: opts)).refresh

        assert_request_scope @requests, account: "acct_header", context: "ctx_header", key: "sk_test_client"
      end

      should "not let the caller's later changes to its options or params change follow-ups" do
        account = +"acct_request"
        params = { email: +"a@b.c" }
        resp = @client.raw_request(:get, "/v1/customers", params: params, opts: REQUEST_OPTS.merge(stripe_account: account))
        account.replace("acct_changed")
        params[:email].replace("changed")
        params[:limit] = 5
        @client.deserialize(resp).next_page

        assert_equal({ "email" => "a@b.c", "starting_after" => "cus_1" }, @requests.last.uri.query_values)
        assert_request_scope @requests
      end

      should "use the client's defaults without per-request options" do
        client = StripeClient.new("sk_test_client", api_base: Stripe.api_base, stripe_account: "acct_client")
        client.deserialize(client.raw_request(:get, "/v1/invoices/in_123")).refresh

        assert_request_scope @requests, account: "acct_client", context: nil, key: "sk_test_client"
      end

      should "not add another client's account and context to an unscoped request's follow-ups" do
        other = StripeClient.new("sk_test_other", api_base: Stripe.api_base,
                                                  stripe_account: "acct_other", stripe_context: "ctx_other")
        resp = @client.raw_request(:get, "/v1/invoices/in_123")
        other.deserialize(resp).delete
        other.deserialize(Marshal.load(Marshal.dump(resp))).reattach_api_key("sk_test_client").delete

        assert_request_scope @requests, account: nil, context: nil, key: "sk_test_client"
      end

      should "not send the request's idempotency key on follow-ups" do
        opts = REQUEST_OPTS.merge(idempotency_key: "idem_request")
        @client.deserialize(@client.raw_request(:post, "/v1/invoices/in_123", opts: opts)).pay

        assert_equal "idem_request", @requests.first.headers["Idempotency-Key"]
        refute_equal "idem_request", @requests.last.headers["Idempotency-Key"]
        assert_request_scope @requests
      end

      should "keep an empty list's behavior" do
        stub_api("/v1/customers") { { object: "list", data: [], has_more: false } }
        list = @client.deserialize(@client.raw_request(:get, "/v1/customers", opts: REQUEST_OPTS))

        assert_raises(NameError) { list.resource_url }
        assert list.next_page.empty?
        assert_equal 1, @requests.length
      end

      should "keep an empty search result's behavior" do
        stub_api("/v1/customers/search") { { object: "search_result", data: [], has_more: false } }
        result = @client.deserialize(@client.raw_request(:get, "/v1/customers/search", opts: REQUEST_OPTS))

        assert result.next_search_result_page.empty?
        assert_equal 1, @requests.length
      end

      should "raise for a response that raw_request didn't return" do
        resp = @client.v1.invoices.retrieve("in_123").last_response

        assert_raises(ArgumentError) { @client.deserialize(resp) }
      end
    end

    context "a raw_request response" do
      should "not show the API key when inspected" do
        resp = @client.raw_request(:get, "/v1/invoices/in_123", opts: REQUEST_OPTS)

        refute_includes resp.inspect, REQUEST_OPTS[:api_key]
      end

      should "not keep params when the response isn't a list or search result" do
        resp = @client.raw_request(:post, "/v1/invoices/in_123", params: { description: "post_only_value" })

        refute_includes Marshal.dump(resp), "post_only_value"
        refute_includes YAML.dump(resp), "post_only_value"
      end

      {
        "Marshal" => [Marshal.method(:dump), Marshal.method(:load)],
        "YAML" => [YAML.method(:dump), YAML.method(:unsafe_load)],
      }.each do |format, (dump, load)|
        should "omit the API key from #{format} and keep the scope and filters" do
          resp = @client.raw_request(:get, "/v1/customers", params: { email: "a@b.c" }, opts: REQUEST_OPTS)
          dumped = dump.call(resp)
          list = @client.deserialize(load.call(dumped))

          refute_includes dumped, REQUEST_OPTS[:api_key]
          assert_raises(AuthenticationError) { list.next_page }
          list.reattach_api_key("sk_test_reattached").next_page
          assert_equal({ "email" => "a@b.c", "starting_after" => "cus_1" }, @requests.last.uri.query_values)
          assert_request_scope [@requests.last], key: "sk_test_reattached"
        end
      end
    end

    context "construct_from and convert_to_stripe_object" do
      should "send the scope passed in opts on follow-ups" do
        Invoice.construct_from(INVOICE, REQUEST_OPTS).refresh
        Util.convert_to_stripe_object(INVOICE, REQUEST_OPTS).refresh

        assert_equal 2, @requests.length
        assert_request_scope @requests
      end
    end

    private def stub_api(path, &body)
      stub_request(:any, /\A#{Regexp.escape(Stripe.api_base + path)}(\?|\z)/).to_return do |request|
        @requests << request
        { body: JSON.generate(body.call(request)) }
      end
    end

    private def assert_request_scope(requests, account: REQUEST_OPTS[:stripe_account],
                                     context: REQUEST_OPTS[:stripe_context], key: REQUEST_OPTS[:api_key])
      assert_not_empty requests
      requests.each do |request|
        assert_equal account, request.headers["Stripe-Account"]
        assert_equal context, request.headers["Stripe-Context"]
        assert_equal "Bearer #{key}", request.headers["Authorization"]
      end
    end
  end
end
