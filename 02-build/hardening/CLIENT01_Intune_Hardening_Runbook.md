# CLIENT01 Intune Hardening Build Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands and portal steps in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment.

## Document control

| Field | Value |
| --- | --- |
| Document title | CLIENT01 Intune Hardening Build Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-CFG-002 |
| Version | 1.2 |
| Status | Executed; revised after the live runs (2026-12-08 and 2026-12-09) |
| Revision note | 1.2 adds the lessons from the second lockout incident INC-CFG-002 (CTR-CFG-002) on 2026-12-09: create a break-glass local administrator before applying the baseline (Safeguard 0), never use the Azure portal Reset password action on a managed VM, and treat the MDM device-password policy as a lockout risk on a remote-only Entra-joined VM. 1.1 incorporated the lessons from the live run of 2026-12-07 to 2026-12-08 and the RDP lockout incident INC-CFG-001 (CTR-CFG-002): CA03 enrolment block and MDM-only enrolment, BitLocker not part of the security baseline, mandatory pre-apply safeguards against RDP lockout, user rights that persist after unassignment, a leading-space input trap in user rights values, and the Policy Analyzer measurement gap for MDM-delivered settings. |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-07 |
| Next review | 2027-12-07 (annual) or on significant change |
| Related documents | SRV01_Secure_Configuration_Runbook.md (BLD-CFG-001), Risk_Treatment_Plan.md (GOV-RTP-001 §3), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Asset_Register.md (GOV-AR-001), Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), Secure configuration control-test records (CTR-CFG-xxx) |

## 1. Purpose and scope

This runbook implements the secure configuration hardening of CLIENT01, the Windows 11 Pro client, for JackieSoton Logistics Ltd. It is the client half of the Layer B endpoint hardening build. SRV01, the Windows Server 2022 host, was hardened separately with the Microsoft Security Compliance Toolkit applied to local policy (BLD-CFG-001), because Windows Server is not managed by Microsoft Intune. CLIENT01 is a Windows 11 client, so it is hardened the way the plan intends for the client estate: enrolled in Microsoft Intune and brought under the Microsoft Security Baseline for Windows 10 and later.

CLIENT01 is the client endpoint in the lab (GOV-AR-001, AST-09). It sits on a separate virtual network from SRV01 (vnet-swedencentral-3), with RDP restricted to the owner's IP address. The runbook enrols CLIENT01 in Intune, measures its configuration against the Windows 11 security baseline before any change, deploys the Intune Security Baseline for Windows 10 and later and a device compliance policy, then re-measures so that a before-and-after record of compliance is produced as control evidence, consistent in method with the SRV01 measurement.

The runbook implements the treatments selected in the risk treatment plan (GOV-RTP-001 §3). It treats the following risks from the risk register (GOV-RR-001):

- R-18, privilege escalation on an unpatched or weakly configured client from standard user to administrator (AST-09 named directly).
- R-25, exploitation of unpatched or misconfigured technical settings across the endpoint estate (AST-09 named directly).

It also contributes to R-07 (malware on a shared workstation alters fulfilment data) and R-15 (ransomware on endpoints and synced files), which are treated primarily by Microsoft Defender for Endpoint in the detection build, and it is the enabling precondition for enforcing the compliant-device Conditional Access policy CA05 (BLD-IAM-001), which treats R-01 and R-20. CA05 was held in report-only in BLD-IAM-001 precisely because no device was yet enrolled and compliant; completing this runbook removes that dependency.

The commands are drafted as Azure CLI and Microsoft Graph PowerShell, with the Intune steps given as Microsoft Intune admin centre portal procedures because the security baseline is configured through the portal. They are to be reviewed and run by the environment owner against the owned environment only. No step is run until a rollback snapshot of CLIENT01 exists (section 5).

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Secure configuration baseline applied to the client | R-18, R-25 | A.8.9 Configuration management | Intune Security Baseline for Windows 10 and later |
| Technical hardening of exploitable settings | R-18, R-25 | A.8.8 Management of technical vulnerabilities | Baseline settings for SMB, NTLM, authentication, UAC, firewall, attack surface reduction |
| Attack-surface reduction supporting malware defence | R-07, R-15 | A.8.7 Protection against malware | Baseline Defender and ASR settings; extended in the detection build |
| Centrally managed, repeatable client configuration | R-18, R-25 | A.5.37 Documented operating procedures | Intune profile, this runbook and its before-and-after evidence |
| Device compliance as an access condition | R-01, R-20 | A.8.1 User endpoint devices, A.5.15 Access control | Intune compliance policy enabling CA05 enforcement |
| Baseline authentication and account policy | R-18 | A.8.5 Secure authentication | Sign-in, NTLM and logon-right settings in the baseline. The Intune baseline does not set local password policy on a device that is not domain-joined; this gap and Windows LAPS are risk-accepted for the lab (CTR-CFG-002) |

