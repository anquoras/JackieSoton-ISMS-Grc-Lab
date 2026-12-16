# ISO/IEC 27001:2022 Clause 4 to 10 Gap Assessment: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. Conformity statements reflect the management-system artefacts actually produced in Layers A to D. This is a mock gap assessment for a portfolio and is not a certification record.

## Document control

| Field | Value |
| --- | --- |
| Document title | ISO/IEC 27001:2022 Clause 4 to 10 Gap Assessment: JackieSoton Logistics Ltd |
| Reference | ASR-GAP-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Standard | ISO/IEC 27001:2022, management-system clauses 4 to 10 |
| Related documents | Statement_of_Applicability.md (ASR-SOA-001), the governance set (GOV-BC-001, GOV-OC-001, GOV-SC-001, GOV-IP-001, GOV-RM-001, GOV-RR-001, GOV-RTP-001, GOV-AR-001, GOV-TM-001), the policy suite (GOV-POL-001 to 008), the Layer B and C artefacts, NIST_CSF_2.0_Profile.md (ASR-CSF-001) |

## 1. Purpose and method

The Statement of Applicability covers Annex A. This assessment covers the other half of ISO/IEC 27001, the management-system requirements in clauses 4 to 10, which are the requirements an organisation must meet to operate a certifiable ISMS. Each subclause is assessed for conformity against the artefacts produced, the gap is stated, and the action that closes it is named. The result feeds the mock internal audit (Day 20) and the corrective-action register (Day 21).

### 1.1 Conformity scale

| Rating | Meaning |
| --- | --- |
| Met | The requirement is satisfied and evidenced |
| Partial | The requirement is partly satisfied, or defined but not yet operating as a repeatable cycle |
| Gap | The requirement is not yet satisfied; an action is planned to close it |

### 1.2 Summary

| Clause | Subclauses | Met | Partial | Gap |
| --- | --- | --- | --- | --- |
| 4 Context of the organization | 4 | 3 | 1 | 0 |
| 5 Leadership | 3 | 1 | 2 | 0 |
| 6 Planning | 5 | 3 | 2 | 0 |
| 7 Support | 5 | 1 | 3 | 1 |
| 8 Operation | 3 | 1 | 2 | 0 |
| 9 Performance evaluation | 3 | 0 | 1 | 2 |
| 10 Improvement | 2 | 0 | 1 | 1 |
| Total | 25 | 9 | 12 | 4 |

The gaps cluster in clauses 9 and 10 (performance evaluation and improvement) and in clause 7.3 (awareness). This is the same finding the four control-mapping views reach from the other direction: the control foundation and the governance documentation are in place, but the operating cycles that make an ISMS repeatable (internal audit, management review, corrective action, awareness, and measured objectives) are only now being stood up in Layer D. Clauses 4 to 6 and 8, which are about establishing context, leadership, planning and running the controls, are largely met.

## 2. Clause 4: Context of the organization

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 4.1 Understanding the organization and its context | Determine internal and external issues relevant to the ISMS | Met | GOV-OC-001 records internal and external context; no material gap |
| 4.2 Understanding the needs and expectations of interested parties | Identify interested parties and their requirements | Met | GOV-IP-001 register of 16 interested parties with requirements |
| 4.3 Determining the scope of the ISMS | Define and document the ISMS scope | Met | GOV-SC-001 scope statement with boundaries and justification |
| 4.4 Information security management system | Establish, implement, maintain and continually improve the ISMS | Partial | The ISMS is established and documented across Layers A to D; the maintain-and-continually-improve cycle is not yet operating (links to clauses 9 and 10) |

## 3. Clause 5: Leadership

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 5.1 Leadership and commitment | Top management demonstrates leadership and commitment | Partial | Managing Director approval of the business case (GOV-BC-001) and the apex policy (GOV-POL-001); ongoing leadership through management review is not yet operating |
| 5.2 Policy | Establish an information security policy | Met | GOV-POL-001 apex Information Security Policy approved by the Managing Director, with objectives and commitments |
| 5.3 Organizational roles, responsibilities and authorities | Assign and communicate ISMS roles | Partial | Roles defined in the policy suite and IR-PLAN-001; a single-person function limits segregation and some authorities are notional until the organisation grows |

