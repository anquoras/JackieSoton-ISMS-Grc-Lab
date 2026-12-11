# Risk Register: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Risk Register: JackieSoton Logistics Ltd |
| Reference | GOV-RR-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Risk_Assessment_Methodology.md (GOV-RM-001), Asset_Register.md (GOV-AR-001), Threat_Model.md (GOV-TM-001), Risk_Treatment_Plan.md (GOV-RTP-001), ISMS_Scope_Statement.md (GOV-SC-001) |

## 1. Purpose

This register records the information security risks identified for JackieSoton Logistics Ltd, scores them using the risk assessment methodology (GOV-RM-001), and sets a target residual risk for each. It is the central output of the risk assessment required by Clause 6.1.2 of ISO/IEC 27001:2022 and the primary input to the risk treatment plan (GOV-RTP-001) and the Statement of Applicability. Each risk links to the STRIDE threat that gives rise to it (GOV-TM-001) and to the affected asset in the asset register (GOV-AR-001).

## 2. How to read this register

Each risk is scored twice. The inherent score is the risk before treatment, assuming only the baseline controls already present in the environment. The target residual score is the risk the organisation aims to reach once the planned treatment is in place. Both use the 5x5 likelihood (L) and impact (I) scales and the bands in GOV-RM-001: Low 1 to 4, Medium 5 to 10, High 11 to 16, Critical 17 to 25. Treatment options are Modify, Retain, Avoid and Share. The detailed control selection and Annex A mapping for each treatment is held in GOV-RTP-001.

Risks R-01 to R-20 derive directly from threats T-01 to T-20 in the threat model. Risks R-21 to R-30 cover further scenarios identified from the organisational context and the asset register that are not fully represented by a single STRIDE threat.

## 3. Risk register