Annex A references are consistent with GOV-RTP-001 §3 (the R-18, R-25 and R-07, R-15 treatment lines) and with BLD-CFG-001, and feed the Statement of Applicability. The A.8.1 and A.5.15 line is additional to SRV01: it is the device-compliance control that CLIENT01 enables for CA05.

Evidence note. As recorded in BLD-CFG-001 §2, the before-and-after measurement is produced with Microsoft Policy Analyzer against the Microsoft Security Baseline rather than as a CIS-CAT percentage, because CIS-CAT Pro requires a CIS SecureSuite membership not available for this lab. CLIENT01 uses the same Policy Analyzer method so its delta is directly comparable to SRV01, and it is corroborated by Intune's own per-setting deployment and compliance reporting, which SRV01 could not produce because it is not Intune-managed.

## 3. Method and its relationship to the SRV01 build

SRV01 and CLIENT01 are hardened to the same intent (a recognised Microsoft security baseline, evidenced before and after) by two platform-appropriate methods. SRV01 is a standalone server: its baseline was written into local Group Policy with LGPO.exe (BLD-CFG-001). CLIENT01 is a Windows 11 client: its baseline is delivered from the cloud through Intune, which is the management plane the client estate is meant to use and which produces continuous compliance reporting a server managed by local policy cannot.

The Intune Security Baseline for Windows 10 and later is Microsoft's packaged, versioned set of recommended security settings for Windows clients, drawn from the same Microsoft security engineering source as the Windows 11 Security Compliance Toolkit baseline, and delivered over the configuration service provider (MDM) channel rather than Group Policy. Many of its settings write to the same policy registry locations that Group Policy uses, so Policy Analyzer can read them afterwards. Some do not: Windows Firewall, Microsoft Defender and attack surface reduction, and Device Guard settings delivered through their own configuration service providers are stored outside the Group Policy keys, so Policy Analyzer reports them as not configured even when they are in force. The live run showed 63 such rows. The Policy Analyzer figure is therefore a lower bound, and those settings are verified on the device instead (section 10).

Two forms of evidence are therefore captured for CLIENT01:

- A numeric before-and-after delta from Policy Analyzer, measured against the Windows 11 baseline rule sets, in the same way as SRV01, so the two machines can be compared on one scale.
- Intune's native deployment and compliance reporting: the per-setting deployment status of the assigned security baseline, and the result of the device compliance policy marking CLIENT01 compliant. This is the authoritative proof that the control is applied and continuously monitored.

## 4. Prerequisites

The following must be in place before any step in this runbook is run.

- CLIENT01 is running and reachable over the RDP path restricted to the owner's IP address (GOV-AR-001, AST-09). It is started in the Azure portal or with the command in section 14 and deallocated again at the end of the session. The lab label is CLIENT01; the Azure resource and Windows device name is Client01, which the commands use.
- The enrolling account can sign in to the Microsoft Intune enrolment app. CA03 requires phishing-resistant MFA for administrator roles, and the enrolment app does not offer passkey sign-in, so an administrator held to CA03 is blocked from automatic enrolment ("You can't get there from here"). Either enrol through "Enroll only in device management" (section 6), which is what the live run used, or enrol with a non-administrator account. Do not weaken CA03 for enrolment; if an exclusion is ever used, it is temporary, recorded, and reverted the same day.
- The operator has a Microsoft Entra account licensed for Microsoft Intune (included in the Microsoft 365 E5 trial), and holds the Intune Administrator role, activated just-in-time through PIM where used (BLD-IAM-002). The least-privilege activation rather than standing Global Administrator is preferred.
- Automatic MDM enrolment is enabled for the enrolling user. In the Entra admin centre, under Mobility (MDM and MAM), Microsoft Intune, the MDM user scope is set to All or to a group that contains the enrolling account, with the default enrolment URLs. This causes an Entra join to enrol the device in Intune automatically.
- A rollback snapshot of CLIENT01 exists (section 5). No baseline is deployed before the snapshot is confirmed.
- The Microsoft Security Compliance Toolkit Policy Analyzer and the Windows 11 Security Baseline package are available on CLIENT01 for the before-and-after measurement, obtained from the Microsoft Download Center, extracted each into its own empty folder, and treated as untrusted until verified, consistent with BLD-CFG-001 §4.
- A maintenance window is used, because the baseline changes authentication, SMB, UAC and BitLocker behaviour and the device reboots during the process.

