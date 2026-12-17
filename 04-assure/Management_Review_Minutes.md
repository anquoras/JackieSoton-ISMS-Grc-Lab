# Management Review Minutes: JackieSoton Logistics Ltd ISMS

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This is a mock management review for a portfolio and is not a certification record. In the lab the management and ISMS roles are held by a single operator; the role separation below is a simulated governance model recorded honestly as observation OBS-02.

## Document control

| Field | Value |
| --- | --- |
| Document title | Management Review Minutes: JackieSoton Logistics Ltd ISMS |
| Reference | ASR-MRM-001 |
| Version | 1.0 |
| Status | Issued (simulated management review) |
| Classification | Internal |
| Owner | ISMS Project Lead (minutes); Managing Director (chair) |
| Meeting date | 2026-12-17 |
| Next review | 2027-06 (interim) and 2027-12 (annual), per the cadence set in section 5.3 |
| Standard | ISO/IEC 27001:2022 clause 9.3 |
| Related documents | Mock_Internal_Audit_Report.md (ASR-AUD-001), Internal_Audit_Programme.md (ASR-IAP-001), Corrective_Action_Register.md (ASR-CAPA-001), KPI_KRI_Dashboard.md (REP-KPI-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Statement_of_Applicability.md (ASR-SOA-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Traceability_Matrix.md (ASR-TRC-001), the governance set and the policy suite |

## 1. Meeting details

| Field | Value |
| --- | --- |
| Review number | 1 (first management review; establishes the cadence) |
| Date and time | 2026-12-17 |
| Chair | Managing Director (top management) |
| Present | Managing Director (chair); ISMS Project Lead (presenter and minute-taker) |
| In attendance by reference | HR Manager and Commercial Director as action owners, informed through the minutes |
| Apologies | None |
| Quorum | Met; top management present |

This is the first management review of the ISMS required by ISO/IEC 27001:2022 clause 9.3. Holding it, and setting the recurring cadence in section 5.3, is one of the three elements of the corrective action for the major nonconformity NC-01 (ASR-CAPA-001 CA-001), the other two being the internal audit programme (ASR-IAP-001, approved at this meeting) and the operating corrective-action register (ASR-CAPA-001).

## 2. Purpose and clause mapping

The review provides top management with a structured account of the suitability, adequacy and effectiveness of the ISMS, and records the decisions and resource commitments that follow. Section 4 covers each review input required by clause 9.3.2 in turn. Section 5 records the review outputs required by clause 9.3.3.

## 3. Agenda

1. Confirmation of scope and purpose.
2. Review inputs, clause 9.3.2 (section 4).
3. Discussion and management decisions.
4. Review outputs, clause 9.3.3 (section 5).
5. Confirmation of the next review date and close.

## 4. Review inputs (clause 9.3.2)

### 4.1 Status of actions from previous management reviews

This is the first management review, so there are no previous review actions to carry. This meeting sets the baseline against which future reviews track progress.

### 4.2 Changes in external and internal issues relevant to the ISMS

The organisational context (GOV-OC-001) remains broadly as recorded, with two material changes noted:

- The Microsoft 365 E5 trial has expired and the tenant has reverted to an E3 state. Data loss prevention and sensitivity labelling are now gated behind licensing rather than merely unconfigured, which directly affects the planned remediation of NC-04. The sharing-restriction element of that remediation does not depend on the licence and remains achievable now.
- The lab environment is approaching wind-down. The Azure credit window is finite and the Microsoft Sentinel workspace becomes billable after 2027-01-09. Management must decide the disposition of the monitoring platform and the preservation of its evidence.

The external regulatory position is stable. UK GDPR and the Data Protection Act 2018 continue to apply, and Cyber Essentials v3.3 on the Danzell question set is the current scheme, both already reflected in the assurance work.

### 4.3 Changes in the needs and expectations of interested parties

The interested-parties register (GOV-IP-001) is unchanged in substance. Customers, insurers and HMRC continue to expect demonstrable security and lawful handling of personal and customs data. No new interested-party requirement was identified that is not already treated in the risk register and the policy suite.

### 4.4 Feedback on information security performance

#### 4.4.1 Monitoring and measurement results

The KPI and KRI dashboard (REP-KPI-001) was presented as the measurement baseline. The salient figures:

- Layer B control-test pass rate is 12 of 12 Pass with 1 risk-accepted (K1, Green).
- Secure-configuration baseline compliance is 90 percent on SRV01 (K2, Green) and 77 percent on CLIENT01 (K3, Amber), measured before and after hardening.
- Multi-factor authentication coverage is 100 percent of users (K4, Green), privileged access is fully under just-in-time control (K5, Green), and legacy authentication is blocked (K6, Green).
- Detection coverage is 6 of 6 analytics rules validated end to end by the attack simulation (K7, Green), with identity, endpoint and Microsoft 365 telemetry connected (K8, Green).
- Statement of Applicability implementation is 28 of 86 applicable controls Implemented and 78 of 86 addressed including Partially (K9, Amber), and management-system clause conformity is 9 of 25 Met and 21 of 25 Met or Partial (K10, Amber).
- Corrective actions have no overdue items and 3 of 14 are already Closed (K11, Green).
- Security awareness training completion is 0 percent (K12, Red).

The Red key risk indicators are the open major nonconformity (R2), anonymous external sharing enabled (R4), no active data loss prevention (R5), and backup restore not tested against the recovery objectives (R6).

#### 4.4.2 Fulfilment of information security objectives

Security objectives are currently stated qualitatively in the apex policy (GOV-POL-001) and the business case. Measurable objectives and their tracking were not in place at the time of the audit (observation OBS-04). This review adopts the KPI and KRI dashboard as the measurement framework and sets the first measurable objectives in section 5.2, which addresses OBS-04 and supports clause 6.2.

#### 4.4.3 Nonconformities and corrective actions

The first internal audit (ASR-AUD-001) raised one major nonconformity, four minor nonconformities and four observations. The corrective-action register (ASR-CAPA-001) carries 14 entries: 8 Open, 2 In progress, 1 Accepted and 3 Closed, with no overdue items. The major nonconformity NC-01 (the performance-evaluation and improvement cycle not established) is the headline item for this review, since the review itself and the approved audit programme are its remedy.

#### 4.4.4 Audit results

The first internal audit was presented in full. Management accepted its findings, including the honest statement that it was a self-audit with limited independence, and confirmed that the independence arrangement in the audit programme (an independent or external auditor for the 2027-12 pre-certification audit) is the correct path.

### 4.5 Feedback from interested parties

No formal interested-party feedback (customer security questionnaires, audit requests or complaints) was received in the period. The breach tabletop (TT-ICO-001) exercised the interface to the ICO as an interested party and confirmed the notification path.

### 4.6 Results of risk assessment and status of the risk treatment plan

The risk register (GOV-RR-001) holds 30 scored risks with a treatment plan (GOV-RTP-001), and the traceability matrix (ASR-TRC-001) confirms that no risk is untreated. The identity and logging risks have a Pass control core; most other risks are at Partial treatment; and five planned-control risks (the data-plane and supplier cluster, R-04, R-11, R-22, R-28) have no discrete verdict yet, each carrying an owned corrective action. No risk is currently above appetite at its target residual, but several treatments are partial so some residuals are not yet at target (KRI R1, Amber). No new risk was tabled that is not already in the register.

### 4.7 Opportunities for continual improvement

The opportunities identified from the assurance work and discussed at the review:

- Promote the attack surface reduction rules from Audit to Block once the observation telemetry is reviewed (CA-010).
- Add a Sentinel analytics rule over Microsoft 365 activity for anonymous-link creation and external sharing of sensitive sites (CA-008).
- Refine the AR-01 detection heuristic and keep a test and change calendar so authorised simulations are recognised at triage (CA-007).
- Advance auditor independence as the organisation grows (OBS-02).
- Align the CLIENT01 clock to UK time to keep incident timelines unambiguous (OBS-03).

## 5. Review outputs (clause 9.3.3)

Management reviewed the inputs and concluded that the ISMS is suitable and adequate for the organisation, with a strong and well-evidenced control core, and that the effectiveness gap is concentrated in the performance-evaluation and improvement cycle and a short, named set of controls. The ISMS is confirmed as not yet ready for a certification audit, with a defined and achievable path to readiness. The following decisions were made.

### 5.1 Decisions on continual improvement and changes to the ISMS

- The internal audit programme (ASR-IAP-001) is approved, establishing a full annual audit and a half-year interim audit, with an independent or external auditor for the 2027-12 pre-certification audit.
- The corrective-action register (ASR-CAPA-001) is endorsed as the operating clause 10.2 process. The register and this review together establish the performance-evaluation and improvement cycle, so CA-001 (NC-01) moves from Open to In progress; full closure is deferred to the second cycle (the 2027-06 interim audit and the second management review), which will demonstrate that the cycle recurs rather than runs once.
- No change to the ISMS scope (GOV-SC-001) is required.
- The priority of the open corrective actions is confirmed: NC-04 (restrict anonymous sharing) is the highest priority because it concerns live personal-data exposure, followed by NC-01 (the governance cycle), NC-03 (backup testing) and NC-02 (awareness).

### 5.2 Measurable information security objectives set

To address OBS-04 and clause 6.2, management set the following measurable objectives, each tracked in REP-KPI-001 and owned in ASR-CAPA-001:

| Objective | Target and date | Owner | Tracked by |
| --- | --- | --- | --- |
| Restrict external and anonymous sharing | Anonymous "Anyone" links disabled by 2027-01-31 | Commercial Director | KRI R4; CA-004 |
| Establish the governance cycle | Second management review and interim audit held, NC-01 closed, by 2027-06-30 | ISMS Project Lead | KRI R2; CA-001 |
| Deliver security awareness training | 100 percent of staff completed and recorded by 2027-02-28 | HR Manager | KPI K12; CA-002 |
| Test backup against the recovery objectives | A scheduled regime in place and one restore tested by 2027-03-31 | ISMS Project Lead | KRI R6; CA-003 |
| Raise CLIENT01 baseline compliance | 90 percent or above at the next re-scan | ISMS Project Lead | KPI K3 |

### 5.3 Management review cadence

Management set the review cadence at a half-year interim review and a full annual review, aligned to the audit programme. The next interim review is 2027-06 and the next full review is 2027-12. Reviews may also be convened on a significant change, such as a real incident, a material risk change or a licensing change.

### 5.4 Resources

Management confirmed that the single-person function remains the principal resource constraint (clause 7.1) and accepted it as a recorded limitation for the simulated small operator, with role separation to follow organisational growth. For the environment wind-down, management directed that the Sentinel evidence and the sanitised exports be preserved in the repository before the workspace is switched off ahead of 2027-01-09, so the audit trail survives the platform.

## 6. Decision and action log

| # | Decision or action | Owner | Due | Links |
| --- | --- | --- | --- | --- |
| MR1-01 | Approve and publish the internal audit programme | ISMS Project Lead | Done 2026-12-17 | ASR-IAP-001 |
| MR1-02 | Move CA-001 (NC-01) to In progress; target closure at the second cycle | ISMS Project Lead | 2027-06-30 | ASR-CAPA-001 CA-001 |
| MR1-03 | Restrict external and anonymous SharePoint and OneDrive sharing | Commercial Director | 2027-01-31 | CA-004; KRI R4 |
| MR1-04 | Deliver and record security awareness training and one phishing simulation | HR Manager | 2027-02-28 | CA-002; KPI K12 |
| MR1-05 | Implement and test a scheduled backup against the BIA objectives | ISMS Project Lead | 2027-03-31 | CA-003; KRI R6 |
| MR1-06 | Preserve Sentinel evidence, then wind the workspace down before billing | ISMS Project Lead | 2027-01-09 | REP-KPI-001 §6 |
| MR1-07 | Adopt the KPI and KRI dashboard as the measurement framework and the objectives in section 5.2 | ISMS Project Lead | Ongoing | REP-KPI-001; OBS-04 |
| MR1-08 | Hold the second management review and interim audit | Managing Director | 2027-06 | ASR-IAP-001 cycle 2 |

## 7. Framework mapping

| Requirement or control | Reference |
| --- | --- |
| Management review at planned intervals | ISO/IEC 27001:2022 clause 9.3 |
| Review inputs | ISO/IEC 27001:2022 clause 9.3.2 (covered in section 4) |
| Review outputs | ISO/IEC 27001:2022 clause 9.3.3 (covered in section 5) |
| Measurable objectives | ISO/IEC 27001:2022 clause 6.2; Annex A 5.36 |
| Leadership and commitment | ISO/IEC 27001:2022 clause 5.1 |
| NIST CSF 2.0 oversight | GV.OV, GV.RM |

## 8. Close

The chair confirmed the decisions in section 6, set the next review for 2027-06, and closed the meeting. These minutes are retained as an ISMS record under A.5.33 and are an input to the next management review. They hold no real tenant, subscription or object identifiers.