| ID | Risk scenario | Links | Inherent (L x I = score, band) | Treatment | Owner | Target residual (L x I = score, band) |
| --- | --- | --- | --- | --- | --- | --- |
| R-01 | Credential phishing of hybrid staff or drivers leads to account takeover and unauthorised access to company data | T-01, AST-01/23/24 | 4 x 4 = 16 High | Modify | ISMS Project Lead | 2 x 4 = 8 Medium |
| R-02 | Spoofing of a privileged administrator account through token theft or weak MFA gives tenant-wide control | T-02, AST-06 | 3 x 5 = 15 High | Modify | ISMS Project Lead | 1 x 5 = 5 Medium |
| R-03 | Business email compromise and sender spoofing target the finance function and trigger fraudulent payment | T-03, AST-03/16/22 | 3 x 4 = 12 High | Modify | Finance Director | 2 x 4 = 8 Medium |
| R-04 | Compromise or impersonation of a managed service provider account abuses privileged access | T-04, AST-26/06 | 2 x 5 = 10 Medium | Modify and Share | ISMS Project Lead | 1 x 5 = 5 Medium |
| R-05 | Tampering with customs declaration data in transit to the CDS interface causes rejected or incorrect declarations | T-05, AST-17 | 2 x 5 = 10 Medium | Modify | Operations Director | 1 x 5 = 5 Medium |
| R-06 | Unauthorised change to Conditional Access or PIM configuration weakens access control across the tenant | T-06, AST-07 | 2 x 5 = 10 Medium | Modify | ISMS Project Lead | 1 x 5 = 5 Medium |
| R-07 | Malware on a shared warehouse workstation alters fulfilment data in the WMS | T-07, AST-12/20 | 3 x 4 = 12 High | Modify | Operations Director | 2 x 4 = 8 Medium |
| R-08 | Tampering with financial records in the accounting package enables invoice fraud | T-08, AST-22/16 | 2 x 5 = 10 Medium | Modify | Finance Director | 1 x 5 = 5 Medium |
| R-09 | Shared-account activity on warehouse and depot workstations cannot be attributed to an individual | T-09, AST-12/25 | 4 x 3 = 12 High | Modify | Operations Director | 2 x 3 = 6 Medium |
| R-10 | Disabled or altered logging undermines the integrity of the audit and incident record | T-10, AST-04 | 2 x 4 = 8 Medium | Modify | ISMS Project Lead | 1 x 4 = 4 Low |
| R-11 | Exfiltration of customer and commercial data from Microsoft 365 or SharePoint | T-11, AST-13/03 | 3 x 4 = 12 High | Modify | Commercial Director | 2 x 4 = 8 Medium |
| R-12 | Exposure of employee and payroll special-category data | T-12, AST-15 | 2 x 5 = 10 Medium | Modify | HR Manager | 1 x 5 = 5 Medium |
| R-13 | Disclosure of data from a lost or stolen driver mobile device | T-13, AST-10/14 | 3 x 3 = 9 Medium | Modify | Operations Director | 2 x 3 = 6 Medium |
| R-14 | Disclosure of CCTV and access-control personal data | T-14, AST-18 | 2 x 4 = 8 Medium | Modify | Operations Director | 1 x 4 = 4 Low |
| R-15 | Ransomware encrypts endpoints and synced files, halting dispatch and fulfilment | T-15, AST-08/12/03 | 3 x 5 = 15 High | Modify and Share | ISMS Project Lead | 2 x 5 = 10 Medium |
| R-16 | Unavailability of the Transport Management System halts delivery coordination | T-16, AST-19 | 3 x 5 = 15 High | Modify and Share | Operations Director | 2 x 5 = 10 Medium |
| R-17 | Unavailability of the HMRC CDS interface delays customs clearance and incurs demurrage | T-17, AST-28/17 | 2 x 4 = 8 Medium | Modify | Operations Director | 1 x 4 = 4 Low |
| R-18 | Privilege escalation on an unpatched server or client from standard user to administrator | T-18, AST-08/09 | 2 x 4 = 8 Medium | Modify | ISMS Project Lead | 1 x 4 = 4 Low |
| R-19 | Abuse of standing privileged access, without just-in-time controls, to gain tenant control | T-19, AST-06/07 | 3 x 5 = 15 High | Modify | ISMS Project Lead | 1 x 5 = 5 Medium |
| R-20 | Token theft or illicit application consent grants persistent delegated access | T-20, AST-01/03 | 3 x 4 = 12 High | Modify | ISMS Project Lead | 2 x 4 = 8 Medium |
| R-21 | Legacy or basic authentication protocols bypass MFA and Conditional Access | AST-01 | 3 x 4 = 12 High | Modify | ISMS Project Lead | 1 x 4 = 4 Low |
| R-22 | External oversharing or anonymous links in SharePoint and OneDrive expose company data | AST-13/03 | 3 x 4 = 12 High | Modify | Commercial Director | 2 x 4 = 8 Medium |
| R-23 | Inadequate or untested backup and recovery prolongs data loss after an incident | AST-03/19/20 | 2 x 5 = 10 Medium | Modify | ISMS Project Lead | 1 x 5 = 5 Medium |
| R-24 | Failure to detect, assess and notify a qualifying personal data breach to the ICO within 72 hours | AST-15/13 | 2 x 4 = 8 Medium | Modify | HR Manager | 1 x 4 = 4 Low |
| R-25 | Unpatched technical vulnerabilities across endpoints and SaaS are exploited | AST-08/09/19 | 3 x 4 = 12 High | Modify | ISMS Project Lead | 2 x 4 = 8 Medium |
| R-26 | Insider misuse of legitimate access to customer or financial data | AST-13/16 | 2 x 4 = 8 Medium | Modify | Commercial Director | 1 x 4 = 4 Low |
| R-27 | Unauthorised physical access at the warehouse or depots to workstations or monitoring equipment | AST-12/18 | 2 x 3 = 6 Medium | Modify | Operations Director | 1 x 3 = 3 Low |
| R-28 | Weak security awareness leads to repeated success of phishing and social engineering | AST-23/24 | 3 x 4 = 12 High | Modify | HR Manager | 2 x 4 = 8 Medium |
| R-29 | Misconfiguration of Conditional Access leaves an access gap or an unintended lockout | AST-07 | 2 x 4 = 8 Medium | Modify | ISMS Project Lead | 1 x 4 = 4 Low |
| R-30 | A third-party SaaS provider breach exposes company data held in the TMS, WMS, telematics or accounting system | AST-19/20/21/22 | 2 x 4 = 8 Medium | Modify and Share | ISMS Project Lead | 1 x 4 = 4 Low |

## 4. Summary of the risk profile

The register holds 30 risks. Before treatment, 14 are High and 16 are Medium, with no Critical risk and no risk accepted at its inherent level. The High risks cluster on identity and privilege (R-01, R-02, R-19, R-20, R-21), on the availability of core logistics (R-15, R-16), on data exposure (R-11, R-22), and on the human factor (R-28), which matches the exposure predicted by the organisational context (GOV-OC-001) and the threat model (GOV-TM-001).

After the planned treatment in GOV-RTP-001, every risk targets a residual band of Medium or Low, consistent with the low risk appetite in GOV-RM-001 §7. No residual risk remains High or Critical. The residual Medium risks (R-15 and R-16 on logistics availability, and the identity and data-exposure risks held at 8) are retained with monitoring, because reducing them further depends on third-party availability or on controls whose cost is not proportionate to the further reduction, and each is reviewed at management review.

## 5. Maintenance

The register is reviewed at each management review, at least quarterly in the first year and at least annually thereafter, and additionally on significant change or after any security incident. New risks are added with the same scoring approach, treated risks are re-scored once controls are confirmed operating through the Layer B control-test records, and any change in asset value or threat is reflected here and in the linked documents so that the three registers remain consistent.