A note on BitLocker. The Intune Security Baseline for Windows 10 and later has no BitLocker category; BitLocker is configured through a separate Endpoint security disk encryption policy. On an Azure virtual machine BitLocker interacts with Azure disk encryption and the virtual TPM, so no disk encryption policy is created for this lab VM and the compliance policy does not require BitLocker. The two BitLocker rows in the Policy Analyzer measurement are recorded as out of scope.

## 5. Step 1, protect rollback with an Azure snapshot

A snapshot of the CLIENT01 operating system disk is taken before any change, so the client can be restored if enrolment or the baseline breaks a required function. The snapshot is the primary rollback for this runbook. As learned during the SRV01 run, the snapshot must be pinned to the virtual machine's own region or it fails with a not-found error against the source disk; CLIENT01 is in Sweden Central.

```powershell
# Draft. Review before running. Owner to run against the owned subscription only.
# Creates a point-in-time snapshot of the CLIENT01 OS disk as a rollback point.
# Run from the operator workstation with Azure CLI signed in to the lab subscription.
# The VM is cleanest to snapshot while deallocated (disk in Reserved state).

$rg  = "rg-lab"
$vm  = "Client01"   # Azure resource name of the CLIENT01 VM
$loc = "swedencentral"   # pin the region explicitly; do not let the snapshot default to the RG region

# Resolve the OS disk id for CLIENT01.
$osDiskId = az vm show `
    --resource-group $rg `
    --name $vm `
    --query "storageProfile.osDisk.managedDisk.id" `
    --output tsv

# Create the snapshot in the VM's own region.
az snapshot create `
    --resource-group $rg `
    --name "client01-prehardening-$(Get-Date -Format yyyyMMdd)" `
    --source $osDiskId `
    --location $loc `
    --query "provisioningState" `
    --output tsv
```

The snapshot is retained until the re-scan confirms the hardening is stable, then deleted to avoid a standing storage charge (section 14). Restoration from the snapshot is in section 13.

## 6. Step 2, Entra join and Intune enrolment

CLIENT01 must be managed by Intune before a baseline can reach it. The simplest path for a single Azure client is an in-OS Microsoft Entra join, which auto-enrols the device in Intune because the MDM user scope is set (section 4).

Procedure on CLIENT01, over RDP as a local administrator.

- Open Settings, Accounts, Access work or school, Connect, then Join this device to Microsoft Entra ID.
- Sign in with the enrolling operator account. Complete any MFA challenge; CA01 requires MFA for all users (BLD-IAM-001), so expect a prompt.
- Allow the join to complete and reboot if prompted. Sign in with the Entra account after reboot.

Confirm the device is joined and enrolled.

```powershell
# Draft. Run on CLIENT01 to confirm the Entra join and MDM enrolment state.
dsregcmd /status | Select-String -Pattern "AzureAdJoined|DomainJoined|MdmUrl|TenantName"
# AzureAdJoined should read YES and an MdmUrl should be present once enrolment has completed.
```

```powershell
# Draft. Run from the operator workstation. Confirms CLIENT01 appears as a managed device in Intune.
# Requires Microsoft.Graph with DeviceManagementManagedDevices.Read.All consented.
Connect-MgGraph -Scopes "DeviceManagementManagedDevices.Read.All"
Get-MgDeviceManagementManagedDevice -Filter "deviceName eq 'Client01'" |
    Select-Object DeviceName, OperatingSystem, ComplianceState, ManagedDeviceOwnerType, EnrolledDateTime
```

If the device does not appear within a few minutes, confirm the MDM user scope (section 4) covers the enrolling account, then trigger enrolment manually from Settings, Access work or school, Info, or run `dsregcmd /join` and re-check.

If the join completes but MDM enrolment does not (MdmUrl empty, no EnterpriseMgmt scheduled task), check the sign-in logs for a Conditional Access block on the Microsoft Intune enrolment app. That is the CA03 case in section 4. The fallback used in the live run is Settings, Accounts, Access work or school, Connect, "Enroll only in device management". On this path `dsregcmd /status` keeps showing an empty MdmUrl, which is expected. Confirm enrolment instead from the registry and from Intune:

