# Business Continuity and Disaster Recovery Plan: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The recovery mechanisms described are those actually present in that environment; the recovery objectives are taken from the business impact analysis (BIA-001).

## Document control

| Field | Value |
| --- | --- |
| Document title | Business Continuity and Disaster Recovery Plan: JackieSoton Logistics Ltd |
| Reference | BCP-DR-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead (acting Business Continuity Lead) |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or after any invocation, major incident or significant change |
| Related documents | Business_Impact_Analysis.md (BIA-001), Incident_Response_Plan.md (IR-PLAN-001), Company_Profile.md (GOV-CP-001), Asset_Register.md (GOV-AR-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), detection and hardening runbooks (BLD-DET-001/002, BLD-CFG-001/002/003, BLD-IAM-001/002/003), ICO breach-notification tabletop (Tabletop_ICO_Notification), Statement of Applicability |

## 1. Purpose and scope

This plan sets out how JackieSoton Logistics Ltd maintains its critical business processes during a disruption and recovers its information systems and data afterwards, so that each process is restored within the recovery time objective (RTO) and with no more data loss than the recovery point objective (RPO) set in the business impact analysis (BIA-001).

It has two complementary parts. The business continuity part (sections 4 to 6) keeps the business operating at a minimum acceptable level while systems are unavailable, chiefly through defined manual fallbacks. The disaster recovery part (sections 7 to 9) restores the technical environment, using the recovery mechanisms actually present in the Microsoft 365 and Azure environment.

The scope is the services and supporting systems analysed in BIA-001: dispatch and transport planning, customs clearance, warehouse fulfilment, invoicing and finance, and HR and payroll, together with the Entra ID, Microsoft 365, Azure and SaaS systems that support them (GOV-AR-001). The plan interfaces with the incident response plan (IR-PLAN-001), which governs the security response to an incident, and with the ICO breach-notification process, which governs any personal-data breach. This plan satisfies ISO/IEC 27001:2022 Annex A 5.29 and 5.30 and operationalises the NIST CSF 2.0 Recover function.

## 2. Relationship to the incident response plan and the BIA

The three documents divide the work cleanly and are invoked together where an event is both a security incident and a disruption.

- The incident response plan (IR-PLAN-001) detects, triages, contains and eradicates a security incident, and decides the personal-data breach question.
- This plan (BCP-DR-001) keeps the business running during the disruption and restores systems and data to meet the BIA objectives.
- The BIA (BIA-001) supplies the recovery objectives (MTPD, RTO, RPO) that this plan is engineered to achieve.

A destructive security incident, such as ransomware (R-15), invokes both IR-PLAN-001 (for containment and eradication) and this plan (for continuity and recovery) at the same time. The incident response lifecycle's Recovery phase (IR-PLAN-001 §8) hands over to the disaster recovery procedures here.

## 3. Continuity governance and roles

The continuity roles extend the incident response roles (IR-PLAN-001 §3); in the small operator one person may hold several, kept distinct for clarity.

- Business Continuity Lead. Decides to invoke the plan, directs the continuity response, and declares return to normal operation. In the lab this is the ISMS Project Lead.
- Incident Response Lead. Runs the security response under IR-PLAN-001 where the disruption is a security incident, and coordinates with the Business Continuity Lead.
- System owner / recovery operator. Executes the technical recovery procedures (section 7), using PIM just-in-time elevation where privileged rights are needed and the break-glass accounts where normal sign-in is unavailable.
- Process owners. The business owners named in the asset register (Operations Director, Finance Director, Commercial Director, HR Manager) direct the manual fallback for their process and confirm its resumption.
- Communications. Approves and issues internal and external communication, and informs affected customers for a real company.

Contact details, the out-of-hours call path and supplier support contacts are maintained as live operational data and are not committed to the repository.

## 4. Invocation and escalation

The plan is invoked when a disruption is assessed as likely to breach, or has breached, the RTO of a critical process, or when a security incident of severity S1 or S2 (IR-PLAN-001 §4) affects a critical service.

- The Business Continuity Lead invokes the plan, records the time of invocation (which starts the RTO clock), and notifies the process owners and the recovery operator.
- Where the disruption is a security incident, IR-PLAN-001 runs in parallel and the Incident Response Lead confirms that recovery may begin only once containment and eradication are sufficient that recovery will not reintroduce the threat.
- Escalation follows the incident severity: S1 and S2 events and any invocation are escalated to management immediately.
- Stand-down is declared by the Business Continuity Lead once services are verified recovered (section 9) and the manual fallbacks are reconciled.

## 5. Continuity strategies by process

Each strategy keeps the process at its minimum business continuity objective (BIA-001) until the supporting service is recovered within RTO.

