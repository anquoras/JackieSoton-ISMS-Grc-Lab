# Secure Configuration Control-Test Records: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. These records test controls configured by the owner against the owned environment; no test is executed by the author of the document.

## Document control

| Field | Value |
| --- | --- |
| Document title | Secure Configuration Control-Test Records: JackieSoton Logistics Ltd |
| Reference | CTR-CFG-001 to CTR-CFG-002 |
| Version | 1.2 |
| Status | Executed (SRV01 recorded from the live run 2026-12-04; CLIENT01 recorded from the live run 2026-12-07 to 2026-12-08, with a second lockout and recovery on 2026-12-09, INC-CFG-002) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-07 |
| Next review | On re-test or significant change |
| Related documents | SRV01_Secure_Configuration_Runbook.md (BLD-CFG-001), CLIENT01_Intune_Hardening_Runbook.md (BLD-CFG-002), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Asset_Register.md (GOV-AR-001), Identity control-test records (CTR-IAM-001 to 008), Statement of Applicability |

## 1. Purpose and how to use these records

This document holds the formal control-test records for the secure configuration controls built in BLD-CFG-001 (SRV01, Microsoft Security Baseline via LGPO) and BLD-CFG-002 (CLIENT01, Intune Security Baseline for Windows 10 and later). Each record states what is tested, the control and risk it evidences, the method, and the expected result, so that the test is repeatable and auditable.

CTR-CFG-001 (SRV01) is complete: its actual result, evidence references and verdict are taken from the live run the owner performed on 2026-12-04. CTR-CFG-002 (CLIENT01) is complete from the live run performed on 2026-12-07 to 2026-12-08, including the RDP lockout incident (INC-CFG-001) that occurred during execution. A record is complete only when its actual result, evidence reference, result verdict and tester are filled in.

Result verdicts used: Pass means the observed outcome matches the expected result; Partial means the control works with a documented limitation; Fail means the control did not behave as designed and a corrective action is raised; Not executed means the test has not yet been run.

## 2. Test environment and conventions

Tests are run against the two owned lab machines: SRV01, the Windows Server 2022 Datacenter host (GOV-AR-001, AST-08), and CLIENT01, the Windows 11 Pro client (AST-09), on their respective virtual networks with RDP restricted to the owner's IP. Configuration compliance is measured with Microsoft Policy Analyzer against the Microsoft Security Baseline, for the reason recorded in BLD-CFG-001 §2 (CIS-CAT Pro requires a CIS SecureSuite membership not available for this lab); for CLIENT01 the Policy Analyzer delta is corroborated by Intune's own per-setting deployment and compliance reporting. Evidence is sanitised before it is committed: real tenant and subscription identifiers, hostnames beyond the lab labels SRV01 and CLIENT01, IP addresses, device and object identifiers, and account names beyond the generic operator reference are removed. Evidence files are stored under the repository evidence folder and referenced by name from each record.

## 3. Control-test summary

| Record | Control tested | Source runbook | Risks | Annex A | Verdict |
| --- | --- | --- | --- | --- | --- |
| CTR-CFG-001 | SRV01 hardened to the Microsoft Security Baseline, measured before and after | BLD-CFG-001 | R-18, R-25 (contributes R-07, R-15) | A.8.9, A.8.8, A.8.7, A.5.37, A.8.5 | Pass |
| CTR-CFG-002 | CLIENT01 hardened to the Intune Security Baseline and marked compliant | BLD-CFG-002 | R-18, R-25 (contributes R-07, R-15; enables CA05 for R-01, R-20) | A.8.9, A.8.8, A.8.7, A.5.37, A.8.5, A.8.1, A.5.15 | Partial (39 MDM-delivered settings not independently verified on the device; finding INC-CFG-001) |

---

## CTR-CFG-001: SRV01 secure configuration baseline

