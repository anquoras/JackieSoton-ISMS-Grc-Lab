# CLIENT01 Attack Surface Reduction and Controlled Folder Access Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands and portal steps in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment.

## Document control

| Field | Value |
| --- | --- |
| Document title | CLIENT01 Attack Surface Reduction and Controlled Folder Access Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-CFG-003 |
| Version | 1.1 |
| Status | As-built. Policy created and deployed by the owner 2026-12-13 (Audit mode); eight ASR rules and Controlled Folder Access confirmed in force on the device. Promotion to Block pending the observation window (§8). |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-13 |
| Next review | 2027-12-13 (annual) or on significant change |
| Related documents | CLIENT01_Intune_Hardening_Runbook.md (BLD-CFG-002), SRV01_Secure_Configuration_Runbook.md (BLD-CFG-001), Risk_Treatment_Plan.md (GOV-RTP-001 §3), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Defender_Sentinel_Onboarding_Runbook.md (BLD-DET-001), Analytics_Rules_Workbook_Playbook_Runbook.md (BLD-DET-002), Secure configuration control-test records (CTR-CFG-002) |

## 1. Purpose and scope

This runbook deploys Microsoft Defender Attack Surface Reduction (ASR) rules and Controlled Folder Access (CFA) to CLIENT01, the Windows 11 Pro client, through Microsoft Intune. It completes the malware-defence treatment that BLD-CFG-002 began but did not deliver: the Intune Security Baseline for Windows 10 and later applied the Defender antimalware settings (confirmed on the device, CTR-CFG-002) but left the ASR rules at their default of Not configured, so no ASR rule is in force on CLIENT01. An on-device read on 2026-12-13 (`Get-MpPreference`, the `AttackSurfaceReductionRules_Ids` list) returned empty, confirming the gap.

ASR rules are preventive controls that block common attack behaviours at the endpoint, such as Office applications spawning child processes, obfuscated scripts, credential theft from the Local Security Authority Subsystem, and execution from untrusted USB media. Controlled Folder Access protects a defined set of folders from unauthorised modification, which is a targeted ransomware mitigation. Both are part of Microsoft Defender and need no additional licence beyond the existing Microsoft 365 E5 entitlement.

CLIENT01 is the client endpoint in the lab (GOV-AR-001, AST-09), already Entra-joined, Intune-enrolled and compliant (BLD-CFG-002, CTR-CFG-002). This runbook adds one Endpoint security Attack surface reduction policy to that managed device, scoped to the existing device group grp-dev-client01, never to All devices.

The runbook implements the treatment selected in the risk treatment plan (GOV-RTP-001 §3) for the malware-defence line. It treats the following risks from the risk register (GOV-RR-001):

- R-07, malware on a shared workstation alters fulfilment data (AST-09), by blocking the common delivery and execution behaviours malware uses.
- R-15, ransomware on endpoints and synced files, by both the ASR ransomware rule and Controlled Folder Access.

It also hardens against the privilege-escalation and exploitation paths behind R-18 and R-25, because several ASR rules block code-injection and living-off-the-land execution. The ASR audit telemetry produced here feeds the detection build (BLD-DET-001, BLD-DET-002), because ASR audit and block events surface in Defender for Endpoint and can be queried in Microsoft Sentinel.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Attack surface reduction rules enforced on the client | R-07, R-15 (contributes R-18, R-25) | A.8.7 Protection against malware | Intune Endpoint security ASR rules policy |
| Ransomware mitigation on user data folders | R-15 | A.8.7 Protection against malware, A.8.13 Information backup (complementary) | Controlled Folder Access in the same policy |
| Technical hardening of exploitable execution paths | R-18, R-25 | A.8.8 Management of technical vulnerabilities | Code-injection, script and process-creation ASR rules |
| Centrally managed, repeatable malware-defence configuration | R-07, R-15 | A.5.37 Documented operating procedures | Intune policy, this runbook and its before-and-after evidence |

These references are consistent with GOV-RTP-001 §3 (the R-07, R-15 treatment line naming attack surface reduction and controlled folder access) and feed the Statement of Applicability for A.8.7. Deploying this runbook turns the R-07 and R-15 treatment line from a documented intention into an implemented, evidenced control, which closes the traceability gap currently visible between GOV-RTP-001 and the live configuration.

## 3. Design decisions