```powershell
# Draft. Run on CLIENT01. An MDM-only enrolment shows ProviderID 'MS DM Server' (Intune).
Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Enrollments' |
    Get-ItemProperty | Where-Object ProviderID |
    Select-Object ProviderID, UPN, DiscoveryServiceFullURL
```

A device enrolled this way is registered as Personal. Set Device ownership to Corporate in Intune (Devices, Client01, Properties) so ownership is correct for the compliance and CA05 evaluation.

## 7. Step 3, measure the baseline before hardening

The before measurement records how far CLIENT01's current configuration is from the Windows 11 security baseline, using Policy Analyzer exactly as for SRV01 (BLD-CFG-001 §6), so the two deltas are comparable. Take this measurement after enrolment but before the baseline deploys, so the figure reflects an unhardened but managed client.

Procedure on CLIENT01.

- Build a Policy Analyzer rule set from the Windows 11 baseline GPOs, as on SRV01: open Policy Analyzer as administrator, Add, File, Add files from GPO(s), select the Windows 11 baseline GPOs folder, and save the resulting `.PolicyRules` (for example `Win11-Baseline.PolicyRules`). Use the client baseline GPOs, not the member-server or domain-controller sets.
- Select the Windows 11 baseline rule set, enable the Local policy and Effective state options so the comparison reads the current state of CLIENT01, and choose View or Compare.
- Record the count of settings where the effective state does not match the baseline. This is the before figure. Export the comparison for evidence (section 11).

A high before figure is expected on an unhardened client and is the point of the exercise. Note that Policy Analyzer reads the registry policy state, so settings the Intune baseline delivers through their own configuration service providers will still read as not configured after hardening (section 3); they are verified on the device in section 10. Before deploying, review the before comparison for settings that would cut the operator off, in particular the Public firewall profile merge settings and the deny-logon rights; section 8 handles both.

## 8. Step 4, deploy the Intune Security Baseline for Windows 10 and later

The baseline is deployed from the Microsoft Intune admin centre, assigned to a device group containing CLIENT01, and allowed to apply over the MDM channel.

Why the safeguards below are mandatory. On the first run (INC-CFG-001, CTR-CFG-002) the baseline was assigned with its defaults to All devices and locked the operator out of RDP for about 15 hours. Two default settings caused it. The MDM firewall settings set the Public profile, which an Azure network interface uses, to block inbound traffic without merging local rules, so the local Remote Desktop rules were ignored. The deny-logon rights were set to Local account (`*S-1-5-113`), which blocks the only management account of a non-domain machine over RDP. Local fixes through Azure Run Command had no effect while the MDM policy was in force. Both settings were visible in the before measurement (section 7). Every step below exists to prevent a repeat.

A second lockout (INC-CFG-002, 2026-12-09) added one more lesson. On the Day 10 restart the baseline's DeviceLock device-password policy, combined with a must-change-at-next-logon flag on the only local administrator, created an EAS gate that blocked every out-of-band password fix, and the Azure portal Reset password action kept re-arming that flag. The safeguards are a break-glass account created before the baseline, and the rule never to reset a managed VM's password from the Azure portal.

Safeguard 0, break-glass local administrator.
- Before assigning the baseline, create a second local administrator on CLIENT01 that is not the enrolment or management account, for example `rescueadm`, with a strong password and PasswordNeverExpires, in the Administrators and Remote Desktop Users groups. On a remote-only VM this is the recovery path if the baseline or a password state locks the primary account out of RDP.
- Draft, to run once through Azure Run Command (runs as SYSTEM) or in session:

```powershell
# Draft. Create a break-glass local admin before applying the baseline.
$pw = ConvertTo-SecureString '<strong-password>' -AsPlainText -Force
New-LocalUser -Name 'rescueadm' -Password $pw -PasswordNeverExpires -AccountNeverExpires
Add-LocalGroupMember -Group 'Administrators' -Member 'rescueadm'
Add-LocalGroupMember -Group 'Remote Desktop Users' -Member 'rescueadm'
```
- Never reset a managed VM's local password from the Azure portal Reset password action; it re-arms the must-change-at-next-logon flag, which an MDM device-password policy then makes unrecoverable from outside the account. Change a password with Set-LocalUser through Run Command, or in an RDP session with Ctrl+Alt+End, Change a password.

Safeguard 1, rollback and scope.
- Confirm a fresh snapshot exists (section 5).
- Create a security group of type Security (not Microsoft 365) with assigned membership, for example `grp-dev-client01`, containing the Client01 device object. Assign every policy in this runbook to that group, never to All devices or All users.

