# SRV01 Secure Configuration Hardening Build Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment.

## Document control

| Field | Value |
| --- | --- |
| Document title | SRV01 Secure Configuration Hardening Build Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-CFG-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-03 |
| Next review | 2027-12-03 (annual) or on significant change |
| Related documents | Risk_Treatment_Plan.md (GOV-RTP-001 §3), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Asset_Register.md (GOV-AR-001), Company_Profile.md (GOV-CP-001), Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), Secure configuration control-test records (CTR-CFG-xxx) |

## 1. Purpose and scope

This runbook implements the secure configuration hardening of SRV01 for JackieSoton Logistics Ltd. It delivers the first stage of the Layer B endpoint hardening build: a measured baseline of the server's current configuration, the application of the Microsoft Security Baseline for Windows Server 2022, and a re-measurement that produces a before-and-after record of compliance as control evidence.

SRV01 is the Windows Server 2022 Datacenter host in the lab (GOV-AR-001, AST-08). It is hardened to the Microsoft Security Baseline using the Microsoft Security Compliance Toolkit, applied with LGPO.exe to local policy, because Windows Server is not managed by Microsoft Intune (see section 3). CLIENT01, the Windows 11 endpoint, is hardened through Intune separately, and both machines are re-scanned together so that the before-and-after deltas can be recorded together in the secure configuration control-test records (CTR-CFG-xxx).

The runbook implements the treatments selected in the risk treatment plan (GOV-RTP-001 §3). It treats the following risks from the risk register (GOV-RR-001):

- R-18, privilege escalation on an unpatched or weakly configured server from standard user to administrator.
- R-25, exploitation of unpatched or misconfigured technical settings across the estate.

It also contributes to the attack-surface reduction that supports R-07 (malware on a workstation or server altering data) and R-15 (ransomware), which are treated primarily by Microsoft Defender for Endpoint in the detection build.

The commands are drafted as Windows PowerShell and Azure CLI. They are to be reviewed and run by the environment owner against the owned environment only. No command is to be run until a rollback snapshot of SRV01 exists (section 5) and the before measurement has been captured (section 6).

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Secure configuration baseline applied to the server | R-18, R-25 | A.8.9 Configuration management | Microsoft Security Baseline for Windows Server 2022 via LGPO |
| Technical hardening of exploitable settings | R-18, R-25 | A.8.8 Management of technical vulnerabilities | Baseline settings for SMB, NTLM, authentication, UAC, PowerShell logging |
| Attack-surface reduction supporting malware defence | R-07, R-15 | A.8.7 Protection against malware | Baseline and Defender settings; extended in the detection build |
| Documented, repeatable configuration procedure | R-18, R-25 | A.5.37 Documented operating procedures | This runbook and its before-and-after evidence |
| Baseline authentication and account policy | R-18 | A.8.5 Secure authentication | Account lockout, password and Kerberos policy in the baseline |

Annex A references are consistent with GOV-RTP-001 §3 (the R-18, R-25 and R-07, R-15 treatment lines) and feed the Statement of Applicability.

Evidence note. GOV-RTP-001 §3 names "before and after CIS-CAT evidence" for R-18 and R-25. CIS-CAT Pro, which is the only CIS-CAT assessor that carries the Windows Server 2022 benchmark, requires a CIS SecureSuite membership that is not available for this lab; CIS-CAT Lite does not include the Windows Server 2022 benchmark. The measured evidence is therefore produced with Microsoft Policy Analyzer against the Microsoft Security Baseline rather than as a CIS-CAT percentage. This is an equivalent, defensible secure-configuration measurement and the substitution is recorded here so that traceability from GOV-RTP-001 is preserved. The control objective (a measured hardening of the server against a recognised baseline, evidenced before and after) is unchanged.

## 3. Why a local baseline rather than Intune for SRV01

