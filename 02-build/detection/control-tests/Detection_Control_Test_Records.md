# Detection Control-Test Records: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. These records test controls configured by the owner against the owned environment; no test is executed by the author of the document.

## Document control

| Field | Value |
| --- | --- |
| Document title | Detection Control-Test Records: JackieSoton Logistics Ltd |
| Reference | CTR-DET-001 to CTR-DET-002 |
| Version | 1.3 |
| Status | CTR-DET-001 executed (live run 2026-12-10); CTR-DET-002 executed 2026-12-13 to 2026-12-14 (all six rules AR-01 to AR-06 Pass with the playbook confirmed end to end) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-10 |
| Next review | On re-test or significant change |
| Related documents | Defender_Sentinel_Onboarding_Runbook.md (BLD-DET-001), Analytics_Rules_Workbook_Playbook_Runbook.md (BLD-DET-002), Attack_Simulation_Runbook.md (BLD-SIM-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Asset_Register.md (GOV-AR-001), Threat_Model.md (GOV-TM-001), Secure Configuration control-test records (CTR-CFG-001 to 002), Identity control-test records (CTR-IAM-001 to 008), Statement of Applicability |

## 1. Purpose and how to use these records

This document holds the formal control-test records for the detection foundation built in BLD-DET-001: both lab machines onboarded to Microsoft Defender for Endpoint, the Microsoft Sentinel workspace created, and the security data sources connected so that endpoint, identity and Microsoft 365 telemetry is centralised with its own retention. Each record states what is tested, the control and risk it evidences, the method, and the expected result, so that the test is repeatable and auditable.

CTR-DET-001 is complete: its actual result, evidence references and verdict are taken from the live run the owner performed on 2026-12-10. A record is complete only when its actual result, evidence reference, result verdict and tester are filled in.

Result verdicts used: Pass means the observed outcome matches the expected result; Partial means the control works with a documented limitation; Fail means the control did not behave as designed and a corrective action is raised; Not executed means the test has not yet been run.

The end-to-end test-alert validation described in BLD-DET-001 §10 (Microsoft's Defender for Endpoint detection test raising a SecurityAlert that flows to the workspace and the incident queue) is not part of this record. It is deferred to the analytics and attack-simulation phase, where a second detection record (CTR-DET-002) will cover custom analytics rules and the simulated attack end to end. CTR-DET-001 scopes only the onboarding and connectivity foundation: both endpoints onboarded, and the connected sources receiving data.

## 2. Test environment and conventions

Tests are run against the two owned lab machines: SRV01, the Windows Server 2022 Datacenter host (GOV-AR-001, AST-08, Azure resource name RGServer), and CLIENT01, the Windows 11 Pro client (AST-09, Azure resource name Client01), with the new Microsoft Sentinel workspace jackie-sentinel (AST-04) in Sweden Central, Microsoft Defender XDR (AST-05), the Entra ID directory (AST-01) and the Microsoft 365 tenant (AST-03). Sentinel is operated from the unified Microsoft Defender portal (security.microsoft.com), which is Microsoft's current direction for Sentinel. The underlying Log Analytics workspace carries the name jackie-sentinel, not the placeholder law-jsl-sentinel used in the BLD-DET-001 draft.

Evidence is sanitised before it is committed: tenant, subscription and workspace identifiers, the Defender OrgId, device identifiers (including the Device AAD id), public and private IP addresses, and account names beyond the generic operator reference are removed; lab labels (SRV01, CLIENT01, Client01, RGServer, jackie-sentinel) may remain. Evidence files are stored under the repository evidence folder (screenshots under images, the coverage export under evidence) and referenced by name from the record.

## 3. Control-test summary

| Record | Control tested | Source runbook | Risks | Annex A | Verdict |
| --- | --- | --- | --- | --- | --- |
| CTR-DET-001 | Both endpoints onboarded to Defender for Endpoint, and endpoint, identity and Microsoft 365 telemetry centralised in the Sentinel workspace with protected retention | BLD-DET-001 | R-07, R-15, R-10 (supports R-01, R-20) | A.8.7, A.8.1, A.8.15, A.8.16, A.5.28 | Pass |
| CTR-DET-002 | Six custom Sentinel analytics rules (AR-01 to AR-06) each raise an actionable incident on a controlled attack simulation, and the notification and enrichment playbook fires on those incidents | BLD-DET-002, BLD-SIM-001 | R-01, R-02, R-07, R-10, R-15, R-18, R-20, R-25, R-29 | A.8.16, A.8.15, A.8.7, A.8.5, A.5.25, A.5.26 | Pass (all six rules AR-01 to AR-06 raised actionable incidents with the playbook confirmed end to end, 2026-12-13 to 2026-12-14) |

---

## CTR-DET-001: endpoint onboarding and centralised security logging

| Field | Value |
| --- | --- |
| Control objective | Both lab machines are onboarded to Microsoft Defender for Endpoint and reporting, and a dedicated Microsoft Sentinel workspace centralises endpoint, identity and Microsoft 365 telemetry with its own retention, so that systems and identities can be monitored and evidence collected outside the reach of a compromised endpoint. |
| Control reference | BLD-DET-001 (Defender for Endpoint onboarding; Sentinel workspace jackie-sentinel with the Defender XDR, Entra ID and Microsoft 365 connectors) |
| Risks treated | R-07, R-15, R-10 (supports the detection side of R-01, R-20) |
| Annex A | A.8.7 Protection against malware, A.8.1 User endpoint devices, A.8.15 Logging, A.8.16 Monitoring activities, A.5.28 Collection of evidence |
| Framework references | NIST CSF 2.0 DE.CM-01, DE.CM-09, PR.PS-04; UK NIS CAF C1 (Security monitoring); Cyber Essentials v3.3 malware protection |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-10 |

Preconditions. Both VMs are started for the session and deallocated at the end. The operator signs in with roles activated just-in-time through PIM where available (Security Administrator for the Defender portal and the Entra ID connector; Owner or Contributor plus Security Admin on the lab subscription for the workspace). The Azure CLI is signed in to the lab subscription (the one ending 397305, held only in the local untracked note). The remaining Azure credit and its end date are checked before any billable step is enabled.

Method.
- Record the starting onboarding state on each machine (OnboardingState, Sense service, Microsoft Defender Antivirus running mode).
- Confirm both machines appear as onboarded in the Defender portal device inventory.
- Decide the Defender for Servers plan state for SRV01 and record it, with the cost consequence.
- Create the Sentinel workspace in Sweden Central, enable Microsoft Sentinel on it, and record the free trial terms.
- Connect the data sources (Microsoft Defender XDR with the three endpoint tables, Microsoft Entra ID, Microsoft 365) and record the selected tables and categories.
- Verify each connected table is receiving data with the coverage query over the last 24 hours.
- Run the validation checklist (both onboarded, Defender Antivirus in active mode, each source receiving data or its absence explained, ingestion within the credit guard).

Expected result. Both machines show OnboardingState 1 with a running Sense service and appear as onboarded in the Defender portal. The Sentinel workspace exists with Microsoft Sentinel enabled and connected to the Defender portal. The three data connectors are applied, and the coverage query returns rows for the endpoint, identity and Microsoft 365 tables, or any empty table is explained. Billable ingestion stays within the daily cap and the subscription credit, and the "Upgrade to Pay-As-You-Go" prompt is never accepted.

Actual result. Both machines were already onboarded to Defender for Endpoint before this session, from the local onboarding script the owner ran on Day 1. The Step 0 check on each machine returned OnboardingState 1, the Sense service Running with start type Automatic, and Microsoft Defender Antivirus in active mode (AMRunningMode Normal, RealTimeProtectionEnabled True, AMServiceEnabled True), with the signature recently updated. The Defender portal device inventory showed Total 2, Not onboarded 0, with both RGServer (Server) and client01 (Workstation, AAD joined) present. Because both machines were already onboarded and reporting, the Defender for Servers plan in Microsoft Defender for Cloud was left Off (Free tier) rather than enabled to Plan 1 as the BLD-DET-001 draft proposed; this is a conscious, risk-accepted deviation (see below) and keeps the per-VM Defender for Servers charge off the credit.

The Sentinel workspace was created as jackie-sentinel in Sweden Central and Microsoft Sentinel was enabled on it, with the Sentinel free trial active to 2027-01-09. The workspace was connected to the unified Microsoft Defender portal as the primary workspace, so Defender XDR and Sentinel incidents, hunting and analytics are handled in one place.

The three data connectors were applied through the Content hub solutions and their configuration pages:
- Microsoft Defender XDR, connecting incidents and alerts and the three raw endpoint tables selected for the planned analytics rules: DeviceProcessEvents, DeviceLogonEvents and DeviceNetworkEvents. The File and Registry event tables were intentionally left unselected, to keep ingestion to what the rules need.
- Microsoft Entra ID, connecting five log categories through a tenant diagnostic setting (named AzureSentinel_jackie-sentinel): Sign-in Logs, Audit Logs, Non-Interactive User Sign-In Logs, Risky Users and User Risk Events. The last two carry the Identity Protection signals from BLD-IAM-003 into Sentinel.
- Microsoft 365, connecting Exchange, SharePoint and Teams activity into the OfficeActivity table.

The coverage query over the last 24 hours confirmed data is flowing. Row counts were: AADNonInteractiveUserSignInLogs 525, DeviceNetworkEvents 246, DeviceProcessEvents 126, DeviceLogonEvents 10, SigninLogs 2, AuditLogs 2, OfficeActivity 0, SecurityAlert 0, SecurityIncident 0. The endpoint and identity tables are receiving data from both machines and the directory. The three empty tables are explained and are not treated as gaps: OfficeActivity is empty because no Exchange, SharePoint or Teams activity had occurred in the window after the connector was applied; SecurityAlert and SecurityIncident are empty because no alert had yet fired and the end-to-end test detection (BLD-DET-001 §10) was deliberately deferred to the analytics and simulation phase.

Deviation 1, Defender for Servers left Off. BLD-DET-001 §3 and §6 proposed onboarding SRV01 through Microsoft Defender for Cloud, Defender for Servers Plan 1, as the licensing-correct route for an Azure server. In the event, SRV01 was already onboarded and reporting through the Day 1 local onboarding script, so Plan 1 was not needed to obtain endpoint telemetry, and it was left Off to avoid the per-VM monthly charge against the time-limited credit. The consequence recorded honestly is that SRV01's Defender for Endpoint licensing rests on the local-script route rather than on a server plan; for a production server the Defender for Servers plan would be the correct licensing basis, and this is noted as a lab-only, risk-accepted position (owner decision, 2026-12-10). It does not affect the telemetry evidenced here.

Observation, Entra ID connector shown as Disconnected. In the Defender portal data-connectors list the Microsoft Entra ID connector displayed a Disconnected status after it was applied. This is a known display quirk of the connector page and not a real failure: the tenant diagnostic setting AzureSentinel_jackie-sentinel exists with the five categories enabled, the connector page shows a recent Last Log Received time, and the coverage query returned 525 AADNonInteractiveUserSignInLogs rows and 2 SigninLogs rows, which together prove the identity logs are reaching the workspace. The connectivity is therefore evidenced by the data, not by the list status.

Observation, Microsoft 365 connector transient error. Applying the Microsoft 365 connector returned a transient backend error (HTTP 400, a Cosmos "Creating a document failed" message). The change nonetheless applied: the connector page then showed Connected with Exchange, SharePoint and Teams selected. The error is recorded as a transient platform fault that did not prevent the connection.

Validation was successful. Both machines are onboarded (OnboardingState 1, Sense running) and appear as onboarded in the Defender portal with none not onboarded. Microsoft Defender Antivirus is in active mode on both. Each connected endpoint and identity table is receiving data, and every empty table is explained. Ingestion is small and well within the Sentinel free trial and the credit guard. The Day 8 and Day 9 baselines are unchanged and RDP to both machines still works from the owner's IP.

Evidence.
- [Det_BeforeState_onboarding_SRV01.png](../../../images/Det_BeforeState_onboarding_SRV01.png) and [Det_BeforeState_onboarding_CLIENT01.png](../../../images/Det_BeforeState_onboarding_CLIENT01.png): Step 0 on each machine, OnboardingState 1, Sense Running Automatic, AMRunningMode Normal, with the OrgId masked.
- [Det_Device_Inventory_onboarded.png](../../../images/Det_Device_Inventory_onboarded.png): Defender portal device inventory, Total 2, Not onboarded 0, both machines onboarded, with the IP and Device AAD id columns masked.
- [Det_DefenderForCloud_pricing.png](../../../images/Det_DefenderForCloud_pricing.png): Defender for Cloud plan page showing the Servers plan Free, with the subscription identifier masked.
- [Det_Sentinel_workspace_overview.png](../../../images/Det_Sentinel_workspace_overview.png): the jackie-sentinel workspace overview with the free trial, subscription and workspace identifiers masked.
- [Det_Connector_DefenderXDR.png](../../../images/Det_Connector_DefenderXDR.png): the Defender XDR solution and connected tables.
- [Det_Connector_EntraID_diagsetting.png](../../../images/Det_Connector_EntraID_diagsetting.png): the AzureSentinel_jackie-sentinel diagnostic setting with the five categories.
- [Det_Connector_M365.png](../../../images/Det_Connector_M365.png): the Microsoft 365 connector Connected with Exchange, SharePoint and Teams.
- [Det_Coverage_KQL.png](../../../images/Det_Coverage_KQL.png): the coverage query and its results in the jackie-sentinel Logs blade.
- [Det_coverage-SANITISED.csv](../../../evidence/Det_coverage-SANITISED.csv): the per-source row counts.

The screenshots carry no tenant, subscription, workspace, OrgId, device or IP identifiers after sanitisation.

Verdict. Pass. Both endpoints are onboarded to Defender for Endpoint and reporting, the jackie-sentinel workspace centralises endpoint, identity and Microsoft 365 telemetry with its own retention under the unified Defender portal, and the coverage query evidences live data in every connected endpoint and identity table, with the three empty tables explained. The Defender for Servers deviation, the Entra connector display quirk and the Microsoft 365 transient error are recorded and do not affect the control outcome.

Notes. The end-to-end test-alert validation (BLD-DET-001 §10) and the custom analytics rules are deferred to the analytics and attack-simulation phase and will be recorded in CTR-DET-002, which will cover the SecurityAlert and SecurityIncident path that is empty here by design. Two cost-bearing items keep charging after the VMs are deallocated and are tracked for shutdown before the credit window ends: the Sentinel workspace (free trial to 2027-01-09, billable after) and any later Defender for Servers plan if it is turned on. If the daily cap is reached during the later simulation, raise it temporarily so that day's evidence is complete.

---

## CTR-DET-002: analytics rules validated by attack simulation

| Field | Value |
| --- | --- |
| Control objective | Each of the six custom Sentinel analytics rules (AR-01 to AR-06) raises an actionable incident on a controlled, benign attack simulation of the behaviour it is designed to catch, the incident carries mapped entities, and the notification and enrichment playbook fires on it, so that the detection and response path is proven end to end rather than only built. |
| Control reference | BLD-DET-002 (six scheduled analytics rules, the JSL Lab Detection Overview workbook, and the JSL-Notify-Enrich playbook with its automation rule); BLD-SIM-001 (the attack simulation that produces the positive test cases) |
| Risks treated | R-01, R-02 (identity attack and takeover), R-07, R-15, R-18, R-25 (endpoint malware, ransomware and exploitation behaviour), R-10 (logging tampering), R-20 (token theft), R-29 (emergency-access misuse) |
| Annex A | A.8.16 Monitoring activities, A.8.15 Logging, A.8.7 Protection against malware, A.8.5 Secure authentication, A.5.25 Assessment and decision on events, A.5.26 Response to information security incidents |
| Framework references | NIST CSF 2.0 DE.CM-01, DE.AE-02, DE.AE-03, RS.AN-03; UK NIS CAF C1 and C2 (security monitoring, proactive discovery); Cyber Essentials v3.3 malware protection |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-13 to 2026-12-14 (AR-02 to AR-06 on 2026-12-13; AR-01 confirmed on 2026-12-14 after an interactive-sign-in retest) |

Preconditions. The six analytics rules AR-01 to AR-06 are Enabled, the BreakGlassAccounts watchlist exists, and the automation rule JSL-Run-Notify-on-Detection is on with the playbook JSL-Notify-Enrich attached (BLD-DET-002). CLIENT01 is started, compliant and onboarded, with Microsoft Defender Antivirus active and the BLD-CFG-003 ASR policy in Audit. The Sentinel daily cap and the free-trial end date are checked, and the cap is raised for the day if the evidence would otherwise be truncated.

Method. Run the controlled simulation in BLD-SIM-001: a password-spray sequence of failed sign-ins (S1 for AR-01), an impossible-travel pair of successful sign-ins (S2 for AR-02), an event-log-clear or shadow-copy-delete command with no real effect (S3 for AR-03), an encoded hidden-window PowerShell that only prints a string (S4 for AR-04), a single deliberate break-glass sign-in (S5 for AR-05), and an attempt to add a Defender exclusion that Tamper Protection is expected to block (S6 for AR-06). Record the UTC time of each. After the rules run, triage each incident, confirm the playbook wrote its enrichment comment and sent the operator notification, and capture the ASR audit telemetry (S7) for the BLD-CFG-003 observation window.

Expected result. Each rule raises its expected incident within one run cycle (AR-05 within fifteen minutes, AR-01, AR-03, AR-04 and AR-06 within an hour, AR-02 within three hours), with the mapped entities resolved and the key custom details shown. The automation rule runs the playbook for the six JSL rules only; the operator receives the notification and each incident gains the enrichment comment. Tamper Protection blocks the S6 exclusion while AR-06 still fires on the attempt. The break-glass incident is resolved as expected scheduled-test activity.

Actual result. The simulation was run on 2026-12-13, and the final rule (AR-01) was confirmed on 2026-12-14. All six rules (AR-01 to AR-06) raised their expected incidents, each with the correct name, severity and tactic, and with their entities resolved. The notification and enrichment playbook was confirmed to fire end to end.

AR-01 took an extra diagnostic step worth recording. The first trigger used a scripted resource owner password credential (ROPC) sequence of wrong-password attempts; only five of the twelve attempts were logged, all at the source-IP level with an empty UserPrincipalName (Entra does not populate the account on a failed credential grant), which is below the rule's failure threshold of ten, so the rule correctly did not fire. This is a genuine detection-engineering observation: ROPC credential-grant failures log thinly and without the account, so they are a poor positive test for a volume-and-distinct-accounts rule. The retest used interactive failed sign-ins, which populate the account and the source, and AR-01 then raised incident 103 (Medium, Credential Access) with the Account and IP entities resolved, confirming the rule.

The impossible-travel technique (S2) was executed without a VPN by using the Azure virtual machines as a second geography: tu.office1 signed in successfully from the owner's United Kingdom connection and again from a browser running inside a Sweden Central VM over RDP, so Entra recorded two successful sign-ins about one minute apart from the United Kingdom (IP 145.40.151.164) and Sweden (IP 135.116.17.92), an implied speed far above the 800 km/h threshold. This removed the need for the validated-by-design fallback.

The playbook path was confirmed on the AR-02 incident: the incident carried an enrichment comment written by JSL-Notify-Enrich (a Last comment holding the incident link) and the operator received the notification email. The automation rule JSL-Run-Notify-on-Detection runs on every incident whose name contains JSL, so the same enrichment applies across the rules. This closes the end-to-end test-alert item deferred from CTR-DET-001 (the SecurityAlert and SecurityIncident path, with notification).

Two findings strengthen the endpoint result. First, the S4 encoded PowerShell was caught both by the custom rule AR-04 and independently by the native Microsoft Defender for Endpoint detection "Suspicious PowerShell download or encoded command" (EDR product), giving two detections of one behaviour (defence in depth). Second, for S6 the Defender-exclusion attempt was detected by AR-06 while the change itself was prevented by two controls: Tamper Protection was enabled (IsTamperProtected True), and the baseline hides the exclusion list from local administrators (Get-MpPreference returned "Administrators are not allowed to view exclusions"), so an attacker with local administrator rights can neither add nor enumerate exclusions. The detection fired on the attempt regardless, because the process command line is recorded in DeviceProcessEvents.

Per-rule result (from the run).

| Rule | Technique | Incident raised | Entities resolved | Playbook fired | Verdict |
| --- | --- | --- | --- | --- | --- |
| AR-01 | S1 failed-sign-in volume (ROPC first, then interactive) | Yes, Medium, "JSL Entra password spray and brute force" (incident 103) | Account and IP (source of the failed sign-ins) | Yes (JSL automation rule) | Pass |
| AR-02 | S2 impossible travel | Yes, Medium, "JSL impossible travel on successful sign-in" | Account tu.office1, IP (United Kingdom and Sweden) | Yes (enrichment comment and operator email) | Pass |
| AR-03 | S3 shadow-copy delete command (no effect) | Yes, High, "JSL security hardening or logging tampering" | Host client01 | Yes (JSL automation rule) | Pass |
| AR-04 | S4 encoded hidden-window PowerShell | Yes, Medium, "JSL suspicious PowerShell execution", plus a parallel Defender EDR detection | Host client01 | Yes | Pass |
| AR-05 | S5 break-glass sign-in | Yes, High, "JSL break-glass account sign-in" | Account break-glass (watchlist match) | Yes | Pass |
| AR-06 | S6 Defender exclusion attempt | Yes, High, "JSL Microsoft Defender tampering" (incident 96) | Host client01, Process powershell.exe with the Add-MpPreference command line, Account labadmin | Yes | Pass |

Because the rules run on their schedules and fire on each run while the triggering data is in the lookback, several rules produced more than one incident across successive runs; one representative incident per rule is recorded here, and the duplicates are resolved as the same simulation.

Evidence. A minimal set is retained, sanitised before commit (IP addresses, the test-account, admin and break-glass UPNs, and device identifiers masked; the ASR rule GUIDs are public constants and kept). The detailed per-rule outcomes are evidenced by the result table above; these three captures carry the proof that matters most, the rules firing and the response path closing end to end.

- [sim_incident_queue.png](../../../images/sim_incident_queue.png): the Incidents queue filtered to JSL, showing the six rules each raised an incident.
- [sim_AR02_incident.png](../../../images/sim_AR02_incident.png): the AR-02 incident opened, showing the Account and IP entities and the JSL-Notify-Enrich enrichment comment.
- [sim_playbook_email.png](../../../images/sim_playbook_email.png): the operator notification email, evidencing the end-to-end response path and closing the test alert deferred from CTR-DET-001.

Verdict. Pass. Each of the six rules AR-01 to AR-06 raised an actionable incident on its simulated trigger with entities resolved and the response playbook firing, and the end-to-end notification path (comment plus operator email) is proven on the AR-02 incident. No Fail was observed. AR-01 required a retest after the first (ROPC) trigger logged below the threshold with no account, which is recorded as a detection-engineering observation rather than a rule failure, since the rule behaved correctly on the data it received and then fired on a proper interactive trigger.

Notes. This record closes the end-to-end test-alert item deferred from CTR-DET-001. The AR-06 defence-in-depth finding (Tamper Protection plus hidden exclusions) and the AR-04 double detection (custom rule plus native EDR) are recorded as positive security outcomes. Two tuning observations are carried to BLD-DET-002: AR-01 should use a lookback wider than its run frequency to tolerate sign-in ingestion latency, and interactive failed sign-ins (not ROPC) are the reliable positive test for it, because ROPC credential-grant failures log thinly and without the account. The ASR audit telemetry (S7) feeds the BLD-CFG-003 observation window and the later promotion of the safe ASR rules from Audit to Block.

---

## 4. Completion and handoff

CTR-DET-001 records a Pass for the onboarding and centralised-logging foundation, and CTR-DET-002 records a Pass for the detection and response layer: all six analytics rules AR-01 to AR-06 raised actionable incidents on the Day 12 attack simulation (BLD-SIM-001) with the response playbook confirmed end to end, over 2026-12-13 to 2026-12-14. Together they evidence the detection controls for the Statement of Applicability (A.8.16, A.8.15, A.8.7, A.8.5, A.5.25, A.5.26, A.5.28), the risk register residual-score review for the monitored risks, the mock internal audit, and the risk, control and evidence traceability matrix. No Fail or Partial verdict arose; the AR-01 retest and the two tuning observations (lookback versus ingestion latency, and interactive rather than ROPC failures as the positive test) are carried into BLD-DET-002, and the AR-06 and AR-04 defence-in-depth findings are recorded as positive outcomes.
