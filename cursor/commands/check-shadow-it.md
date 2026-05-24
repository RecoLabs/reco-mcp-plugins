---
name: reco-check-shadow-it
description: Find unsanctioned and unreviewed (shadow IT) SaaS applications in the Reco environment
---

Find shadow IT in the connected Reco environment.

1. `list_apps` filter `status eq "UNSANCTIONED" and limit eq 50`.
2. `list_apps` filter `status eq "UNREVIEWED" and limit eq 50`.
3. `list_saas_to_saas` filter `limit eq 50` — identify OAuth grants from unsanctioned/unreviewed sources.
4. For top 3 shadow apps by user count: `list_accounts` filter `application eq "AppName" and limit eq 20`.

Output: shadow IT summary (counts, users exposed), highest-risk unreviewed apps by user count and risk score, OAuth exposure from shadow apps, and recommended actions.
