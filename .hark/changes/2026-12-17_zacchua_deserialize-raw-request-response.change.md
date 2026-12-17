---
title: "`StripeClient#deserialize` accepts a `raw_request` response and keeps that request's account, context, API key and list filters"
semver_level: minor
jira_tickets_closed:
- RUN_DEVSDK-3792
---

Pass the `StripeResponse` from `raw_request` to `deserialize`, instead of `resp.http_body`, to get an object whose follow-up calls, such as `refresh`, `save`, `delete` and `next_page`, send the same `stripe_account`, `stripe_context` and `api_key` as the original request. Lists and search results also keep the original request's filters on later pages. The API mode is inferred from the request path unless you pass `api_mode`.

Objects deserialized from a JSON string or a Hash still use the client's defaults. `deserialize` raises `ArgumentError` for a `StripeResponse` that `raw_request` didn't return.
