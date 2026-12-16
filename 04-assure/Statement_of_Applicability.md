# Statement of Applicability: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. Applicability and status reflect the controls actually built and evidenced in the Layer A, B and C artefacts cited. This is a mock Statement of Applicability for a portfolio and is not a certification record.

## Document control

| Field | Value |
| --- | --- |
| Document title | Statement of Applicability: JackieSoton Logistics Ltd |
| Reference | ASR-SOA-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director (simulated) |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Standard | ISO/IEC 27001:2022, Annex A (93 controls) |
| Related documents | ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), the policy suite (GOV-POL-001 to 008), the Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET), Incident_Response_Plan.md (IR-PLAN-001), Business_Impact_Analysis.md (BIA-001), BCP_DR_Plan.md (BCP-DR-001), ICO_Breach_Tabletop.md (TT-ICO-001), NIST_CSF_2.0_Profile.md (ASR-CSF-001), UK_NIS_CAF_Mapping.md (ASR-CAF-001), Cyber_Essentials_v3.3_Self_Assessment.md (ASR-CE-001) |

## 1. Purpose

This Statement of Applicability records, for each of the 93 controls in Annex A of ISO/IEC 27001:2022, whether the control is applicable to JackieSoton Logistics Ltd, the justification for that decision, the implementation status, and the implementing control with its evidence. It is the central control document of the ISMS: it ties the risk treatment plan (GOV-RTP-001) to the controls, and it is the reference against which the mock internal audit tests. Where a control is not yet fully implemented, the status and the corrective-action register (Day 21) carry the gap honestly rather than overstating the position.

## 2. How applicability and status are decided

Applicability reflects whether a control is relevant to the organisation as a fictional UK road-haulage and warehousing operator, not whether the lab happened to build it. A control is marked Not applicable only where it has no bearing on the business, with the justification recorded. The great majority of controls are therefore applicable; the status column then states honestly how far each is implemented.

Several controls are inherited from Microsoft under the shared-responsibility model for the cloud services in use (Microsoft 365, Entra ID, Azure). Where that is the basis, it is stated, and control A.5.23 (information security for use of cloud services) is the anchor for that reasoning.

### 2.1 Status scale

| Status | Meaning |
| --- | --- |
| Implemented | The control is in place and operating, with evidence |
| Partially implemented | Some elements are in place, inherited, or defined by policy, but the control is not fully operating or not evidenced end to end |
| Planned | The control is applicable but not yet in place; it is in the risk treatment plan or the corrective-action register |
| Not applicable | The control does not apply to the organisation, with justification |

### 2.2 Summary

| Theme | Controls | Applicable | Implemented | Partially | Planned | Not applicable |
| --- | --- | --- | --- | --- | --- | --- |
| A.5 Organizational | 37 | 37 | 16 | 16 | 5 | 0 |
| A.6 People | 8 | 8 | 2 | 4 | 2 | 0 |
| A.7 Physical | 14 | 14 | 0 | 14 | 0 | 0 |
| A.8 Technological | 34 | 27 | 10 | 16 | 1 | 7 |
| Total | 93 | 86 | 28 | 50 | 8 | 7 |

The profile matches the other three assurance views: a strong implemented core in identity, access, logging, monitoring, configuration and incident response; a large partially-implemented band of controls that are defined by policy, inherited from Microsoft, or operating but not yet evidenced on a cadence; a small planned set (supplier assurance, awareness, data loss prevention, independent review); and seven not-applicable controls, all in the development-lifecycle cluster, because the organisation consumes software as a service and neither develops nor outsources software.

## 3. A.5 Organizational controls

