# Corrective Action Register: JackieSoton Logistics Ltd ISMS

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The corrective actions below address real findings from the mock internal audit and the Layer C work.

## Document control

| Field | Value |
| --- | --- |
| Document title | Corrective Action Register: JackieSoton Logistics Ltd ISMS |
| Reference | ASR-CAPA-001 |
| Version | 1.1 |
| Status | Live register (simulated ISMS) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 (v1.1 updated 2026-12-17 after the first management review) |
| Next review | Reviewed at each management review and when any action falls due |
| Related documents | Mock_Internal_Audit_Report.md (ASR-AUD-001), Management_Review_Minutes.md (ASR-MRM-001), Internal_Audit_Programme.md (ASR-IAP-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Statement_of_Applicability.md (ASR-SOA-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), IR-001, TT-ICO-001, BCP-DR-001, the CTR records |

## 1. Purpose

This register is the organisation's corrective-action process required by ISO/IEC 27001:2022 clause 10.2. It records each nonconformity and improvement action, its root cause, the correction and corrective action taken or planned, the owner, the due date, the status and how closure is verified. Standing up and operating this register is itself the corrective action for the major nonconformity NC-01, so this document is both a record and part of the remedy.

## 2. How to read this register

The five nonconformities from the mock internal audit (NC-01 to NC-05) are analysed in full with a Five Whys root-cause analysis in section 4. The actions carried over from the Layer C work and the audit observations are recorded in section 5 with a stated root cause but without a full Five Whys chain, which is proportionate to their scale.

A correction is the immediate action that fixes the specific instance. A corrective action is the systemic action that removes the root cause so the nonconformity does not recur. Status is one of Open, In progress, Closed, or Accepted (for a recorded risk acceptance).

### 2.1 Register summary

| Status | Count | References |
| --- | --- | --- |
| Open | 7 | CA-002, CA-003, CA-004, CA-005, CA-008, CA-009, CA-011 |
| In progress | 3 | CA-001, CA-007, CA-010 |
| Accepted | 1 | CA-012 |
| Closed | 3 | CA-006, CA-013, CA-014 |
| Total | 14 | |

Due dates are indicative targets for the simulated organisation. Several actions depend on licensing or on the environment remaining live; where the lab environment is winding down, the action is recorded as it would be carried in a production organisation.

## 3. Owners

The owners below are the simulated role holders named in the risk register and policies. In the lab they are all the single operator; the role separation is notional and is itself recorded as OBS-02 and CA-012-adjacent.

## 4. Nonconformities with Five Whys root-cause analysis

### CA-001 (NC-01, Major): the performance evaluation and improvement cycle is not established

| Field | Detail |
| --- | --- |
| Source | ASR-AUD-001 NC-01; ASR-GAP-001 clauses 9.2, 9.3, 10.2 |
| Nonconformity | No operating internal audit programme, management review or corrective-action process |
| Correction | This audit (ASR-AUD-001) is the first internal audit; this register is created as the corrective-action process; the first management review (ASR-MRM-001) has now been held and the internal audit programme (ASR-IAP-001) published |
| Five Whys | 1. Why is the check-act cycle not operating? Because the cycles were scheduled to start after the build was complete. 2. Why after the build? Because the project ran Plan-Do first and deferred Check-Act. 3. Why was it deferrable? Because a single-person team sequenced the work and the cycles need artefacts to review. 4. Why did that leave no cycle at all? Because no standing governance calendar was ever set up, only the intent to run reviews. 5. Why was no calendar set up? Because the ISMS governance cycle (audit schedule, management-review cadence, CAPA) was never formalised as an owned, scheduled process. |
| Root cause | Absence of a formalised, scheduled ISMS governance cycle with assigned ownership |
| Corrective action | Establish the internal audit programme (annual full plus interim), define a management-review cadence and standing agenda, operate this register as the CAPA process, and set the measurable objectives and KPI/KRI inputs (Day 22) |
| Owner | ISMS Project Lead |
| Due | First cycle complete 2026-12-17 (programme published, first management review held); full closure targeted 2027-06-30 at the second cycle |
| Verification | Minutes of the first management review (ASR-MRM-001) and a published audit schedule (ASR-IAP-001) now exist, and CAPA entries are progressing to Closed; full closure is confirmed when the second cycle (the 2027-06 interim audit and second management review) demonstrates the cycle recurs rather than runs once |
| Status | In progress |

### CA-002 (NC-02, Minor): security awareness and training is not delivered or recorded

| Field | Detail |
| --- | --- |
| Source | ASR-AUD-001 NC-02; clause 7.3, A.6.3; R-28 |
| Nonconformity | Awareness and training required by GOV-POL-003 is not implemented or evidenced |
| Correction | Issue the information security policy summary to all staff and record acknowledgement |
| Five Whys | 1. Why is no training delivered? Because no programme has been rolled out. 2. Why not rolled out? Because content and a schedule were not produced during the build. 3. Why not produced? Because the build prioritised technical over human controls. 4. Why did that stall it? Because no owner was actively driving the programme. 5. Why no active owner? Because the awareness programme was never scheduled with content, cadence and a records owner. |
| Root cause | No scheduled awareness programme with content, cadence and an accountable owner |
| Corrective action | Produce induction and annual refresher content, run at least one phishing simulation, and retain attendance and results |
| Owner | HR Manager |
| Due | 2027-02-28 |
| Verification | Training records and phishing-simulation results on file |
| Status | Open |

### CA-003 (NC-03, Minor): information backup is not on a scheduled, tested regime

| Field | Detail |
| --- | --- |
| Source | ASR-AUD-001 NC-03; A.8.13, A.5.30; R-23; BCP-DR-001 §10 |
| Nonconformity | No scheduled, tested backup meeting the BIA recovery points; recovery relies on native retention and ad-hoc snapshots |
| Correction | Confirm and document the current M365 and Sentinel retention windows as an interim recovery position |
| Five Whys | 1. Why is there no scheduled, tested backup? Because recovery relies on native retention and one-off snapshots. 2. Why only those? Because no backup regime such as Azure Backup was configured. 3. Why not configured? Because the build prioritised controls and detection, and cost discipline deferred recurring backup cost. 4. Why was that acceptable? Because recovery objectives were defined only late, in Layer C, after the build. 5. Why did that leave a gap? Because the backup policy was never implemented as a scheduled mechanism mapped to the BIA RPO and RTO with an owner. |
| Root cause | The backup policy (GOV-POL-005) was not implemented as a scheduled, tested mechanism mapped to the BIA objectives |
| Corrective action | Implement scheduled Azure Backup for the VMs and a periodic export of accounting and payroll data aligned to the BIA RPOs, and run and record a restore test. This action absorbs the BCP-DR-001 §10 continuity action |
| Owner | ISMS Project Lead |
| Due | 2027-03-31 |
| Verification | A backup-schedule configuration record and a dated restore-test record |
| Status | Open |

### CA-004 (NC-04, Minor, priority): external and anonymous sharing is unrestricted and no DLP is in place

| Field | Detail |
| --- | --- |
| Source | ASR-AUD-001 NC-04; A.5.14, A.8.12, A.5.34; R-11, R-12, R-22; TT-ICO-001 |
| Nonconformity | Both SharePoint and OneDrive external sharing set to "Anyone" with the default link "Anyone with the link" (Edit); no DLP; evidenced by ce_sharepoint_external_sharing.png and ce_purview_compliance_e3_gated.png |
| Correction | Restrict the tenant external-sharing setting to "New and existing guests" or tighter and set the default link type to "Specific people" |
| Five Whys | 1. Why are anonymous links allowed and no DLP present? Because the tenant default sharing was never restricted and DLP was never configured. 2. Why not? Because the build focused on identity, endpoint and detection, not the data plane. 3. Why was the data plane left? Because labelling, DLP and sharing were treated as a later enhancement. 4. Why no progress since? Because no data-protection control owner drove the data-plane configuration, and the current E3 state now gates DLP behind a licence. 5. Why did the policy not force it? Because the data classification scheme (GOV-POL-004) was defined but never enforced through technical controls. |
| Root cause | The data classification scheme was never enforced by technical data-protection controls (sharing restriction, labelling, DLP) |
| Corrective action | Restrict external sharing to authenticated named recipients, disable "Anyone" links, apply sensitivity labels to financial and special-category data, and implement DLP when the licensing position allows. Absorbs TT-ICO-001 corrective actions 1 and 3 |
| Owner | Commercial Director (HR Manager for payroll data) |
| Due | 2027-01-31 for the sharing restriction (highest priority); 2027-Q2 for labelling and DLP, subject to licensing |
| Verification | SharePoint sharing configuration screenshot at the restricted level; a DLP policy in place; a re-run of the breach tabletop confirming detection |
| Status | Open |

### CA-005 (NC-05, Minor): supplier security assurance is not implemented

| Field | Detail |
| --- | --- |
| Source | ASR-AUD-001 NC-05; A.5.19 to A.5.22; R-04, R-30; GOV-RTP-001 §3.8 |
| Nonconformity | No supplier security assessments, contractual security clauses, or monitored least-privilege MSP access |
| Correction | List the in-scope suppliers and their data access from GOV-AR-001 as the starting assessment set |
| Five Whys | 1. Why is there no supplier assurance? Because assessments and clauses were never implemented. 2. Why not? Because supplier risk treatment was planned, not actioned. 3. Why not actioned? Because the build prioritised internal controls over the supply chain. 4. Why did that persist? Because there was no supplier-management process with an owner and schedule. 5. Why no process? Because supplier security management was never established as an operating activity. |
| Root cause | No operating supplier security management process (assessment, contractual clauses, monitored access) |
| Corrective action | Implement supplier security assessment, add security clauses to supplier agreements, and bring the MSP under least-privilege, monitored access with periodic review |
| Owner | ISMS Project Lead |
| Due | 2027-04-30 |
| Verification | Completed supplier assessments, updated agreements, and an MSP access-review record |
| Status | Open |

## 5. Actions carried over from Layer C and audit observations

| Ref | Source | Action and root cause in brief | Owner | Due | Status |
| --- | --- | --- | --- | --- | --- |
| CA-006 | IR-001 | Closed: the AR-01 benign-positive showed the success-after-spray heuristic flags the operator's own egress IPs. Root cause: the rule treats any success from a spray source IP as suspicious. The behaviour is understood and documented; the refinement is tracked as CA-007-adjacent tuning rather than an open defect | ISMS Project Lead | n/a | Closed |
| CA-007 | IR-001 | Refine AR-01 to safe-list known-good egress IPs and only treat a success as compromise when the successful account is one of the targeted accounts; keep a test and change calendar so authorised simulations are recognised at triage. Root cause: no change calendar and an over-broad heuristic | ISMS Project Lead | 2027-02-28 | In progress |
| CA-008 | TT-ICO-001 | Add a Sentinel analytics rule over OfficeActivity for anonymous-link creation and external sharing of sensitive sites. Root cause: OfficeActivity carried no data at CTR-DET-001 so no sharing detection was built | ISMS Project Lead | 2027-02-28 | Open |
| CA-009 | TT-ICO-001 | Repeat the ICO breach-notification tabletop annually and after any real breach. Root cause: breach-response competence needs periodic exercise (R-24) | HR Manager | 2027-12-15 | Open |
| CA-010 | ASR-AUD-001 OBS-01; BLD-CFG-003 §8 | Promote the attack surface reduction rules from Audit to Block after reviewing the Audit telemetry, and complete the drafted rule set. Root cause: Audit-first deployment pending an observation window (R-07, R-15) | ISMS Project Lead | 2027-02-28 | In progress |
| CA-011 | ASR-CE-001 CE-2; A.8.8 | Implement and evidence a patch and vulnerability-management cadence for SRV01 and CLIENT01 (high and critical updates within 14 days), for example Azure Update Manager. Root cause: no scheduled patch cadence (R-18, R-25) | ISMS Project Lead | 2027-03-31 | Open |
| CA-012 | CTR-IAM-004 | Accepted risk: CA04 location policy retained in report-only because the single operator signs in from outside the allowed country set, so enforcing it would risk lockout (R-29). Re-evaluate when the allowed list can be aligned to real sign-in geography or the admin excluded | ISMS Project Lead | Review 2027-06 | Accepted |
| CA-013 | INC-CFG-001 | Closed: the CLIENT01 RDP lockout from the endpoint baseline was resolved and the pre-apply safeguards (snapshot, device group scoping, MDM RDP rule verified first, deny-logon rights to Guests, reconnect test, Run Command recovery) were folded into BLD-CFG-002 §8. Root cause: baseline firewall and deny-logon rights applied without a pre-apply RDP safeguard | ISMS Project Lead | n/a | Closed |
| CA-014 | INC-CFG-002 | Closed: the second CLIENT01 lockout was resolved with a break-glass local admin (rescueadm) and the standing rule never to use the Azure portal Reset password on these VMs. Root cause: the portal password reset re-armed the must-change flag against the DeviceLock policy | ISMS Project Lead | n/a | Closed |

## 6. Relationship to the risk register and the traceability matrix

Each corrective action reduces a risk in GOV-RR-001 towards its target residual, and the link from each risk to its controls, evidence and open actions is shown in the risk-control-evidence traceability matrix (ASR-TRC-001). Closing CA-001 to CA-005 and the open carried actions moves the partially-implemented and planned controls in the Statement of Applicability towards Implemented.

## 7. Maintenance

This register is reviewed at each management review and whenever an action falls due. Closed actions are retained as records (A.5.33) with their verification evidence. New nonconformities from future audits, incidents or reviews are added with the same structure. It holds no real tenant, subscription or object identifiers.