Microsoft Intune does not manage Windows Server. Intune enrolment relies on the Windows client mobile device management stack, which Windows Server 2022 does not expose, so a server cannot be brought under an Intune configuration profile in the way a Windows 11 client can. The supported ways to apply a configuration baseline to a standalone Windows Server are Group Policy in a domain, Azure Machine Configuration through Azure Policy, or the Microsoft Security Compliance Toolkit applied to local policy.

SRV01 is a single standalone server in the lab, so the Microsoft Security Compliance Toolkit with LGPO.exe is used to write the Microsoft Security Baseline into local Group Policy. This is the lightest method that produces the same measurable result, keeps the change local and reversible, and does not add a chargeable Azure management resource. CLIENT01 is a Windows 11 client and is hardened through Intune separately, which is the method the plan intends for the client estate. The two methods differ by platform, not by intent: both apply a recognised baseline and both are evidenced before and after.

## 4. Prerequisites

The following must be in place before any command in this runbook is run.

- SRV01 is running and reachable over the RDP path already restricted to the owner's IP address (GOV-AR-001, AST-08). The server is started in the Azure portal or with the command in section 12 and is deallocated again at the end of the session.
- The operator signs in to SRV01 over RDP with a local administrator account.
- The Microsoft Security Compliance Toolkit is downloaded to the operator workstation and copied into SRV01, or downloaded directly on SRV01. It is obtained from the Microsoft Download Center (search for "Microsoft Security Compliance Toolkit"). The required components are the Windows Server 2022 Security Baseline package, the LGPO tool, and Policy Analyzer. These are separate downloads on the same page.
- The downloaded archives are treated as untrusted until verified. Each archive is extracted into its own empty folder on SRV01, for example `C:\SCT\WS2022-Baseline`, `C:\SCT\LGPO` and `C:\SCT\PolicyAnalyzer`. LGPO.exe is copied into the baseline package's `Scripts\Tools` folder, which the supplied installation script expects.
- A rollback snapshot of SRV01 exists (section 5). No baseline is applied before the snapshot is confirmed.
- A maintenance window is used, because applying the baseline requires a reboot and changes authentication, SMB and UAC behaviour that can interrupt an active session.

A note on the baseline flavour. The Windows Server 2022 Security Baseline package contains separate GPO sets for a domain controller and for a member server, and the supplied script offers switches for each, including a non-domain-joined option. SRV01 is standalone, so the member-server or non-domain-joined baseline is used, not the domain-controller baseline. The operator confirms SRV01's join state before choosing the switch in section 7.

## 5. Step 1, protect rollback with an Azure snapshot

A snapshot of the SRV01 operating system disk is taken before any change, so the server can be restored if the baseline breaks a required function. The snapshot is the primary rollback for this runbook.

```powershell
# Draft. Review before running. Owner to run against the owned subscription only.
# Creates a point-in-time snapshot of the SRV01 OS disk as a rollback point.
# Run from the operator workstation with Azure CLI signed in to the lab subscription.

$rg = "rg-lab"
$vm = "SRV01"

# Resolve the OS disk id for SRV01.
$osDiskId = az vm show `
    --resource-group $rg `
    --name $vm `
    --query "storageProfile.osDisk.managedDisk.id" `
    --output tsv

# Create the snapshot in the same resource group and region.
az snapshot create `
    --resource-group $rg `
    --name "srv01-prehardening-$(Get-Date -Format yyyyMMdd)" `
    --source $osDiskId `
    --query "provisioningState" `
    --output tsv
