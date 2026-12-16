# Attack Simulation and Detection Validation Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands, KQL and portal steps in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment. Every technique below is a benign, controlled test on an owned endpoint, designed to raise a detection without causing damage.

## Document control

| Field | Value |
| --- | --- |
| Document title | Attack Simulation and Detection Validation Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-SIM-001 |
| Version | 1.0 |
| Status | Draft for the owner to run |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-13 |
| Next review | On re-test or significant change |
| Related documents | Analytics_Rules_Workbook_Playbook_Runbook.md (BLD-DET-002), Defender_Sentinel_Onboarding_Runbook.md (BLD-DET-001), Detection control-test records (control-tests/Detection_Control_Test_Records.md, CTR-DET-002), CLIENT01_ASR_CFA_Runbook.md (BLD-CFG-003), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Statement of Applicability |

## 1. Purpose and scope

This runbook runs a controlled attack simulation against the owned lab so that each of the six Sentinel analytics rules built in BLD-DET-002 is exercised with a real positive test case, the resulting incident is triaged, and the notification and enrichment playbook is confirmed to fire. It produces the evidence recorded in CTR-DET-002, which also covers the end-to-end test alert deferred from CTR-DET-001. The Audit window of the attack surface reduction rules deployed in BLD-CFG-003 overlaps this simulation, so the same session also captures ASR audit telemetry.

The scope is the owned environment only: CLIENT01 (GOV-AR-001, AST-09) for the endpoint techniques, the Entra ID tenant and its test accounts for the identity techniques, and the jackie-sentinel workspace (AST-04) for detection and triage. No third party, no production system and no non-owned account is ever targeted. Each technique uses a harmless artefact, for example an encoded PowerShell command that only prints a string, or a shadow-copy delete aimed at a drive letter that does not exist, so the command line matches the detection without any destructive effect.

The simulation validates the detection treatments in GOV-RTP-001 §3.3 against these risks from the risk register (GOV-RR-001): R-01 and R-02 credential attack and account takeover, R-07 and R-15 malware and ransomware behaviour on the endpoint, R-10 logging tampering, R-18 and R-25 exploitation and hardening reversal, R-20 token theft, and R-29 misuse of the emergency-access path.

## 2. Techniques to analytics-rule mapping

| Step | Technique (benign test) | Target rule | MITRE technique | Primary table | Host or plane |
| --- | --- | --- | --- | --- | --- |
| S1 | Repeated failed sign-ins from one source across several test accounts | AR-01 password spray and brute force | T1110, T1110.003 | SigninLogs, AADNonInteractiveUserSignInLogs | Identity |
| S2 | Two successful sign-ins for one account from distant geographies | AR-02 impossible travel | T1078.004 | SigninLogs | Identity |
| S3 | Event-log clear or shadow-copy delete command (no real effect) | AR-03 hardening or logging tampering | T1562.001, T1070, T1490 | DeviceProcessEvents | CLIENT01 |
| S4 | Encoded, hidden-window PowerShell that prints a string | AR-04 suspicious PowerShell | T1059.001, T1027 | DeviceProcessEvents | CLIENT01 |
| S5 | One deliberate break-glass account sign-in | AR-05 break-glass sign-in | T1078.004 | SigninLogs, AADNonInteractiveUserSignInLogs | Identity |
| S6 | Attempt to add a Microsoft Defender exclusion | AR-06 Defender tampering | T1562.001 | DeviceProcessEvents | CLIENT01 |
| S7 | Capture the attack surface reduction audit telemetry produced by S3, S4 and S6 | BLD-CFG-003 observation window | n/a | DeviceEvents | CLIENT01 |

## 3. Safety rules for the session

The following apply to every step and are the reason the simulation is safe to run on the owner's real managed endpoint.

- Only owned test accounts and the owned CLIENT01 are targeted. Break-glass sign-in (S5) uses the owner's own emergency account and is resolved immediately as a scheduled test.
- Every endpoint command is chosen to match a detection on its command line while having no destructive effect. The shadow-copy and log-clear tests are aimed at a non-existent drive or a low-value log, the PowerShell test only writes a string to the console, and the Defender-exclusion test is expected to be blocked by Tamper Protection.
- No real credential is ever used against any account other than the owned test accounts, and the failed-sign-in test uses deliberately wrong passwords.
- A short maintenance window is used and CLIENT01 is kept running for at least an hour after the endpoint steps so that the DeviceProcessEvents and DeviceEvents records finish reaching the workspace before the device is deallocated.
- Record the real UTC start and finish time of each step as it is run; the timestamps are the anchor for triage and for the control-test record.

## 4. Pre-flight

Confirm the detection stack and the environment are ready before running any technique.

