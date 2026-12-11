# Defender for Endpoint and Microsoft Sentinel Onboarding Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands and portal steps in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment.

## Document control

| Field | Value |
| --- | --- |
| Document title | Defender for Endpoint and Microsoft Sentinel Onboarding Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-DET-001 |
| Version | 1.1 |
| Status | As-built (drafted 2026-12-08; revised after the live run on 2026-12-10) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-08 |
| Next review | 2027-12-08 (annual) or on significant change |
| Related documents | Risk_Treatment_Plan.md (GOV-RTP-001 §3), Risk_Register.md (GOV-RR-001), Asset_Register.md (GOV-AR-001), Threat_Model.md (GOV-TM-001), SRV01_Secure_Configuration_Runbook.md (BLD-CFG-001), CLIENT01_Intune_Hardening_Runbook.md (BLD-CFG-002), Identity_Protection_Runbook.md (BLD-IAM-003), Detection control-test records (control-tests/Detection_Control_Test_Records.md, CTR-DET-001) |

> Version 1.1 as-built note (2026-12-10). This runbook is retained as the planned procedure; the live run diverged from it in four ways, recorded here and in CTR-DET-001. First, both machines were already onboarded to Defender for Endpoint from the Day 1 local onboarding script (Step 0 returned OnboardingState 1 and the Sense service running on each), so no new onboarding was needed. Second, because both were already onboarded and reporting, the Defender for Servers plan for SRV01 (section 6) was left Off (Free tier) rather than set to Plan 1, a risk-accepted lab decision to keep the per-VM charge off the credit; SRV01's licensing then rests on the local-script route, which would be the server plan for production use. Third, the Log Analytics workspace was created with the real name jackie-sentinel, not the placeholder jackie-sentinel used in the draft below. Fourth, two connector observations were recorded: the Microsoft Entra ID connector displayed a Disconnected status that was a display quirk (the diagnostic setting exists and 525 non-interactive sign-in rows reached the workspace), and the Microsoft 365 connector returned a transient HTTP 400 Cosmos error but applied and showed Connected. The end-to-end test detection (section 10) was deferred to the analytics and simulation phase.

## 1. Purpose and scope

This runbook builds the detection foundation for JackieSoton Logistics Ltd. It onboards both lab machines to Microsoft Defender for Endpoint, creates the Microsoft Sentinel workspace, and connects the security data sources the later detection work depends on: Microsoft Defender XDR incidents, alerts and selected endpoint event tables, Microsoft Entra ID sign-in and audit logs, and Microsoft 365 activity. It is the first part of the Layer B detection build. Custom analytics rules, the workbook and the automation playbook follow in the next runbook, and the attack simulation that validates them follows after that.

The scope is SRV01 (GOV-AR-001, AST-08), CLIENT01 (AST-09), the Entra ID directory (AST-01), the Microsoft 365 tenant (AST-03), Microsoft Defender XDR (AST-05) and the new Microsoft Sentinel workspace (AST-04).

The runbook implements treatments selected in the risk treatment plan (GOV-RTP-001 §3). It treats the following risks from the risk register (GOV-RR-001):

- R-07, malware on a shared workstation alters fulfilment data, through endpoint detection and response on the client estate.
- R-15, ransomware encrypts endpoints and synced files, through endpoint detection and response on SRV01 and CLIENT01.
- R-10, disabled or altered logging undermines the audit and incident record, through centralised log collection in Sentinel with its own retention, outside the reach of a compromised endpoint.

It also supports the detection side of R-01 (credential phishing and account takeover) and R-20 (token theft and illicit consent), whose preventive controls were built in BLD-IAM-001 and BLD-IAM-003: once Entra sign-in and audit logs reach Sentinel, attacks on identity can be detected and investigated rather than only blocked.