| Ref | Title | Applicable | Status | Justification, implementing control and evidence |
| --- | --- | --- | --- | --- |
| A.5.1 | Policies for information security | Yes | Implemented | Full policy suite approved by the Managing Director (GOV-POL-001 apex plus GOV-POL-002 to 008) |
| A.5.2 | Information security roles and responsibilities | Yes | Implemented | Roles defined in the policy suite and IR-PLAN-001 §3; asset owners in GOV-AR-001 |
| A.5.3 | Segregation of duties | Yes | Partially | PIM separates privileged activation from standing access; a single-person function limits full segregation (recorded in GOV-POL-002 and ASR-CSF-001 GV.RR) |
| A.5.4 | Management responsibilities | Yes | Partially | Director approval of policies and the business case (GOV-BC-001); the management-review cycle is defined but not yet operating |
| A.5.5 | Contact with authorities | Yes | Partially | ICO notification path defined in IR-PLAN-001 §9 and TT-ICO-001; a formal authority-contact register is not yet maintained |
| A.5.6 | Contact with special interest groups | Yes | Partially | NCSC guidance consumed in this work; no formal membership or threat-sharing arrangement yet |
| A.5.7 | Threat intelligence | Yes | Partially | Microsoft Defender and Identity Protection provide threat intelligence signals; no documented threat-intelligence process |
| A.5.8 | Information security in project management | Yes | Partially | This ISMS build applied security by design; no standing project-management security gate yet |
| A.5.9 | Inventory of information and other associated assets | Yes | Implemented | GOV-AR-001 register of 28 valued assets with owners and classification |
| A.5.10 | Acceptable use of information and other associated assets | Yes | Implemented | GOV-POL-003 Acceptable Use Policy |
| A.5.11 | Return of assets | Yes | Partially | Leaver process in GOV-POL-002 and GOV-POL-003; no physical device fleet in the lab scope |
| A.5.12 | Classification of information | Yes | Implemented | Four-level scheme in GOV-POL-004; data criticality in GOV-CP-001 and GOV-AR-001 |
| A.5.13 | Labelling of information | Yes | Partially | Scheme defined in GOV-POL-004; sensitivity labels not yet applied to live data (links to A.8.12) |
| A.5.14 | Information transfer | Yes | Partially | TLS in transit; external and anonymous sharing not yet restricted (R-22; TT-ICO-001; evidence ce_sharepoint_external_sharing.png) |
| A.5.15 | Access control | Yes | Implemented | GOV-POL-002; Conditional Access BLD-IAM-001, CTR-IAM-001 to 005 Pass |
| A.5.16 | Identity management | Yes | Implemented | Entra ID as single identity plane; CTR-IAM-006 unique accounts, break-glass controlled |
| A.5.17 | Authentication information | Yes | Implemented | MFA and phishing-resistant passkeys for admins; password policy; CTR-IAM-001 to 003 |
| A.5.18 | Access rights | Yes | Implemented | PIM just-in-time with approval and expiry (BLD-IAM-002, CTR-IAM-007); access-review requirement in GOV-POL-002 |
| A.5.19 | Information security in supplier relationships | Yes | Planned | Supplier dependencies in GOV-AR-001; supplier assurance planned (R-04, R-30; GOV-RTP-001 §3.8) |
| A.5.20 | Addressing information security within supplier agreements | Yes | Planned | Security clauses in supplier agreements planned (R-04) |
| A.5.21 | Managing information security in the ICT supply chain | Yes | Planned | ICT supply-chain assurance planned; MSP and SaaS dependencies identified |
| A.5.22 | Monitoring, review and change management of supplier services | Yes | Planned | Supplier-service monitoring and MSP account oversight planned (R-30) |
| A.5.23 | Information security for use of cloud services | Yes | Implemented | Entra, M365 and Azure hardening; shared-responsibility model documented in ASR-CE-001 §2 and BLD runbooks |
| A.5.24 | Information security incident management planning and preparation | Yes | Implemented | IR-PLAN-001 aligned to NIST SP 800-61 and ISO/IEC 27035; GOV-POL-007 |
| A.5.25 | Assessment and decision on information security events | Yes | Implemented | Sentinel triage and severity matrix; demonstrated in IR-001 |
| A.5.26 | Response to information security incidents | Yes | Implemented | IR-001 worked incident; JSL-Notify-Enrich playbook (BLD-DET-002) |
| A.5.27 | Learning from information security incidents | Yes | Partially | Lessons captured in IR-001 and TT-ICO-001; corrective-action register not yet operating (Day 21) |
| A.5.28 | Collection of evidence | Yes | Implemented | IR-PLAN-001 §10 evidence handling; sanitised evidence set under images/ and evidence/ |
| A.5.29 | Information security during disruption | Yes | Implemented | BCP-DR-001 continuity and disaster-recovery procedures |
| A.5.30 | ICT readiness for business continuity | Yes | Partially | BIA-001 objectives and BCP-DR-001; no scheduled, tested recovery regime yet (R-23) |
| A.5.31 | Legal, statutory, regulatory and contractual requirements | Yes | Partially | UK GDPR, DPA 2018 identified (TT-ICO-001, GOV-IP-001); a full legal register is partial |
| A.5.32 | Intellectual property rights | Yes | Partially | Licensing and IP expectations in GOV-POL-003; no lab technical evidence |
| A.5.33 | Protection of records | Yes | Partially | M365 and Sentinel retention; records-retention schedule not fully formalised |
| A.5.34 | Privacy and protection of PII | Yes | Partially | UK GDPR position and breach handling (TT-ICO-001, BR-001); DLP and labelling not yet in place (R-11, R-12) |
| A.5.35 | Independent review of information security | Yes | Planned | The mock internal audit (Day 20) is the first review; an independent review is planned |
| A.5.36 | Compliance with policies, rules and standards for information security | Yes | Partially | Control-test records evidence compliance; continuous compliance monitoring is forming |
| A.5.37 | Documented operating procedures | Yes | Implemented | The Layer B build runbooks and IR-PLAN-001 serve as documented procedures (referenced from each policy §5) |

