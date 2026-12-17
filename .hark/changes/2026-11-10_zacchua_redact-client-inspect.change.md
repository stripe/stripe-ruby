---
title: Keep API keys out of the inspect output of clients and event notifications
pr_url: https://github.com/stripe/stripe-ruby/pull/2031
semver_level: patch
jira_tickets_closed:
- RUN_DEVSDK-3701
released_in_version: 21.1.0
---

`inspect` on `StripeClient`, `StripeConfiguration`, `APIRequestor`, event notification handlers, and `EventNotification` no longer includes API keys, webhook secrets, or proxy credentials, so passing these objects to `Logger`, `p`, or `pp` doesn't write credentials to logs.
