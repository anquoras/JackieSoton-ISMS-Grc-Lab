# Risk Assessment Methodology: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Risk Assessment Methodology: JackieSoton Logistics Ltd |
| Reference | GOV-RM-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Company_Profile.md (GOV-CP-001), ISMS_Scope_Statement.md (GOV-SC-001), Organisational_Context.md (GOV-OC-001), Asset_Register.md (GOV-AR-001), STRIDE threat model (GOV-TM-001), Risk Register (GOV-RR-001) |

## 1. Purpose

This document defines how JackieSoton Logistics Ltd identifies, analyses, evaluates and treats information security risk. It satisfies Clause 6.1.2 of ISO/IEC 27001:2022, which requires a defined and repeatable information security risk assessment process that produces consistent, valid and comparable results, and it aligns with the guidance of ISO/IEC 27005. The methodology is the single reference for how risk is scored and treated across the ISMS, so that the asset register (GOV-AR-001), the STRIDE threat model (GOV-TM-001) and the risk register (GOV-RR-001) all apply the same scales and thresholds.

## 2. Scope and alignment

The methodology applies to all information and information systems within the ISMS scope (GOV-SC-001). It assesses risk to the confidentiality, integrity and availability of those assets. It is applied during the initial risk assessment, at each management review, on significant change, and following any security incident. It aligns with Clause 6.1.2 of ISO/IEC 27001:2022, draws its risk-management vocabulary from ISO/IEC 27005 and ISO 31000, and produces the inputs required for the risk treatment plan and the Statement of Applicability under Clause 6.1.3.

## 3. Risk assessment process

The process runs in six steps.

- Establish context, drawing on the organisational context (GOV-OC-001) and the interested-parties register to set the issues and obligations against which risk is judged.
- Identify risk using an asset-and-threat based approach: each in-scope asset from the register (GOV-AR-001) is considered against the threats and vulnerabilities that apply to it, informed by the STRIDE threat model (GOV-TM-001) and the sector threat landscape in GOV-OC-001 §3.7.
- Analyse risk by assigning a likelihood and an impact to each identified risk using the scales in sections 4 and 5.
- Evaluate risk by calculating the risk score and assigning a rating band (section 6), then comparing it against the risk appetite (section 7).
- Treat risk by selecting a treatment option and defining actions, owners and target residual risk (section 8).
- Monitor and review risk and the effectiveness of treatment at the cadence in section 10.

## 4. Likelihood scale

Likelihood is the assessed probability that a risk will materialise within a twelve-month horizon, judged before (inherent) and after (residual) treatment.

| Score | Rating | Definition |
| --- | --- | --- |
| 1 | Rare | Not expected to occur in normal circumstances; would require an exceptional combination of events. Indicatively less than once in five years. |
| 2 | Unlikely | Could occur but is not expected. Indicatively once in two to five years. |
| 3 | Possible | Might occur at some point. Indicatively once a year. |
| 4 | Likely | Expected to occur in most circumstances. Indicatively several times a year. |
| 5 | Almost certain | Expected to occur frequently or is already occurring. Indicatively monthly or more often. |

Likelihood takes account of threat actor capability and intent, the exposure of the asset, the presence or absence of controls, and the observed frequency of the threat in the sector.

## 5. Impact scale

Impact is the assessed business consequence if the risk materialises, taking the highest consequence across four dimensions. Impact is judged against whichever of confidentiality, integrity and availability the risk affects.

| Score | Rating | Operational and service | Financial (single event) | Legal and regulatory | Reputational |
| --- | --- | --- | --- | --- | --- |
| 1 | Insignificant | Negligible disruption absorbed within normal operation | Under £1,000 | No breach; internal note only | No external awareness |
| 2 | Minor | Short localised disruption to one function, quickly recovered | £1,000 to £10,000 | Minor non-compliance, no reportable breach | Limited local or customer awareness |
| 3 | Moderate | Disruption to a core process for up to one working day | £10,000 to £50,000 | Reportable personal data breach or contract non-conformity | Adverse coverage; some customer concern |
| 4 | Major | Multi-day outage of a core process or multiple functions affected | £50,000 to £250,000 | ICO enforcement action or loss of a major contract for non-compliance | Significant reputational damage; loss of customers |
| 5 | Severe | Sustained inability to operate core logistics; threat to viability | Over £250,000 | Major regulatory penalty or systemic legal failure | Severe lasting damage to the brand |