Safeguard 2, deliver the RDP path over MDM before the baseline.
- In Endpoint security, Firewall, create a Windows Firewall Rules policy (for example `CLIENT01 Allow RDP 3389`) with one rule: Enabled, direction In, action Allow, protocol 6 (TCP), local port 3389, network types Domain, Private and Public. Leave reusable remote-address groups empty; the network security group already limits the source IP. Keep the Default scope tag.
- Assign it to the device group, sync, and confirm it is in force with source MDM before going further:

```powershell
# Draft. Run on CLIENT01. Must list the rule with PolicyStoreSourceType 'MDM' before the baseline is assigned.
Get-NetFirewallRule -PolicyStore ActiveStore | Where-Object DisplayName -like '*RDP-3389*' |
    Select-Object DisplayName, Enabled, Direction, Action, PolicyStoreSourceType | Format-Table -Auto
```

Safeguard 3, adjust the logon rights in the baseline profile.
- Go to Endpoint security, Security baselines, Security Baseline for Windows 10 and later, and create a profile from the current baseline version. Record the baseline version for the evidence. If the portal stops responding while the profile is being created, avoid expanding every category and retry in a private browser window.
- Under User Rights, set Deny Access From Network and Deny Remote Desktop Services Log On to `*S-1-5-32-546` (Guests) only, removing Local account. Type the value with no leading or trailing space and leave no empty row. In the live run a value entered as `" *S-1-5-32-546"` was applied by Windows as an empty list, with no error in the MDM log. This is a documented deviation from the baseline (CTR-CFG-002).
- Keep the firewall settings of the baseline as they are, including Public profile local policy merge set to No. Safeguard 2 keeps RDP open without weakening them.
- Keep the other Microsoft-recommended defaults.

Safeguard 4, assign and verify without losing access.
- Keep an RDP session to CLIENT01 open. Assign the baseline to the device group and sync from the device (Settings, Accounts, Access work or school, the work connection, Info, Sync), which is faster than the portal Sync button.
- After 10 to 15 minutes, test from the operator workstation with `Test-NetConnection <client public IP> -Port 3389`, then open a new Remote Desktop connection and sign in. Windows 11 allows one RDP session, so the new connection takes over the existing one; this only happens after the new connection has passed the firewall and authentication, so a failed test leaves the existing session intact.
- Confirm the effective state on the device:

```powershell
# Draft. Run on CLIENT01 after the baseline applies.
Get-NetFirewallProfile -PolicyStore ActiveStore |
    Select-Object Name, Enabled, DefaultInboundAction, AllowLocalFirewallRules | Format-Table -Auto
# Public is expected to show Block and False with the baseline in force.
secedit /export /cfg C:\Windows\Temp\ur.inf /areas USER_RIGHTS | Out-Null
Select-String -Path C:\Windows\Temp\ur.inf -Pattern 'SeDeny(Network|RemoteInteractive)LogonRight' |
    ForEach-Object { $_.Line }
# Both lines must read *S-1-5-32-546 only. No line at all means an empty list: check the profile value for stray spaces.
```

If access is lost. Azure Run Command (Azure portal, the VM, Operations, Run command, RunPowerShellScript, which runs as SYSTEM) is the out-of-band path. First remove the baseline assignment and sync from the Intune admin centre, because local changes are overridden while the policy is in force. Then reset the logon rights locally, because Intune-delivered user rights stay on the device after the assignment is removed:

```powershell
# Draft. Run through Azure Run Command on CLIENT01 only after the baseline assignment is removed.
$inf = @"
[Unicode]
Unicode=yes
[Version]
signature="`$CHICAGO`$"
Revision=1
[Privilege Rights]
SeDenyRemoteInteractiveLogonRight = *S-1-5-32-546
SeDenyNetworkLogonRight = *S-1-5-32-546
SeRemoteInteractiveLogonRight = *S-1-5-32-544,*S-1-5-32-555
SeNetworkLogonRight = *S-1-5-32-544,*S-1-5-11
"@
$inf | Out-File C:\Windows\Temp\ur_fix.inf -Encoding unicode
secedit /configure /db C:\Windows\Temp\ur_fix.sdb /cfg C:\Windows\Temp\ur_fix.inf /areas USER_RIGHTS /quiet
```

Do not turn off the host firewall as a recovery step. It does not help while MDM policy is in force, and if it is used anyway, re-enable it (`Set-NetFirewallProfile -All -Enabled True -DefaultInboundAction Block`) and remove any temporary allow rules as soon as access returns.

