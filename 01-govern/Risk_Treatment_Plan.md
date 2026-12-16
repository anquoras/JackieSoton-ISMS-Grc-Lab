# Risk Treatment Plan: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Risk Treatment Plan: JackieSoton Logistics Ltd |
| Reference | GOV-RTP-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Risk_Register.md (GOV-RR-001), Risk_Assessment_Methodology.md (GOV-RM-001), Asset_Register.md (GOV-AR-001), Threat_Model.md (GOV-TM-001), Statement of Applicability (ASR-SOA-001) |

## 1. Purpose

This plan sets out how JackieSoton Logistics Ltd will treat the risks recorded in the risk register (GOV-RR-001). It satisfies Clause 6.1.3 of ISO/IEC 27001:2022, which requires the organisation to select risk treatment options, determine the controls necessary to implement them, and produce a plan for applying those controls. Each treatment names the selected controls, maps them to Annex A of ISO/IEC 27001:2022, assigns an owner and a target date, and states the target residual risk. The Annex A references here are the basis for the Statement of Applicability, and each implemented control is evidenced by a control-test record in Layer B.

## 2. Treatment approach

Treatment options are those defined in GOV-RM-001 §8: Modify (apply or strengthen controls), Retain (accept within appetite), Avoid (remove the activity), and Share (transfer through insurance or contract). The dominant option for this environment is Modify, because the organisation's exposure is concentrated in identity, endpoint and data controls that it can implement directly in the Microsoft platform. Share is used alongside Modify where a residual dependency on a third party or on availability remains, chiefly cyber insurance and SaaS service agreements. No risk is treated by Avoid, since none of the underlying activities can be withdrawn without ending a core business function.

Controls are selected and sequenced to bring every High risk to a residual band of Medium or Low and to hold Medium risks at or below appetite. Where a residual Medium risk remains after proportionate treatment, it is retained with monitoring and reviewed at each management review, consistent with the acceptance authorities in GOV-RM-001 §7.

## 3. Treatment actions by control theme

The treatments are grouped into eight control themes. Each table lists the risks treated, the controls selected, the Annex A references, the owner, the target date and the target residual band. Target dates are indicative and align with the Layer B build sequence.

### 3.1 Identity and access management

Strengthens authentication and privileged access, which carry the highest inherent exposure.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-01, R-02, R-20 | Phishing-resistant MFA for all users, Conditional Access by device and location, sign-in risk policies in Identity Protection, token protection and app consent governance | A.5.15, A.5.16, A.5.17, A.8.5, A.8.16 | ISMS Project Lead | 2027-01-31 | Medium |
| R-06, R-19 | Privileged Identity Management with just-in-time activation and approval, removal of standing admin rights, change control and alerting on policy changes | A.5.15, A.5.18, A.8.2, A.8.16 | ISMS Project Lead | 2027-01-31 | Medium |
| R-21 | Block legacy and basic authentication protocols at the tenant | A.5.17, A.8.5, A.8.20 | ISMS Project Lead | 2027-01-31 | Low |
| R-29 | Conditional Access change control, report-only testing before enforcement, periodic access review | A.5.15, A.5.18, A.8.9 | ISMS Project Lead | 2027-01-31 | Low |

### 3.2 Endpoint protection, malware and vulnerabilities

Hardens the endpoints and reduces the malware and exploitation surface. Defender agents are already deployed on SRV01 and CLIENT01, so the malware controls are in progress.

| Risks | Selected controls | Annex A | Owner | Target date | Status | Target residual |
| --- | --- | --- | --- | --- | --- | --- |
| R-07, R-15 | Microsoft Defender for Endpoint, attack surface reduction, controlled folder access, device management through Intune | A.8.7, A.8.1 | ISMS Project Lead | 2027-02-15 | Implemented (Audit) | Medium |
| R-18, R-25 | Technical vulnerability management, patch baselines, CIS endpoint hardening with before and after CIS-CAT evidence, secure configuration management | A.8.8, A.8.9 | ISMS Project Lead | 2027-02-15 | Implemented | Low to Medium |

The R-07 and R-15 attack surface reduction and controlled folder access line is implemented on CLIENT01 under BLD-CFG-003 (dedicated Intune Endpoint security ASR policy, deployed 2026-12-13, verified on the device with evidence in CTR-CFG-002). The rules are in Audit across the Day 12 observation window and the higher-value rules are promoted to Block afterwards, at which point the status becomes Implemented (Block) and the residual is re-scored. The R-18 and R-25 secure configuration line is implemented through the SRV01 and CLIENT01 baselines (BLD-CFG-001 Pass, BLD-CFG-002 CTR-CFG-002 Pass), using Microsoft Policy Analyzer against the Microsoft Security Baseline in place of CIS-CAT (the reason is recorded in BLD-CFG-001 §2).

### 3.3 Logging, monitoring and detection

