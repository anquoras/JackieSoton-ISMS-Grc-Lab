# Cyber Essentials v3.3 Self-Assessment: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This is an internal self-assessment against the five Cyber Essentials technical controls. It is not a submission to a Cyber Essentials certification body and confers no certificate. Answers reflect the controls actually built and evidenced in the Layer B artefacts cited.

## Document control

| Field | Value |
| --- | --- |
| Document title | Cyber Essentials v3.3 Self-Assessment: JackieSoton Logistics Ltd |
| Reference | ASR-CE-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Requirements version | Cyber Essentials Requirements for IT Infrastructure v3.3 (Danzell question set, in force from April 2026) |
| Related documents | UK_NIS_CAF_Mapping.md (ASR-CAF-001), NIST_CSF_2.0_Profile.md (ASR-CSF-001), the Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET), BLD-IAM-001/002/003, BLD-CFG-001/002/003, BLD-DET-001/002, the policy suite (GOV-POL-001 to 008), Risk_Register.md (GOV-RR-001) |

## 1. Purpose

This self-assessment measures JackieSoton Logistics Ltd against the five Cyber Essentials technical controls using the v3.3 (Danzell) question set. It gives the portfolio the UK baseline-controls view alongside the NIST CSF 2.0 profile and the CAF mapping, states honestly whether the environment would meet the standard today, and lists the remediation needed to reach a clean pass. Cyber Essentials is a pass or fail standard: every applicable requirement must be met for the whole scope, so any single non-compliance means the assessment as a whole would not pass.

## 2. Scope

| Item | In scope |
| --- | --- |
| Cloud services | Microsoft 365 (Exchange Online, SharePoint, Teams), Microsoft Entra ID, Microsoft Azure subscription, Microsoft Sentinel. All treated as in scope per the v3.3 rule that cloud services the organisation uses are always in scope |
| Servers | SRV01, Windows Server 2022 Datacenter (Azure IaaS) |
| End-user devices | CLIENT01, Windows 11 Pro 25H2 (Azure IaaS); the administrator workstation used to manage the tenant |
| Networks | Azure virtual networks (Sweden Central VNet and vnet-swedencentral-3); the owner home network boundary from which administration is performed |
| People | All user accounts in the tenant |

Cloud responsibility model: Microsoft 365 and Entra ID are software-as-a-service and identity-as-a-service, where the provider secures the platform and the organisation is responsible for configuration, identities and access. The two virtual machines are infrastructure-as-a-service, where the organisation is responsible for the operating system, patching and host configuration. This split is reflected in the answers below.

This is a lab-representative scope: a production assessment would include the full device fleet and any home-working and mobile devices. The scope is stated so the result is read against what was actually built.

## 3. Assessment scale

| Verdict | Meaning |
| --- | --- |
| Compliant | The requirement is met across the scope and evidenced |
| Partial | The requirement is partly met, or met in configuration but not yet operating or evidenced on a cadence |
| Non-compliant | The requirement is not met |

## 4. The five controls

### 4.1 Firewalls

| Requirement | Verdict | Evidence and notes |
| --- | --- | --- |
| A boundary or host firewall protects every in-scope device | Compliant | Azure network security groups act as the boundary firewall for the VMs; Windows Defender Firewall is enabled on SRV01 and CLIENT01 per the hardened baselines (BLD-CFG-001/002) |
| Default administrative passwords on firewall or boundary devices changed | Compliant | No on-premises firewall appliance; Azure NSGs are managed through the controlled Azure tenant with MFA and PIM, not a device with a default password |
| Inbound services blocked by default unless documented and justified | Compliant | RDP (3389) is the only inbound management service and is restricted to the owner's single public IP; no other inbound ports are open; default-deny on the NSGs. Evidence images/ce_nsg_rdp_srv01.png and images/ce_nsg_rdp_client01.png (owner IP masked) |
| Any opened inbound service protected and reviewed | Partial | RDP exposure is tightly scoped to one IP but the rule is not yet on a documented periodic review; add it to the review cadence |
| Host-based firewall enabled on devices used on untrusted networks | Compliant | Windows Defender Firewall enabled and configured by baseline on both hosts |

Control verdict: Compliant, with one minor operating gap (periodic review of the inbound rule).

### 4.2 Secure configuration

