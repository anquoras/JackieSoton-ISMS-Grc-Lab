# Incident Write-up IR-001: Suspected Account Takeover via Password Spray and Anomalous Location

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This write-up records a real triage and investigation the owner performed against the owned environment, following the Incident Response Plan (IR-PLAN-001). Identifiers are sanitised.

## Document control

| Field | Value |
| --- | --- |
| Document title | Incident Write-up IR-001: Suspected Account Takeover via Password Spray and Anomalous Location |
| Reference | IR-001 |
| Version | 1.0 |
| Status | Closed |
| Classification | Internal |
| Owner | Incident Response Lead (ISMS Project Lead) |
| Date raised | 2026-12-14 |
| Date closed | 2026-12-14 |
| Governing plan | Incident_Response_Plan.md (IR-PLAN-001) |
| Related documents | Analytics_Rules_Workbook_Playbook_Runbook.md (BLD-DET-002), Attack_Simulation_Runbook.md (BLD-SIM-001), Detection control-test records (CTR-DET-002), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001) |

## 1. Executive summary

Two Microsoft Sentinel analytics rules fired within the same window and together suggested an account takeover in progress: AR-01 raised a password spray and brute force incident (incident 103, Medium), and AR-02 raised an impossible travel on successful sign-in incident (Medium) for a test account. Triaged together as a single case under IR-PLAN-001, the signals looked at first like a credential attack that may have succeeded, because the spray source IPs also carried many successful sign-ins.

Investigation established that the two source addresses were the operator's own legitimate addresses, each carrying hundreds of successful sign-ins over the window, and that the failed sign-ins and the two-country sign-in pattern traced to the authorised attack simulation (BLD-SIM-001) run as part of the Day 12 detection validation. No account was compromised and no unauthorised access occurred. The incident is closed as a benign positive, an authorised security test.

The case produced one valuable tuning finding: the rule's heuristic that promotes an incident when a successful sign-in follows the failures from the same IP gives a false compromise signal when the attacker IP coincides with a legitimate user's IP, which is exactly the lab's situation. A corrective action is raised to refine that heuristic. The case also served as the first exercise of the incident response plan and the response playbook.

## 2. Classification and scope

| Field | Value |
| --- | --- |
| Initial severity | Medium (S3), suspected credential attack |
| Peak assessed severity | High (S2) briefly, while a successful takeover could not be ruled out |
| Final severity | Low (S4), benign positive |
| Incidents correlated | AR-01 password spray and brute force (incident 103); AR-02 impossible travel on successful sign-in |
| Entities | Test accounts (tu.office1, tu.office2, tu.office3) and the operator administrator account; two source IP addresses (the operator's UK IPv4 and the operator's home IPv6) |
| Assets in scope | Entra ID directory and accounts (GOV-AR-001 AST-01), Microsoft 365 (AST-03) |
| Risks | R-01 credential phishing and account takeover, R-02 spoofing of a privileged account, R-29 misuse of the Conditional Access and emergency-access path |
| Personal data involved | None confirmed (see section 8) |

## 3. Timeline (UTC)

| Time | Event |
| --- | --- |
| 2026-12-13 ~21:33 | Authorised simulation (BLD-SIM-001 S1) generated failed sign-ins against three test accounts from the operator's UK address. |
| 2026-12-13 09:53 to 09:54 (PM window) | Two successful sign-ins for tu.office1, from Sweden (an Azure VM used as a second geography) and the United Kingdom, about one minute apart (BLD-SIM-001 S2). |
| 2026-12-14 ~20:03 | AR-02 impossible travel incident raised. |
| 2026-12-14 ~21:08 | AR-01 password spray and brute force incident 103 raised (after the interactive-sign-in retest reached the rule threshold); JSL-Notify-Enrich playbook notified the operator and enriched the incident. |
| 2026-12-14 | Triage and investigation performed under IR-PLAN-001; determination benign positive; incident closed. |

## 4. Detection

The case was detected by the custom detection layer built in BLD-DET-002 and validated in CTR-DET-002.

- AR-01 (JSL Entra password spray and brute force) flagged a source IP with ten or more failed sign-ins carrying credential-guessing result codes, classifying the pattern and raising the priority where a successful sign-in from the same IP followed the failures.
- AR-02 (JSL impossible travel on successful sign-in) flagged two successful sign-ins for one account from locations too far apart to be travelled in the elapsed time.

The JSL-Notify-Enrich playbook fired on the AR-01 incident, sending the operator notification and writing an enrichment comment onto the incident, so the case reached the analyst immediately. This is the end-to-end detection-to-notification path proven in CTR-DET-002.