Audit first, then enforce. Every rule is deployed in Audit mode first, so the rule logs what it would have blocked without actually blocking it. This is the standard safe rollout for ASR, because some rules can interfere with legitimate software, and it fits the lab timeline: the Audit window runs across the Day 12 attack simulation, which exercises exactly the behaviours the rules watch, producing real audit telemetry. After the observation window the lower-risk, higher-value rules are promoted to Block (section 8), and the noisier rules are reviewed before any promotion. This mirrors the report-only-then-enforce approach already used for Conditional Access in BLD-IAM-001.

One policy, scoped to a group. A single Endpoint security Attack surface reduction policy carries all the rules and Controlled Folder Access, assigned to grp-dev-client01, the device group already created for the baseline (BLD-CFG-002 §8). Assigning to a group, never to All devices, is the standing lesson from the two lockout incidents (INC-CFG-001, INC-CFG-002).

Relationship to the baseline. The Intune Security Baseline for Windows 10 and later remains the source of the Defender antimalware settings. ASR rules are configured in a dedicated Endpoint security ASR policy rather than inside the baseline profile, because the baseline leaves them Not configured by default and the portal was unstable when the baseline category tree was expanded (BLD-CFG-002 §8). A dedicated policy is clearer to evidence and to tune, and it does not conflict with the baseline, which does not set these rule values.

Relationship to the detection build. ASR audit events are a detection source, not only a prevention control. They are written to the Defender for Endpoint timeline and the `DeviceEvents` table (ActionType values beginning with `Asr`), and locally to the Windows Defender operational log. BLD-DET-002 may add an analytics rule over ASR audit events once this policy is live; this is noted there and in section 13.

## 4. Prerequisites

The following must be in place before any step in this runbook is run.

- CLIENT01 is running and reachable over the RDP path restricted to the owner's IP address (GOV-AR-001, AST-09). It is deallocated again at the end of the session (section 12). The lab label is CLIENT01; the Azure resource and Windows device name is Client01.
- CLIENT01 is Entra-joined, Intune-enrolled and compliant, and Microsoft Defender Antivirus is in active mode (confirmed in CTR-CFG-002 and by the on-device read of 2026-12-13: real-time, behaviour, script and network protection all on). ASR rules require Defender Antivirus to be the active antimalware solution, which is satisfied.
- The device group grp-dev-client01 exists and contains the Client01 device object (BLD-CFG-002 §8).
- The operator holds the Intune Administrator role, activated just-in-time through PIM (BLD-IAM-002). Least-privilege activation is preferred over standing Global Administrator.
- A maintenance window is used, although Audit mode does not block, so operational risk is low. Controlled Folder Access is the only setting that can affect a legitimate workflow if later set to Block, and it too starts in Audit.

A note on scope and cost. This runbook adds one Intune policy. It creates no Azure resource and incurs no cost beyond CLIENT01 running for the deployment and verification. No rollback snapshot is required, because an ASR or CFA policy is withdrawn cleanly by removing the assignment (section 11), unlike the baseline user-rights settings that persisted after unassignment.

## 5. Step 1, create the Attack Surface Reduction rules policy in Audit mode

The policy is created in the Microsoft Intune admin centre and left unassigned until section 7, so it can be reviewed before it reaches the device.

Procedure in the Intune admin centre.

- Go to Endpoint security, Attack surface reduction, Create policy.
- Platform: Windows. Profile: Attack Surface Reduction Rules. Create.
- Name the policy, for example `CLIENT01 ASR Rules (Audit)`, and record the name for the evidence.
- Set every rule in the table below to Audit. Audit is the setting that logs without blocking.
- Do not assign yet. Save the policy.

Rule set to configure, all to Audit at this stage. The rule names are the dropdown labels in the profile; the GUIDs are given so the on-device verification in section 7 can be read back against the names.

