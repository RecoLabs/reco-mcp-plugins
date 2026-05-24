---
name: reco-list-risks
description: Surface current HIGH and CRITICAL security risks across the Reco environment
---

Surface current high-priority security risks in the connected Reco environment.

1. `list_posture_issues` filter `(severity eq "CRITICAL" or severity eq "HIGH") and (checkStatus eq "ALERT_STATUS_NEW" or checkStatus eq "ALERT_STATUS_TO_REVIEW") and limit eq 50`.
2. `list_threat_alerts` filter `severity eq "CRITICAL" or severity eq "HIGH"`.

Group by security domain and severity. Produce: CRITICAL items first with remediation instructions, HIGH items grouped by domain, and top 3 recommended actions.
