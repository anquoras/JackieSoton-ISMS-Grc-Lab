# Business Impact Analysis: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This analysis sets the recovery objectives that the business continuity and disaster recovery plan (BCP-DR-001) is designed to meet.

## Document control

| Field | Value |
| --- | --- |
| Document title | Business Impact Analysis: JackieSoton Logistics Ltd |
| Reference | BIA-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change to services, systems or sites |
| Related documents | Company_Profile.md (GOV-CP-001), Asset_Register.md (GOV-AR-001), Risk_Assessment_Methodology.md (GOV-RM-001), Risk_Register.md (GOV-RR-001), Incident_Response_Plan.md (IR-PLAN-001), Business continuity and disaster recovery plan (BCP-DR-001), Statement of Applicability |

## 1. Purpose

This business impact analysis (BIA) determines how a disruption to JackieSoton Logistics Ltd's services would affect the business over time, and sets the recovery objectives that continuity and recovery planning must achieve. It identifies the organisation's critical business processes, assesses the impact of their loss against time, and derives a maximum tolerable period of disruption (MTPD), a recovery time objective (RTO) and a recovery point objective (RPO) for each process and for the technical services that support it.

The BIA is the analytical input to the business continuity and disaster recovery plan (BCP-DR-001). It supports the ISO/IEC 27001:2022 Annex A control A.5.30 (ICT readiness for business continuity) and A.5.29 (information security during disruption), and it operationalises the NIST CSF 2.0 Recover function. It draws its business facts from the company profile (GOV-CP-001) and its asset and valuation data from the asset register (GOV-AR-001) rather than restating them.

## 2. Scope

The analysis covers the business processes delivered from the Southampton head office, the port-side warehouse and the Birmingham and Leeds depots (GOV-CP-001 §5), and the Microsoft 365 and Azure environment and line-of-business SaaS systems that support them (GOV-CP-001 §7, GOV-AR-001). It assesses disruption from any cause that makes a process or its supporting systems unavailable or its data unrecoverable, including a security incident (ransomware, identity compromise), a supplier or platform outage, and accidental data loss. The physical recovery of vehicles, premises and plant is outside the information security scope of this ISMS and is noted only where it bounds an IT recovery assumption.

## 3. Method

The analysis follows a standard BIA method consistent with ISO 22301 practice and ISO/IEC 27001 Annex A 5.30.

- Identify the critical business processes from the company profile (GOV-CP-001 §9) and confirm their supporting services from the asset register.
- Assess the impact of losing each process at a sequence of time horizons, using the impact dimensions and bands already defined for risk in GOV-RM-001 §5 (operational and service, financial, legal and regulatory, reputational), so that BIA impact and risk impact are measured on one scale.
- Derive the MTPD as the point in time at which the accumulated impact of the disruption becomes unacceptable to the business.
- Set the RTO shorter than the MTPD, as the target time within which the process or service must be recovered, leaving headroom for verification before the MTPD is reached.
- Set the RPO as the maximum amount of data, expressed as a period of time, that the business can tolerate losing on recovery.
- Map each business process to the technical services (GOV-AR-001) it depends on, and set a recovery objective for each service as the tightest requirement of the processes it serves.

### 3.1 Definitions

- Maximum tolerable period of disruption (MTPD) is the elapsed time after which the impact of not performing a process becomes unacceptable, threatening contractual position, regulatory standing or viability.
- Recovery time objective (RTO) is the target time to restore a process or service to an agreed minimum level after a disruption. RTO is set below MTPD by design.
- Recovery point objective (RPO) is the maximum tolerable data loss measured as the time between the last recoverable copy and the moment of disruption.
- Minimum business continuity objective (MBCO) is the minimum level of service that is acceptable during a disruption, which for several processes is a reduced manual mode rather than full service.

### 3.2 Impact time horizons

Impact is assessed at five horizons chosen to match the operating rhythm (a two-shift pattern, six days a week, GOV-CP-001 §3): within 4 hours (part of a shift), 4 to 24 hours (across a shift boundary), 1 to 3 days, 3 to 7 days, and beyond 7 days. Impact bands (Insignificant to Severe) are those in GOV-RM-001 §5.

## 4. Critical business process analysis

The five processes below are those from GOV-CP-001 §9 whose disruption most affects the business. Each is analysed for its dependencies, its impact over time, and its derived recovery objectives.

### 4.1 Container and freight dispatch and transport planning

