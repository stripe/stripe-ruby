---
title: "`StripeClient#deserialize` accepts a `raw_request` response and keeps that request's options"
semver_level: minor
jira_tickets_closed:
- RUN_DEVSDK-3792
---

Pass `resp` instead of `resp.http_body` so that follow-up calls on the object use the request's `stripe_account`, `stripe_context` and `api_key`, and list pages keep its filters. Deserializing a string or Hash is unchanged. `deserialize` now raises `ArgumentError` for a `StripeResponse` that didn't come from `raw_request`.
