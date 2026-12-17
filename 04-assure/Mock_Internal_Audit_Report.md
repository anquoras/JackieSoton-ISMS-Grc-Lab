# Mock Internal Audit Report: JackieSoton Logistics Ltd ISMS

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This is a mock internal audit for a portfolio. It is not an accredited audit and confers no certification; the findings are genuine assessments against the evidence produced in Layers A to D.

## Document control

| Field | Value |
| --- | --- |
| Document title | Mock Internal Audit Report: JackieSoton Logistics Ltd ISMS |
| Reference | ASR-AUD-001 |
| Version | 1.1 |
| Status | Issued (simulated internal audit); follow-up note added 2026-12-17, see section 12 |
| Classification | Internal |
| Lead auditor | ISMS Project Lead (self-audit, see independence statement) |
| Audit date | 2026-12-16 |
| Next audit | 2027-06 (interim) and 2027-12 (full), once the programme is established |
| Audit standard | ISO/IEC 27001:2022; conducted following ISO 19011 principles |
| Related documents | Statement_of_Applicability.md (ASR-SOA-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), the governance set, the policy suite (GOV-POL-001 to 008), the Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET), IR-PLAN-001, IR-001, BIA-001, BCP-DR-001, TT-ICO-001, NIST_CSF_2.0_Profile.md (ASR-CSF-001), UK_NIS_CAF_Mapping.md (ASR-CAF-001), Cyber_Essentials_v3.3_Self_Assessment.md (ASR-CE-001) |

## 1. Audit objectives

This internal audit determines whether the JackieSoton Logistics Ltd ISMS conforms to the requirements of ISO/IEC 27001:2022 and to the organisation's own policies, and whether the ISMS is effectively implemented and maintained. It is the first internal audit of the ISMS and establishes the baseline for the audit programme required by clause 9.2.

## 2. Scope

The audit covers the ISMS as defined in the scope statement (GOV-SC-001): the Microsoft 365 and Entra ID tenant, the Azure subscription and its two virtual machines (SRV01, CLIENT01), the identity, configuration and detection controls built in Layer B, the operate-and-respond artefacts in Layer C, and the governance set in Layer A. Both the management-system clauses (4 to 10) and the Annex A controls as declared in the Statement of Applicability are in scope. The fictional company's physical depots and offices are in scope as a documentation and policy matter only, since the lab produced no physical technical evidence.

## 3. Audit criteria

The audit was conducted against the following criteria:

- ISO/IEC 27001:2022 management-system clauses 4 to 10.
- The 93 Annex A controls as declared applicable in the Statement of Applicability (ASR-SOA-001).
- The organisation's policy suite (GOV-POL-001 to 008).
- Applicable legal and regulatory requirements identified for the ISMS, principally UK GDPR and the Data Protection Act 2018.

## 4. Method and independence statement

The audit used document review and the examination of real configuration evidence (control-test records, exported and sanitised configuration, screenshots, and KQL coverage output), with simulated interviews of the role holders. Evidence was sampled across each clause and each Annex A theme; the items examined are listed in the evidence register in section 10.

Independence statement. This internal audit was conducted by the ISMS Project Lead, who also built and operates the ISMS. Auditor independence from the audited activity is therefore limited, which is a recognised constraint of a single-person function. In a production organisation the internal audit would be performed by a person independent of the activities audited, or by a competent external party. This limitation is itself relevant to finding NC-01 and is recorded transparently rather than overstated. The findings below are nonetheless assessed honestly against the evidence, including where they are unfavourable to the ISMS.

## 5. Summary of findings

| Classification | Count | Finding references |
| --- | --- | --- |
| Major nonconformity | 1 | NC-01 |
| Minor nonconformity | 4 | NC-02, NC-03, NC-04, NC-05 |
| Observation / opportunity for improvement | 4 | OBS-01, OBS-02, OBS-03, OBS-04 |
| Total | 9 | |

All nine findings are consistent with the gaps already recorded in the Clause 4-10 gap assessment and the four control-mapping views; the audit confirms them from an independent evidence-sampling direction and classifies them by audit severity. Every nonconformity is carried into the corrective-action register (Day 21).

Classification basis. A major nonconformity is the absence or systemic failure of a required process. A minor nonconformity is a single lapse or a partially implemented requirement that does not by itself represent a systemic failure. An observation is a point that is conformant but could be improved, or an early warning that could become a nonconformity if not addressed.

## 6. Findings in detail

### NC-01 Major nonconformity: the performance evaluation and improvement cycle is not established