Operational caution. The baseline also tightens SMB signing, NTLM, UAC and sign-in behaviour, mirroring the changes seen on SRV01. Run the validation checklist (section 12) once the baseline has applied.

## 9. Step 5, deploy a device compliance policy and mark the device compliant

A compliance policy is what marks CLIENT01 compliant in Intune and is the signal the compliant-device Conditional Access policy CA05 consumes. Without it, CA05 cannot be enforced.

Procedure in the Intune admin centre.

- Go to Devices, Compliance, and create a policy for the Windows 10 and later platform.
- Set compliance rules the device can actually meet. As built (`CLIENT01 Compliance`): under System Security, Firewall Require, Microsoft Defender Antimalware Require, and Real-time protection Require. BitLocker is not required (section 4). Secure Boot is not configured, because it depends on the VM security type and was not verified. Defender is already present on both VMs (owner, 2026-11-25).
- Keep the default Actions for noncompliance (mark noncompliant immediately) and assign the policy to the same device group as the baseline.
- Save the policy, sync CLIENT01 from the device, and confirm the device reaches Compliant state. The compliance report may first show Not evaluated, and the device list in the report may fail to load for a while after the policy is created; the device's own Device compliance page shows the per-setting result.

```powershell
# Draft. Run from the operator workstation. Confirms CLIENT01 is Compliant in Intune.
Get-MgDeviceManagementManagedDevice -Filter "deviceName eq 'Client01'" |
    Select-Object DeviceName, ComplianceState, LastSyncDateTime
# ComplianceState should read 'compliant' once the policy has evaluated.
```

## 10. Step 6, measure the baseline after hardening and record the delta

Re-run the exact Policy Analyzer comparison from section 7 after the baseline has applied and CLIENT01 has rebooted, and capture the Intune-native evidence.

- On CLIENT01, repeat the Policy Analyzer comparison with the same Windows 11 baseline rule set and the Effective state option enabled. Record the new count of settings that do not match the baseline. This is the after figure. The delta is the before figure minus the after figure, the number of settings brought into line by this runbook.
- In the Intune admin centre, capture the per-setting deployment status of the assigned security baseline (Endpoint security, Security baselines, the profile, View report or Per-setting status) showing the counts of settings succeeded, pending, error and conflict for CLIENT01.
- Capture the device compliance result showing CLIENT01 Compliant.
- Record any residual differences and explain each, as on SRV01. Expect some residuals where the Intune baseline intentionally differs from the Windows 11 SCT GPO baseline, where a setting was scoped out for the lab (for example BitLocker), or where a setting is delivered by MDM in a form Policy Analyzer reads differently. A residual that is an explained, conscious deviation is not an open finding.
- Verify the MDM-delivered settings Policy Analyzer cannot see (section 3) directly on the device, so they are evidenced rather than assumed:

```powershell
# Draft. Read-only. Run on CLIENT01 as administrator.
Get-NetFirewallProfile -PolicyStore ActiveStore |
    Select-Object Name, Enabled, DefaultInboundAction, LogBlocked, LogAllowed, LogMaxSizeKilobytes | Format-Table -Auto
Get-MpPreference | Select-Object DisableRealtimeMonitoring, DisableBehaviorMonitoring, DisableIOAVProtection,
    DisableScriptScanning, PUAProtection, MAPSReporting, SubmitSamplesConsent, EnableNetworkProtection | Format-List
$p = Get-MpPreference
for ($i = 0; $i -lt $p.AttackSurfaceReductionRules_Ids.Count; $i++) {
    "{0} : {1}" -f $p.AttackSurfaceReductionRules_Ids[$i], $p.AttackSurfaceReductionRules_Actions[$i]   # 1 Block, 2 Audit
}
Get-CimInstance -ClassName Win32_DeviceGuard -Namespace root\Microsoft\Windows\DeviceGuard |
    Select-Object VirtualizationBasedSecurityStatus, SecurityServicesConfigured, SecurityServicesRunning
```

On the live run the firewall settings were verified this way and the Defender, attack surface reduction and Device Guard checks are outstanding, which is why CTR-CFG-002 is Partial.

Record the before figure, the after figure, the delta, the Intune deployment success count and the compliance result, and any explained residuals. These become the measured result in the secure configuration control-test record for CLIENT01 (CTR-CFG-002).

## 11. Evidence to export and sanitise

