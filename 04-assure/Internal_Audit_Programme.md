# Internal Audit Programme: JackieSoton Logistics Ltd ISMS

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This programme establishes how the ISMS internal audit function operates; it is a mock artefact for a portfolio and is not a certification record.

## Document control

| Field | Value |
| --- | --- |
| Document title | Internal Audit Programme: JackieSoton Logistics Ltd ISMS |
| Reference | ASR-IAP-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director (simulated top management), at the first management review (ASR-MRM-001) |
| Date issued | 2026-12-17 |
| Next review | At each management review, and at least annually |
| Standard | ISO/IEC 27001:2022 clause 9.2; conducted following ISO 19011:2018 principles |
| Related documents | Mock_Internal_Audit_Report.md (ASR-AUD-001), Management_Review_Minutes.md (ASR-MRM-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Statement_of_Applicability.md (ASR-SOA-001), Corrective_Action_Register.md (ASR-CAPA-001), the policy suite (GOV-POL-001 to 008) |

## 1. Purpose and scope

This document is the internal audit programme required by ISO/IEC 27001:2022 clause 9.2.2. It defines why internal audits are conducted, how often, by whom, against what criteria, and how the results are reported and followed up. It converts the single first audit already conducted (ASR-AUD-001) into a standing, scheduled activity, which is the structural requirement of clause 9.2 and one of the three elements of the major nonconformity NC-01.

The programme covers the ISMS as defined in the scope statement (GOV-SC-001): the Microsoft 365 and Entra ID tenant, the Azure subscription and its two virtual machines (SRV01, CLIENT01), the Layer B identity, configuration and detection controls, the Layer C operate-and-respond artefacts, and the Layer A governance set. It audits both the management-system clauses 4 to 10 and the Annex A controls declared applicable in the Statement of Applicability.

## 2. How this programme meets clause 9.2.2

| Clause 9.2.2 requirement | How it is met in this programme |
| --- | --- |
| Plan, establish, implement and maintain an audit programme | This document, reviewed and maintained at each management review (section 9) |
| Define the frequency of audits | A full internal audit annually and a focused interim audit at the half-year, set in the schedule in section 5 |
| Define the methods | The ISO 19011 method in section 7, using document review and examination of real configuration evidence with sampling |
| Define the responsibilities | The lead auditor role and its competence and independence are defined in section 6 |
| Define the planning requirements | Each audit has an agreed objective, scope, criteria and evidence plan before it begins (section 7.1) |
| Define reporting | Each audit produces an audit report with classified findings and an evidence register (section 8) |
| Take account of the importance of the processes and the results of previous audits | The scope of each audit is risk-based and weighted towards open nonconformities and higher-risk controls (section 5.2) |
| Retain documented information as evidence | Audit reports and this programme are retained as ISMS records under A.5.33 (section 8) |

## 3. Audit objectives

Each internal audit determines whether the ISMS:

- conforms to the organisation's own ISMS requirements, including its policies and the Statement of Applicability
- conforms to the requirements of ISO/IEC 27001:2022
- is effectively implemented, maintained and improving, which includes verifying that corrective actions from previous audits have closed the findings they addressed

## 4. Audit criteria

Audits are conducted against the following criteria:

- ISO/IEC 27001:2022 management-system clauses 4 to 10
- the 93 Annex A controls as declared applicable in the Statement of Applicability (ASR-SOA-001)
- the organisation's policy suite (GOV-POL-001 to 008)
- the applicable legal and regulatory requirements identified for the ISMS, principally UK GDPR and the Data Protection Act 2018

## 5. Audit schedule

### 5.1 Planned audits

The schedule runs a full audit annually and a focused interim audit at the half-year. Across each twelve-month programme the full audit samples all clauses and all Annex A themes, and the interim audit concentrates on open nonconformities and the higher-risk controls, so the whole ISMS is covered at a depth proportionate to risk within the year.

| Cycle | Planned date | Type | Scope focus | Lead auditor | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | 2026-12-16 | Full (baseline) | First full internal audit across clauses 4 to 10 and the Annex A SoA; establishes the baseline | ISMS Project Lead | Complete (ASR-AUD-001) |
| 2 | 2027-06 | Interim (follow-up) | Verify closure of NC-01 to NC-05; re-audit clauses 9 and 10 for operating evidence; priority controls A.5.14, A.8.12, A.8.13, A.6.3 | ISMS Project Lead | Planned |
| 3 | 2027-12 | Full (pre-certification) | Full ISMS audit of clauses 4 to 10 and a full Annex A sample; intended to be conducted by an independent or external auditor ahead of any certification activity | External or independent auditor (see section 6) | Planned |
| 4 onward | Annual full, half-year interim | As cycles 2 and 3, risk-weighted | To be confirmed | Planned |

### 5.2 Risk basis for scope

The scope of each audit is weighted by the importance of the process and the results of previous audits, as clause 9.2.2 requires. For cycle 2 this means the performance-evaluation and improvement cycle (the subject of the major nonconformity NC-01), the data-plane controls that carry live personal data exposure (NC-04), and backup testing (NC-03) are sampled first and in most depth, because they are the highest-risk open findings in the corrective-action register.

## 6. Auditor competence and independence

The lead auditor must be competent in ISO/IEC 27001, in ISO 19011 audit technique, and in the Microsoft security technologies in scope. The ISMS Project Lead holds the ISO 27001 and audit-method knowledge and the SOC and penetration-testing background needed to examine the technical evidence.

Independence is the recognised constraint of a single-person function and is recorded as observation OBS-02 in the first audit and as the root cause of CA-001. The organisation manages it as follows:

- For the current single-person phase, the lead auditor audits activities the lead auditor also operates, which limits independence. The compensating measures are a complete and sanitised documented evidence trail that a third party can re-examine, findings that are recorded honestly including where unfavourable, and challenge at the management review by simulated top management.
- The limitation is stated openly in each audit report rather than overstated, so a reader can weight the assurance accordingly.
- The pre-certification audit planned for cycle 3 (2027-12) is to be conducted by a person independent of the audited activities or by a competent external party, which is the point at which full independence is required before a certification audit.
- As the organisation grows, the build, operate and audit roles are to be separated, which is the permanent corrective action tracked under OBS-02.

## 7. Audit methodology

Each audit follows the ISO 19011 activity flow.

### 7.1 Planning

Before an audit begins, its objective, scope, criteria and evidence plan are agreed and recorded. The plan identifies the clauses and Annex A themes to be sampled and the evidence items expected for each, weighted by the risk basis in section 5.2.

### 7.2 Conduct

The auditor holds an opening step to confirm scope and criteria, then gathers evidence by document review and by examining real configuration evidence, including control-test records, exported and sanitised configuration, screenshots and KQL coverage output, with simulated interviews of the role holders. Evidence is sampled across each clause and each Annex A theme. A closing step confirms the findings with the auditee.

### 7.3 Findings and classification

Findings are classified on the basis used in ASR-AUD-001: a major nonconformity is the absence or systemic failure of a required process; a minor nonconformity is a single lapse or a partially implemented requirement; an observation is a conformant point that could be improved or an early warning. Positive findings are also recorded so the audit is balanced and evidence-based.

### 7.4 Follow-up

Each nonconformity is raised in the corrective-action register (ASR-CAPA-001) with a root cause, an owner and a due date. Closure is verified at the next audit against the recorded verification evidence, which is the link that makes the programme a cycle rather than a series of one-off reviews.

## 8. Reporting and records

Each audit produces an audit report containing the objectives, scope, criteria, the method and independence statement, the classified findings, the positive findings, a conclusion, and an evidence register of the items examined. The report is issued to the ISMS Project Lead and, in the simulated governance model, to the Managing Director as a management-review input. Audit reports and this programme are retained as ISMS records under A.5.33 and hold no real tenant, subscription or object identifiers.

## 9. Programme review and continual improvement

This programme is reviewed at each management review and at least annually. The review considers whether the frequency, scope and method remain appropriate to the risk, whether previous findings are closing on schedule, and whether the independence arrangement needs to advance. Changes to the programme are recorded by a new version of this document.

## 10. Framework mapping

| Requirement or control | Reference |
| --- | --- |
| Internal audit at planned intervals | ISO/IEC 27001:2022 clause 9.2 |
| Audit programme content | ISO/IEC 27001:2022 clause 9.2.2 |
| Independent review of information security | Annex A 5.35 |
| Conformance with policies, rules and standards | Annex A 5.36 |
| Audit principles and method | ISO 19011:2018 |
| NIST CSF 2.0 oversight and improvement | GV.OV, ID.IM |

## 11. Maintenance

This programme is a living document maintained by the ISMS Project Lead. It is revised when the ISMS scope, the risk profile or the organisation's size changes materially, and reviewed at every management review. It holds no real tenant, subscription or object identifiers.