This is the revenue-generating core: the planning and coordination of container haulage and palletised distribution from the Southampton hub to customer sites and depots. It depends on the Transport Management System (AST-19 TMS), on Microsoft Entra ID for staff and driver sign-in (AST-01), on Microsoft 365 for communication (AST-03), and on driver mobile devices and handheld scanners for job dispatch and proof of delivery (AST-10).

| Horizon | Operational and service impact | Band |
| --- | --- | --- |
| Within 4 hours | Dispatch continues on in-progress plans and manual radio or phone coordination; new and changed jobs begin to back up | Moderate |
| 4 to 24 hours | Delivery coordination degrades across a shift; missed collection and delivery slots; customer service-level breaches begin | Major |
| 1 to 3 days | Sustained inability to plan and dispatch; vehicles idle or mis-routed; blue-chip retail contracts at risk | Severe |
| Beyond 3 days | Threat to the viability of the core service and to key customer relationships | Severe |

Transport planning tolerates a short outage on in-flight work but degrades quickly once new jobs cannot be planned. MTPD is 8 hours (one shift). RTO is 4 hours. RPO is 1 hour, because lost dispatch and proof-of-delivery data must be reconstructed manually and each hour of loss is costly to rebuild. Minimum business continuity objective is manual dispatch coordination of priority routes from a known job list.

### 4.2 Customs declaration and clearance

Import and export declarations are submitted to HMRC's Customs Declaration Service (CDS) on behalf of customers that lack in-house customs capability. The process depends on the HMRC CDS government interface (AST-28), on the customs declaration data held and prepared for submission (AST-17), and on Microsoft 365 for documentation and correspondence (AST-03).

| Horizon | Operational and service impact | Band |
| --- | --- | --- |
| Within 4 hours | Declarations queue; no immediate impact if goods are not yet at the frontier | Minor |
| 4 to 24 hours | Goods held at the port awaiting clearance; demurrage and storage charges begin to accrue | Major |
| 1 to 3 days | Accumulating demurrage, customer penalty exposure and reputational damage with freight-forwarding clients | Severe |
| Beyond 3 days | Sustained inability to clear goods; contractual and financial exposure threatens the forwarding service | Severe |

The process tolerates a few hours but becomes costly once goods are held at the frontier. MTPD is 24 hours. RTO is 8 hours (within a working day). RPO is 4 hours. The availability of HMRC CDS itself is outside the company's control and is treated as a shared risk (R-17): continuity for a CDS-side outage rests on manual or agent fallback and on HMRC's own recovery, not on company IT recovery.

### 4.3 Warehouse management and order fulfilment

Bonded and general storage, pick and pack, and inventory management are delivered from the port-side warehouse for 3PL client brands. The process depends on the Warehouse Management System (AST-20 WMS), on the shared warehouse and depot workstations (AST-12), on handheld scanners (AST-10), and on Entra ID sign-in (AST-01).

| Horizon | Operational and service impact | Band |
| --- | --- | --- |
| Within 4 hours | Pick and pack continues against printed or known pick lists; stock accuracy begins to drift | Moderate |
| 4 to 24 hours | Order fulfilment delayed for 3PL clients; inbound receipts and dispatches unrecorded; stock accuracy degrades | Major |
| 1 to 3 days | Sustained fulfilment failure for client brands; contractual service-level breaches and stock reconciliation backlog | Severe |
| Beyond 3 days | Loss of client confidence and 3PL contracts; severe reconciliation effort on recovery | Severe |

The warehouse can run a short manual mode on existing pick lists. MTPD is 24 hours. RTO is 8 hours. RPO is 4 hours, bounded by the effort to reconcile stock movements recorded manually during the outage.

### 4.4 Invoicing and finance

Customer invoicing, settlement and financial record-keeping run on the SaaS accounting package (AST-22) and Microsoft 365 (AST-03), drawing on payment and financial data (AST-16). The process is assessed as medium criticality in GOV-CP-001 §9.

| Horizon | Operational and service impact | Band |
| --- | --- | --- |
| Within 1 day | No material impact; invoicing is not time-critical within a day | Insignificant |
| 1 to 3 days | Minor delay to invoicing and settlement; absorbed by normal payment terms | Minor |
| 3 to 7 days | Cash-flow timing affected; supplier and payroll obligations approach | Moderate |
| Beyond 7 days | Sustained inability to invoice and settle affects cash flow and supplier relationships | Major |

Finance tolerates several days of disruption. MTPD is 5 working days. RTO is 48 hours. RPO is 24 hours, consistent with daily financial working and the integrity requirement that no settled transaction is lost (AST-16 integrity is rated 5).

### 4.5 Human resources and payroll