Evidence gathered here is the input to the secure configuration control-test record for CLIENT01 (CTR-CFG-002). Evidence is sanitised before it is committed, with any real hostname beyond the lab label CLIENT01, any real IP address (including the private 172.16.0.4), the subscription and tenant identifiers, the device and Entra object IDs, and any account name beyond the generic operator reference removed, consistent with the publishing hygiene rule and with the SRV01 evidence sanitisation.

Evidence to export and store under the repository evidence folder or in the control-test record.

- The Policy Analyzer before comparison and after comparison, exported to a spreadsheet, showing the difference counts. These are the primary before-and-after evidence, saved as `client01-policyanalyzer-before-SANITISED` and `client01-policyanalyzer-after-SANITISED` (.tsv and .xlsx), matching the SRV01 naming.
- The Intune security baseline per-setting deployment report for CLIENT01 (succeeded, error, conflict, pending counts), exported or screenshotted, sanitised of device and tenant identifiers.
- The Intune device compliance result showing CLIENT01 Compliant.
- A short record of the before figure, the after figure, the delta, the baseline version, and any explained residuals.
- A confirmation that the rollback snapshot was taken, by snapshot name and date, without the full resource identifier.

As built, this evidence is committed as [client01-policyanalyzer-before-SANITISED.tsv](../../evidence/client01-policyanalyzer-before-SANITISED.tsv) / [.xlsx](../../evidence/client01-policyanalyzer-before-SANITISED.xlsx) and [client01-policyanalyzer-after-SANITISED.tsv](../../evidence/client01-policyanalyzer-after-SANITISED.tsv) / [.xlsx](../../evidence/client01-policyanalyzer-after-SANITISED.xlsx), with the Intune screenshots under images/: [Client01_Baseline_device_status.png](../../images/Client01_Baseline_device_status.png), [Client01_Baseline_per_setting_status.png](../../images/Client01_Baseline_per_setting_status.png), [Client01_MDM_RDP_rule_status.png](../../images/Client01_MDM_RDP_rule_status.png), [Client01_Compliance_evidence.png](../../images/Client01_Compliance_evidence.png), [Client01_Firewall_and_UserRights_effective.png](../../images/Client01_Firewall_and_UserRights_effective.png) and [Install_Defender_On_client.png](../../images/Install_Defender_On_client.png). [CTR-CFG-002](control-tests/Secure_Configuration_Control_Test_Records.md) links each of these and records the before 371 / after 98 / delta 273 result.

```powershell
# Draft. Writes a sanitised summary of the measured result for the control-test evidence.
# Fill the figures in from the Policy Analyzer comparisons and the Intune reports.
# Do not record real hostnames, IPs, device IDs or GUIDs.

$summary = [pscustomobject]@{
    Host                   = "CLIENT01 (lab label)"
    Baseline               = "Intune Security Baseline for Windows 10 and later, version <record version>"
    Measurement            = "Microsoft Policy Analyzer (effective state vs Windows 11 baseline rules)"
    SettingsBefore         = "<count not matching baseline before>"
    SettingsAfter          = "<count not matching baseline after>"
    SettingsRemediated     = "<before minus after>"
    IntuneSettingsSucceeded = "<succeeded count from the per-setting report>"
    IntuneConflictError    = "<conflict and error counts>"
    ComplianceState        = "Compliant"
    ResidualExplained      = "<list any setting deliberately not applied, e.g. BitLocker, and why>"
    SnapshotName           = "client01-prehardening-<yyyymmdd>"
    DateApplied            = (Get-Date -Format yyyy-MM-dd)
}
$summary | ConvertTo-Json | Out-File ".\client01-hardening-summary-SANITISED.json"
```

## 12. Validation checklist

Confirm after the baseline applies that CLIENT01 is still fit for its lab purpose, so that hardening has not removed a required function.

- A new RDP connection to CLIENT01 succeeds from the owner's permitted IP with the baseline in force (section 8, safeguard 4); if not, follow the recovery path in section 8.
- The operator account can sign in, and the account-protection or lockout settings have not locked the operator out.
- CLIENT01 shows AzureAdJoined YES (`dsregcmd /status`), is enrolled (an MDM URL, or for an MDM-only enrolment the MS DM Server entry in the Enrollments registry), appears as a managed Corporate device in Intune, and reaches Compliant state.
- The host firewall is on for all profiles with inbound Block, and no temporary local allow rules remain.
- The assigned security baseline reports its settings as succeeded for CLIENT01, with any conflict or error rows investigated (a conflict usually means two profiles set the same setting; resolve by consolidating the assignment).
- Microsoft Defender is still present and healthy on CLIENT01 (confirmed present on both VMs, owner, 2026-11-25), ready for the Defender for Endpoint onboarding in the detection build.
- If SRV01 provides any file or application service to CLIENT01, confirm it still responds given the tightened SMB and NTLM settings now on both ends. The two VMs are on separate VNets and are peered only if a scenario requires it.

