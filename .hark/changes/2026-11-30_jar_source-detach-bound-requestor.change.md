---
title: "`Source#detach` uses the source's own client configuration"
semver_level: patch
---

`detach` now sends the request with the API key, account, context, and API base the `Source` was retrieved or constructed with, as `save` already does, instead of the global configuration or an enclosing client's `request` block.
