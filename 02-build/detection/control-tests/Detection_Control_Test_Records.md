# Detection Control-Test Records: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. These records test controls configured by the owner against the owned environment; no test is executed by the author of the document.

## Document control

| Field | Value |
| --- | --- |
| Document title | Detection Control-Test Records: JackieSoton Logistics Ltd |
| Reference | CTR-DET-001 |
| Version | 1.0 |
| Status | Executed (recorded from the live run on 2026-12-10) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-10 |
| Next review | On re-test or significant change |
| Related documents | Defender_Sentinel_Onboarding_Runbook.md (BLD-DET-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Asset_Register.md (GOV-AR-001), Threat_Model.md (GOV-TM-001), Secure Configuration control-test records (CTR-CFG-001 to 002), Identity control-test records (CTR-IAM-001 to 008), Statement of Applicability |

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