| ASR rule (Intune dropdown label) | Rule GUID | Initial mode |
| --- | --- | --- |
| Block abuse of exploited vulnerable signed drivers | 56a863a9-875e-4185-98a7-b882c64b5ce5 | Audit |
| Block Adobe Reader from creating child processes | 7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c | Audit |
| Block all Office applications from creating child processes | d4f940ab-401b-4efc-aadc-ad5f3c50688a | Audit |
| Block credential stealing from the Windows local security authority subsystem (lsass.exe) | 9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2 | Audit |
| Block executable content from email client and webmail | be9ba2d9-53ea-4cdc-84e5-9b1eeee46550 | Audit |
| Block executable files from running unless they meet a prevalence, age, or trusted list criterion | 01443614-cd74-433a-b99e-2ecdc07bfc25 | Audit |
| Block execution of potentially obfuscated scripts | 5beb7efe-fd9a-4556-801d-275e5ffc04cc | Audit |
| Block JavaScript or VBScript from launching downloaded executable content | d3e037e1-3eb8-44c8-a917-57927947596d | Audit |
| Block Office applications from creating executable content | 3b576869-a4ec-4529-8536-b80a7769e899 | Audit |
| Block Office applications from injecting code into other processes | 75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84 | Audit |
| Block Office communication application from creating child processes | 26190899-1602-49e8-8b27-eb1d0a1ce869 | Audit |
| Block persistence through WMI event subscription | e6db77e5-3df2-4cf1-b95a-636979351e5b | Audit |
| Block process creations originating from PSExec and WMI commands | d1e49aac-8f56-4280-b9ba-993a6d77406c | Audit |
| Block untrusted and unsigned processes that run from USB | b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4 | Audit |
| Block Win32 API calls from Office macros | 92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b | Audit |
| Use advanced protection against ransomware | c1db55ab-c21a-4637-bb3f-a12568109d35 | Audit |

Note on the "Block process creations originating from PSExec and WMI commands" rule. Microsoft advises against enforcing this rule where the device is managed by a tool that uses WMI, because it can interfere with management. CLIENT01 is Intune-managed over the MDM channel rather than WMI, so Audit is safe here, but this is the rule to watch in the audit telemetry before any promotion to Block.

## 6. Step 2, configure Controlled Folder Access in Audit mode

Controlled Folder Access is configured in the same Attack surface reduction policy.

- In the policy, set Enable Controlled Folder Access to Audit Mode. Audit Mode logs attempts to modify protected folders without blocking them.
- Leave the Controlled Folder Access protected folder list and allowed application list at their defaults for now. The default protected set covers the standard user profile folders (Documents, Pictures and similar). Record that no custom folders or allowed apps are added at this stage.
- Save the policy.

Controlled Folder Access in Audit mode is safe to run alongside normal use, because it does not block any write. The purpose of the audit window is to see whether any legitimate application would be blocked before the setting is moved to Block (section 8).

## 7. Step 3, assign, sync and verify on the device

Assign the policy and confirm the rules are actually in force on CLIENT01, not merely reported as deployed by Intune. The on-device read is the authoritative evidence, consistent with the method in BLD-CFG-002 §10.

- Assign the policy to grp-dev-client01. Do not assign to All devices.
- On CLIENT01, sync from Settings, Accounts, Access work or school, the work connection, Info, Sync, which is faster than the portal Sync button.
- After 10 to 15 minutes, verify on the device.

```powershell
# Draft. READ-ONLY. Run on CLIENT01 as administrator after the policy has synced.
# Lists the ASR rules now configured and their mode: 1 Block, 2 Audit, 6 Warn, 0 Off.
$p = Get-MpPreference
if ($p.AttackSurfaceReductionRules_Ids.Count -eq 0) {
    "No ASR rules configured."
} else {
    for ($i = 0; $i -lt $p.AttackSurfaceReductionRules_Ids.Count; $i++) {
        "{0} : {1}" -f $p.AttackSurfaceReductionRules_Ids[$i], $p.AttackSurfaceReductionRules_Actions[$i]
    }
}

# Controlled Folder Access state: 0 Disabled, 1 Block, 2 Audit, 3 Block disk modification only, 4 Audit disk modification only.
$p | Select-Object EnableControlledFolderAccess
```

Expected after this step: the rule GUIDs from section 5 each listed with action 2 (Audit), and EnableControlledFolderAccess reading 2 (Audit). This is the after state that replaces the empty before read of 2026-12-13.

Confirm the Intune side as well: in the admin centre, Endpoint security, Attack surface reduction, the policy, View report, shows CLIENT01 as Succeeded with no error or conflict rows. A conflict here usually means another policy or the baseline sets the same rule; resolve by keeping the rule value in one policy only.

As-run result (2026-12-13). The policy `CLIENT01 ASR Rules (Audit)` was created, assigned to grp-dev-client01 and synced. Intune reported CLIENT01 as Succeeded (1 succeeded, 0 error, 0 conflict, Check-in Success). The first on-device read immediately after the sync showed Controlled Folder Access already at Audit (EnableControlledFolderAccess 2) but the ASR rule list still empty; a re-read after the policy settled returned eight ASR rules, each at action 2 (Audit):