| Requirement | Verdict | Evidence and notes |
| --- | --- | --- |
| Unnecessary user accounts removed or disabled | Compliant | Account set governed by GOV-POL-002; break-glass accounts controlled and monitored (CTR-IAM-006/007) |
| Default or guessable passwords changed | Compliant | No default credentials in scope; password policy and MFA enforced |
| Unnecessary software and services removed or disabled | Compliant | CIS-aligned hardening removed or disabled unnecessary services; before and after CIS-CAT scores recorded (CTR-CFG-001/002) |
| Auto-run and auto-play disabled | Compliant | Disabled by the hardened baseline (BLD-CFG-001/002) |
| Secure configuration applied to devices and services | Partial | Device baselines applied and evidenced; however cloud-service configuration is not fully locked down because anonymous external sharing in SharePoint is not restricted (R-11, R-12, R-22; the TT-ICO-001 lesson). The SharePoint admin centre confirms both the SharePoint and OneDrive sharing sliders set to "Anyone" and the default link type set to "Anyone with the link" with Edit permission (evidence images/ce_sharepoint_external_sharing.png). Restrict external and anonymous sharing to close this |
| A device-level or account lockout protects against brute force | Compliant | Entra lockout and Identity Protection risk policies (CTR-IAM-008); Conditional Access blocks legacy authentication |

Control verdict: Partial. The device configuration is compliant and evidenced, but the unrestricted anonymous cloud-sharing setting is a secure-configuration non-compliance that must be closed.

### 4.3 Security update management

| Requirement | Verdict | Evidence and notes |
| --- | --- | --- |
| All software in scope is licensed and supported | Compliant | Windows Server 2022 and Windows 11 25H2 are in support; M365 and Azure services are vendor-maintained |
| High-risk and critical updates applied within 14 days of release | Partial | Microsoft 365 and Azure platform components are updated by the provider within the responsibility model; the two IaaS virtual machines have no evidenced, scheduled patch cadence that guarantees the 14-day window, so this cannot yet be claimed across the whole scope |
| Automatic updates enabled where available | Partial | Platform services update automatically; a Windows Update policy on the VMs is not yet confirmed and evidenced |
| Unsupported software removed | Compliant | No end-of-life software in scope |

Control verdict: Partial, which for Cyber Essentials behaves as a non-compliance until closed: the 14-day update requirement for the virtual machines is not yet evidenced. Formalise a patch cadence (for example Azure Update Manager) and record it.

### 4.4 User access control

| Requirement | Verdict | Evidence and notes |
| --- | --- | --- |
| User accounts are unique and assigned to individuals | Compliant | Entra ID accounts per individual; no shared accounts except controlled break-glass (CTR-IAM-006) |
| A user account creation and approval process is in place | Compliant | Joiners, movers and leavers governed by GOV-POL-002 Access Control Policy |
| Administrative accounts are separate and used only for admin tasks | Compliant | Separate privileged roles activated just-in-time through PIM with approval and justification (BLD-IAM-003, CTR-IAM-006/007) |
| Special access privileges are restricted and reviewed | Compliant | PIM eligibility and least privilege; access-review requirement defined in GOV-POL-002 |
| Multi-factor authentication on all cloud service accounts | Compliant | Conditional Access enforces MFA for all users, with a phishing-resistant path for administrators (BLD-IAM-001/002, CTR-IAM-001 to 005) |
| MFA on administrative access to cloud services | Compliant | Enforced and additionally gated by PIM for role activation |
| Accounts removed or disabled when no longer required | Compliant | Leaver process in GOV-POL-002; break-glass accounts monitored |

Control verdict: Compliant. This is the strongest of the five controls and is fully evidenced in the Layer B identity work.

### 4.5 Malware protection

| Requirement | Verdict | Evidence and notes |
| --- | --- | --- |
| A malware protection mechanism is active on all in-scope devices | Compliant | Microsoft Defender Antivirus with real-time protection and Microsoft Defender for Endpoint on SRV01 and CLIENT01 (BLD-CFG-003, BLD-DET-001) |
| Anti-malware signatures and engine kept up to date | Compliant | Defender updates managed by the platform; cloud-delivered protection enabled |
| Malware protection configured to scan and prevent execution | Compliant | Real-time and cloud-delivered protection on; SmartScreen and network protection enabled by baseline |
| Attack surface reduction and exploit protections applied | Partial | Attack surface reduction rules are deployed in Audit mode, not Block, so they currently observe rather than prevent (R-07, R-15, R-25). Promote the rules to Block to meet the preventive intent |

Control verdict: Compliant for the core anti-malware requirement. Attack surface reduction is an additional hardening layer currently in Audit; promoting it to Block is a quick win rather than a core failure.

## 5. Additional v3.3 requirements