- Dispatch and transport planning (RTO 4 hours). Priority routes are coordinated manually by phone and radio from a known job list and the latest exported plan, drivers are dispatched and proof of delivery captured on paper, and the data is re-entered into the TMS on recovery. The continuity measure that makes this possible is a routine export or printout of the current day's plan, so a known good job list always exists.
- Customs declaration and clearance (RTO 8 hours). For a company-side system outage, declarations are prepared offline and submitted on recovery. For an HMRC CDS outage (R-17), the fallback is HMRC's own contingency arrangements and, where available, submission through a customs agent; goods handling is prioritised to limit demurrage.
- Warehouse fulfilment (RTO 8 hours). Picking and packing continue against printed pick lists and manual stock counts, movements are logged on paper, and the WMS is reconciled on recovery. Priority is given to time-critical client orders.
- Invoicing and finance (RTO 48 hours). Invoicing pauses and is caught up on recovery, within normal payment terms; no manual settlement is performed during the outage to protect financial integrity (AST-16).
- HR and payroll (RTO 48 hours, tighter at the payroll run). Away from the payroll run, HR administration pauses. The payroll window is treated as a scheduled critical period: a pre-run data export is taken before each payroll run so that, if the accounting or payroll system is unavailable at the run, payment can be completed from the export to meet the contractual pay date.

## 6. Communications during a disruption

Internal communication keeps staff and management informed of the disruption, the expected recovery and the manual mode in force, using whichever channel remains available (Microsoft 365 if up, otherwise phone and messaging). External communication to customers, partners and, where required, the public is approved by management before release. Where the disruption is or may be a personal-data breach, the breach-notification path in IR-PLAN-001 §9 and the ICO tabletop process run in parallel, and the 72-hour regulatory clock is managed independently of the technical recovery. Communication templates and contact lists are held as live operational data.

## 7. Disaster recovery procedures

The procedures restore the technical environment using the mechanisms actually present in the environment (demonstrated where noted in the Layer B build records). Recovery is performed by the recovery operator under PIM elevation, or under a break-glass account where normal privileged sign-in is unavailable.

### 7.1 Identity recovery (Entra ID, AST-01)

Entra ID availability rests on Microsoft under the shared-responsibility model, so identity recovery is chiefly the recovery of access and of directory objects rather than of the platform.

- Regain privileged access using a break-glass account (bg.admin01 / bg.admin02, held outside Conditional Access, BLD-IAM-001) if normal admin sign-in is unavailable or compromised.
- Restore accidentally or maliciously deleted users and groups from the Entra ID soft-deleted state within the restoration window.
- Where identity is compromised, follow the identity eradication actions in IR-PLAN-001 §8 (revoke sessions and refresh tokens, reset credentials and authentication methods, remove attacker-added methods and consents) before restoring normal access, and re-enable accounts with phishing-resistant MFA.
- Rebuild Conditional Access, PIM and Identity Protection configuration from the identity build runbooks (BLD-IAM-001 to 003) if it is lost or must be reset to a known good state.

### 7.2 Microsoft 365 data recovery (AST-03)

Microsoft 365 data is recovered from native retention without company-operated backup, which is the primary defence in the ransomware scenario because cloud copies survive endpoint encryption.

- Restore mailbox items from Exchange Online retention and, where configured, retention or litigation hold.
- Restore files from SharePoint and OneDrive version history and the recycle bin, rolling a document library back to a point before the damage where a bulk event has occurred.
- Confirm the recovered data is clean and post-dates the compromise window before returning it to use.

### 7.3 Endpoint and server recovery (SRV01 / CLIENT01, AST-08/09)

The Azure virtual machines are recovered by redeployment or disk-snapshot restore, the path demonstrated during hardening when OS-disk snapshots were used as rollback points (BLD-CFG-001, BLD-CFG-002).

- For a corrupted or compromised host, restore the OS disk from the most recent snapshot and reattach, or redeploy a clean host, pinning the region to the correct location (the snapshot-region lesson from BLD-CFG-001).
- Re-apply the configuration baseline from the hardening runbooks (BLD-CFG-001 for the server, BLD-CFG-002 and BLD-CFG-003 for the client) so the recovered host returns to its hardened state.
- Confirm Defender, Tamper Protection and the ASR controls are in force, and that the host reports to Defender for Endpoint and Sentinel, before releasing it from isolation (IR-PLAN-001 §8).
- This path meets the RTO only when a current snapshot exists, so a scheduled snapshot or Azure Backup cadence is the continuity control that makes VM recovery dependable (section 10, R-23).

### 7.4 SaaS recovery (TMS, WMS, telematics, accounting, AST-19/20/21/22)

These systems are recovered by their vendors under the shared-responsibility model; the company's role is to invoke support, confirm the vendor's recovery point against the RPO, and reconcile the manual-mode data captured during the outage. Where the RPO cannot be met by the vendor alone, the pre-run or periodic export (for accounting and payroll, section 5) provides a company-held recovery point.

### 7.5 Security monitoring recovery (Sentinel, AST-04)

The Sentinel workspace retains data for 90 days (BLD-DET-001), so incident evidence survives an endpoint compromise. If analytics rules, the workbook or the automation playbook are lost, they are rebuilt from the detection runbook (BLD-DET-002) and the sanitised configuration exports held as evidence.