```

The snapshot is retained until the re-scan confirms the hardening is stable, then deleted to avoid a standing storage charge (section 12). Restoration from the snapshot is in section 11.

## 6. Step 2, measure the baseline before hardening

The before measurement records how far SRV01's current configuration is from the Microsoft Security Baseline, so the effect of the hardening can be shown. It is taken with Policy Analyzer, which compares one or more baseline rule sets against the machine's effective state.

Procedure on SRV01.

- Launch Policy Analyzer (`PolicyAnalyzer.exe`) as administrator.
- Set the Policy Rule sets directory to the folder that holds the Windows Server 2022 baseline `.PolicyRules` files (inside the extracted baseline package).
- Select all the Windows Server 2022 member-server baseline rule sets.
- Enable the "Local policy" and "Effective state" options at the foot of the window so the comparison includes the current state of SRV01 as read from the local registry and policy.
- Choose "View / Compare". Policy Analyzer shows each setting with a column per rule set and a column for the effective state, highlighting where the current machine state differs from the baseline.
- Record the count of settings where the effective state does not match the baseline. This difference count is the before figure. Export the comparison for evidence (section 10).

The before figure is the number of baseline settings SRV01 does not currently satisfy. A high number is expected on an unhardened server and is the point of the exercise.

## 7. Step 3, apply the Microsoft Security Baseline

The baseline is written to local Group Policy with the installation script supplied in the baseline package, which calls LGPO.exe. LGPO.exe must already be in the package's `Scripts\Tools` folder (section 4).

```powershell
# Draft. Review before running. Run on SRV01 as a local administrator, in a maintenance window,
# and only after the snapshot (section 5) and the before measurement (section 6) are complete.

# Move into the baseline package Scripts folder (adjust the path to the extracted location).
Set-Location "C:\SCT\WS2022-Baseline\Scripts"

# Allow the supplied script to run for this session only, without a permanent policy change.
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force