The commands are drafted as Azure CLI, PowerShell and KQL, with portal procedures where the configuration is portal-only. They are to be reviewed and run by the environment owner against the owned environment only.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Endpoint detection and response on server and client | R-07, R-15 | A.8.7 Protection against malware, A.8.1 User endpoint devices | Defender for Endpoint, onboarded through Defender for Servers Plan 1 (SRV01) and an Intune EDR policy (CLIENT01) |
| Centralised security logging with protected retention | R-10 | A.8.15 Logging | Sentinel workspace with Defender XDR, Entra ID and Microsoft 365 connectors |
| Monitoring of systems and identities for anomalous behaviour | R-01, R-10, R-15, R-20 | A.8.16 Monitoring activities | Defender XDR incidents in Sentinel, sign-in and audit logs available for analytics |
| Collection of evidence for incident handling | R-10 | A.5.28 Collection of evidence | Retained logs and incidents in Sentinel, used in Layer C incident response |

Annex A references are consistent with GOV-RTP-001 §3 (the R-07, R-15 and R-10 treatment lines) and feed the Statement of Applicability. A.5.28 is added because the retained data is the evidence base for the incident response exercise in Layer C.

## 3. Design decisions

The following decisions were made by the owner before drafting (2026-12-08).

- SRV01 is onboarded through Microsoft Defender for Cloud, Defender for Servers Plan 1. The Microsoft 365 E5 trial licenses Defender for Endpoint for user devices only, not for servers. Defender for Servers is the licensing-correct route for an Azure server and deploys the Defender for Endpoint agent automatically. A manual onboarding script was rejected because it would leave the server licensing unresolved.
- CLIENT01 is onboarded through an Intune endpoint detection and response policy using the Intune to Defender for Endpoint connector. This matches the Day 9 management model (Intune, scoped to the device group grp-dev-client01) and produces onboarding status in Intune.
- Sentinel receives Defender XDR incidents and alerts plus three raw endpoint tables (DeviceProcessEvents, DeviceLogonEvents, DeviceNetworkEvents). These are the tables the planned analytics rules need (suspicious PowerShell, brute force and lateral connection patterns). The full set of raw tables was rejected as more ingestion than the lab needs; incidents and alerts only was rejected because it would push the custom rules out of Sentinel.
- A new Log Analytics workspace is created for Sentinel in Sweden Central, in the lab resource group. No workspace existed before.

Sentinel is managed from the Microsoft Defender portal (unified security operations), which is Microsoft's current direction for Sentinel. The workspace is connected to the Defender portal in section 9, and incidents from Defender XDR and Sentinel are then handled in one queue.

Cost model. Defender for Servers Plan 1 is billed per protected VM per month (about USD 5 at list price; confirm on the Azure pricing page) after any free trial shown on the plan page. The plan is enabled per subscription, so both VMs are counted. The Sentinel workspace is created new, which makes it eligible for the Sentinel free trial for a limited period and volume; confirm the trial terms shown when Sentinel is added. Defender XDR incidents and alerts and Microsoft 365 activity ingest at no charge; the raw device tables and the Entra sign-in and audit logs are billable after the trial. A daily ingestion cap of 1 GB is set on the workspace as a credit guard (section 8). All of this must stay inside the subscription credit, and the "Upgrade to Pay-As-You-Go" prompt is never accepted.

## 4. Prerequisites

The following must be in place before any step in this runbook is run.

- Both VMs are started for the session (section 14) and deallocated at the end. Defender for Endpoint onboarding needs the VM running and able to reach the Microsoft endpoints outbound; the Day 8 and Day 9 baselines do not block outbound traffic.
- The operator signs in with roles sufficient for each step, activated just-in-time through PIM where available (BLD-IAM-002): Security Administrator for the Defender portal and the Entra ID connector, Intune Administrator for the EDR policy, and Owner or Contributor plus Security Admin on the lab subscription for Defender for Cloud and the workspace. The Entra ID diagnostic setting behind the connector needs Global Administrator or Security Administrator.
- The Azure CLI is signed in to the lab subscription. Two subscriptions in the account share a display name, so select the lab one explicitly by its ID (the one ending 397305), which is kept only in the local untracked note. Confirm the resource group name before running any command; the runbooks use the lab label rg-lab.