## 5. Analysis and investigation

The analyst correlated the two incidents as one suspected takeover case and investigated scope with hunting, recording each step as an incident comment.

Hunt 1 established the source IPs, their failed-attempt volume, and crucially whether successful sign-ins came from the same sources.

```kusto
// Failed-attempt volume and co-located success count, by source IP, over two days.
let guessCodes = dynamic(["50126","50053","50055","50056","50072","50074","50076","50079"]);
union (SigninLogs), (AADNonInteractiveUserSignInLogs)
| where TimeGenerated > ago(2d)
| summarize Failures = countif(ResultType in (guessCodes)),
            Successes = countif(ResultType == "0"),
            Accounts  = dcount(UserPrincipalName) by IPAddress
| where Failures >= 5
| order by Failures desc
```

Result. Two source addresses matched:

- The operator's home IPv6 address: 15 failures, 487 successes, 4 accounts.
- The operator's UK IPv4 address: 6 failures, 514 successes, 3 accounts.

This result is the pivot of the investigation. Both "attacking" IPs carry several hundred successful sign-ins over the window, which is the signature of a legitimate, heavily used address, not of an external attacker. An attacker's IP would normally show failures without a large base of legitimate successes. The failed attempts are a small minority of the activity from each address.

Hunt 2 confirmed which accounts those successful sign-ins belonged to and from where.

```kusto
// Successful sign-ins from the source IPs: which accounts and which countries.
SigninLogs
| where TimeGenerated > ago(2d) and ResultType == "0"
| where IPAddress in ("<source IPv6>", "<source IPv4>")
| summarize Successes = count(), FirstSeen = min(TimeGenerated), LastSeen = max(TimeGenerated)
          by UserPrincipalName, IPAddress,
             Country = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"])
| order by Successes desc
```