- The six analytics rules AR-01 to AR-06 exist and show Enabled (BLD-DET-002 §5), the BreakGlassAccounts watchlist exists (BLD-DET-002 §4.5), and the automation rule JSL-Run-Notify-on-Detection is on with the playbook JSL-Notify-Enrich attached (BLD-DET-002 §7).
- CLIENT01 is started, compliant and reachable over the owner-restricted RDP path, and Microsoft Defender Antivirus is in active mode. The BLD-CFG-003 ASR policy is applied in Audit (eight rules confirmed on 2026-12-13).
- The owner holds the roles needed for triage (Security Operator or Security Administrator for the Defender portal and Sentinel), activated just-in-time through PIM where available.
- The Sentinel daily cap and the free-trial end date (2027-01-09) are checked; if the simulation day is expected to approach the 1 GB cap, raise it for the day so the evidence is complete, then restore it.

```powershell
# Draft. Start CLIENT01 for the session. Deallocate it at the end (section 9).
az vm start --resource-group "rg-lab" --name "Client01"
```

## 5. Identity techniques

These are driven from the owner's own machine or an InPrivate browser window and from the sign-in plane; they do not need to run on CLIENT01. Replace `<tenant-domain>` with the lab onmicrosoft domain locally; it is not written into committed evidence. The test account UPNs (for example `tu.office1`, `tu.office2`, `tu.office3`) are the lab test users from BLD-IAM-001.

### S1, AR-01 password spray and brute force

Objective. Produce at least ten failed sign-ins from one source address across three or more test accounts within an hour, so AR-01 flags a password spray. The rule matches the bad-password and related result codes on both the interactive and non-interactive sign-in logs.

Primary method, a scripted sequence of failed sign-ins using the resource owner password credential flow with deliberately wrong passwords. This is the fast, repeatable option and logs one failed SigninLogs row per attempt with result code 50126.

```powershell
# Draft. Run on the owner's own machine. Generates FAILED sign-ins only, with wrong passwords, against owned test accounts.
# No real password is used; every attempt is expected to fail with AADSTS50126 and log a failed sign-in.
$tenant   = "<tenant-domain>"          # e.g. contoso.onmicrosoft.com, filled locally, not committed
$clientId = "1950a258-227b-4e31-a9cf-717495945fc2"  # well-known public Microsoft client id for ROPC
$accounts = @("tu.office1","tu.office2","tu.office3")
$uri = "https://login.microsoftonline.com/$tenant/oauth2/v2.0/token"
foreach ($u in $accounts) {
    1..4 | ForEach-Object {
        $body = @{
            grant_type = "password"
            client_id  = $clientId
            scope      = "https://graph.microsoft.com/.default"
            username   = "$u@$tenant"
            password   = "Wrong-Password-Sim-$(Get-Random)"   # deliberately invalid
        }
        try { Invoke-RestMethod -Method Post -Uri $uri -Body $body -ErrorAction Stop }
        catch { "Expected failure for $u attempt $_ : $($_.Exception.Response.StatusCode)" }
        Start-Sleep -Seconds 2
    }
}
# 12 failed sign-ins from one IP across 3 accounts -> AR-01 "Password spray".
```

Fallback method without scripting. In an InPrivate browser, attempt to sign in to the Microsoft 365 portal as each of the three test users with a wrong password, four times each. This produces the same failed interactive sign-ins.

Note. Conditional Access and the disabled security defaults do not stop a failed authentication from being logged; the failure is recorded upstream of any grant. If the resource owner password credential flow is itself blocked by policy, the attempt still logs a failed sign-in, which is what the rule reads.

Expected detection. Within one run cycle (AR-01 runs hourly) a Medium incident titled "JSL Entra password spray and brute force" with Pattern "Password spray", FailedCount at or above ten, and DistinctAccounts three. SuccessFollowed is false because no attempt succeeds; the triage note records this.

### S2, AR-02 impossible travel

Objective. Produce two successful sign-ins for one test account from locations far enough apart that the implied speed exceeds 800 km/h within 24 hours.

Method. Sign in successfully as `tu.office1` from the home connection, then within an hour connect a VPN to a distant country (for example North America or Asia from a UK base) and sign in successfully again as `tu.office1` to the same portal. The two successful sign-ins from widely separated geographies trip the rule.

```text
Draft sequence (owner action, no script):
1. From the normal connection, sign in to https://portal.office.com as tu.office1 (success). Record the UTC time.
2. Connect a VPN whose exit is in a distant country. Confirm the public egress country changed.
3. Within the hour, sign in again as tu.office1 (success) from the VPN. Record the UTC time.
4. Disconnect the VPN.
```