```powershell
# Draft. Read-only. Select the lab subscription and confirm the resource group name.
az account list --query "[].{name:name, id:id, isDefault:isDefault}" --output table
az account set --subscription "<lab subscription id from env.local.md>"
az group list --query "[].{name:name, location:location}" --output table
```

- The remaining Azure credit and its end date are checked in Cost Management before enabling any paid plan, and the budget alert is active.
- Client01 is compliant and its device ownership is set to Corporate in Intune (BLD-CFG-002 §6).

## 5. Step 0, record the starting state (read-only)

Record whether either machine is already onboarded, so the before state is evidenced. On each VM, in an elevated PowerShell session:

```powershell
# Draft. Read-only. OnboardingState 1 means onboarded to Defender for Endpoint; absent or 0 means not onboarded.
Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows Advanced Threat Protection\Status' -ErrorAction SilentlyContinue |
    Select-Object OnboardingState, OrgId
Get-Service -Name Sense -ErrorAction SilentlyContinue | Select-Object Name, Status, StartType
Get-MpComputerStatus | Select-Object AMRunningMode, RealTimeProtectionEnabled, AMServiceEnabled, AntivirusSignatureLastUpdated
```

Record the result. The OrgId is a tenant identifier and is not copied into committed evidence. A device that only appears in the Defender portal device inventory through device discovery is not onboarded; only OnboardingState 1 and a running Sense service count.

## 6. Step 1, onboard SRV01 through Defender for Servers Plan 1

Procedure in the Azure portal.

- Go to Microsoft Defender for Cloud, Environment settings, select the lab subscription, then Defender plans.
- Note the trial status and price shown for Servers. Set Servers to On and choose Plan 1.
- Open Settings for the Servers plan and confirm Endpoint protection (Defender for Endpoint integration) is On. Leave the other agent options at their defaults; this runbook does not deploy the Azure Monitor Agent, because endpoint telemetry reaches Sentinel through the Defender XDR connector.
- Save.

The equivalent Azure CLI, for reference:

```powershell
# Draft. Review before running. Enables Defender for Servers Plan 1 on the lab subscription (billable after any trial).
az security pricing create --name VirtualMachines --tier Standard --subplan P1
az security pricing show --name VirtualMachines --query "{tier:pricingTier, subPlan:subPlan, trial:freeTrialRemainingTime}" --output json
```

Defender for Cloud then deploys the MDE.Windows extension to the Azure VMs in the subscription. This can take from minutes to a few hours. Check progress:

```powershell
# Draft. Read-only. Lists extensions on SRV01; MDE.Windows should appear with provisioning state Succeeded.
az vm extension list --resource-group "rg-lab" --vm-name "RGServer" --query "[].{name:name, state:provisioningState}" --output table
```

SRV01's Azure resource name is RGServer. When the extension has succeeded, re-run the Step 0 check on SRV01 and confirm OnboardingState 1 and the Sense service running. The extension may also appear on Client01, because the plan covers every VM in the subscription; onboarding the same device to the same tenant twice does not create a conflict, and section 7 remains the managed path for the client.

## 7. Step 2, onboard CLIENT01 through Intune

Connect Intune and Defender for Endpoint (one-time, tenant level).

- In the Microsoft Defender portal, Settings, Endpoints, Advanced features, set Microsoft Intune connection to On and save.
- In the Intune admin centre, Endpoint security, Microsoft Defender for Endpoint, set "Connect Windows devices version 10.0.15063 and above to Microsoft Defender for Endpoint" to On and save. The connection status should read Enabled after a short delay.

Create the EDR onboarding policy.