Result. The interactive successful sign-ins from the UK source address resolve to three known accounts, all from the United Kingdom (the operator's own country), with no unexpected account and no unexpected country among them (13, 3 and 3 successful sign-ins respectively). This is consistent with legitimate operator use and inconsistent with an external takeover, which would show a success for a targeted account from an unexpected location. The much larger success counts in Hunt 1 (487 and 514) include non-interactive token activity, which is why the interactive count here is smaller; both views agree that the sign-ins are the operator's own.

The analyst then checked the impossible-travel pair. The two successful tu.office1 sign-ins underlying AR-02 came from the United Kingdom and from Sweden about one minute apart. The Sweden address resolves to the Azure region the lab's own virtual machines run in; the two-country pattern is consistent with the operator signing in from the UK and from a browser running inside an Azure VM, which is precisely the method recorded in the authorised simulation (BLD-SIM-001 S2) to exercise AR-02 without a VPN.

Cross-referencing the failed-attempt times and sources against the Day 12 to Day 14 simulation record (BLD-SIM-001, CTR-DET-002) confirmed that every failed sign-in and the impossible-travel pair originate from the authorised test, not from an external party.

The apparent "successful compromise" signal was therefore examined specifically. AR-01 raises the priority when a successful sign-in follows the failures from the same IP, on the assumption that the attacker, having sprayed, then logged in. Here the successes from those IPs are the operator's own legitimate sign-ins to the operator's own and the test accounts, unrelated to the failed attempts; the account that succeeded is not an account compromised by the spray. The heuristic produced a false compromise signal because the source IP is shared between the simulated attack and the legitimate user. This is recorded as a finding in section 9.

## 6. Determination

Benign positive, authorised security test. The detections fired correctly on the activity they observed, but the activity was the authorised Day 12 attack simulation run from the operator's own addresses. No account was compromised, no unauthorised access occurred, and the apparent success-after-spray signal was an artefact of the attack and the legitimate user sharing a source IP. No true-positive compromise exists to contain or eradicate.

## 7. Response (containment, eradication, recovery)

No containment, eradication or recovery was required for the actual event, because there was no compromise. For completeness and as a tabletop exercise of IR-PLAN-001 section 8, the response that would have applied had this been a true external account takeover is recorded below; it was not executed.

Had the investigation shown a genuine takeover (failures from a hostile IP with no legitimate success base, followed by a successful sign-in to a targeted account), the response would have been:

- Contain. Disable the affected account and revoke its refresh tokens and sessions immediately; block the hostile source IP through a Conditional Access named location, provided it is not shared with legitimate users; raise the severity to S1 or S2.
- Eradicate. Reset the account password and reset its authentication methods; review and remove any attacker-added MFA methods, OAuth app consents, mailbox forwarding or inbox rules; confirm no mailbox or data was exfiltrated.
- Recover. Re-enable the account with phishing-resistant MFA enforced (as already required for admins by CA03), confirm no residual access, and monitor for re-attempts.

The CA06 and CA07 identity-protection policies and the break-glass exclusions would be reviewed to confirm the attacker could not have reached the emergency-access path (R-29).

## 8. Personal-data breach assessment

The breach assessment ran in parallel with the technical triage, per IR-PLAN-001 section 9. No personal data was accessed without authorisation: there was no compromise, and the successful sign-ins were the legitimate operator's own. Accordingly this incident is not a personal-data breach, no ICO notification is required, and no data-subject notification is required. The assessment and its reasoning are recorded here as the evidence of the decision.

## 9. Post-incident review, findings and corrective actions

What worked. The detection-to-notification path worked as designed: AR-01 and AR-02 fired, the playbook notified and enriched, and the analyst had an actionable incident. Correlating the two identity signals into one case gave a clear investigative question (did a spray succeed), and the hunting query answered it quickly. The investigation reached a correct, evidence-backed determination and did not over-react to a superficially alarming signal.

Findings and corrective actions.

- Finding 1. The AR-01 success-after-spray heuristic gives a false compromise signal when the attack source IP coincides with a legitimate user's IP. Corrective action: refine the heuristic so that the successful sign-in is only treated as a compromise signal when the successful account is one of the accounts that was targeted by the failures, and when the source IP is not on a safe-list of known-good egress addresses. Add the operator's known egress addresses to a safe-list or watchlist. Owner: detection engineering (BLD-DET-002). Raised to the Layer D corrective-action register.
- Finding 2. Authorised security tests fired detections that consumed triage effort and briefly looked like a real attack. Corrective action: maintain a change and test calendar, and tag or pre-authorise known test windows and source addresses, so a simulation is recognised at triage without a full investigation. Owner: ISMS Project Lead. Raised to the register.
- Finding 3 (positive, retained). The impossible-travel detection worked without any trusted-location exception interfering, and the password-spray rule behaved correctly on the data it received, including correctly not firing earlier when the ROPC trigger logged below the threshold (CTR-DET-002). No action; recorded as assurance.

Detection tuning from findings 1 and 2 is fed back into BLD-DET-002. The corrective actions are tracked to completion in the Layer D corrective-action register.

## 10. Evidence

Evidence is sanitised before commit (IP addresses, test-account and administrator UPNs, and tenant and workspace identifiers masked; the public result codes and MITRE identifiers are kept).

- [ir001_hunt_source_ips.png](../../images/ir001_hunt_source_ips.png): the Hunt 1 result (section 5), the two source IPs with their failure, success and account counts. This is the pivotal evidence for the benign determination: both source addresses carry hundreds of legitimate successful sign-ins, so they are the operator's own addresses, not an external attacker's.
- [ir001_hunt_success_accounts.png](../../images/ir001_hunt_success_accounts.png): the Hunt 2 result, the successful sign-ins from the source address resolving to three known accounts, all in the United Kingdom, with no unexpected account or country.
- [ir001_AR01_incident.png](../../images/ir001_AR01_incident.png): the AR-01 password spray and brute force incident (incident 103, Medium, Credential Access) with its description and entities.
- [sim_AR02_incident.png](../../images/sim_AR02_incident.png): the correlated AR-02 impossible-travel incident, with the account and IP entities and the JSL-Notify-Enrich enrichment comment.
- [sim_playbook_email.png](../../images/sim_playbook_email.png): the operator notification sent by the playbook, evidencing the detection-to-notification path.
- [sim_incident_queue.png](../../images/sim_incident_queue.png): the Sentinel incident queue showing the AR-01 and AR-02 incidents among the JSL detections.

The Hunt 1 query and its result are also reproduced inline in section 5, so the determination stands on the evidence in the text even before the screenshots are viewed.

## 11. Mapping

| This incident exercised | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks |
| --- | --- | --- | --- |
| Detection and analysis of a suspected identity attack | A.5.25, A.8.16 | DE.AE-02, DE.AE-03, RS.AN-03 | R-01, R-02 |
| Response planning and (tabletop) containment | A.5.26 | RS.MA, RS.CO | R-01, R-29 |
| Personal-data breach assessment | A.5.24, A.5.26 | RS.AN | R-01 |
| Learning and corrective action | A.5.27 | ID.IM, RS.AN | monitored risks |
| Evidence collection | A.5.28 | RS.AN | R-10 |

This is the first worked application of IR-PLAN-001 and the first entry in the incident write-up series. The two corrective actions are carried to the Layer D corrective-action register, and the detection tuning to BLD-DET-002.