Clauses: 9.2 Internal audit, 9.3 Management review, 10.2 Nonconformity and corrective action.

Requirement. The organisation shall conduct internal audits at planned intervals, top management shall review the ISMS at planned intervals, and the organisation shall react to nonconformities through a corrective-action process.

Evidence examined. ASR-GAP-001 records 9.2, 9.3 and 10.2 as Gap. No record of any previous internal audit exists (this is the first). No management-review minutes or agenda exist. No corrective-action register exists at the time of the audit. Measurable objectives and their monitoring (9.1, 6.2) are not yet in place.

Nonconformity statement. The check-and-act half of the ISMS is not operating. Taken individually each missing element might be a minor nonconformity, but their combined absence means the ISMS has no established mechanism to evaluate its own performance or to drive correction and improvement, which is a systemic gap in a management system. This is raised as a single major nonconformity.

Recommendation. Establish and run the internal audit programme (this audit is the first instance), hold the first management review with a defined agenda and inputs, and stand up the corrective-action process. These are scheduled as the remaining Layer D activities (the corrective-action register on Day 21 and the KPI/KRI dashboard and management-review inputs on Day 22), which, once operating, close this nonconformity.

### NC-02 Minor nonconformity: security awareness and training is not delivered or recorded

Clauses and controls: 7.3 Awareness; A.6.3 Information security awareness, education and training.

Requirement. Persons doing work under the organisation's control shall be aware of the information security policy and their contribution to the effectiveness of the ISMS, supported by training.

Evidence examined. GOV-POL-003 requires induction and refresher training and phishing simulations; risk R-28 records the exposure. No training delivery records, attendance or phishing-simulation results exist.

Nonconformity statement. The awareness and training requirement is defined in policy but is not implemented or evidenced.

Recommendation. Deliver induction and refresher awareness training and at least one phishing simulation, and retain the records. Track to closure in the corrective-action register.

### NC-03 Minor nonconformity: information backup is not on a scheduled, tested regime

Clauses and controls: 8.1 Operational planning and control; A.8.13 Information backup; A.5.30 ICT readiness for business continuity.

Requirement. Backup copies shall be maintained and tested in line with the agreed recovery requirements.

Evidence examined. BIA-001 sets recovery-point objectives (for example dispatch RPO 1 hour, finance RPO 24 hours). BCP-DR-001 §10 records that recovery currently depends on native M365 and Sentinel retention and on one-off snapshots, with no scheduled backup and no tested restore. Risk R-23 records this. No restore-test record exists.

Nonconformity statement. Recovery depends on a recovery point existing by chance at incident time rather than on a scheduled regime meeting the BIA objectives, and no restore has been tested, so the backup control is not demonstrably effective.

Recommendation. Implement a scheduled backup for the virtual machines and the accounting and payroll data (for example Azure Backup and a periodic export), aligned to the BIA recovery points, and perform and record a restore test.

### NC-04 Minor nonconformity: external and anonymous sharing is unrestricted and no data loss prevention is in place

Clauses and controls: A.5.14 Information transfer; A.8.12 Data leakage prevention; A.5.34 Privacy and protection of PII.

Requirement. Information transfer shall be controlled, and measures shall be in place to reduce the risk of data leakage, proportionate to the classification of the data, including personal and special-category data.

Evidence examined. The SharePoint admin centre shows both the SharePoint and OneDrive external-sharing settings at "Anyone" and the default link type at "Anyone with the link" with Edit permission (evidence ce_sharepoint_external_sharing.png). No data loss prevention policy exists, and the tenant's current Microsoft 365 E3 state gates DLP behind a licence (evidence ce_purview_compliance_e3_gated.png). The breach tabletop TT-ICO-001 demonstrated the resulting exposure of payroll data, including special-category health data, through an anonymous link.

Nonconformity statement. Crown-jewel personal data can be shared through anonymous links that require no sign-in, and there is no data loss prevention control, so the transfer and leakage-prevention requirements are not met. This finding is a minor nonconformity by classification but is the highest-priority remediation because it concerns live exposure of financial and special-category personal data.

Recommendation. Restrict external sharing to authenticated, named recipients and disable "Anyone" links, apply sensitivity labelling, and implement data loss prevention once the licensing position allows. Treat as priority in the corrective-action register (R-11, R-12, R-22).

### NC-05 Minor nonconformity: supplier security assurance is not implemented

Clauses and controls: A.5.19 to A.5.22 Supplier relationships; A.5.21 ICT supply chain.