## 8. Disaster recovery scenarios

The scenarios below are the planned applications of the procedures, each tied to a risk and to the BIA objective it must meet.

- Ransomware encrypting endpoints and synced files (R-15, the primary test case). Invoke IR-PLAN-001 (isolate hosts, contain) and this plan together. Continue dispatch, warehouse and finance in manual mode (section 5). Recover endpoints by clean redeploy or snapshot restore (§7.3) and recover Microsoft 365 data from native retention and version history (§7.2), which is intact because the cloud copies are not encrypted by endpoint ransomware. Target the dispatch RTO of 4 hours for the identity and Microsoft 365 dependencies, with endpoint rebuild following.
- Privileged identity compromise or lockout (R-02, R-19, R-29). Regain control through a break-glass account, revoke sessions and reset credentials (§7.1), and rebuild access policy from the runbooks. Entra ID RTO is 4 hours.
- Core SaaS outage, for example the TMS (R-16). Run manual dispatch fallback (section 5) and manage the vendor SLA; reconcile on recovery. The continuity objective is to hold the business at its minimum mode within the TMS MTPD of 8 hours.
- Accidental or malicious data deletion (R-23). Restore from Microsoft 365 version history and recycle bin, or Entra soft-delete, to a point within the RPO (§7.1, §7.2).
- HMRC CDS interface outage (R-17). Use HMRC contingency and agent fallback; prioritise goods handling to limit demurrage. This is a shared risk with no company-side system recovery lever.
- Loss of a virtual machine or Azure resource (availability, R-18 context). Redeploy from snapshot or rebuild from the runbooks (§7.3); the lab configuration is reproducible from documented builds.

## 9. Recovery validation and return to normal

Before a service is returned to normal use, the recovery operator confirms it against a short checklist, and the Business Continuity Lead declares stand-down.

- The service is reachable and functioning at normal capacity, and sign-in works through Entra ID with Conditional Access enforced.
- For a recovered endpoint, Defender, Tamper Protection and ASR are in force and the host reports to Defender for Endpoint and Sentinel.
- The recovered data post-dates the compromise or corruption window and no malicious persistence remains (confirmed with the Incident Response Lead where the disruption was a security incident).
- The manual-mode data captured during the outage (dispatch, stock movements, invoicing) is reconciled back into the recovered systems.
- The recovery point met the RPO and the elapsed time met the RTO; any shortfall is recorded for the post-incident review and the corrective-action register.

## 10. Continuity and recovery actions outstanding

The BIA identified that recovery currently depends on a recovery point existing at the time of an incident, which is not yet on a scheduled, tested cadence. The following actions close that gap and are entered in the Layer D corrective-action register as the practical treatment of R-23.

- Establish a scheduled recovery point for the virtual machines (a periodic Azure disk snapshot or Azure Backup), rather than relying on ad hoc pre-change snapshots.
- Establish and document a periodic export of the accounting and payroll data as a company-held recovery point, including the pre-payroll-run export.
- Confirm and record the Microsoft 365 and Entra retention and recycle-bin windows so the achievable RPO for cloud data is known and sufficient.
- Perform and record a restore test for each recovery path at least annually, so recovery capability is validated rather than assumed (section 11).

## 11. Testing, exercising and maintenance

The plan is exercised at least annually and after any significant change to the environment. The first exercises of the wider Layer C response capability are the Layer B attack simulation (BLD-SIM-001) and the first worked incident (IR-001), which demonstrated the detection-to-response path, and the ICO breach-notification tabletop, which exercises the breach-decision path. A continuity exercise tests at least one recovery path end to end (for example a Microsoft 365 file restore or a VM snapshot restore) and confirms the manual fallback for one process. The results, including any RTO or RPO shortfall, are recorded and feed the corrective-action register and the next review. The plan is reviewed on the schedule in the document control block and updated after any invocation or exercise.

## 12. Control and framework mapping

| This plan delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Information security continuity during disruption | A.5.29 | RC.RP, RS.MA | R-15, R-16, R-23 |
| ICT readiness for business continuity (meeting RTO/RPO) | A.5.30 | RC.RP, RC.CO | R-15, R-16, R-17, R-23 |
| Backup as the basis of recovery | A.8.13 | PR.DS, RC.RP | R-15, R-23 |
| Redundancy and availability of processing facilities | A.8.14 | PR.IR, RC.RP | R-16, R-17, R-30 |
| Recovery coordination and communication | A.5.24, A.6.8 | RC.CO, RS.CO | R-09, R-16 |

## 13. Maintenance and hygiene

The plan is maintained alongside the BIA (BIA-001) so that the continuity strategies and recovery procedures continue to meet the stated objectives as services and dependencies change. It holds no real tenant, subscription or object identifiers, no live contact details and no supplier credentials, consistent with the project's publishing hygiene; those are kept as live operational data outside the repository.