# Apply the baseline for a non-domain-joined server (SRV01 is standalone).
# The script takes exactly one switch. The Windows Server options are -WSNonDomainJoined,
# -WSMember (domain-joined member server) and -WSDomainController. Never use the
# domain-controller switch on SRV01. Confirm the exact switch names in the script header
# (Get-Help .\Baseline-LocalInstall.ps1) for the downloaded version before running.
.\Baseline-LocalInstall.ps1 -WSNonDomainJoined
```

What the baseline changes. The Windows Server 2022 baseline sets account lockout, password and Kerberos policy, disables SMBv1 and weakens-protocol fallbacks, hardens NTLM and LAN Manager authentication, tightens User Account Control, enables PowerShell script-block and module logging and command-line process auditing, raises the audit policy, and restricts a large set of legacy and remote-access behaviours. These settings directly reduce the privilege-escalation and exploitation surface behind R-18 and R-25.

Apply the policy and reboot so every setting takes effect.

```powershell
# Draft. Forces policy application, then reboots SRV01 to apply settings that need a restart.
gpupdate /force
Restart-Computer -Force
```

Operational caution. The baseline tightens SMB signing, NTLM and authentication behaviour. If SRV01 provides file or application services to CLIENT01 or to other hosts, confirm after reboot that those services still function (section 9). The RDP restriction to the owner's IP is not changed by the baseline, but confirm RDP connectivity on first reconnect, using the Azure serial console as a fallback if RDP is refused.

## 8. Step 4, measure the baseline after hardening and record the delta

Re-run the exact Policy Analyzer comparison from section 6 after the reboot.

- Launch Policy Analyzer on SRV01 and repeat the comparison with the same Windows Server 2022 baseline rule sets and the "Effective state" option enabled.
- Record the new count of settings where the effective state does not match the baseline. This is the after figure.
- The delta is the before figure minus the after figure, which is the number of settings brought into line with the baseline by this runbook. On a successful run the after figure is close to zero, with any residual differences explained (for example a setting deliberately not applied because it would break a required lab function).
- Export the after comparison for evidence (section 10).

Record the before figure, the after figure, the delta and any explained residual differences. These become the measured result in the secure configuration control-test record for SRV01 (CTR-CFG-001).

### Documented residual deviations

The following settings are deliberately left in a state that differs from the Microsoft baseline, because the baseline value breaks a function the lab requires. Each is a conscious, risk-accepted deviation, not a remediation gap. They are recorded here so the after-hardening delta in CTR-CFG-001 is explained rather than treated as an open finding, and they are re-reviewed at each baseline re-scan.

- LocalAccountTokenFilterPolicy is left at 1 rather than the baseline value 0. Setting it to 0 would disable remote administration over the network for local administrator accounts, which the lab relies on for remote management of SRV01 while it is not domain joined. Risk accepted: the exposure is limited by the RDP restriction to the owner's IP and by the absence of other inbound administrative paths. Owner decision, recorded 2026-12-03.
- Drive and resource redirection over RDP is left enabled: the policy "Do not allow drive redirection" is set to Disabled and the effective registry value fDisableCdm is 0, rather than the baseline-hardened state that disables it. This is required so that control evidence files (for example the PIM assignment exports) can be copied from SRV01 to the operator workstation for sanitisation and commit. Risk accepted: redirection is available only within an RDP session that is itself restricted to the owner's single IP and gated by the Conditional Access and MFA controls on the account; no other host can open an RDP session to SRV01. The deviation is scoped to the lab operator and would be reverted before any production use. Owner decision, recorded 2026-12-04.

Both deviations are carried into CTR-CFG-001 as explained residuals and should be reflected in the residual count rather than counted as failures. If a later scenario removes the need for RDP drive redirection, re-enable "Do not allow drive redirection" and re-scan to close this residual.

## 9. Validation checklist

Confirm after the reboot that the server is still fit for its lab purpose, so that hardening has not removed a required function.

- SRV01 reconnects over RDP from the owner's permitted IP; if not, reach it through the Azure serial console and review the firewall and Remote Desktop settings the baseline changed.
- A local administrator can sign in, and the account lockout policy has not locked out the operator during testing.
- Any file or application service SRV01 provides to CLIENT01 still responds, given the tightened SMB and NTLM settings.
- Microsoft Defender is still present and healthy on SRV01 (confirmed present on both VMs, owner, 2026-11-25), ready for the Defender for Endpoint onboarding in the detection build.
- The expected audit and PowerShell logging is now being written, which can be confirmed in the Windows Security and PowerShell operational event logs, and which supports the detection build.

If any check fails and cannot be resolved by a setting adjustment, roll back from the snapshot (section 11), record the cause, and re-attempt with the offending setting excluded.

## 10. Evidence to export and sanitise

Evidence gathered here is the input to the secure configuration control-test record for SRV01 (CTR-CFG-001). Evidence is sanitised before it is committed, with the real hostname beyond the lab label SRV01, any real IP address, the subscription and tenant identifiers, and any account name beyond the generic operator reference removed, consistent with the publishing hygiene rule.

Evidence to export and store under the repository evidence folder or in the control-test record.

- The Policy Analyzer before comparison and after comparison, exported from Policy Analyzer (it can save the comparison to a spreadsheet), showing the difference counts. These are the primary before-and-after evidence.
- A short record of the before figure, the after figure and the delta, with any explained residual differences.
- The command transcript or a note of the baseline switch used (member-server or non-domain-joined) and the baseline package version.
- A confirmation that the rollback snapshot was taken, by snapshot name and date, without the full resource identifier.

As built, this evidence is committed as [srv01-policyanalyzer-before-SANITISED.tsv](../../evidence/srv01-policyanalyzer-before-SANITISED.tsv) / [.xlsx](../../evidence/srv01-policyanalyzer-before-SANITISED.xlsx) and [srv01-policyanalyzer-after-SANITISED.tsv](../../evidence/srv01-policyanalyzer-after-SANITISED.tsv) / [.xlsx](../../evidence/srv01-policyanalyzer-after-SANITISED.xlsx), with [Disk_Snapshot_RGServer_creation.png](../../images/Disk_Snapshot_RGServer_creation.png) (the rollback snapshot) and [Install_Defender_on_RGServer.png](../../images/Install_Defender_on_RGServer.png) under images/. [CTR-CFG-001](control-tests/Secure_Configuration_Control_Test_Records.md) links each of these and records the before 282 / after 35 / delta 247 result.

```powershell
# Draft. Writes a sanitised summary of the measured result for the control-test evidence.
# Fill the figures in from the Policy Analyzer comparisons. Do not record real hostnames, IPs or GUIDs.

