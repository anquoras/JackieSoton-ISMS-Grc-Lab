# Threat Model and Data-Flow Diagram: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Threat Model and Data-Flow Diagram: JackieSoton Logistics Ltd |
| Reference | GOV-TM-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | ISMS_Scope_Statement.md (GOV-SC-001), Asset_Register.md (GOV-AR-001), Risk_Assessment_Methodology.md (GOV-RM-001), Organisational_Context.md (GOV-OC-001), Risk Register (GOV-RR-001) |

## 1. Purpose

This document models how information flows through the in-scope environment and identifies the threats to it using the STRIDE methodology. It produces the threat input to the risk register (GOV-RR-001) by naming concrete threats against the valued assets in the asset register (GOV-AR-001), each located against a trust boundary in the data-flow diagram. It supports the risk identification step of the risk assessment process (GOV-RM-001 §3) and informs control selection in the Statement of Applicability.

## 2. Scope and method

The model covers the assets and interfaces within the ISMS scope (GOV-SC-001). It uses a data-flow diagram to show external entities, processes, data stores, data flows and the trust boundaries they cross, because threats concentrate where data crosses a boundary. STRIDE is then applied to the diagram elements, categorising threats as Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service and Elevation of Privilege. Each threat is mapped to the affected asset and flow, located at a trust boundary, and given an inherent likelihood and impact using the 5x5 scales in GOV-RM-001, before any treatment. Treatment and residual scoring are completed in the risk register.

## 3. Data-flow diagram

The diagram shows the principal data flows between external entities, the Microsoft cloud, the third-party line-of-business systems, the corporate sites, the government customs interface and the managed service provider. Dashed grouping boxes represent trust boundaries.

![Data-flow diagram with trust boundaries for JackieSoton Logistics Ltd](../images/Threat_Model_DFD_ver1.png)

The editable source of this diagram is held in [Threat_Model_DFD_ver1.drawio](Threat_Model_DFD_ver1.drawio), which opens in diagrams.net or the draw.io editor.

## 4. Trust boundaries

| Ref | Trust boundary | Description |
| --- | --- | --- |
| TB-01 | Untrusted zone (Internet) | Where external actors, customers, mobile drivers and home-working staff originate, before authentication |
| TB-02 | Microsoft cloud | Entra ID, Microsoft 365, Azure and the security tooling; the primary control plane |
| TB-03 | Third-party SaaS | The transport, warehouse, telematics and accounting systems processing company data outside the Microsoft tenant |
| TB-04 | Corporate sites | Head office, warehouse and depots, including shared workstations and physical monitoring |
| TB-05 | Government interface | The HMRC Customs Declaration Service exchange |
| TB-06 | Managed service provider | External privileged administration of the company's systems |

## 5. Diagram elements

External entities: threat actor, customers, HGV drivers, hybrid office staff. Processes: Entra authentication and policy, Microsoft 365 services, the four SaaS applications, Sentinel and Defender monitoring, MSP privileged administration, the HMRC CDS exchange. Data stores: Entra directory, Microsoft 365 data, Azure (SRV01 and CLIENT01), the Sentinel workspace, the SaaS data stores, and the CCTV and access-control logs. Data flows are listed as DF-01 to DF-19 on the diagram, with the authentication, SaaS access, customs and logging flows being the highest-value crossings.

## 6. STRIDE threat analysis

Each threat is scored for inherent likelihood (L) and impact (I) using GOV-RM-001, with the inherent score and band shown. These are pre-treatment values; the risk register (GOV-RR-001) records the selected controls and the residual score.

### 6.1 Spoofing

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-01 | Credential phishing of hybrid staff or drivers leading to account takeover | AST-01, AST-23, AST-24 | DF-11, DF-02/03 at TB-01 to TB-02 | 4 | 4 | 16 | High |
| T-02 | Spoofing of a privileged administrator account through token theft or weak MFA | AST-06 | DF-12 at TB-01 to TB-02 | 3 | 5 | 15 | High |
| T-03 | Business email compromise and sender spoofing targeting the finance function | AST-03, AST-16, AST-22 | DF-01/09 at TB-01 to TB-02 | 3 | 4 | 12 | High |
| T-04 | Impersonation or compromise of a managed service provider account | AST-26, AST-06 | DF-17/18 at TB-06 to TB-02 | 2 | 5 | 10 | Medium |

