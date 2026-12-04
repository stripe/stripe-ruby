---
title: Keep credentials and callbacks out of event notification handler YAML dumps
semver_level: patch
---

- YAML dumps contain only the registered event types.
- Loading a handler from YAML raises an error.
- Inspecting a webhook handler shows a masked signing secret such as `whsec_...abcd` or `[redacted]` if it doesn't recognize the signing secret format.