| Field | Value |
| --- | --- |
| Control objective | SRV01 is hardened to a recognised security baseline, and the hardening is measured, so that the reduction in non-compliant settings is evidenced before and after. |
| Control reference | BLD-CFG-001 (Microsoft Security Baseline for Windows Server 2022, applied to local policy with LGPO, non-domain-joined variant) |
| Risks treated | R-18, R-25 (contributes to R-07, R-15) |
| Annex A | A.8.9 Configuration management, A.8.8 Management of technical vulnerabilities, A.8.7 Protection against malware, A.5.37 Documented operating procedures, A.8.5 Secure authentication |
| Framework references | NIST CSF 2.0 PR.PS-01, ID.RA-01; Cyber Essentials v3.3 secure configuration |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-04 |

Preconditions. A pre-hardening Azure OS-disk snapshot of SRV01 exists as the rollback point. The before measurement has been taken with Policy Analyzer against the Windows Server 2022 baseline rule set, with the effective-state comparison enabled. SRV01 is standalone, so the non-domain-joined member-server baseline is used, never the domain-controller baseline.

Method.
- Take the before measurement: compare SRV01's effective state against the Windows Server 2022 baseline rule set in Policy Analyzer and record the count of non-compliant settings.
- Apply the baseline with the supplied `Baseline-LocalInstall.ps1 -WSNonDomainJoined`, run `gpupdate /force`, and reboot.
- Take the after measurement: repeat the identical comparison and record the new count of non-compliant settings.
- Compute the delta (before minus after) and explain any residual differences.
- Run the validation checklist (RDP, local sign-in, SMB/NTLM impact, Defender health, logging) to confirm no required function was removed.

Expected result. The after count of non-compliant settings is substantially lower than the before count, the delta is a large positive number, and every residual difference is explained as either not applicable to a standalone member server or a conscious, risk-accepted deviation. SRV01 remains reachable and functional after the reboot.

Actual result. The baseline was applied successfully and the server re-measured. Policy Analyzer measured 334 settings. Before hardening, 52 settings were compliant and 282 were not compliant (about 16 percent compliant), with 4 conflict rows that are noise from the baseline import including both domain-controller and member-server GPOs. After hardening, 299 settings were compliant and 35 were residual (about 90 percent compliant), so 247 settings were brought into line with the baseline. The delta is 247 settings remediated, raising compliance from 16 percent to 90 percent. Validation was successful: SRV01 reconnected over RDP from the owner's permitted IP, a local administrator signed in without lockout, Microsoft Defender remained healthy, and the expected audit and PowerShell logging is now being written.

The 35 residual settings are all explained and are not treated as open findings:
- About 15 AppLocker and SRP (SrpV2) rules are not applied by the member-server installation script, so application allow-listing is intentionally not enforced on SRV01 and browsers are not blocked. This is expected for the non-domain-joined variant.
- 11 audit-policy items are residual because the categories are domain-controller-centric and not applicable to a standalone server, or because the machine audits more than the baseline requires, which is benign.
- 2 NTDS LDAP settings are domain-controller-only and not applicable.
- SeDenyNetworkLogonRight and SeDenyRemoteInteractiveLogonRight are intentionally omitted in the non-domain-joined variant to avoid locking out remote access, and SeRemoteInteractiveLogonRight still allows Remote Desktop Users in addition to Administrators.
- Two conscious, risk-accepted deviations are recorded in BLD-CFG-001 §8 and carried here: LocalAccountTokenFilterPolicy is left at 1 rather than the baseline value 0, so that Azure remote management of the non-domain-joined server continues to work (owner decision, 2026-12-03); and RDP drive and resource redirection is left enabled ("Do not allow drive redirection" set to Disabled, fDisableCdm 0) so that control evidence files can be copied off SRV01 for sanitisation (owner decision, 2026-12-04). Both are scoped to the lab operator, limited by the RDP restriction to the owner's single IP and the Conditional Access and MFA controls on the account, and would be reverted before any production use.

