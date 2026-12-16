# Risk-Control-Evidence Traceability Matrix: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The matrix traces each identified risk through its controls to the real evidence produced in Layers A to C.

## Document control

| Field | Value |
| --- | --- |
| Document title | Risk-Control-Evidence Traceability Matrix: JackieSoton Logistics Ltd |
| Reference | ASR-TRC-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Statement_of_Applicability.md (ASR-SOA-001), the CTR records (CTR-IAM, CTR-CFG, CTR-DET), the Layer C artefacts, Corrective_Action_Register.md (ASR-CAPA-001) |

## 1. Purpose

This matrix provides end-to-end traceability from each of the 30 risks in the risk register (GOV-RR-001) to the controls that treat it, the artefact that implements the control, the evidence that the control operates, the control-test verdict where one exists, the target residual risk, and any open corrective action. It demonstrates, in one view, that every identified risk is treated and evidenced, and it is the line-of-sight document an auditor uses to confirm that the risk assessment, the Statement of Applicability, the build and the evidence are consistent.

The Annex A control references tie each row to the Statement of Applicability (ASR-SOA-001), where the full control status is held. The equivalent mappings to NIST CSF 2.0, the UK NIS CAF and Cyber Essentials are in ASR-CSF-001, ASR-CAF-001 and ASR-CE-001; they are not repeated per row here to keep the matrix legible, since all four views resolve the same control set.

## 2. How to read the matrix

The inherent and residual bands are from GOV-RR-001 (Low 1 to 4, Medium 5 to 10, High 11 to 16, Critical 17 to 25). The verdict column reflects the Layer B control-test records where the treating control was tested: Pass, Partial, or a dash where the control is not yet implemented or has no discrete test. The open-action column cites the corrective-action register (ASR-CAPA-001) entry that closes the remaining gap for that risk.

## 3. Traceability matrix