HR records and the monthly payroll run depend on Microsoft 365 (AST-03), the HR and payroll data (AST-15), and the accounting package for payment (AST-22). Criticality is medium with a sharp monthly peak around the payroll run.

| Horizon | Operational and service impact | Band |
| --- | --- | --- |
| Within 3 days (off-peak) | No material impact away from the payroll run | Insignificant |
| 3 to 7 days (off-peak) | HR administration delayed; tolerable | Minor |
| Around the payroll run | Failure to pay staff on the contractual date; legal, reputational and morale impact | Major |

Off-peak MTPD is 5 working days with RTO 48 hours and RPO 24 hours. Around the monthly payroll run the MTPD tightens to the period between the last safe processing point and the pay date, so the continuity plan treats the payroll window as a scheduled critical period with a pre-run data export as its continuity measure.

## 5. Recovery objectives summary

| Process | Criticality (GOV-CP-001 §9) | MTPD | RTO | RPO | Key supporting assets |
| --- | --- | --- | --- | --- | --- |
| Dispatch and transport planning | Very high | 8 hours | 4 hours | 1 hour | AST-19 TMS, AST-01 Entra, AST-03 M365, AST-10 mobile/scanners |
| Customs declaration and clearance | High | 24 hours | 8 hours | 4 hours | AST-28 HMRC CDS, AST-17 customs data, AST-03 M365 |
| Warehouse management and fulfilment | High | 24 hours | 8 hours | 4 hours | AST-20 WMS, AST-12 shared workstations, AST-10 scanners, AST-01 Entra |
| Invoicing and finance | Medium | 5 working days | 48 hours | 24 hours | AST-22 accounting, AST-03 M365, AST-16 financial data |
| HR and payroll | Medium (peak monthly) | 5 working days (tighter at payroll) | 48 hours | 24 hours | AST-03 M365, AST-15 HR/payroll data, AST-22 accounting |

## 6. Supporting service recovery objectives

Each technical service is assigned a recovery objective equal to the tightest requirement of the processes it supports. These are the targets the disaster recovery plan (BCP-DR-001) is engineered to meet.

| Service / asset | Serves | Service RTO | Service RPO | Recovery basis |
| --- | --- | --- | --- | --- |
| Microsoft Entra ID (AST-01) | All processes (sign-in) | 4 hours | Near zero | Microsoft-managed availability; directory objects recoverable from Entra soft-delete; break-glass access preserved |
| Microsoft 365 (AST-03) | All processes (mail, files, collaboration) | 4 hours | Near real time | Microsoft-managed availability; data recoverable from native retention, version history and recycle bin |
| Transport Management System (AST-19) | Dispatch and transport planning | 4 hours | 1 hour | Third-party SaaS; availability and backup under vendor SLA (Share, R-16); manual dispatch fallback during outage |
| Warehouse Management System (AST-20) | Warehouse fulfilment | 8 hours | 4 hours | Third-party SaaS under vendor SLA; manual pick-list fallback during outage |
| HMRC Customs Declaration Service (AST-28) | Customs clearance | Not company-controlled | Not applicable | Government interface; continuity by manual or agent fallback and HMRC recovery (Share, R-17) |
| Accounting package (AST-22) | Invoicing, finance, payroll payment | 48 hours | 24 hours | Third-party SaaS under vendor SLA; pre-payroll data export as a continuity copy |
| Telematics platform (AST-21) | Operational visibility | 24 hours | 12 hours | Third-party SaaS; degraded operation tolerable short term |
| SRV01 / CLIENT01 (AST-08/09) | Lab server and client estate | 8 hours | 24 hours | Azure redeploy or disk-snapshot restore; configuration rebuildable from the build runbooks |
| Microsoft Sentinel workspace (AST-04) | Security monitoring and evidence | 24 hours | Not applicable | Microsoft-managed; 90-day retention holds evidence outside a compromised endpoint |

The identity and productivity platforms (Entra ID and Microsoft 365) carry the tightest objectives because every critical process depends on sign-in and collaboration; their availability and durability rest primarily on Microsoft under the shared-responsibility model, with the company responsible for recovering its own configuration and for retaining break-glass access.

## 7. Dependencies and single points of failure

The analysis identifies the following concentration points, which direct continuity and recovery effort and are carried into the risk register.

