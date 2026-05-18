---
name: reco-investigate
description: Security investigation using the Reco MCP server. Use when asked to investigate an app, user, alert, or posture issue in the connected Reco environment. Correlates signals across list_apps, list_posture_issues, list_threat_alerts, list_events, list_accounts, and list_saas_to_saas.
---

# Reco Security Investigation

Use this skill when the user asks about SaaS security in the connected environment — app risks, user access, posture issues, shadow IT, or threat alerts.

## Investigation entry points

### App investigation
1. `list_apps` filter `name eq "AppName"` — risk score, status, risk factors
2. `list_posture_issues` filter `application eq "AppName" and (checkStatus eq "ALERT_STATUS_NEW" or checkStatus eq "ALERT_STATUS_TO_REVIEW")`
3. `list_threat_alerts` filter `application eq "AppName"`
4. `list_accounts` filter `application eq "AppName" and limit eq 20`
5. `list_saas_to_saas` filter `targetApplication eq "AppName"` — OAuth grants in
6. `list_events` filter `application eq "AppName" and limit eq 20`

### User investigation
1. `list_identities` filter `email eq "user@company.com"`
2. `list_accounts` filter `primary_email_address eq "user@company.com"`
3. `list_events` filter `actor.email eq "user@company.com" and limit eq 20`
4. `list_threat_alerts` to check for alerts involving this user

### Surface open risks
1. `list_posture_issues` filter `(severity eq "CRITICAL" or severity eq "HIGH") and checkStatus eq "ALERT_STATUS_NEW"`
2. `list_threat_alerts` for active anomaly alerts

### Shadow IT
1. `list_apps` filter `status eq "UNSANCTIONED"`
2. `list_apps` filter `status eq "UNREVIEWED"`
3. `list_saas_to_saas` — look for grants from unsanctioned/unreviewed sources

## Output structure

Always produce:
1. **Findings summary** — what was found, severity, affected entity count
2. **Key signals** — specific apps, users, events, or posture issues worth highlighting
3. **Recommended actions** — 3–5 prioritized next steps with remediation instructions where available

## Reference values

- Severity: `LOW` · `MEDIUM` · `HIGH` · `CRITICAL`
- Posture status: `ALERT_STATUS_NEW` / `ALERT_STATUS_TO_REVIEW` = failing; `ALERT_STATUS_PASSED` = ok
- App status: `SANCTIONED` · `UNSANCTIONED` · `UNREVIEWED`
- SCIM pagination: `and limit eq N and page eq M`
- Include `intent` in every tool call for audit logging
