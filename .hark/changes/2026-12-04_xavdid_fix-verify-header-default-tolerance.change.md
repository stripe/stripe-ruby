---
title: "`Webhook::Signature.verify_header` now rejects old webhooks by default"
pr_url: https://github.com/stripe/stripe-ruby/pull/2054
semver_level: major
jira_tickets_closed:
- RUN_DEVSDK-3793
released_in_version: 22.0.0
---

<!--
If you need to add more detail beyond what your changefile title conveys, put it here! This section is optional- sometimes, the PR title & link are enough.
Anything in this file will be added below the root bullet holding your PR link & changefile's title.
Content can be a markdown list or arbitrary prose.
The header of semver-major changes will get a ⚠️ prepended, so use it sparingly (unless there are _specific_ lines you need to call out).
Either way, be specific and remember to focus on user-facing impact (which may only be a small subset of the work you did).
See: https://github.com/stripe/hark#writing-a-great-changelog
Some examples:
- resolves errors when calling "client.v1.flux_capacitor.create()" with a stripe_account param
- adjusts imports, resulting in 23 percent faster build times -->
- Before, `Webhook::Signature.verify_header` had a default `tolerance` of `nil`, meaning the recency check was skipped. This is different from `Webhook.construct_event` and `StripeClient#parse_event_notification`, which use a 5 minute window by default.
- `Webhook::Signature.verify_header` now uses the same 5 minute default `tolerance`.
- If you verify old webhooks with `Webhook::Signature.verify_header`, see the [migration guide](https://github.com/stripe/stripe-ruby/wiki/Migration-guide-for-v22).