## 4. A.6 People controls

| Ref | Title | Applicable | Status | Justification, implementing control and evidence |
| --- | --- | --- | --- | --- |
| A.6.1 | Screening | Yes | Partially | Pre-employment screening is an HR policy requirement (GOV-POL-003 context); no lab technical evidence |
| A.6.2 | Terms and conditions of employment | Yes | Partially | Security responsibilities referenced in employment terms via GOV-POL-003; organisational, no lab evidence |
| A.6.3 | Information security awareness, education and training | Yes | Planned | Awareness programme and phishing simulations planned (R-28; GOV-POL-003) |
| A.6.4 | Disciplinary process | Yes | Partially | Disciplinary route stated in GOV-POL-003; organisational, no lab evidence |
| A.6.5 | Responsibilities after termination or change of employment | Yes | Partially | Leaver and mover handling in GOV-POL-002 and GOV-POL-003 |
| A.6.6 | Confidentiality or non-disclosure agreements | Yes | Planned | NDA requirement to be formalised for staff and suppliers |
| A.6.7 | Remote working | Yes | Implemented | Conditional Access device compliance (CTR-IAM-005), IP-restricted administration, GOV-POL-003 |
| A.6.8 | Information security event reporting | Yes | Implemented | Reporting routes in IR-PLAN-001 and GOV-POL-007; event handling demonstrated in IR-001 |

## 5. A.7 Physical controls

For the cloud-hosted assets in scope, physical and environmental security of the data centres is provided by Microsoft under the shared-responsibility model (anchored by A.5.23). For the fictional company's own depots, warehouses and offices, these controls are addressed at the organizational and policy level; the lab produced no physical technical evidence, so each is recorded as Partially implemented with that basis stated.