Evidence.
- [srv01-policyanalyzer-before-SANITISED.tsv](../../../evidence/srv01-policyanalyzer-before-SANITISED.tsv) and [.xlsx](../../../evidence/srv01-policyanalyzer-before-SANITISED.xlsx): 52 compliant, 282 not compliant of 334 measurable.
- [srv01-policyanalyzer-after-SANITISED.tsv](../../../evidence/srv01-policyanalyzer-after-SANITISED.tsv) and [.xlsx](../../../evidence/srv01-policyanalyzer-after-SANITISED.xlsx): 299 compliant, 35 residual. The files hold only well-known SIDs and registry policy, with no tenant, subscription, IP or hostname identifiers.
- [Disk_Snapshot_RGServer_creation.png](../../../images/Disk_Snapshot_RGServer_creation.png): the pre-hardening rollback snapshot.
- [Install_Defender_on_RGServer.png](../../../images/Install_Defender_on_RGServer.png): Defender present on SRV01.

Verdict. Pass. SRV01 was hardened to the Microsoft Security Baseline, the hardening was measured before and after, 247 settings were remediated (16 percent to 90 percent compliant), validation confirmed the server remains functional, and every residual is either not applicable to a standalone server or a documented, risk-accepted deviation.

Notes. The pre-hardening snapshot is retained until the CLIENT01 hardening session confirms SRV01 is stable, then deleted (BLD-CFG-001 §11, §12) to avoid a standing storage charge. An optional confirmatory re-scan of SRV01 taken during the CLIENT01 session would only adjust the residual breakdown (for example whether RDP drive redirection is counted), not the control verdict; if run, update the residual list and keep the delta. Any residual later found to be closable (for example if RDP drive redirection is no longer needed) is re-enabled and re-scanned to reduce the residual count.

---

## CTR-CFG-002: CLIENT01 Intune secure configuration baseline

| Field | Value |
| --- | --- |
| Control objective | CLIENT01 is enrolled in Intune, hardened to the Intune Security Baseline for Windows 10 and later, marked compliant, and the hardening is measured, so that the reduction in non-compliant settings is evidenced before and after and the device can satisfy the compliant-device access condition. |
| Control reference | BLD-CFG-002 (Intune Security Baseline for Windows 10 and later, plus a device compliance policy) |
| Risks treated | R-18, R-25 (contributes to R-07, R-15; enables CA05 for R-01, R-20) |
| Annex A | A.8.9 Configuration management, A.8.8 Management of technical vulnerabilities, A.8.7 Protection against malware, A.5.37 Documented operating procedures, A.8.5 Secure authentication, A.8.1 User endpoint devices, A.5.15 Access control |
| Framework references | NIST CSF 2.0 PR.PS-01, PR.AA-05, ID.RA-01; Cyber Essentials v3.3 secure configuration, device |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-07 to 2026-12-08 |

Preconditions. An Azure OS-disk snapshot of CLIENT01 exists as the rollback point, pinned to the Sweden Central region. CLIENT01 is Entra-joined (`dsregcmd /status` shows AzureAdJoined YES) and enrolled in Intune. Enrolment was completed through "Enroll only in device management" because CA03 blocked the device enrolment app for the passkey-only administrator; on this path `dsregcmd` shows no MDM URL, and enrolment is instead confirmed by the Enrollments registry entry with provider MS DM Server and by the device appearing as managed in Intune. The before measurement has been taken with Policy Analyzer against the Windows 11 baseline rule set with the effective-state comparison enabled. The BitLocker scope decision (BLD-CFG-002 §4) has been made: BitLocker is not part of the Intune security baseline and no disk encryption policy is created for the Azure VM.

Method.
- Take the before measurement: compare CLIENT01's effective state against the Windows 11 baseline rule set in Policy Analyzer and record the count of non-compliant settings.
- Create a profile from the Intune Security Baseline for Windows 10 and later, assign it to the group containing CLIENT01, and sync so the settings apply; reboot if prompted.
- Create and assign a device compliance policy and confirm CLIENT01 reaches Compliant state.
- Take the after measurement: repeat the identical Policy Analyzer comparison and record the new count of non-compliant settings.
- Capture the Intune per-setting deployment status (succeeded, error, conflict, pending) and the compliance result.
- Compute the delta (before minus after) and explain any residual differences.
- Run the validation checklist (RDP, operator sign-in, join and enrolment state, baseline settings succeeded, Defender health) to confirm no required function was removed.

