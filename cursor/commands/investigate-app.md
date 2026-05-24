---
name: reco-investigate-app
description: Deep-dive security investigation for a specific SaaS application using Reco MCP tools
---

Investigate the SaaS application "$ARGUMENTS" using the Reco MCP server.

1. `list_apps` filter `name eq "$ARGUMENTS"` — risk score, status, risk factors.
2. `list_posture_issues` filter `application eq "$ARGUMENTS" and (checkStatus eq "ALERT_STATUS_NEW" or checkStatus eq "ALERT_STATUS_TO_REVIEW")`.
3. `list_threat_alerts` filter `application eq "$ARGUMENTS"`.
4. `list_accounts` filter `application eq "$ARGUMENTS" and limit eq 20`.
5. `list_saas_to_saas` filter `targetApplication eq "$ARGUMENTS"` — OAuth grants into this app.
6. `list_events` filter `application eq "$ARGUMENTS" and limit eq 20`; flag events with failures.

Output: risk summary, open posture issues by severity, active alerts, user access count, OAuth exposure, anomalous events, and 3–5 prioritized remediation steps.