$summary = [pscustomobject]@{
    Host                 = "SRV01 (lab label)"
    Baseline             = "Microsoft Security Baseline, Windows Server 2022, member server"
    Tool                 = "Microsoft Policy Analyzer"
    SettingsBefore       = "<count not matching baseline before>"
    SettingsAfter        = "<count not matching baseline after>"
    SettingsRemediated   = "<before minus after>"
    ResidualExplained    = "<list any setting deliberately not applied and why>"
    SnapshotName         = "srv01-prehardening-<yyyymmdd>"
    DateApplied          = (Get-Date -Format yyyy-MM-dd)
}
$summary | ConvertTo-Json | Out-File ".\srv01-hardening-summary-SANITISED.json"
```

## 11. Rollback and cleanup

If the baseline breaks a required function and a setting adjustment does not resolve it, restore SRV01 from the pre-hardening snapshot. Restoration creates a new managed disk from the snapshot and swaps it in as the SRV01 operating system disk.

```powershell
# Draft. Review before running. Restores SRV01 from the pre-hardening snapshot.
# This replaces the OS disk; confirm the snapshot name and stop the VM first.

$rg       = "rg-lab"
$vm       = "SRV01"
$snapName = "srv01-prehardening-<yyyymmdd>"

# Stop (deallocate) the VM before swapping the OS disk.
az vm deallocate --resource-group $rg --name $vm

# Create a new managed disk from the snapshot.
$snapId = az snapshot show --resource-group $rg --name $snapName --query "id" --output tsv
az disk create --resource-group $rg --name "srv01-osdisk-restored" --source $snapId --query "provisioningState" --output tsv

# Swap the restored disk in as the OS disk, then start the VM.
$restoredDiskId = az disk show --resource-group $rg --name "srv01-osdisk-restored" --query "id" --output tsv
az vm update --resource-group $rg --name $vm --os-disk $restoredDiskId
az vm start --resource-group $rg --name $vm
```

A lighter rollback, if only Group Policy needs reverting and the OS is otherwise healthy, is to clear local policy with LGPO and re-run gpupdate; the snapshot restore is the reliable option and is preferred when in doubt.

Cleanup. Once the re-scan confirms the hardening is stable, delete the rollback snapshot and any restored-disk artefacts so they do not accrue storage charges.

```powershell
# Draft. Deletes the rollback snapshot after the hardening is confirmed stable.
az snapshot delete --resource-group $rg --name "srv01-prehardening-<yyyymmdd>"
```

## 12. Cost and environment safety

SRV01 must be running for this runbook, which draws on the Azure credit, so the session is kept short and the server is deallocated as soon as the work and evidence capture are complete.

```powershell
# Draft. Starts SRV01 for the session and deallocates it when finished.
az vm start      --resource-group "rg-lab" --name "SRV01"
# ... run the runbook, capture evidence ...
az vm deallocate --resource-group "rg-lab" --name "SRV01"
```

The snapshot created in section 5 incurs a small storage charge while it exists and is deleted after the re-scan (section 11). The auto-shutdown at 23:00 Europe/London remains in force as a backstop. CLIENT01 is not required for this runbook and remains deallocated. No chargeable resource other than the temporary snapshot is created.

## 13. Handoff to the client hardening stage

The client hardening stage hardens CLIENT01 (the Windows 11 client, AST-09) to the equivalent baseline through Microsoft Intune, re-scans both SRV01 and CLIENT01, and records the before-and-after deltas for both machines in the secure configuration control-test records (CTR-CFG-001 for SRV01, CTR-CFG-002 for CLIENT01). The SRV01 before figure, after figure and delta captured here are carried directly into CTR-CFG-001. The compliant-device Conditional Access policy held in report-only in BLD-IAM-001 (CA05) can be reconsidered for enforcement once CLIENT01 is enrolled and compliant in Intune.