- Microsoft Entra ID is a single logical point of dependency for every process, since loss of sign-in halts all of them. It is mitigated by Microsoft's platform availability, by the two break-glass accounts (GOV-AR-001, BLD-IAM-001) held outside Conditional Access, and by PIM for controlled recovery of privileged access. This corresponds to risks R-02, R-19 and R-29.
- The core line-of-business systems (TMS and WMS) are third-party SaaS whose availability the company cannot restore itself. Continuity depends on the vendor SLA (a shared treatment) and on a defined manual fallback for a bounded period. This corresponds to risks R-16 and R-30.
- A ransomware event affecting endpoints and synced files (R-15) would strike dispatch, warehouse and finance at once through shared Microsoft 365 data, making it the dominant multi-process disruption scenario and the primary disaster recovery test case in BCP-DR-001.
- The HMRC CDS interface (AST-28) is an external government dependency with no company-side recovery lever, handled by manual or agent fallback (R-17).
- Inadequate or untested backup and recovery (R-23) would turn any of the above from a recoverable event into prolonged data loss, which is why the recovery capability in section 8 is validated rather than assumed.

## 8. Current recovery capability against requirement

The recovery capability below reflects the mechanisms actually present and, where noted, demonstrated in the real environment this portfolio builds, so the plan rests on real capability rather than assumed figures.

- Endpoint recovery. The Azure virtual machines were protected during hardening by OS-disk snapshots taken as rollback points (srv01-prehardening and client01-prehardening, created and later deleted once the hardening was confirmed stable, recorded in BLD-CFG-001 and BLD-CFG-002). This demonstrates a working snapshot-and-redeploy recovery path for a server or client host, supporting the AST-08/09 objectives, though snapshot restore meets RTO only when a current snapshot exists, which the continuity plan must schedule.
- Microsoft 365 and Entra data recovery. Exchange Online, SharePoint and OneDrive retain data through native retention, version history and the recycle bin, and Entra ID retains deleted users and groups in a soft-deleted state for restoration. These meet a near-real-time RPO for cloud-resident data without company-operated backup, subject to the retention windows, and are the primary defence for the ransomware scenario where endpoint data is encrypted but cloud copies remain intact.
- Security evidence durability. The Sentinel workspace jackie-sentinel retains log data for 90 days (BLD-DET-001), keeping incident evidence available and outside the reach of a compromised endpoint (IR-PLAN-001 §10).
- Configuration recovery. The identity, endpoint and detection configuration is documented as repeatable build runbooks (BLD-IAM-001 to 003, BLD-CFG-001 to 003, BLD-DET-001 to 002), so the control configuration can be rebuilt to a known state after a loss, which is the recovery basis for configuration rather than data.
- SaaS recovery. The TMS, WMS, telematics and accounting systems are recovered by their vendors under the shared-responsibility model; the company's continuity levers are the vendor SLA and the manual fallbacks in BCP-DR-001, not a company-operated restore.

The principal capability gap identified is that snapshot and export-based recovery for the virtual machines and the accounting data is not yet on a scheduled, tested cadence, so meeting the RTO and RPO depends on a current recovery point existing at the time of an incident. Closing this gap (a scheduled backup and a periodic restore test) is the main continuity action carried into BCP-DR-001 and the corrective-action register, and it is the practical expression of risk R-23.

## 9. Assumptions and constraints

- The analysis is conducted on the simulated company on invented business figures; the recovery mechanisms and objectives are real where they describe the Microsoft and Azure environment.
- The RTO and RPO values are management targets for continuity planning, not contractual guarantees, and are reviewed as services and dependencies change.
- Availability of third-party SaaS and of HMRC CDS is governed by those providers; the objectives for those services express the business requirement, while delivery against them is a shared responsibility.
- Physical recovery of premises, vehicles and plant is outside this ISMS scope and is assumed to be handled by the company's wider business continuity arrangements.

## 10. Control and framework mapping

| This analysis supports | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| ICT readiness for business continuity (recovery objectives) | A.5.30 | RC.RP, ID.BE | R-15, R-16, R-17, R-23 |
| Information security during disruption | A.5.29 | RC.RP, RS.MA | R-15, R-16, R-23 |
| Backup as the basis of recovery | A.8.13 | PR.DS, RC.RP | R-15, R-23 |
| Redundancy and availability of processing | A.8.14 | PR.IR, RC.RP | R-16, R-17, R-30 |

## 11. Maintenance

The BIA is reviewed at each management review and whenever a service, system, supplier or site changes materially, so that the recovery objectives remain aligned with the business. Any change to MTPD, RTO or RPO is reflected here and in the business continuity and disaster recovery plan (BCP-DR-001) so that the continuity strategy continues to meet the stated objectives. The document holds no real tenant, subscription or object identifiers, consistent with the project's publishing hygiene.