Requirement. Information security requirements shall be agreed with suppliers, and supplier service delivery shall be monitored and reviewed.

Evidence examined. GOV-AR-001 identifies supplier dependencies (the managed service provider, Microsoft, HMRC CDS, and the telematics and transport-management SaaS vendors). GOV-RTP-001 §3.8 and risks R-04 and R-30 record the exposure. The Statement of Applicability marks A.5.19 to A.5.22 Planned. No supplier security assessments, security clauses or monitored, least-privilege MSP accounts exist.

Nonconformity statement. Supplier security requirements are neither agreed nor monitored, so a material part of the risk surface is unmanaged.

Recommendation. Implement supplier security assessment and contractual security requirements, and bring the MSP under least-privilege, monitored access.

### OBS-01 Observation: attack surface reduction rules remain in Audit mode

Control: A.8.7 Protection against malware.

The attack surface reduction rules are deployed in Audit mode (BLD-CFG-003), so they observe rather than block. The control is present and the observation data is useful, but its preventive value is not realised. Recommendation: after reviewing the Audit telemetry, promote the safe rules to Block (R-07, R-15).

### OBS-02 Observation: single-person function limits segregation of duties

Controls: A.5.3 Segregation of duties; clause 5.3.

The ISMS is built and operated by a single person, which limits segregation of duties and auditor independence. This is appropriate to the simulated small-operator context and is recorded in several artefacts. Recommendation: as the organisation grows, separate the build, operate and audit roles; in the interim, document the compensating controls and the management acceptance of the residual risk.

### OBS-03 Observation: endpoint clock offset may affect log correlation

Control: A.8.17 Clock synchronization.

CLIENT01 runs on a Pacific time offset, recorded as a configuration observation during the hardening work. Platform time synchronisation is in place, but a local display offset can complicate the reading of correlated timelines across sources. Recommendation: align the endpoint to UTC or UK time to keep incident timelines unambiguous.

### OBS-04 Opportunity for improvement: measurable objectives and metrics are not yet in place

Controls and clauses: 6.2 Objectives; 9.1 Monitoring, measurement, analysis and evaluation; A.5.36.

Security objectives are stated qualitatively in the apex policy and the business case, but measurable targets and the metrics to track them are not yet established. Recommendation: complete the KPI/KRI dashboard (Day 22) and set measurable objectives with owners and review points, which also provides inputs to the management review and helps close NC-01.

## 7. Positive findings

The audit also records genuine strengths, evidenced in the control-test records:

- Identity and access management is strong and fully evidenced: MFA, Conditional Access, phishing-resistant admin authentication, PIM just-in-time privilege and Identity Protection, all recorded Pass in CTR-IAM-001 to 008.
- Secure configuration is implemented with real before-and-after measurement: CIS-aligned hardening took SRV01 from 16% to 90% baseline compliance and CLIENT01 from 13% to 77%, recorded Pass in CTR-CFG-001 and CTR-CFG-002.
- Detection and monitoring is built and validated: six Sentinel analytics rules, a workbook and an automation playbook, all confirmed by a controlled attack simulation (CTR-DET-002 Pass).
- Incident response capability is demonstrated, not just documented: IR-001 is a real worked incident with threat hunting and a determination, run against the plan.
- The risk management foundation is complete and traceable: a defined methodology, 30 scored risks, a STRIDE threat model, a treatment plan and a full Statement of Applicability.

## 8. Audit conclusion

The ISMS has a strong, well-evidenced control foundation and a complete governance and risk-management structure. The conformity gap is concentrated in the performance-evaluation and improvement cycle (the single major nonconformity) and in a small set of specific controls (awareness, backup testing, data-sharing and leakage prevention, and supplier assurance). On present evidence the ISMS is not yet ready for a certification audit, because a certification auditor would expect the internal audit, management review and corrective-action cycles to be operating and to have produced records. The remediation is a defined and achievable set of actions rather than missing controls or documentation, and all of it is already scheduled in the remaining Layer D work. The audit recommends proceeding to establish the corrective-action register and the management-review and measurement cycle, then re-auditing the closed findings.

## 9. Distribution and next steps

This report is issued to the ISMS Project Lead and, in the simulated governance model, to the Managing Director as the management-review input. All five nonconformities (NC-01 to NC-05) are entered into the corrective-action register (Day 21) with root-cause analysis and owners, and the observations are logged for consideration. Closure of the nonconformities will be verified at the next internal audit.

## 10. Evidence register

