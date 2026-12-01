---
title: "`save` on singleton resources such as `BalanceSettings` and `Tax::Settings` uses the resource's own client configuration"
semver_level: patch
---

`save` now sends the request with the API key, account, context, and API base the resource was retrieved or constructed with, as `save` on other resources already does, instead of the global configuration or an enclosing client's `request` block.