## 4. Clause 6: Planning

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 6.1.1 Actions to address risks and opportunities | Plan actions considering the issues and interested parties | Met | GOV-RM-001 methodology and GOV-RR-001 register tie risks to context and parties |
| 6.1.2 Information security risk assessment | Define and apply a risk assessment process | Met | GOV-RM-001 5x5 methodology with four impact dimensions; 30 scored risks in GOV-RR-001; STRIDE model GOV-TM-001 |
| 6.1.3 Information security risk treatment | Define treatment and produce a Statement of Applicability | Met | GOV-RTP-001 treatment plan and ASR-SOA-001 Statement of Applicability |
| 6.2 Information security objectives and planning to achieve them | Set measurable objectives | Partial | Objectives stated in GOV-POL-001 and the business case; measurable targets and tracking are being built as the KPI/KRI dashboard (Day 22) |
| 6.3 Planning of changes | Plan changes to the ISMS in a controlled way | Partial | Changes are made through documented runbooks with before/after evidence; a formal ISMS change-planning process is not yet defined |

## 5. Clause 7: Support

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 7.1 Resources | Provide resources for the ISMS | Partial | The lab environment, licences and tooling are provided; the single-person function is the resource constraint, recorded honestly |
| 7.2 Competence | Ensure necessary competence | Partial | The operator holds SOC and pentest competence demonstrated throughout; no competence matrix or training-needs record yet |
| 7.3 Awareness | Ensure persons are aware of the policy and their contribution | Gap | The awareness programme and phishing simulations are planned but not yet delivered or recorded (R-28); this is the clearest clause-level gap |
| 7.4 Communication | Determine internal and external communications | Partial | Incident and breach communications defined (IR-PLAN-001 §9, TT-ICO-001); a general ISMS communication plan is not yet formalised |
| 7.5 Documented information | Create and control documented information | Met | The ISMS documentation is version-controlled in the repository with document-control blocks, references and classifications; evidence is sanitised before commit |

## 6. Clause 8: Operation

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 8.1 Operational planning and control | Plan, implement and control the processes to meet requirements | Partial | The controls operate and are evidenced (Layer B and C); the operational cadence (scheduled reviews, recurring tasks) is forming in Layer D |
| 8.2 Information security risk assessment | Perform risk assessments at planned intervals | Partial | The risk register is established and was assessed during the build; a scheduled reassessment cadence is not yet operating |
| 8.3 Information security risk treatment | Implement the risk treatment plan | Met | The treatment plan is substantially implemented in Layer B (identity, configuration, detection) with control-test records; residual gaps are tracked |

## 7. Clause 9: Performance evaluation

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 9.1 Monitoring, measurement, analysis and evaluation | Determine what to monitor and evaluate ISMS performance | Partial | Technical monitoring is strong (Sentinel, workbook, analytics rules); ISMS-level measurement is being built as the KPI/KRI dashboard (Day 22) |
| 9.2 Internal audit | Conduct internal audits at planned intervals | Gap | No internal audit has yet been run; the mock internal audit (Day 20) is the first and will establish the programme |
| 9.3 Management review | Top management reviews the ISMS at planned intervals | Gap | No management review has yet been held; a review cadence and agenda are to be established, supported by the Day 22 dashboard |

## 8. Clause 10: Improvement

| Subclause | Requirement in brief | Rating | Current state, gap and action |
| --- | --- | --- | --- |
| 10.1 Continual improvement | Continually improve the suitability, adequacy and effectiveness of the ISMS | Partial | Improvement is happening through lessons learned (IR-001, TT-ICO-001) and this assurance layer; it is not yet a governed, measured cycle |
| 10.2 Nonconformity and corrective action | React to nonconformities and take corrective action | Gap | A corrective-action process is not yet operating; the corrective-action register with root-cause analysis (Day 21) stands it up and closes this gap |

## 9. Overall conclusion

JackieSoton Logistics Ltd has established the structural and planning half of a certifiable ISMS. Clauses 4, 5, 6 and 8 are met or substantially met: context, interested parties and scope are documented, leadership and policy are in place, the risk assessment and treatment process is complete with a Statement of Applicability, and the treatment plan is implemented and evidenced. The outstanding work is the performance-evaluation and improvement machinery in clauses 9 and 10, together with awareness in clause 7.3. These are precisely the activities scheduled for the remaining Layer D days: the internal audit (9.2), the corrective-action process (10.2), and the measurement and management-review inputs (9.1, 9.3, 6.2) through the KPI/KRI dashboard. On present evidence the ISMS is not yet ready for a certification audit, but the gap is a defined and small set of operating cycles rather than missing controls or documentation.

## 10. Maintenance

This gap assessment is repeated ahead of each management review and whenever the ISMS changes materially. Ratings are re-assessed as the clause 9 and 10 cycles begin operating. It holds no real tenant, subscription or object identifiers.
