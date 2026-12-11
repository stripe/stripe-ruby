---
title: Format request ID in `StripeError#to_s` as `[req_xxx]`
---

`StripeError#to_s` now formats the request ID as `[req_xxx]` instead of `(Request req_xxx)`, e.g. `(Status 404) [req_xxx] message`.
