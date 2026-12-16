# ISO/IEC 27001 Certification Readiness Report: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This report assesses readiness for certification; it is not itself a certification, and the mock internal audit is not an accredited audit.

## Document control

| Field | Value |
| --- | --- |
| Document title | ISO/IEC 27001 Certification Readiness Report |
| Reference | REP-CRR-001 |
| Version | 1.0 |
| Status | Issued (simulated ISMS) |
| Classification | Internal |
| Prepared by | ISMS Project Lead |
| Date | 2026-12-16 |
| Related documents | Statement_of_Applicability.md (ASR-SOA-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Mock_Internal_Audit_Report.md (ASR-AUD-001), Corrective_Action_Register.md (ASR-CAPA-001), KPI_KRI_Dashboard.md (REP-KPI-001), Executive_Summary.md (REP-ES-001) |

## 1. Purpose and approach

This report judges how ready the JackieSoton Logistics Ltd ISMS is for an ISO/IEC 27001:2022 certification audit. Certification is assessed in two stages by a certification body: Stage 1 reviews the ISMS documentation and readiness, and Stage 2 audits that the ISMS is implemented and effective. This report assesses readiness against what each stage expects, drawing the evidence together from the Statement of Applicability, the clause gap assessment, the mock internal audit and the corrective-action register.

## 2. Readiness verdict

The ISMS is assessed as not yet ready for a Stage 2 certification audit, but close to Stage 1 readiness, with a short and defined set of actions standing between the current state and audit readiness.

The reason is consistent across every assurance view produced. The documentation and the control implementation are strong: the mandatory documented information exists, the risk process is complete with a Statement of Applicability, and the technical controls are implemented and evidenced by control-test records. What a certification auditor would not yet find is a running management system: there is no record of a management review, this is the first internal audit, and the corrective-action process has only just been established. A certification body expects these cycles to have operated and produced records before Stage 2.

## 3. Readiness against Stage 1 (documentation and readiness review)

| Stage 1 expectation | Status | Evidence |
| --- | --- | --- |
| ISMS scope defined | Ready | GOV-SC-001 |
| Information security policy and objectives | Mostly ready | GOV-POL-001; measurable objectives being finalised (KPI dashboard) |
| Risk assessment and treatment methodology and results | Ready | GOV-RM-001, GOV-RR-001, GOV-RTP-001 |
| Statement of Applicability | Ready | ASR-SOA-001, all 93 controls with justification and status |
| Mandatory documented information present | Ready | the governance set and the policy suite |
| Internal audit programme and management review planned | Partially ready | Programme and cadence defined but not yet operated (NC-01) |

Stage 1 would likely be passed with minor points, since the documentation set is complete and the scope, risk work and Statement of Applicability are in place.

## 4. Readiness against Stage 2 (implementation and effectiveness)

| Stage 2 expectation | Status | Gap reference |
| --- | --- | --- |
| Controls implemented and operating | Largely ready | SoA: 28 Implemented, 50 Partially; strong technical core |
| Control effectiveness evidenced | Ready for the implemented core | CTR-IAM, CTR-CFG, CTR-DET all Pass; attack simulation |
| Internal audit conducted with records | Not ready | ASR-AUD-001 is the first; NC-01, CA-001 |
| Management review conducted with records | Not ready | None held yet; NC-01, CA-001 |
| Corrective action process operating | Starting | ASR-CAPA-001 created; needs a closure cycle; NC-01 |
| Awareness and competence evidenced | Not ready | Training not delivered; NC-02, CA-002 |
| Backup and recovery tested | Not ready | No restore test; NC-03, CA-003 |
| Data protection controls proportionate to classification | Not ready | Anonymous sharing open, no DLP; NC-04, CA-004 |
| Supplier security managed | Not ready | Not implemented; NC-05, CA-005 |

## 5. The path to readiness

The actions that would move the ISMS to Stage 2 readiness are exactly the open corrective actions, and no new work beyond them is required. In priority order:

- Operate the management cycle: hold the first management review, run the internal audit programme beyond this first instance, and run the corrective-action register through at least one closure cycle (CA-001). This single step resolves the major nonconformity and most of the Stage 2 gaps.
- Restrict external and anonymous sharing and introduce data loss prevention and labelling for classified data (CA-004), which is also the highest residual-risk reduction.
- Deliver and record security awareness training and a phishing simulation (CA-002).
- Implement scheduled, tested backups aligned to the business impact analysis (CA-003).
- Implement supplier security assessment and monitored access (CA-005).

## 6. Indicative timeline

For the simulated organisation, and assuming the controls remain in place, the open actions are achievable over roughly one quarter. The management-cycle evidence (a first management review and a second internal audit) needs an interval to accumulate records, so the realistic earliest point for a Stage 2 audit is after two to three months of the cycles operating and the priority controls closed. This is an estimate for the portfolio narrative, not a commitment.

## 7. Scope and honesty statement

This readiness assessment is self-produced within a single-person simulated engagement, which limits independence, as recorded in the mock internal audit. It is deliberately honest about the gaps rather than presenting the ISMS as audit-ready, because an accurate readiness picture is more useful, and more credible, than an overstated one. The environment is real and the control evidence is genuine; the business and its certification are simulated.