### 6.2 Tampering

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-05 | Tampering with customs declaration data in transit to or at the CDS interface | AST-17 | DF-13 at TB-02 to TB-05 | 2 | 5 | 10 | Medium |
| T-06 | Unauthorised change to Conditional Access or PIM configuration weakening access control | AST-07 | DF-17 at TB-06 to TB-02 | 2 | 5 | 10 | Medium |
| T-07 | Malware on a shared warehouse workstation altering fulfilment data | AST-12, AST-20 | DF-08 at TB-04 to TB-03 | 3 | 4 | 12 | High |
| T-08 | Tampering with financial records in the accounting package to enable invoice fraud | AST-22, AST-16 | DF-10 within TB-03 | 2 | 5 | 10 | Medium |

### 6.3 Repudiation

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-09 | Shared-account activity on warehouse and depot workstations cannot be attributed to an individual | AST-12, AST-25 | DF-04/08 at TB-04 | 4 | 3 | 12 | High |
| T-10 | Disabled or altered logging undermines the integrity of the audit and incident record | AST-04 | DF-14/15/16 within TB-02 | 2 | 4 | 8 | Medium |

### 6.4 Information disclosure

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-11 | Exfiltration of customer and commercial data from Microsoft 365 or SharePoint | AST-13, AST-03 | DF-09 within TB-02 | 3 | 4 | 12 | High |
| T-12 | Exposure of employee and payroll special-category data | AST-15 | DF-09 within TB-02 | 2 | 5 | 10 | Medium |
| T-13 | Disclosure of data from a lost or stolen driver mobile device | AST-10, AST-14 | DF-07 at TB-01 | 3 | 3 | 9 | Medium |
| T-14 | Disclosure of CCTV and access-control personal data | AST-18 | DF-19 within TB-04 | 2 | 4 | 8 | Medium |

### 6.5 Denial of service

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-15 | Ransomware encrypting endpoints and synced files, halting dispatch and fulfilment | AST-08, AST-12, AST-03 | DF-04/08 at TB-04 to TB-02 | 3 | 5 | 15 | High |
| T-16 | Unavailability of the Transport Management System halting delivery coordination | AST-19 | DF-07 within TB-03 | 3 | 5 | 15 | High |
| T-17 | Unavailability of the HMRC CDS interface delaying customs clearance and incurring demurrage | AST-28, AST-17 | DF-13 at TB-05 | 2 | 4 | 8 | Medium |

### 6.6 Elevation of privilege

| ID | Threat | Asset(s) | Flow / boundary | L | I | Score | Band |
| --- | --- | --- | --- | --- | --- | --- | --- |
| T-18 | Privilege escalation on an unpatched server or client from standard user to administrator | AST-08, AST-09 | within TB-02 | 2 | 4 | 8 | Medium |
| T-19 | Abuse of standing privileged access, in the absence of just-in-time controls, to gain tenant control | AST-06, AST-07 | DF-17 within TB-02 | 3 | 5 | 15 | High |
| T-20 | Token theft or illicit application consent granting persistent delegated access | AST-01, AST-03 | DF-05/06 within TB-02 | 3 | 4 | 12 | High |

## 7. Summary and handoff

The model identifies 20 threats across all six STRIDE categories, exceeding the minimum of fifteen. Nine are inherently High (T-01, T-02, T-03, T-07, T-09, T-11, T-15, T-16, T-19) and T-20, and the remainder are Medium. The highest inherent exposure concentrates at the Microsoft cloud boundary, on identity and privilege (T-01, T-02, T-19, T-20), on the availability of core logistics systems (T-15, T-16), and on shared-workstation attribution (T-09), which is consistent with the cloud-first, identity-centric context in GOV-OC-001 and the critical valuations in GOV-AR-001.

Each threat is carried into the risk register (GOV-RR-001), where existing and planned controls are selected, mapped to Annex A of ISO/IEC 27001:2022, and the residual likelihood, impact and score are recorded against the risk appetite in GOV-RM-001 §7.

## 8. Maintenance

The threat model and the data-flow diagram are reviewed at each management review and updated on significant change to the architecture, the data flows or the threat landscape. Changes are cascaded to the risk register so that the two remain consistent.
