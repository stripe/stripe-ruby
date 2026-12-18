---
title: "`Webhook.construct_event` and `StripeClient#parse_event_notification` now verify and parse a private copy of the payload"
semver_level: patch
released_in_version: 22.0.0
---

This prevents external changes to the payload after calling these methods from affecting the parsed event or event notification.