```text
01443614-CD74-433A-B99E-2ECDC07BFC25 : 2   Block executable files unless prevalence, age or trusted
33DDEDF1-C6E0-47CB-833E-DE6133960387 : 2   Block rebooting machine in Safe Mode
56A863A9-875E-4185-98A7-B882C64B5CE5 : 2   Block abuse of exploited vulnerable signed drivers
A8F5898E-1DC8-49A9-9878-85004B8A61E6 : 2   Block Webshell creation for Servers
C0033C00-D16D-4114-A5A0-DC9B3A7D2CEB : 2   Block use of copied or impersonated system tools
C1DB55AB-C21A-4637-BB3F-A12568109D35 : 2   Use advanced protection against ransomware
D1E49AAC-8F56-4280-B9BA-993A6D77406C : 2   Block process creations from PSExec and WMI commands
E6DB77E5-3DF2-4CF1-B95A-636979351E5B : 2   Block persistence through WMI event subscription
```

This confirms on the device that the control is now in force, which closes the ASR half of the CTR-CFG-002 limitation. Two points are recorded honestly for the as-built state. First, eight rules are in force rather than the sixteen the policy was intended to carry (section 5), so the policy as it stands sets a subset: before promoting anything to Block, re-open the policy and set the remaining rules in the section 5 table from Not configured to Audit, then re-read. Second, three of the eight rules now in force are not in the section 5 list but are current Microsoft ASR rules (Block rebooting machine in Safe Mode, Block Webshell creation for Servers, Block use of copied or impersonated system tools); they were selected when the policy was built and are kept, in Audit, and added to the section 5 rule set at the next revision. All eight are in Audit, so there is no blocking risk during the Day 12 observation window.

## 8. Step 4, observation window and promotion to Block

Leave the rules in Audit across the Day 12 attack simulation and a few days of normal use, then review the audit telemetry and promote the safe rules to Block.

Review the audit telemetry.

- On the device, the Windows Defender operational log records ASR activity: Event Viewer, Applications and Services Logs, Microsoft, Windows, Windows Defender, Operational. Event ID 1121 is a block, 1122 is an audit (would-have-blocked), and the Controlled Folder Access audit events are 1123 and 1124. In Audit mode expect 1122 and 1124.
- In Microsoft Sentinel or the Defender portal, query the endpoint events for ASR audit activity:

```kusto
// Draft. Run in the jackie-sentinel workspace or the Defender advanced hunting console.
// ASR audit and block events in the last 7 days, grouped by rule and device.
DeviceEvents
| where TimeGenerated > ago(7d)
| where ActionType startswith "Asr"
| summarize Count = count() by ActionType, DeviceName
| order by Count desc
```

Decide promotions from the evidence. A rule that produced only simulated-attack audit hits and no legitimate-software hits is safe to move to Block. A rule that flagged a legitimate workflow is kept in Audit, or an exclusion is added, and the decision is recorded.

Suggested promotion set for this lab, to move to Block after a clean observation window, chosen for high value and low false-positive risk:

- Block credential stealing from lsass.exe.
- Block persistence through WMI event subscription.
- Block abuse of exploited vulnerable signed drivers.
- Block all Office applications from creating child processes.
- Block execution of potentially obfuscated scripts.
- Block Office applications from injecting code into other processes.
- Block untrusted and unsigned processes that run from USB.

Keep in Audit, and review before any promotion, because they carry a higher chance of blocking legitimate activity:

- Block executable files from running unless they meet a prevalence, age, or trusted list criterion.
- Block process creations originating from PSExec and WMI commands.
- Controlled Folder Access (move to Block only after confirming no legitimate application was audited against the protected folders).

Record each promotion decision and its date, so the control-test record and the mock audit can trace why each rule is in its final mode. Changing a rule to Block is done by editing the same policy, no new policy is created.

## 9. Evidence to export and sanitise

Evidence gathered here is the input to the secure configuration control-test record for CLIENT01 (CTR-CFG-002), and it also supports the detection build. Evidence is sanitised before it is committed: any real hostname beyond the lab label CLIENT01, any real IP address (including the private 172.16.0.4), the subscription and tenant identifiers, and the device and Entra object IDs are removed. The ASR rule GUIDs are public Microsoft constants and are not sensitive.

Evidence to export and store under the repository evidence folder or in the control-test record.