If no VPN is available. Do not fabricate a result. Record S2 honestly as not executed for want of a second geography, and rely on the design validation: show the rule's logic and a What-If or a manual KQL run over any real two-location data, and note the built-in Entra ID Protection impossible-travel detection (AADUserRiskEvents) as the compensating signal. This limitation is carried into CTR-DET-002.

Expected detection. Within one run cycle (AR-02 runs every three hours over a 24-hour lookback) a Medium incident titled "JSL impossible travel on successful sign-in" for `tu.office1`, showing the two cities or countries, the distance and a speed above 800 km/h.

### S5, AR-05 break-glass account sign-in

Objective. Raise the high-severity break-glass rule with a single deliberate sign-in. AR-05 runs every fifteen minutes, so it is the fastest rule to confirm and a good first firing to validate the playbook.

Method. In an InPrivate window, sign in once to the Microsoft 365 portal as the break-glass account `bg.admin01` (BLD-IAM-001), then sign out. A successful or failed sign-in both trigger the rule.

Expected detection. Within fifteen minutes a High incident titled "JSL break-glass account sign-in" for the break-glass UPN. Triage it and resolve it as expected scheduled-test activity, recording the reason on the incident; the resolution itself is good control evidence.

## 6. Endpoint techniques on CLIENT01

Run these in an elevated PowerShell session on CLIENT01. Each is harmless. Record the UTC time of each.

### S3, AR-03 hardening or logging tampering

Objective. Produce a process whose command line matches a log-clear, local-policy reversion, shadow-copy deletion or recovery-inhibition pattern, with no real effect.

```powershell
# Draft. Run on CLIENT01 as administrator. Harmless: Z: has no shadow copies, so nothing is deleted,
# but the command line "delete shadows" is logged and matches AR-03.
vssadmin.exe delete shadows /for=Z: /quiet

# Alternative harmless match: clear a low-value operational log (not a security log).
# wevtutil.exe cl "Microsoft-Windows-PowerShell/Operational"
```

Expected detection. Within one run cycle a High incident titled "JSL security hardening or logging tampering" naming CLIENT01, the account, FileName vssadmin.exe and the command line containing "delete shadows".

### S4, AR-04 suspicious PowerShell

Objective. Launch PowerShell with an encoded command and a hidden window, the common malware-delivery pattern, while the payload only prints a string.

```powershell
# Draft. Run on CLIENT01. Builds a harmless encoded command (prints a string) and runs it with hidden-window and no-profile flags.
$inner  = "Write-Output 'sim-AR04-detection-test'"
$bytes  = [System.Text.Encoding]::Unicode.GetBytes($inner)
$enc    = [Convert]::ToBase64String($bytes)
powershell.exe -nop -w hidden -enc $enc
```

Expected detection. Within one run cycle a Medium incident titled "JSL suspicious PowerShell execution" naming CLIENT01 and a command line containing "-nop", "-w hidden" and "-enc".

### S6, AR-06 Defender tampering

Objective. Attempt to add a Microsoft Defender exclusion. Tamper Protection is enabled on CLIENT01 (confirmed 2026-12-13), so the change is expected to be blocked, but the attempt is logged on the command line and matches AR-06. This is a double demonstration: the detection fires and Tamper Protection holds.

```powershell
# Draft. Run on CLIENT01 as administrator. Expected to be BLOCKED by Tamper Protection; the attempt still logs and matches AR-06.
# Launch it as a child process so the Add-MpPreference text is on a process command line that DeviceProcessEvents records.
# Typing the cmdlet directly into the current shell would NOT create a new process and AR-06 would not see it.
powershell.exe -Command "Add-MpPreference -ExclusionPath 'C:\sim-AR06-test'"
# Expected: an access-denied error (Tamper Protection). If by chance it applied, remove it in cleanup (section 9).
```

Note on how AR-04 and AR-06 are detected. Both rules read the process command line in DeviceProcessEvents, which is the command line a process was launched with. A cmdlet typed into an already-running PowerShell window does not create a new process and so does not appear there. Run both tests as a launched command (the S4 block and the S6 line above both launch a new powershell.exe), not by typing the cmdlet interactively.

Expected detection. Within one run cycle a High incident titled "JSL Microsoft Defender tampering" naming CLIENT01 and a command line containing "add-mppreference" and "exclusionpath". Triage records that Tamper Protection blocked the change, evidencing defence in depth.

### S7, attack surface reduction audit capture

After S3, S4 and S6, capture any ASR audit telemetry the behaviours produced, to feed the BLD-CFG-003 observation window. Run on the device and in the workspace.

```powershell
# Draft. READ-ONLY. On CLIENT01, the local Windows Defender operational-log ASR audit events (1122) over the session.
Get-WinEvent -LogName "Microsoft-Windows-Windows Defender/Operational" -MaxEvents 200 |
    Where-Object { $_.Id -in 1121,1122,1123,1124 } |
    Select-Object TimeCreated, Id, @{n="Rule";e={$_.Properties[0].Value}} |
    Format-Table -AutoSize
```