Expected result. The after count of non-compliant settings is substantially lower than the before count, the delta is a large positive number, the Intune baseline reports its settings as succeeded for CLIENT01 with any conflict or error rows investigated, and CLIENT01 is Compliant in Intune. Every residual difference is explained as either an intentional difference between the Intune baseline and the Windows 11 SCT GPO baseline, a setting scoped out for the lab (for example BitLocker), or an MDM-delivered setting Policy Analyzer reads differently. CLIENT01 remains reachable and functional after the reboot.

Actual result. The baseline was applied, CLIENT01 was marked compliant and the device was re-measured. Policy Analyzer measured 425 settings against the Windows 11 baseline rule set, with the same 425 rows in both runs. Before hardening, 54 settings were compliant and 371 were not compliant (337 not configured, 34 configured to a different value), 12.7 percent compliant. After hardening, 327 settings were compliant and 98 were residual (90 not configured, 8 configured to a different value), 76.9 percent compliant. A row-by-row comparison shows 273 settings remediated and no setting regressed.

The Intune evidence agrees with the measurement. The baseline profile (assigned to the device group grp-dev-client01, not to All devices) reports CLIENT01 as Succeeded with 0 Error, 0 Conflict and 0 In progress. The per-setting report lists the settings it shows as Succeeded, including the Defender settings. The MDM firewall rule policy also reports Succeeded. The compliance policy CLIENT01 Compliance reports CLIENT01 as Compliant on Firewall, Microsoft Defender Antimalware and Real-time protection. On the device, the effective firewall store shows all three profiles enabled with inbound Block, the Public profile not merging local rules, the MDM-delivered rule MDM-Allow-RDP-3389 in force, and both deny-logon rights set to Guests only. A new RDP connection with the operator's local administrator succeeded while the baseline was in force.

The 98 residual settings fall into five groups:
- 63 settings (34 Defender and attack surface reduction, 24 Windows Firewall, 5 Device Guard and virtualisation-based security) are delivered by Intune through configuration service providers that do not write to the Group Policy registry keys Policy Analyzer reads, so the tool reports them as not configured. The 24 firewall settings are verified on the device through the effective firewall store. The Defender, attack surface reduction and Device Guard settings are reported as Succeeded by Intune but have not been independently verified on the device (for example with `Get-MpPreference` and the Win32_DeviceGuard class); this is the documented limitation behind the Partial verdict.
- 6 settings are real gaps that the owner has risk-accepted for the lab (owner decision, 2026-12-08). The local security-policy account policy that Policy Analyzer reads is unset: minimum length 0, complexity off, and password history 0. The Intune baseline did enforce a device password through the DeviceLock configuration service provider (minimum length 14, history 24, complexity), which Policy Analyzer cannot read because it is an MDM-delivered setting rather than a Group Policy registry value; that DeviceLock device-password policy was withdrawn on 2026-12-09 during the recovery from INC-CFG-002 and is left not configured for the lab, so no password policy, local or MDM, is now enforced. Windows LAPS is not configured (3 rows), because it needs a separate Intune account protection policy and would rotate the operator's lab password. Compensating controls are the network security group limiting RDP to the owner's single IP, Network Level Authentication, and the deny-logon rights; both items would be remediated before any production use.
- 9 settings are intentional or not applicable. The two deny-logon rights are set to Guests instead of Local account, a documented deviation because the non-domain lab has no management path other than the local administrator, consistent with SRV01 where the same rights are omitted. Five Kerberos KDC PKINIT settings apply only to domain controllers. Two BitLocker (FVE) settings are out of scope for the Azure VM.
- 3 settings differ from the baseline value. SecureProtocols is 10240 (TLS 1.2 and 1.3) against the baseline's 2560 (TLS 1.1 and 1.2), which is stronger than the baseline. RunAsPPL is 2 (LSA protection enabled without a UEFI lock) against 1 (with UEFI lock), so LSA protection is active in a weaker locking mode. TypeOfAdminApprovalMode is 1 against 2, so the enhanced admin approval mode is not enabled.
- 17 settings are not configured and individually minor (for example SmartScreen level, Game DVR, Windows Ink, NetBIOS name resolution, RPC print privacy, enumeration of local users). Some are delivered by Intune through configuration service providers that Policy Analyzer does not read, and the rest are not part of the Intune baseline.