The following evidence was examined during the audit. All items are real project artefacts; configuration exports and images are sanitised.

| # | Evidence item | Reference | What it evidenced |
| --- | --- | --- | --- |
| E-01 | ISMS scope statement | GOV-SC-001 | Clause 4.3 scope boundary |
| E-02 | Organizational context and interested parties | GOV-OC-001, GOV-IP-001 | Clauses 4.1, 4.2 |
| E-03 | Apex Information Security Policy and topic policies | GOV-POL-001 to 008 | Clause 5.2, A.5.1 |
| E-04 | Risk methodology, register and treatment plan | GOV-RM-001, GOV-RR-001, GOV-RTP-001 | Clauses 6.1.2, 6.1.3; A.5.9 |
| E-05 | Statement of Applicability | ASR-SOA-001 | Clause 6.1.3; Annex A applicability and status |
| E-06 | Clause 4-10 gap assessment | ASR-GAP-001 | Management-system conformity; basis for NC-01 |
| E-07 | Identity control-test records | CTR-IAM-001 to 008 | A.5.15 to 5.18, A.8.2, A.8.5; positive findings |
| E-08 | Conditional Access as-built export | ca-policies-asbuilt-SANITISED.json | A.8.3, A.8.5 |
| E-09 | Secure configuration control-test records | CTR-CFG-001, CTR-CFG-002 | A.8.9; before/after baseline evidence |
| E-10 | Policy Analyzer before/after exports | srv01 and client01 policyanalyzer-SANITISED | A.8.9 effectiveness |
| E-11 | Detection control-test records | CTR-DET-001, CTR-DET-002 | A.8.15, A.8.16; detection effectiveness |
| E-12 | Sentinel coverage KQL and workbook export | Det_coverage-SANITISED, workbook-lab-detection-SANITISED | A.8.15 logging coverage |
| E-13 | Incident response plan and worked incident | IR-PLAN-001, IR-001 | A.5.24 to 5.28; incident capability |
| E-14 | Business impact analysis and BCP/DR plan | BIA-001, BCP-DR-001 | A.5.29, A.5.30, A.8.13; basis for NC-03 |
| E-15 | ICO breach tabletop and register | TT-ICO-001, BR-001 | A.5.34, A.6.8; basis for NC-04 |
| E-16 | SharePoint external-sharing capture | images/ce_sharepoint_external_sharing.png | A.5.14, A.8.12; NC-04 |
| E-17 | Purview DLP licensing state capture | images/ce_purview_compliance_e3_gated.png | A.8.12; NC-04 |
| E-18 | Network security group inbound rules | images/ce_nsg_rdp_srv01.png, ce_nsg_rdp_client01.png | A.8.20, A.8.22 |
| E-19 | Defender for Cloud plans state | images/ce_defender_servers_off.png | A.8.7 platform context |
| E-20 | ASR deployment runbook and as-run | BLD-CFG-003 | A.8.7; basis for OBS-01 |

## 11. Maintenance

This report is retained as a record of the ISMS (A.5.33) and as an input to the management review. The audit programme, once established, will set the frequency and scope of subsequent audits on a risk basis. This report holds no real tenant, subscription or object identifiers.

## 12. Follow-up note (2026-12-17)

This note records progress against the findings after the audit was issued. The findings in sections 5 and 6 are preserved as the point-in-time record of 2026-12-16 and are not restated.

The major nonconformity NC-01 (the performance-evaluation and improvement cycle not established) has been addressed in its first cycle. The internal audit programme has been published (ASR-IAP-001), setting an annual full audit and a half-year interim audit with an independent or external auditor for the 2027-12 pre-certification audit. The first management review has been held (ASR-MRM-001) with the full clause 9.3.2 inputs and 9.3.3 outputs, and it set the review cadence, adopted the KPI and KRI dashboard as the measurement framework and set the first measurable objectives (which also addresses OBS-04). The corrective-action process (ASR-CAPA-001) is operating.

On this basis the three structural elements of NC-01 now exist and have each run once. The corresponding corrective action CA-001 has been moved from Open to In progress rather than Closed, because clause 9.2 and clause 9.3 require audits and reviews at planned intervals, and a single instance does not yet demonstrate a recurring cadence. Closure of NC-01 is targeted at the second cycle (the 2027-06 interim audit and the second management review), at which the follow-up audit will verify both recurrence and the closure of the other findings. The Clause 4 to 10 gap assessment has been updated accordingly, moving clauses 9.2 and 9.3 from Gap to Partial.