```kusto
// Draft. In the jackie-sentinel workspace, ASR audit and block events from the simulation window.
DeviceEvents
| where TimeGenerated > ago(1d)
| where ActionType startswith "Asr"
| project TimeGenerated, DeviceName, ActionType, FileName, FolderPath, InitiatingProcessCommandLine
| order by TimeGenerated desc
```

Record the count and the rule names seen. If the simulation commands do not happen to match any of the eight rules currently in Audit, record that honestly; it does not change the BLD-CFG-003 as-built state, and the observation window continues through normal use.

## 7. Triage and playbook confirmation

Once the rules have run, triage each incident in the Defender portal incident queue (or Microsoft Sentinel, Incidents).

- Confirm one incident exists per technique, with the expected name, severity and mapped entities (Account, Host, IP, Process as applicable).
- Open each incident and confirm the automation rule ran: the playbook JSL-Notify-Enrich should have written an enrichment comment, and the operator notification (email) should have arrived. Capture one notification and the matching comment with identifiers masked.
- For each incident, write a short triage note: what fired it, that it was a scheduled simulation, the true and false positive judgement, and the resolution. Resolve the break-glass incident (S5) and the Defender-tampering incident (S6) as expected test activity; keep the others classified as true positive simulations.
- Confirm the automation rule ran only for the six JSL rules, not for unrelated Defender XDR incidents.

```kusto
// Draft. Confirm the simulation alerts and incidents landed, for the evidence export.
SecurityAlert
| where TimeGenerated > ago(1d)
| where AlertName startswith "JSL "
| project TimeGenerated, AlertName, AlertSeverity
| order by TimeGenerated desc
```

## 8. Evidence to export and sanitise

Evidence feeds CTR-DET-002. Sanitise before committing: tenant, subscription and workspace identifiers, the Defender OrgId, device identifiers, public and private IP addresses, and the break-glass and test-account identifiers are removed; lab labels (CLIENT01, Client01, jackie-sentinel) may remain. The test-account and break-glass UPNs are masked in every screenshot.

- A screenshot of the incident queue showing the simulation incidents (names and severities), identifiers masked, for example `sim_incident_queue.png`.
- One incident per rule opened to show the mapped entities and the playbook enrichment comment, for example `sim_AR01_incident.png` to `sim_AR06_incident.png` (AR-02 only if S2 was executed).
- One operator notification (email) and its matching incident comment, identifiers masked, for example `sim_notification_and_comment.png`, which is the end-to-end test alert evidence carried over from CTR-DET-001.
- The `SecurityAlert` confirmation query result, sanitised, for example `sim-alerts-SANITISED.csv`.
- The ASR audit sample from S7 (the `DeviceEvents` result or the operational-log events), sanitised, for example `client01-asr-audit-sample-SANITISED.csv`, which also serves BLD-CFG-003 §9.
- The run log of start and finish UTC times per technique, kept in the control-test record text.

## 9. Cleanup and environment safety

- Remove the simulated Defender exclusion if S6 unexpectedly applied one: `Remove-MpPreference -ExclusionPath "C:\sim-AR06-test"`. With Tamper Protection on it will not have applied, so this is usually a no-op.
- If the operational-log alternative in S3 was used, no restore is needed; the log repopulates. The vssadmin test made no change.
- Resolve all simulation incidents with a clear note so the queue is clean for later real detections.
- Keep CLIENT01 running for at least an hour after the endpoint steps so the telemetry completes, then deallocate it.

```powershell
# Draft. Deallocate CLIENT01 after the telemetry has landed and the evidence is captured.
az vm deallocate --resource-group "rg-lab" --name "Client01"
```

- The auto-shutdown at 23:00 Europe/London remains as a backstop. Restore the Sentinel daily cap if it was raised for the day. Check Cost Management and keep the budget alert active. The Sentinel workspace keeps charging after the free trial ends on 2027-01-09 and is switched off before then.

## 10. Handoff to the control-test record

Each firing, its triage note, the playbook notification and enrichment, and the ASR audit sample are recorded in CTR-DET-002, which reaches a verdict per rule: Pass where the expected incident fired and was actionable, Partial where it fired with a documented limitation (for example AR-02 validated by design if no VPN was available), and Fail where a rule did not fire on a valid trigger, which raises a corrective action and a tuning change back in BLD-DET-002. CTR-DET-002 also closes the end-to-end test-alert item deferred from CTR-DET-001. The ASR audit sample feeds the BLD-CFG-003 observation window and the later promotion of the safe rules to Block.