| Area | Verdict | Evidence and notes |
| --- | --- | --- |
| MFA on cloud services (user and admin) | Compliant | Conditional Access enforces MFA tenant-wide; administrators additionally use PIM |
| Passwordless or strong authentication encouraged | Partial | Phishing-resistant authentication is in use for administrators; a tenant-wide passwordless rollout is not yet complete |
| Bring-your-own-device and home working | Compliant for scope | Administration is performed from a controlled workstation over an IP-restricted path; Conditional Access constrains access from unmanaged devices; no wider BYOD fleet in scope |
| Account separation for cloud administration | Compliant | Separate admin identities activated through PIM |

## 6. Live evidence captured

A set of read-only portal captures was taken on 2026-12-16, during the Microsoft 365 E5 trial grace period, to evidence the current-state verdicts above. No setting was changed during capture.

| Evidence | What it shows | Supports |
| --- | --- | --- |
| images/ce_sharepoint_external_sharing.png | SharePoint admin centre Sharing page: both SharePoint and OneDrive external-sharing sliders set to "Anyone", default link type "Anyone with the link" with Edit permission | Secure configuration gap (CE-1); TT-ICO-001; R-22 |
| images/ce_nsg_rdp_srv01.png, images/ce_nsg_rdp_client01.png | Azure network security group inbound rules on both VMs: RDP 3389 restricted to a single source IP (owner IP masked), default-deny otherwise | Firewalls (Compliant) |
| images/ce_defender_servers_off.png | Microsoft Defender for Cloud plans on the lab subscription: Servers plan Off; Foundational CSPM and Defender CSPM on | Malware protection and platform context |
| images/ce_purview_compliance_e3_gated.png | Microsoft Purview Compliance Manager Policies: tenant now on a Microsoft 365 E3 subscription after the E5 trial expiry, with premium compliance features (including data loss prevention) gated behind a licence | Data loss prevention not configured and not licensed in the current state |

Two facts were established during capture and are recorded for the file. First, the tenant has dropped to Microsoft 365 E5 trial expiry and now reports a Microsoft 365 E3 state, so the premium data-security controls (data loss prevention, sensitivity labelling) are not available without a further licence, which reinforces that these are not implemented rather than merely unconfigured. Second, the SharePoint and OneDrive admin surfaces were reachable only by direct URL during the grace period, so these captures could not be repeated once the tenant is fully disabled; the verdicts above otherwise rest on the Layer B evidence, which is already held.

## 7. Overall result

On this self-assessment JackieSoton Logistics Ltd would not achieve a clean Cyber Essentials v3.3 pass today. Three of the five controls (Firewalls, User access control, Malware protection) are met, with User access control being a clear strength. Two controls carry open items that, under the pass-or-fail model, would prevent certification until closed:

- Secure configuration: anonymous external sharing in SharePoint is not restricted. This is the same control gap behind the ICO breach tabletop (TT-ICO-001) and risks R-11, R-12 and R-22.
- Security update management: there is no evidenced 14-day patch cadence for the two virtual machines.

Both are small, well-understood remediations rather than architectural problems, which is consistent with the project's overall picture: a strong technical core with specific operating gaps. Closing the two items below would bring the environment to a self-assessed pass.

## 8. Remediation to reach a pass

| # | Action | Control | Risk link |
| --- | --- | --- | --- |
| CE-1 | Restrict SharePoint and OneDrive external sharing to authenticated, named recipients and disable "Anyone with the link" | Secure configuration | R-11, R-12, R-22; TT-ICO-001 |
| CE-2 | Implement and evidence a patch cadence for SRV01 and CLIENT01 that applies high and critical updates within 14 days (for example Azure Update Manager) | Security update management | R-07, R-25 |
| CE-3 | Promote attack surface reduction rules from Audit to Block | Malware protection | R-07, R-15, R-25 |
| CE-4 | Add the RDP inbound rule to a documented periodic review | Firewalls | R-05 |
| CE-5 | Complete the tenant-wide passwordless rollout beyond administrators | Additional v3.3 | R-01 |

CE-1, CE-2 and CE-3 are the actions that change the overall result. They are entered in the corrective-action register (Day 21) and are consistent with the gaps recorded in the NIST CSF profile and the CAF mapping.

## 9. Relationship to the other frameworks

This self-assessment is the UK baseline-controls view in a set of four assurance mappings over the same control set, alongside the NIST CSF 2.0 profile (ASR-CSF-001), the UK NIS CAF mapping (ASR-CAF-001) and the ISO/IEC 27001 Statement of Applicability. The gaps here are the same gaps those views record, expressed as the five technical controls, and the remediation resolves them once with shared evidence.

## 10. Maintenance

This self-assessment is repeated at each management review and whenever the environment changes materially, and the verdicts are re-assessed as the remediation completes. It holds no real tenant, subscription or object identifiers.