| Risk | Inherent | Treating controls (Annex A) | Implementing artefact and evidence | Verdict | Residual target | Open action |
| --- | --- | --- | --- | --- | --- | --- |
| R-01 Credential phishing to account takeover | 16 High | A.5.17, A.8.5, A.5.15, A.6.3 | BLD-IAM-001/003 (MFA, CA, Identity Protection); CTR-IAM-001/003/008; ca-policies-asbuilt-SANITISED.json | Pass | 8 Medium | CA-002 (awareness); enforce CA06/07 |
| R-02 Admin spoofing via token theft or weak MFA | 15 High | A.8.2, A.8.5, A.5.17 | BLD-IAM-002 (PIM), BLD-IAM-001 (CA03 phishing-resistant); CTR-IAM-003/007 | Pass | 5 Medium | None material |
| R-03 Business email compromise targeting finance | 12 High | A.5.14, A.8.5, A.6.3, A.5.24 | MFA and anti-phishing (Defender for Office); IR-PLAN-001; CTR-IAM-001 | Partial | 8 Medium | CA-002 (awareness) |
| R-04 MSP account compromise abuses privileged access | 10 Medium | A.5.19 to A.5.22, A.8.2 | GOV-RTP-001 §3.8; supplier assets in GOV-AR-001 | - | 5 Medium | CA-005 (supplier assurance) |
| R-05 Tampering with customs data in transit to CDS | 10 Medium | A.8.24, A.5.14 | TLS in transit; platform encryption | Partial | 5 Medium | None material |
| R-06 Unauthorised change to CA or PIM configuration | 10 Medium | A.8.2, A.5.18, A.8.15, A.8.16 | BLD-IAM-002 (PIM approval); BLD-DET-002 AR-03; CTR-DET-002 | Pass | 5 Medium | None material |
| R-07 Malware on a warehouse workstation alters WMS data | 12 High | A.8.7, A.8.9, A.8.1 | BLD-CFG-002/003 (baseline, ASR), BLD-DET-001 (Defender); CTR-CFG-002, CTR-DET-002 | Partial | 8 Medium | CA-010 (ASR to Block) |
| R-08 Tampering with financial records enables invoice fraud | 10 Medium | A.8.3, A.8.15, A.5.3 | Access control and logging; GOV-POL-002/006 | Partial | 5 Medium | CA-011 (hardening and patch) |
| R-09 Shared-account activity cannot be attributed | 12 High | A.5.16, A.8.2 | Entra individual accounts; GOV-POL-002; CTR-IAM-006 | Partial | 6 Medium | None material (depot shared-account by policy) |
| R-10 Disabled or altered logging undermines the record | 8 Medium | A.8.15, A.8.16 | BLD-DET-002 AR-03/AR-06 (tamper detection); CTR-DET-002 | Pass | 4 Low | None material |
| R-11 Exfiltration of commercial data from M365 or SharePoint | 12 High | A.8.12, A.5.14, A.5.13 | GOV-POL-004; sharing capture ce_sharepoint_external_sharing.png | - | 8 Medium | CA-004 (sharing, labelling, DLP) |
| R-12 Exposure of payroll special-category data | 10 Medium | A.8.12, A.5.34, A.5.14 | GOV-POL-004; TT-ICO-001; ce_purview_compliance_e3_gated.png | Partial | 5 Medium | CA-004 (labelling, DLP) |
| R-13 Disclosure from a lost or stolen driver mobile | 9 Medium | A.6.7, A.8.1, A.5.14 | Conditional Access device constraints; GOV-POL-003 | Partial | 6 Medium | App protection (future) |
| R-14 Disclosure of CCTV and access-control personal data | 8 Medium | A.5.34, A.7.4 | GOV-POL-004; physical monitoring by policy | Partial | 4 Low | None material |
| R-15 Ransomware halts dispatch and fulfilment | 15 High | A.8.13, A.8.7, A.5.29, A.5.30 | BCP-DR-001; Defender EDR, ASR; BLD-DET-002 | Partial | 10 Medium | CA-003 (backup), CA-010 (ASR) |
| R-16 Transport Management System unavailability | 15 High | A.5.30, A.8.14, A.5.22 | BIA-001, BCP-DR-001 (manual fallback); supplier SLA | Partial | 10 Medium | CA-005 (supplier) |
| R-17 HMRC CDS interface unavailability | 8 Medium | A.5.30 | BCP-DR-001 customs manual fallback | Partial | 4 Low | None material |
| R-18 Privilege escalation on an unpatched host | 8 Medium | A.8.9, A.8.8, A.8.2 | BLD-CFG-001/002; CTR-CFG-001/002 | Partial | 4 Low | CA-011 (patch cadence) |
| R-19 Abuse of standing privileged access | 15 High | A.8.2 | BLD-IAM-002 (PIM just-in-time); CTR-IAM-007 | Pass | 5 Medium | None material |
| R-20 Token theft or illicit application consent | 12 High | A.8.5, A.5.17, A.5.15 | BLD-IAM-003 (Identity Protection, risk CA); CTR-IAM-008 | Partial | 8 Medium | Consent governance (future) |
| R-21 Legacy or basic authentication bypasses MFA | 12 High | A.8.5, A.5.15 | BLD-IAM-001 CA02; CTR-IAM-002; CA02_imap_logindisabled | Pass | 4 Low | None material |
| R-22 External oversharing or anonymous links expose data | 12 High | A.5.14, A.8.12 | GOV-POL-004; ce_sharepoint_external_sharing.png | - | 8 Medium | CA-004 (sharing), CA-008 (detection) |
| R-23 Inadequate or untested backup and recovery | 10 Medium | A.8.13, A.5.30 | BIA-001, BCP-DR-001 §10 | Partial | 5 Medium | CA-003 (scheduled, tested backup) |
| R-24 Failure to notify a qualifying breach within 72 hours | 8 Medium | A.5.24, A.6.8, A.5.34 | IR-PLAN-001 §9; TT-ICO-001; BR-001 | Partial | 4 Low | CA-009 (annual tabletop) |
| R-25 Unpatched technical vulnerabilities are exploited | 12 High | A.8.8, A.8.9 | CTR-CFG-001/002 (CIS findings remediated) | Partial | 8 Medium | CA-011 (patch and vuln cadence) |
| R-26 Insider misuse of legitimate access | 8 Medium | A.8.3, A.8.15, A.8.16, A.5.18 | Least privilege, logging, monitoring; CTR-DET-002 | Partial | 4 Low | None material |
| R-27 Unauthorised physical access at depots | 6 Medium | A.7.1, A.7.2, A.7.3 | Physical controls by organizational policy | Partial | 3 Low | None material (by policy) |
| R-28 Weak awareness sustains phishing success | 12 High | A.6.3 | GOV-POL-003 (requirement); programme not yet delivered | - | 8 Medium | CA-002 (awareness programme) |
| R-29 Conditional Access misconfiguration or lockout | 8 Medium | A.5.15, A.8.2, A.5.24 | BLD-IAM-001 (break-glass, report-only, What If); CTR-IAM-006 | Pass | 4 Low | CA-012 (CA04 accepted) |
| R-30 Third-party SaaS provider breach exposes data | 8 Medium | A.5.19 to A.5.23 | Cloud shared-responsibility; supplier assets GOV-AR-001 | Partial | 4 Low | CA-005 (supplier assurance) |

## 4. Coverage summary

Every one of the 30 risks traces to at least one Annex A control, an implementing artefact and a residual target, so there is no untreated risk in the register. Of the 30, the treating control carries a Pass verdict for 8 risks (the identity and logging core: R-02, R-06, R-10, R-19, R-21, R-29, and R-01, R-07 at the control level with residual actions), a Partial position for most of the remainder, and no discrete verdict yet for the five risks whose primary control is still planned (R-04, R-11, R-22, R-28, and the data and supplier cluster), each of which carries an open corrective action. The open actions are the same small set tracked in ASR-CAPA-001: awareness (CA-002), backup testing (CA-003), data sharing and leakage prevention (CA-004), supplier assurance (CA-005), detection and tuning (CA-007, CA-008), ASR promotion (CA-010) and patch cadence (CA-011).

This confirms the consistent message of the assurance layer: the identity, access, configuration, logging, monitoring and incident-response risks are treated and evidenced, and the residual exposure sits in the data-protection, resilience, supply-chain and human-factor risks, all of which have an owned corrective action with a due date.

## 5. Maintenance

This matrix is reviewed at each management review and whenever a risk is re-scored, a control is implemented, or a corrective action closes. As the open actions close, the affected rows gain a Pass verdict and move to their residual target, so the matrix tracks real progress. It holds no real tenant, subscription or object identifiers.