Financial bands are indicative and sit against the company's scale (GOV-CP-001 §11), where thin haulage margins make operational downtime and customs delay materially costly.

## 6. Risk scoring and rating

Risk is scored as the product of likelihood and impact, giving a value from 1 to 25.

Risk score = Likelihood (1 to 5) x Impact (1 to 5)

The score places the risk in one of four rating bands.

| Band | Score range | Meaning |
| --- | --- | --- |
| Low | 1 to 4 | Tolerable with existing controls |
| Medium | 5 to 10 | Treat where cost-effective; monitor |
| High | 11 to 16 | Treatment plan required |
| Critical | 17 to 25 | Immediate action required |

The 5x5 matrix below maps every likelihood and impact combination to its band.

| Likelihood \ Impact | 1 Insignificant | 2 Minor | 3 Moderate | 4 Major | 5 Severe |
| --- | --- | --- | --- | --- | --- |
| 5 Almost certain | 5 Medium | 10 Medium | 15 High | 20 Critical | 25 Critical |
| 4 Likely | 4 Low | 8 Medium | 12 High | 16 High | 20 Critical |
| 3 Possible | 3 Low | 6 Medium | 9 Medium | 12 High | 15 High |
| 2 Unlikely | 2 Low | 4 Low | 6 Medium | 8 Medium | 10 Medium |
| 1 Rare | 1 Low | 2 Low | 3 Low | 4 Low | 5 Medium |

## 7. Risk appetite and treatment thresholds

The organisation's information security risk appetite is low. It will not knowingly accept High or Critical risk to personal data, to customs integrity, or to the availability of core logistics operations. The appetite is expressed through the treatment thresholds and acceptance authorities below.

| Band | Required response | Acceptance authority |
| --- | --- | --- |
| Low | Accept and monitor; no treatment required beyond existing controls | Risk owner |
| Medium | Treat where the cost of treatment is proportionate to the reduction achieved; otherwise accept with justification | Risk owner, recorded in the risk register |
| High | A documented treatment plan is required with an owner and target date; residual risk reviewed before acceptance | ISMS Project Lead, endorsed at management review |
| Critical | Immediate action required to reduce the risk; interim controls applied without delay | Managing Director or delegated senior leadership, recorded formally |

A risk is accepted only at or below the authority for its band, and any acceptance of residual High or Critical risk is time-bound and reviewed at the next management review.

## 8. Risk treatment

For each risk requiring treatment, one or more of the following options is selected, consistent with Clause 6.1.3.

- Modify (reduce) the risk by applying or improving controls, selected with reference to Annex A of ISO/IEC 27001:2022 and recorded in the Statement of Applicability.
- Retain (accept) the risk where it is within appetite, with the acceptance recorded at the appropriate authority.
- Avoid the risk by removing the activity or asset that gives rise to it.
- Share (transfer) the risk through insurance or contractual allocation to a supplier, noting that accountability remains with the organisation.

Each treatment records the selected controls, the action owner, the target date, and the target residual likelihood, impact and score. Residual risk is reassessed after treatment using the same scales, and the risk register carries both the inherent and residual scores.

## 9. Roles and responsibilities

- The Managing Director owns the overall risk appetite and accepts Critical residual risk.
- The ISMS Project Lead owns the methodology, maintains the risk register, and endorses High-risk treatment plans.
- Risk owners, who are the relevant business or system owners named in the asset register, own individual risks, their treatment and their residual acceptance within their authority.
- The managed service provider supports the assessment of technical risk and the implementation of technical controls.

## 10. Review and maintenance

The risk assessment is reviewed at each management review, at least quarterly during the first year of the ISMS and at least annually thereafter, and additionally on significant change or after any security incident. The methodology itself is reviewed on the same cadence. Any change to the scales or thresholds is version-controlled here and applied consistently across the asset register and the risk register so that results remain comparable over time.
