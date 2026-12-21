---
title: "`StripeClient#deserialize` accepts a `raw_request` response and keeps that request's options"
semver_level: minor
jira_tickets_closed:
- RUN_DEVSDK-3792
---

`client.deserialize(resp)`, where `resp` comes from `client.raw_request`, returns an object whose follow-up calls use the request's `stripe_account`, `stripe_context` and `api_key`, and whose list pages keep its filters. Strings and Hashes, such as `resp.http_body`, still use the client's defaults. Any other `StripeResponse` raises `ArgumentError`.