Finding INC-CFG-001 (RDP lockout during execution). The first assignment of the baseline (to All devices, about 22:40 UK time on 2026-12-07) locked the operator out of CLIENT01 over RDP for about 15 hours. There were two root causes, both settings of the baseline itself. First, the MDM firewall settings made the Public profile, which the Azure network interface uses, block inbound traffic without merging local rules, so the local Remote Desktop rules were ignored. Second, the deny-logon rights were set to Local account (`*S-1-5-113`), which blocks the local administrator over RDP with Network Level Authentication. Both settings were visible in the before evidence, and the deny rights had been omitted on SRV01 for this reason, but no pre-apply check caught them. Local recovery attempts through Azure Run Command (a local allow rule, clearing the deny rights, turning off the local firewall) had no effect while the MDM policy was in force. Access was restored on 2026-12-08 by removing the assignment, syncing, and resetting the deny rights, which had remained on the device after the assignment was removed. Two further obstacles appeared during recovery: a "password must be changed" state on the local administrator, cleared by the owner, and an empty deny-rights list caused by a leading space in the value entered in Intune (`" *S-1-5-32-546"`), which Windows applied as an empty list without logging an error. During recovery the host firewall was turned off from the night of 2026-12-07 until the early afternoon of 2026-12-08; the network security group limiting RDP to the owner's IP stayed in force throughout. The baseline was then re-applied safely: scoped to a device group, with the MDM rule for TCP 3389 deployed and verified in the effective store first, and the deny-logon rights set to Guests. A corrective action is raised to make these pre-apply safeguards mandatory in BLD-CFG-002 (done in BLD-CFG-002 version 1.1).

Finding INC-CFG-002 (RDP password-change lockout on restart, and lessons learned). On 2026-12-09, restarting CLIENT01 for the Day 10 build, the operator was locked out of the local administrator account (labadmin) over RDP, first with error 0x1207 (the account must change its password) and then with a failed logon. Three conditions combined. First, each use of the Azure portal Reset password action re-armed the account's must-change-at-next-logon flag (pwdLastSet set to zero), so repeated portal resets kept restarting the loop. Second, the baseline's DeviceLock device-password policy (an EAS-style policy) created an enforcement gate that, once the account was flagged must-change, refused every out-of-band fix: net user /logonpasswordchg returned system error 1938, Set-LocalUser returned an internal SAM error (0xC000030C), and the ADSI PasswordExpired reset was rejected, all with the message that EAS policy requires the user to change the password. Third, the device is Entra-joined, so the account had to be signed in as a local account rather than an Entra account, and Network Level Authentication suppressed the interactive change-password dialog over RDP; the baseline's 14-character minimum also silently rejected shorter replacement passwords. The machine was never lost, because Azure Run Command (running as SYSTEM) kept full out-of-band control throughout. Recovery, in order: confirmed the state with Run Command (must-change flag set, device Entra-joined, DeviceLock policy present); created a clean break-glass local administrator (rescueadm) in the Administrators and Remote Desktop Users groups, which was not subject to the must-change gate, and regained access with it; re-enabled Network Level Authentication, which had been turned off during recovery while the network security group restricting RDP to the owner's IP stayed in force; set the baseline's Device Password Enabled control to Not Configured and synced, which withdrew the DeviceLock password policy; and, once the gate cleared, reset the labadmin password to a compliant value and set it never to expire. Lessons learned, carried into BLD-CFG-002 version 1.2: create a dedicated break-glass local administrator before applying any security baseline to a remote-only virtual machine; never use the Azure portal Reset password action on a managed VM, because it re-arms the must-change flag (change a password with Set-LocalUser through Run Command, or in session with Ctrl+Alt+End); treat an MDM device-password policy on a remote-only, Entra-joined VM as a lockout risk and validate recovery on a snapshot before relying on it; and plan recovery around a second account, since the gate blocks every fix to the trapped account once the must-change flag is set.

