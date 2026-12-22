---
title: Improve webhook signature verification error messages
pr_url: https://github.com/stripe/stripe-ruby/pull/1995
semver_level: patch
released_in_version: 21.0.0
---

- When diagnostic metadata is present in the `Stripe-Signature` header, errors help identify an incorrect signing secret or altered request body.