- The empty before read of the ASR list from 2026-12-13, which establishes that no rule was configured before this runbook. Saved as part of the control-test record text or as `client01-asr-before-SANITISED.txt`.
- The after read from section 7 showing the ASR rules in Audit and Controlled Folder Access in Audit, saved as `client01-asr-after-SANITISED.txt` (the 2026-12-13 as-run read shows eight rules at action 2; the as-run block is reproduced in section 7).
- The Intune policy deployment report showing CLIENT01 Succeeded, screenshotted and sanitised, for example `Client01_ASR_policy_status.png`.
- A sample of the ASR audit telemetry from the observation window, either the Windows Defender operational log events (1122, 1124) or the `DeviceEvents` query result, sanitised of device and user identifiers, for example `client01-asr-audit-sample-SANITISED.csv`.
- After promotion, a second on-device read showing the promoted rules at action 1 (Block), saved as `client01-asr-enforced-SANITISED.txt`, and a record of which rules were promoted and when.

## 10. Validation checklist

Confirm after the policy applies that CLIENT01 is still fit for its lab purpose and that the control is genuinely in force.

- The on-device read (section 7) lists the configured rules with their expected mode, and Controlled Folder Access reads the expected mode. A rule missing from the list means it was left Not configured in the policy; re-check the policy.
- The Intune policy reports CLIENT01 as Succeeded with no error or conflict rows.
- In Audit mode, normal operator use of CLIENT01 continues without any application being blocked. Any block in Audit mode would be unexpected and is investigated.
- After promotion to Block, a controlled test of one blocked behaviour (for example an obfuscated test script, or the Defender ASR test procedures) is blocked and logged as event 1121, confirming enforcement without affecting unrelated work.
- Microsoft Defender Antivirus remains active; ASR depends on it.

If a legitimate function is blocked after promotion, return the offending rule to Audit or add a per-rule exclusion, record the change, and re-test.

## 11. Rollback and cleanup

ASR and Controlled Folder Access are withdrawn cleanly by removing the policy assignment, unlike the baseline user-rights settings. No snapshot restore is needed.

- To withdraw the whole control, remove the grp-dev-client01 assignment from the policy and sync. The rules revert to Not configured on the next sync. Confirm with the on-device read (section 7), which should return to empty.
- To relax a single rule, edit the policy and set that rule to Off or Audit, then sync.
- If Controlled Folder Access in Block ever stops a legitimate application, set it back to Audit or add the application to the allowed list in the same policy.

No Azure resource is created by this runbook, so there is nothing to delete for cost. CLIENT01 is deallocated after the session (section 12).

## 12. Cost and environment safety

CLIENT01 must be running for the deployment and verification, which draws on the Azure credit, so the session is kept short and the client is deallocated as soon as the work and evidence capture are complete. The ASR policy itself is covered by the existing Microsoft 365 E5 licensing and adds no chargeable resource.

```powershell
# Draft. Starts CLIENT01 for the session and deallocates it when finished.
az vm start      --resource-group "rg-lab" --name "Client01"
# ... deploy the policy, sync, capture the on-device read ...
az vm deallocate --resource-group "rg-lab" --name "Client01"
```

The auto-shutdown at 23:00 Europe/London remains in force as a backstop. The Audit observation window does not require CLIENT01 to stay running continuously; telemetry is produced when the device is on, in particular during the Day 12 simulation.

## 13. Handoff to the control-test records and the detection build

The before read (empty), the after read (eight rules in Audit, Controlled Folder Access in Audit, as recorded in section 7), the Intune Succeeded status, and later the promotion record are carried into the secure configuration control-test record for CLIENT01 (CTR-CFG-002). Deploying this runbook resolved the ASR part of the CTR-CFG-002 limitation and lifted that record from Partial to Pass on 2026-12-13: the Defender antimalware settings and VBS and HVCI are verified on the device, and the ASR rules moved from not configured to configured and verified in Audit. The remaining documented residuals are Credential Guard not configured, Controlled Folder Access held in Audit pending the observation window, the rule set still being a subset (eight of the intended sixteen, to be completed at the next revision), and no rule yet promoted to Block.

For the detection build, the ASR audit events produced here are a new telemetry source in the `DeviceEvents` table. BLD-DET-002 can add an analytics rule over `ActionType startswith "Asr"` so that an audited or blocked attack behaviour on CLIENT01 raises a Sentinel incident, which also gives the Day 12 simulation a preventive-control dimension alongside the detection rules. This closes the loop from the risk register (R-07, R-15) through the implemented control (ASR and Controlled Folder Access) to both preventive evidence and detection evidence.
