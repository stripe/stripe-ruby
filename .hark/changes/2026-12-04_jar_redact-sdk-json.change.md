---
title: Keep credentials out of Stripe SDK JSON output in Rails
semver_level: patch
---

ActiveSupport JSON output masks API keys and omits webhook signing secrets. Recognized API keys show only the prefix and last four characters.