- Intune admin centre, Endpoint security, Endpoint detection and response, Create policy, platform Windows, profile Endpoint detection and response.
- Name it `CLIENT01 EDR Onboarding`.
- Set "Microsoft Defender for Endpoint client configuration package type" to Auto from connector. Leave sample sharing at its default.
- Keep the Default scope tag. Assign to `grp-dev-client01` only. Create.
- Sync Client01 from the device (Settings, Accounts, Access work or school, the work connection, Info, Sync).

This policy changes no firewall or logon-right setting, so it carries no RDP lockout risk; keep the RDP session open regardless, as in BLD-CFG-002 §8.

Confirm onboarding: re-run the Step 0 check on Client01 (OnboardingState 1, Sense running), and check the policy's device status in Intune (Succeeded) and the Endpoint detection and response onboarding status report.

## 8. Step 3, create the workspace and enable Microsoft Sentinel

Create the Log Analytics workspace in Sweden Central with 90-day retention and a 1 GB daily cap.

```powershell
# Draft. Review before running. Creates the Sentinel workspace in the lab resource group.
$rg  = "rg-lab"
$law = "jackie-sentinel"
az monitor log-analytics workspace create `
    --resource-group $rg `
    --workspace-name $law `
    --location swedencentral `
    --retention-time 90 `
    --quota 1 `
    --query "{name:name, location:location, retention:retentionInDays, provisioningState:provisioningState}" `
    --output json
```

The daily cap stops ingestion for the rest of the day once reached. It is a credit guard for the lab; if it is hit during the attack simulation, evidence for that day may be incomplete, so check usage (section 10) before any simulation and raise the cap temporarily if needed.

Enable Sentinel on the workspace.

- Azure portal, Microsoft Sentinel, Create, select `jackie-sentinel`, Add. Record the free trial terms shown.

Connect the workspace to the Defender portal.

- Microsoft Defender portal, Settings, Microsoft Sentinel (or System, Settings, Microsoft Sentinel, depending on the portal version), Connect a workspace, select `jackie-sentinel`, and set it as the primary workspace.
- After connection, Sentinel incidents, hunting and analytics are available in the Defender portal alongside Defender XDR.

Restrict access to the workspace (R-10). Only the operator holds Contributor on the resource group; no other identity is given Log Analytics or Sentinel roles. Record the role assignments on the workspace as evidence:

```powershell
# Draft. Read-only. Lists who holds roles on the workspace scope (names only; do not commit object IDs).
$lawId = az monitor log-analytics workspace show --resource-group "rg-lab" --workspace-name "jackie-sentinel" --query id --output tsv
az role assignment list --scope $lawId --include-inherited --query "[].{principal:principalName, role:roleDefinitionName}" --output table
```

## 9. Step 4, connect the data sources

Install the solutions from the Sentinel Content hub (Defender portal, Microsoft Sentinel, Content management, Content hub): Microsoft Defender XDR, Microsoft Entra ID, and Microsoft 365 (formerly Office 365). Then open each data connector (Microsoft Sentinel, Configuration, Data connectors).

Microsoft Defender XDR connector.

- Connect incidents and alerts. If prompted, turn off the Microsoft incident creation rules for the Microsoft products, to avoid duplicate incidents.
- Under Collect events, Microsoft Defender for Endpoint, select DeviceProcessEvents, DeviceLogonEvents and DeviceNetworkEvents only. Apply changes.
- With the workspace connected to the Defender portal, incident synchronisation is handled by the unified platform; the connector still governs which raw tables are stored in the workspace.

Microsoft Entra ID connector.

- Select Sign-In Logs, Audit Logs, Non-Interactive User Sign-In Logs, Risky Users and User Risk Events. Apply changes.
- This creates a tenant diagnostic setting that streams the logs to the workspace. Risky Users and User Risk Events carry the Identity Protection signals from BLD-IAM-003 into Sentinel.

Microsoft 365 connector.

- Select Exchange, SharePoint and Teams. Apply changes. This populates the OfficeActivity table.

Allow up to a few hours for first data. Sign-in data appears only after sign-in activity, so sign in once to the Microsoft 365 portal with a test persona after connecting.

## 10. Step 5, verify telemetry and generate a test detection

Verify each table is receiving data. In the Defender portal, Investigation and response, Hunting, Advanced hunting (or Microsoft Sentinel, Logs):

```kusto
// Read-only. Rows and latest timestamp per connected table over the last 24 hours.
union withsource=SourceTable
    DeviceProcessEvents, DeviceLogonEvents, DeviceNetworkEvents,
    SigninLogs, AADNonInteractiveUserSignInLogs, AuditLogs,
    AADRiskyUsers, AADUserRiskEvents, OfficeActivity, SecurityIncident, SecurityAlert