| Ref | Title | Applicable | Status | Justification, implementing control and evidence |
| --- | --- | --- | --- | --- |
| A.7.1 | Physical security perimeters | Yes | Partially | Microsoft data-centre perimeters for cloud assets (inherited); depot and office perimeters by organizational policy; no lab evidence |
| A.7.2 | Physical entry | Yes | Partially | Inherited for cloud; site entry controls by policy for physical premises |
| A.7.3 | Securing offices, rooms and facilities | Yes | Partially | Organizational policy for premises; inherited for cloud |
| A.7.4 | Physical security monitoring | Yes | Partially | Inherited for cloud data centres; CCTV and monitoring at depots by policy |
| A.7.5 | Protecting against physical and environmental threats | Yes | Partially | Inherited for cloud; environmental protection at sites by policy |
| A.7.6 | Working in secure areas | Yes | Partially | Organizational policy; limited relevance to the cloud lab scope |
| A.7.7 | Clear desk and clear screen | Yes | Partially | Automatic screen lock enforced by the endpoint baseline (BLD-CFG-002); clear-desk practice by policy |
| A.7.8 | Equipment siting and protection | Yes | Partially | Inherited for cloud hosts; on-site equipment siting by policy |
| A.7.9 | Security of assets off-premises | Yes | Partially | Conditional Access constrains off-premises access; physical off-site asset handling by policy |
| A.7.10 | Storage media | Yes | Partially | Azure-managed disk lifecycle; no removable media in the cloud scope; media handling by policy for sites |
| A.7.11 | Supporting utilities | Yes | Partially | Inherited for cloud data centres; utilities at depots by facilities arrangements |
| A.7.12 | Cabling security | Yes | Partially | Inherited for cloud; cabling at sites by facilities arrangements |
| A.7.13 | Equipment maintenance | Yes | Partially | Inherited for cloud; on-site equipment maintenance by policy |
| A.7.14 | Secure disposal or re-use of equipment | Yes | Partially | Azure OS-disk snapshot create-and-delete demonstrated (BLD-CFG-001/002); physical disposal by policy |

## 6. A.8 Technological controls