If any check fails and cannot be resolved by adjusting a setting or the assignment, roll back from the snapshot (section 13), record the cause, and re-attempt with the offending setting scoped out of the baseline.

## 13. Rollback and cleanup

If enrolment or the baseline breaks a required function and a setting adjustment does not resolve it, restore CLIENT01 from the pre-hardening snapshot. Restoration creates a new managed disk from the snapshot and swaps it in as the CLIENT01 operating system disk.

```powershell
# Draft. Review before running. Restores CLIENT01 from the pre-hardening snapshot.
# This replaces the OS disk; confirm the snapshot name and stop the VM first.

$rg       = "rg-lab"
$vm       = "Client01"   # Azure resource name of the CLIENT01 VM
$snapName = "client01-prehardening-<yyyymmdd>"

# Stop (deallocate) the VM before swapping the OS disk.
az vm deallocate --resource-group $rg --name $vm

# Create a new managed disk from the snapshot, pinned to the VM region.
$snapId = az snapshot show --resource-group $rg --name $snapName --query "id" --output tsv
az disk create --resource-group $rg --name "client01-osdisk-restored" --source $snapId --location swedencentral --query "provisioningState" --output tsv

# Swap the restored disk in as the OS disk, then start the VM.
$restoredDiskId = az disk show --resource-group $rg --name "client01-osdisk-restored" --query "id" --output tsv
az vm update --resource-group $rg --name $vm --os-disk $restoredDiskId
az vm start --resource-group $rg --name $vm
```

A lighter rollback, if only the Intune policy needs reverting, is to remove the baseline and compliance assignments from the device group and sync, which withdraws most settings over MDM. Not all settings are withdrawn: user rights delivered by the baseline stayed on the device after unassignment in the live run and had to be reset locally (section 8, recovery path). The snapshot restore is the reliable option and is preferred when in doubt. If CLIENT01 is restored from a pre-enrolment snapshot, remove the stale device record from Intune and Entra to avoid a duplicate.

Cleanup. Once the re-scan confirms the hardening is stable, delete the rollback snapshot and any restored-disk artefacts so they do not accrue storage charges.

```powershell
# Draft. Deletes the rollback snapshot after the hardening is confirmed stable.
az snapshot delete --resource-group "rg-lab" --name "client01-prehardening-<yyyymmdd>"
```

## 14. Cost and environment safety

CLIENT01 must be running for this runbook, which draws on the Azure credit, so the session is kept short and the client is deallocated as soon as the work and evidence capture are complete. SRV01 is not required for this runbook unless a cross-host SMB check is being run, and remains deallocated otherwise.

```powershell
# Draft. Starts CLIENT01 for the session and deallocates it when finished.
az vm start      --resource-group "rg-lab" --name "Client01"
# ... run the runbook, capture evidence ...
az vm deallocate --resource-group "rg-lab" --name "Client01"
```

The snapshot created in section 5 incurs a small storage charge while it exists and is deleted after the re-scan (section 13). The auto-shutdown at 23:00 Europe/London remains in force as a backstop. No chargeable resource other than the temporary snapshot is created; Intune enrolment is covered by the existing E5 licensing.

## 15. Handoff to the control-test records and the detection build

The CLIENT01 before figure, after figure, delta, Intune deployment success and compliance result captured here are carried into the secure configuration control-test record CTR-CFG-002. The SRV01 and CLIENT01 records are completed together once both machines have been scanned, so the two deltas are recorded side by side (CTR-CFG-001 for SRV01, CTR-CFG-002 for CLIENT01).

With CLIENT01 enrolled and marked compliant, the compliant-device Conditional Access policy CA05, held in report-only in BLD-IAM-001 and recorded as Not executed in CTR-IAM-005, can be re-tested and moved towards enforcement: validate with What If that CA05 applies to a persona on CLIENT01, confirm a compliant-device sign-in succeeds and a non-compliant device is blocked, then lift CTR-IAM-005 from Not executed. Both VMs then proceed to the detection build for Defender for Endpoint onboarding and the Defender XDR to Sentinel connectors.