| where TimeGenerated > ago(24h)
| summarize Rows = count(), Latest = max(TimeGenerated) by SourceTable
| order by SourceTable asc
```

```kusto
// Read-only. Confirms both machines are sending endpoint telemetry to the workspace.
DeviceProcessEvents
| where TimeGenerated > ago(24h)
| summarize Events = count(), Latest = max(TimeGenerated) by DeviceName
```

```kusto
// Read-only. Billable ingestion by table over the last day, for the credit guard.
Usage
| where TimeGenerated > ago(1d)
| summarize IngestedMB = sum(Quantity) by DataType, IsBillable
| order by IngestedMB desc
```

Generate a test detection on each machine with Microsoft's published Defender for Endpoint detection test. It is harmless: it downloads nothing (the target is the local loopback address) and exists only to raise a test alert. Run in an elevated command prompt on SRV01 and then on Client01:

```cmd
:: Draft. Microsoft's Defender for Endpoint detection test. Creates a test folder and raises a test alert.
md C:\test-MDATP-test
powershell.exe -NoExit -ExecutionPolicy Bypass -WindowStyle Hidden $ErrorActionPreference = 'silentlycontinue';(New-Object System.Net.WebClient).DownloadFile('http://127.0.0.1/1.exe', 'C:\\test-MDATP-test\\invoice.exe');Start-Process 'C:\\test-MDATP-test\\invoice.exe'
```

Within about 30 minutes a test alert for each machine should appear in the Defender portal incident queue, and the matching rows should appear in SecurityAlert in the workspace. Then remove the test folder (`rd /s /q C:\test-MDATP-test`) and resolve the test incidents with the classification Informational, expected activity, recording the reason.

## 11. Evidence to export and sanitise

Evidence gathered here feeds the detection control-test records. It is sanitised before it is committed: tenant, subscription and workspace IDs, OrgId, device IDs, public and private IP addresses, and real user principal names are removed; lab labels (SRV01, CLIENT01, Client01, RGServer, jackie-sentinel) may remain.

The as-built evidence from the live run is captured below and recorded in CTR-DET-001. Note the two deviations from the original plan: both VMs were already onboarded from the Day 1 local script (so the "before" state already shows OnboardingState 1), and Defender for Servers was left Free rather than Plan 1 On.

- [Det_BeforeState_onboarding_SRV01.png](../../images/Det_BeforeState_onboarding_SRV01.png) and [Det_BeforeState_onboarding_CLIENT01.png](../../images/Det_BeforeState_onboarding_CLIENT01.png): Step 0 state on both VMs (OnboardingState 1, Sense Running, AMRunningMode Normal), OrgId masked. [Install_Defender_on_RGServer.png](../../images/Install_Defender_on_RGServer.png) and [Install_Defender_On_client.png](../../images/Install_Defender_On_client.png): Defender present on each machine.
- [Det_DefenderForCloud_pricing.png](../../images/Det_DefenderForCloud_pricing.png): Defender for Cloud plan page showing the Servers plan Free (the risk-accepted deviation from Plan 1), subscription identifier masked.
- [Det_Device_Inventory_onboarded.png](../../images/Det_Device_Inventory_onboarded.png): Defender portal device inventory, both machines onboarded, device IDs and IPs masked.
- [Det_Connector_DefenderXDR.png](../../images/Det_Connector_DefenderXDR.png), [Det_Connector_EntraID_diagsetting.png](../../images/Det_Connector_EntraID_diagsetting.png) and [Det_Connector_M365.png](../../images/Det_Connector_M365.png): the Defender XDR, Entra ID and Microsoft 365 connectors with the selected tables and categories. [Det_Sentinel_workspace_overview.png](../../images/Det_Sentinel_workspace_overview.png): the jackie-sentinel workspace overview.
- [Det_Coverage_KQL.png](../../images/Det_Coverage_KQL.png) and [Det_coverage-SANITISED.csv](../../evidence/Det_coverage-SANITISED.csv): the coverage query and the per-source row counts.
- The end-to-end test alert, its incident and the workspace role assignments are deferred to the analytics and simulation phase and recorded in CTR-DET-002.

## 12. Validation checklist

- SRV01 and Client01 both show OnboardingState 1 and a running Sense service, and both appear as onboarded in the Defender portal.
- Microsoft Defender Antivirus remains in active mode on both machines (AMRunningMode Normal), with real-time protection on.
- Each connected table returns rows in the coverage query, or its absence is explained (for example no risky-user event yet).
- A test alert from each machine reached the Defender portal and SecurityAlert in the workspace.
- Billable ingestion is within the 1 GB daily cap with headroom.
- RDP to both machines still works from the owner's IP, and the Day 8 and Day 9 baselines are unchanged.

## 13. Rollback and cleanup

The onboarding changes no hardening setting, so rollback is limited to the cost-bearing items.

- To stop Defender for Servers billing, set the Servers plan to Off in Defender for Cloud (`az security pricing create --name VirtualMachines --tier Free`). The agent stops being licensed through the plan; offboard a machine from the Defender portal (Settings, Endpoints, Offboarding) only if it must leave the tenant entirely.
- To stop ingestion, disconnect the data connectors and remove the Entra ID diagnostic setting.
- At the end of the project, delete the workspace and any Sentinel resources with it, once the evidence has been exported.

```powershell
# Draft. End-of-project cleanup only, after evidence export. Deletes the Sentinel workspace.
az monitor log-analytics workspace delete --resource-group "rg-lab" --workspace-name "jackie-sentinel" --yes
```

The Defender for Servers plan and the workspace are the two items that keep charging after the VMs are deallocated. Both are recorded in the open tasks so they are switched off before the credit window ends.

## 14. Cost and environment safety

Both VMs must run for onboarding and for the test detection, which draws on the Azure credit, so the session is kept short and both are deallocated as soon as the work and evidence capture are complete. Telemetry simply stops while the VMs are deallocated; this does not affect onboarding.

```powershell
# Draft. Starts both VMs for the session and deallocates them when finished.
az vm start      --resource-group "rg-lab" --name "RGServer"
az vm start      --resource-group "rg-lab" --name "Client01"
# ... run the runbook, capture evidence ...
az vm deallocate --resource-group "rg-lab" --name "RGServer"
az vm deallocate --resource-group "rg-lab" --name "Client01"
```

The auto-shutdown at 23:00 Europe/London remains in force as a backstop. Check Cost Management at the end of the session, and keep the budget alert active.

## 15. Handoff to analytics, simulation and control-test records

With both machines onboarded and the data sources connected, the next runbook builds the custom KQL analytics rules (sign-in brute force, impossible travel, reverted baseline, suspicious PowerShell), a workbook and one automation playbook on this workspace, and the attack simulation then validates them. The detection control-test records (CTR-DET-xxx) are written after the simulation, following the runbook-first rhythm used for identity and secure configuration. The first of them will record the coverage evidenced here: both endpoints onboarded, the connected tables receiving data, and the test alerts delivered end to end.

The Day 9 close-out items remain open in parallel: the CA05 re-test with Client01 compliant (CTR-IAM-005), and the optional on-device check that lifts CTR-CFG-002 to Pass.
