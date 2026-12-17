---
title: Keep API keys out of YAML dumps of clients and event notifications
pr_url: https://github.com/stripe/stripe-ruby/pull/2036
semver_level: patch
released_in_version: 21.1.0
---

`YAML.dump` of an `EventNotification`, `StripeClient`, or `APIRequestor` no longer includes API keys or proxy credentials. A notification restored from YAML keeps its fields but has no client, so `fetch_event` and `fetch_related_object` raise `Stripe::AuthenticationError`. Parse the original payload with `StripeClient#parse_event_notification` to make requests.