| Ref | Title | Applicable | Status | Justification, implementing control and evidence |
| --- | --- | --- | --- | --- |
| A.8.1 | User endpoint devices | Yes | Implemented | CLIENT01 Intune baseline and compliance (BLD-CFG-002, CTR-CFG-002 Pass); Defender on endpoints |
| A.8.2 | Privileged access rights | Yes | Implemented | PIM just-in-time with approval, MFA and expiry (BLD-IAM-002, CTR-IAM-007) |
| A.8.3 | Information access restriction | Yes | Implemented | Conditional Access and least-privilege role design; GOV-POL-002 |
| A.8.4 | Access to source code | No | Not applicable | The organisation does not develop or hold source code; it consumes software as a service |
| A.8.5 | Secure authentication | Yes | Implemented | MFA enforced, phishing-resistant passkeys for admins (CTR-IAM-001 to 003) |
| A.8.6 | Capacity management | Yes | Partially | Azure platform elasticity; Sentinel 1 GB daily cap set (BLD-DET-001); no formal capacity plan |
| A.8.7 | Protection against malware | Yes | Partially | Defender Antivirus and EDR active (BLD-CFG-003, BLD-DET-001); ASR rules in Audit, not yet Block (R-07, R-15) |
| A.8.8 | Management of technical vulnerabilities | Yes | Partially | CIS-CAT findings remediated and evidenced (CTR-CFG-001/002); no scheduled patch and scan cadence yet (CE-2) |
| A.8.9 | Configuration management | Yes | Implemented | CIS-aligned baselines with before/after evidence (BLD-CFG-001/002, CTR-CFG-001/002 Pass); GOV-POL-008 |
| A.8.10 | Information deletion | Yes | Partially | M365 retention and recycle bin; Azure disk deletion demonstrated; a formal deletion schedule is partial |
| A.8.11 | Data masking | Yes | Partially | Evidence sanitisation (identifier masking) demonstrated across the portfolio; business-data masking planned with DLP |
| A.8.12 | Data leakage prevention | Yes | Planned | No DLP configured; the current E3 state gates DLP behind a licence (evidence ce_purview_compliance_e3_gated.png); planned (R-11, R-12, R-22) |
| A.8.13 | Information backup | Yes | Partially | M365 and Sentinel native retention; no scheduled, tested VM and accounting backup meeting the BIA recovery points (R-23; GOV-POL-005) |
| A.8.14 | Redundancy of information processing facilities | Yes | Partially | Microsoft platform redundancy inherited; redundancy against the RTOs not yet validated |
| A.8.15 | Logging | Yes | Implemented | Sentinel ingests Entra, Defender XDR and activity logs (BLD-DET-001, CTR-DET-001 Pass); GOV-POL-006 |
| A.8.16 | Monitoring activities | Yes | Implemented | Six analytics rules and workbook (BLD-DET-002, CTR-DET-002 Pass); validated by the attack simulation |
| A.8.17 | Clock synchronization | Yes | Partially | Azure platform time synchronisation; the CLIENT01 Pacific offset is a recorded configuration observation |
| A.8.18 | Use of privileged utility programs | Yes | Partially | PIM governs privileged tooling; Tamper Protection blocks local Defender changes (CTR-DET-002); no full utility inventory |
| A.8.19 | Installation of software on operational systems | Yes | Partially | Endpoint baseline and ASR constrain installation; no formal software allow-list in Block mode |
| A.8.20 | Networks security | Yes | Implemented | Azure network security groups with default-deny and IP-restricted RDP (evidence ce_nsg_rdp_srv01.png, ce_nsg_rdp_client01.png) |
| A.8.21 | Security of network services | Yes | Partially | NSG rules and Azure-managed services; no formal network-service security agreement set |
| A.8.22 | Segregation of networks | Yes | Implemented | SRV01 and CLIENT01 on separate virtual networks (not peered by default) |
| A.8.23 | Web filtering | Yes | Partially | Defender SmartScreen and network protection on endpoints; no dedicated web-filtering gateway |
| A.8.24 | Use of cryptography | Yes | Implemented | TLS in transit, platform encryption at rest, phishing-resistant passkeys; GOV-POL-008 context |
| A.8.25 | Secure development life cycle | No | Not applicable | The organisation does not develop software; secure-development controls do not apply, supplier and cloud controls cover the risk |
| A.8.26 | Application security requirements | No | Not applicable | No in-house application development; SaaS applications assured through supplier and cloud controls |
| A.8.27 | Secure system architecture and engineering principles | Yes | Partially | Segmented, least-exposure design (separate VNets, IP-restricted management); no formal architecture review gate |
| A.8.28 | Secure coding | No | Not applicable | No software development in scope |
| A.8.29 | Security testing in development and acceptance | No | Not applicable | No development pipeline; security testing of the live environment is covered by the control-test records |
| A.8.30 | Outsourced development | No | Not applicable | No outsourced development |
| A.8.31 | Separation of development, test and production environments | No | Not applicable | No development or test environments; the lab is a single production-like environment |
| A.8.32 | Change management | Yes | Partially | Changes made through documented runbooks with before/after evidence; no formal change-approval process |
| A.8.33 | Test information | Yes | Partially | Only simulated and benign test data used throughout (attack simulation, tabletop); no real PII in tests |
| A.8.34 | Protection of information systems during audit testing | Yes | Partially | The mock internal audit is scoped to read-only review; audit-access protection stated in the audit plan |

## 7. Relationship to the risk treatment plan and the other assurance views

Every applicable control traces to the risk treatment plan (GOV-RTP-001) and to one or more of the 30 risks in GOV-RR-001. The not-yet-implemented controls are the same gaps that the NIST CSF profile (ASR-CSF-001), the CAF mapping (ASR-CAF-001) and the Cyber Essentials self-assessment (ASR-CE-001) record, expressed as Annex A controls, and they are carried into the corrective-action register (Day 21). The Clause 4 to 10 gap assessment (ASR-GAP-001) covers the management-system requirements that sit outside Annex A.

## 8. Maintenance

This Statement of Applicability is reviewed at each management review and whenever the control set or the risk picture changes materially. Applicability decisions and statuses are re-assessed as the planned controls are implemented and the partially-implemented controls are brought to full operation and evidenced. It holds no real tenant, subscription or object identifiers.
