---
title: Keep credentials and callbacks out of event notification handler YAML dumps
semver_level: patch
---

YAML dumps contain only the registered event types. Loading a handler from YAML raises an error; build a new handler at startup. Inspecting a webhook handler shows a masked signing secret such as `whsec_...abcd`.