Evidence.
- [client01-policyanalyzer-before-SANITISED.tsv](../../../evidence/client01-policyanalyzer-before-SANITISED.tsv) and [.xlsx](../../../evidence/client01-policyanalyzer-before-SANITISED.xlsx): 54 compliant, 371 not compliant of 425.
- [client01-policyanalyzer-after-SANITISED.tsv](../../../evidence/client01-policyanalyzer-after-SANITISED.tsv) and [.xlsx](../../../evidence/client01-policyanalyzer-after-SANITISED.xlsx): 327 compliant, 98 residual of 425. Both hold only registry policy and well-known SIDs, with no tenant, subscription, IP or hostname identifiers.
- [Client01_Baseline_device_status.png](../../../images/Client01_Baseline_device_status.png): baseline Succeeded, 0 Error, 0 Conflict.
- [Client01_Baseline_per_setting_status.png](../../../images/Client01_Baseline_per_setting_status.png): per-setting deployment status, first page.
- [Client01_MDM_RDP_rule_status.png](../../../images/Client01_MDM_RDP_rule_status.png): MDM firewall rule policy Succeeded.
- [Client01_Compliance_evidence.png](../../../images/Client01_Compliance_evidence.png): Firewall, Defender Antimalware and Real-time protection Compliant.
- [Client01_Firewall_and_UserRights_effective.png](../../../images/Client01_Firewall_and_UserRights_effective.png): effective firewall profiles, MDM RDP rule, deny-logon rights Guests.
- [Install_Defender_On_client.png](../../../images/Install_Defender_On_client.png): Defender present on CLIENT01.

Screenshots have user names, serial numbers and IP addresses removed. Timestamps taken on the VM are in its local time zone (Pacific, UTC-8); Intune timestamps are UK time.

Verdict. Partial. CLIENT01 is hardened to the Intune Security Baseline, compliant in Intune, and measured before and after with 273 settings remediated (12.7 percent to 76.9 percent compliant on the Policy Analyzer measure) and no regressions, and it stays reachable with the baseline in force. The limitation is that 39 MDM-delivered Defender, attack surface reduction and Device Guard settings are confirmed only by Intune's deployment report, not by an independent check on the device. Running the on-device check and recording a matching result lifts this record to Pass. The risk-accepted password policy and LAPS gaps are recorded as accepted residuals, not as the reason for the verdict.

Notes. Completing this record enables the re-test of the compliant-device Conditional Access policy CA05 (CTR-IAM-005), which is held in report-only: CLIENT01 is now compliant, so validate CA05 with What If and a compliant-device sign-in, then lift CTR-IAM-005. Device ownership in Intune shows Personal because of the "Enroll only in device management" path; set it to Corporate before the CA05 test. The rollback snapshot is deleted once the hardening is confirmed stable (BLD-CFG-002 §13, §14). The Partial verdict, INC-CFG-001 and INC-CFG-002 are entered in the corrective-action register when it is created in Layer D.

---

## 4. Completion and handoff

CTR-CFG-001 records a Pass for SRV01 and CTR-CFG-002 records a Partial for CLIENT01, so the secure configuration control-test set is executed for both machines. CTR-CFG-002 moves to Pass once the on-device check of the Defender, attack surface reduction and Device Guard settings is recorded. The results feed the risk register residual-score review for R-18 and R-25, the Statement of Applicability for A.8.9, A.8.8, A.8.7, A.5.37, A.8.5, A.8.1 and A.5.15, the mock internal audit, and the risk, control and evidence traceability matrix. Any Fail or Partial verdict raises an entry in the corrective-action register. Completing CTR-CFG-002 also unblocks the CA05 enforcement decision recorded against CTR-IAM-005.
