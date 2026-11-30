---
title: "`Webhook.construct_event` and `StripeClient#parse_event_notification` now verify and parse a private copy of the payload"
semver_level: patch
---

This prevents external changes to the payload after calling these methods from affecting the parsed event or event notification.