Protects the integrity of the audit record and provides detection.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-10 | Centralised logging to Microsoft Sentinel, restricted log access, analytics rules that alert on logging tamper or disablement | A.8.15, A.8.16 | ISMS Project Lead | 2027-02-28 | Low |
| R-09 | Named individual accounts in place of shared sign-in where feasible, MFA on shared-use devices, enhanced logging and attribution controls on remaining shared workstations | A.5.16, A.5.17, A.8.2, A.8.15 | Operations Director | 2027-02-28 | Medium |

### 3.4 Data protection and leakage prevention

Reduces the exposure of personal and commercial data.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-11, R-22 | Sensitivity labels and information classification, Data Loss Prevention policies, restriction of external and anonymous sharing in SharePoint and OneDrive | A.5.12, A.5.13, A.8.12 | Commercial Director | 2027-02-28 | Low to Medium |
| R-12, R-26 | Least-privilege access to HR and finance data, DLP on special-category data, monitoring of access to sensitive repositories, privacy controls for PII | A.5.18, A.8.12, A.5.34 | HR Manager | 2027-02-28 | Low to Medium |
| R-13 | Intune mobile device management, device encryption, conditional access for mobile, remote wipe for lost or stolen devices | A.8.1, A.6.7 | Operations Director | 2027-02-15 | Medium |
| R-14 | Access control and retention policy for CCTV and access-control data, privacy notice and lawful-basis review | A.7.4, A.5.34 | Operations Director | 2027-03-15 | Low |

### 3.5 Email and payment integrity

Addresses business email compromise and financial-record tampering.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-03 | SPF, DKIM and DMARC enforcement, Defender for Office anti-phishing, out-of-band verification of payment and bank-detail changes, user awareness | A.5.14, A.8.20, A.6.3 | Finance Director | 2027-02-28 | Medium |
| R-08 | Segregation of duties in the accounting process, approval workflows, logging and review of financial-record changes | A.5.3, A.8.15, A.8.16 | Finance Director | 2027-02-28 | Medium |

### 3.6 Customs data integrity and availability

Protects the customs declaration flow to HMRC CDS.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-05 | Encryption in transit, validation of declaration data, integrity checks and secure handling of CDS credentials | A.8.24, A.5.14 | Operations Director | 2027-03-15 | Medium |
| R-17 | Monitoring of the CDS interface, documented manual fallback process, ICT readiness for business continuity | A.5.30, A.8.16 | Operations Director | 2027-03-15 | Low |

### 3.7 Backup, continuity and incident response

Provides recovery and limits the consequence of availability and breach events.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-15, R-23 | Information backup with immutable or isolated copies, tested restore, redundancy of processing where justified | A.8.13, A.8.14, A.5.29 | ISMS Project Lead | 2027-03-15 | Medium |
| R-16 | SaaS service level and availability monitoring, business continuity plan for TMS loss, cyber insurance | A.5.22, A.5.29, A.5.30 | Operations Director | 2027-03-15 | Medium |
| R-24 | Incident response plan, breach assessment and decision process, ICO 72-hour notification procedure, staff reporting training | A.5.24, A.5.25, A.5.26, A.5.31, A.5.34 | HR Manager | 2027-03-15 | Low |

### 3.8 People, physical and supplier controls

Covers awareness, physical access and third-party dependency.

| Risks | Selected controls | Annex A | Owner | Target date | Target residual |
| --- | --- | --- | --- | --- | --- |
| R-28 | Security awareness programme, phishing simulations, event reporting channel, role-specific guidance for drivers and warehouse staff | A.6.3, A.6.8 | HR Manager | 2027-03-31 | Medium |
| R-27 | Physical security perimeters and entry controls at the warehouse and depots, securing of workstations and monitoring equipment | A.7.1, A.7.2, A.7.3, A.7.4 | Operations Director | 2027-03-31 | Low |
| R-04, R-30 | Supplier assurance, security clauses in agreements, dedicated and monitored MSP privileged accounts, cloud and supply-chain security requirements, data minimisation with SaaS providers | A.5.19, A.5.20, A.5.21, A.5.22, A.5.23 | ISMS Project Lead | 2027-03-31 | Low to Medium |

## 4. Summary of the treatment

The plan treats all 30 risks. After implementation, every High risk is reduced to Medium or Low, and no residual risk remains High or Critical, which meets the low risk appetite in GOV-RM-001 §7. The treatment draws on approximately 35 Annex A controls spanning organisational, people, physical and technological themes, which demonstrates broad coverage of the control set for the Statement of Applicability. The residual Medium risks that remain, principally the availability of core logistics systems (R-15, R-16) and the identity, data-exposure and awareness risks held at a residual score of 8, are retained with monitoring because further reduction depends on third-party availability or is not cost-proportionate, and each is reviewed at management review.

## 5. Approval and maintenance

The residual risks are presented for acceptance at the authority levels in GOV-RM-001 §7: Medium residual risks by the relevant risk owner and the ISMS Project Lead, and any residual risk endorsed at management review. The plan is reviewed at each management review and updated as treatments are completed and verified through the Layer B control-test records, at which point the register (GOV-RR-001) is re-scored to confirm that the achieved residual risk matches the target set here.
