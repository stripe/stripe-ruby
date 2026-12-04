---
title: Keep credentials out of Stripe SDK JSON output in Rails
semver_level: patch
---

ActiveSupport JSON serialization of clients, notifications, services, handlers, and configuration omits API keys and webhook signing secrets.
