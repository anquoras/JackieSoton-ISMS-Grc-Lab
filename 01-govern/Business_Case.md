# Business Case: Information Security Management System

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company. The business case is written as though prepared for the company's senior leadership, using invented figures. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Business Case: Information Security Management System |
| Reference | GOV-BC-001 |
| Version | 1.0 |
| Status | Draft for approval |
| Classification | Internal |
| Author | ISMS Project Lead |
| Sponsor | Managing Director |
| Date issued | 2026-11-23 |
| Next review | 2027-11-23 (annual) |
| Related documents | Company_Profile.md (GOV-CP-001), ISMS_Scope_Statement (GOV-SC-001, Day 2) |

## 1. Executive summary

JackieSoton Logistics Ltd depends on a cloud-first Microsoft environment to plan transport, clear customs, run warehousing and invoice customers. That dependence, combined with the personal and commercial data the company holds and the rising security demands of its customers, makes information security a business-critical concern rather than a technical afterthought. This business case recommends that the company implement a formal information security management system (ISMS) aligned to ISO/IEC 27001:2022, building on the Microsoft security tooling the company already licenses.

The recommended approach establishes governance and risk management first, hardens the technical environment to recognised benchmarks second, exercises incident and continuity response third, and demonstrates assurance against four external frameworks fourth. The outcome is a defensible security posture, evidence that satisfies customer and insurer scrutiny, and a credible path towards certification. The indicative cost is modest relative to the commercial exposure, and the main investment is structured effort rather than new spend, because the core tooling is already in place.

## 2. Business context and drivers

Four forces make the case for acting now.

- The strategic driver is commercial growth. Retail and public-sector tenders increasingly require evidence of security assurance, and the absence of certification is beginning to exclude the company from bids it would otherwise win.
- The regulatory driver is the company's duty under the UK GDPR and the Data Protection Act 2018 to protect the personal data of customers, drivers and employees, including a 72-hour breach-notification duty to the Information Commissioner's Office.
- The threat driver is the sustained targeting of logistics and transport operators by ransomware and business email compromise, where an outage halts deliveries within hours and incurs demurrage and penalty costs at the port.
- The operational driver is the company's thin-margin, time-critical business model, in which even short disruptions to transport planning or customs clearance translate quickly into financial and reputational loss.

## 3. Problem statement

The company has capable Microsoft security tooling but no management system to direct it. Controls are configured on an ad-hoc basis without a documented risk assessment beneath them, without policies that define required behaviour, and without test evidence that proves the controls work. Responsibilities for information security are informal and concentrated in a single internal function supported by an outsourced provider. The company therefore cannot currently demonstrate to a customer, an auditor or an insurer that its risks are understood, treated and monitored. This gap is both a commercial liability and a compliance exposure.

## 4. Objectives

The ISMS initiative pursues the following objectives, written to be specific and measurable.

- Establish a documented, risk-based ISMS covering the company's Microsoft environment and core business processes within the project window, evidenced by an approved scope statement, risk register and Statement of Applicability.
- Harden both lab endpoints to the CIS Benchmark and record measured before-and-after CIS-CAT scores as control-test evidence.
- Implement and test identity controls, including enforced multi-factor authentication, Conditional Access and just-in-time privileged access, each with a formal control-test record.
- Stand up detection and response capability in Microsoft Sentinel, validated by running at least one real incident end to end.
- Demonstrate assurance by mapping implemented controls to ISO/IEC 27001:2022, NIST CSF 2.0, the UK NIS Cyber Assessment Framework and Cyber Essentials v3.3, and by completing a mock internal audit with corrective actions.

## 5. Options appraisal

Four options were considered.

- Option 1, do nothing, retains the current ad-hoc posture. It requires no effort but leaves the company unable to evidence security to customers and insurers, exposed to regulatory penalty, and increasingly excluded from tenders. It is rejected.
- Option 2, ad-hoc technical fixes, continues to configure tooling reactively without governance. It yields some improvement but produces no documented risk basis, no policies and no audit evidence, so it does not satisfy the commercial or compliance drivers. It is rejected.
- Option 3, Cyber Essentials certification only, addresses the five technical controls and unlocks some tenders. It is valuable but narrow, since it covers neither risk management, incident response, business continuity nor the broader control set that customers and ISO 27001 expect. It is recommended as a component within, but not a substitute for, the full approach.
- Option 4, a full ISO/IEC 27001-aligned ISMS built on the existing Microsoft tooling, addresses governance, technical hardening, operational response and multi-framework assurance together. It carries the greatest effort but delivers the only posture that satisfies all four drivers and provides a path to certification. It is the recommended option.

## 6. Recommended option

The company should proceed with Option 4. The recommendation reflects that the heaviest investment is structured effort rather than new licensing, because Microsoft 365 E5, Entra ID P2, Defender XDR and Microsoft Sentinel are already available. Cyber Essentials (Option 3) is absorbed into the assurance layer of the recommended approach, so its commercial benefit is retained without a separate programme.

## 7. Scope summary

The ISMS covers the company's Microsoft identity and productivity environment, its Azure-hosted infrastructure and security tooling, its Windows endpoints, and the core business processes of transport dispatch, customs clearance, warehouse fulfilment and invoicing. The authoritative scope statement, including boundaries, exclusions and interfaces, is produced on Day 2 as a separate document (GOV-SC-001). This business case commits to that scope at a summary level only.

## 8. Benefits

The initiative delivers both tangible and intangible benefits.

- The commercial benefit is eligibility for retail and public-sector tenders that require security assurance, and a differentiator against competitors that cannot evidence it.
- The risk-reduction benefit is a measurable improvement in the company's control posture, evidenced by CIS-CAT deltas, live detections and tested response procedures.
- The compliance benefit is demonstrable alignment with the UK GDPR, Cyber Essentials and ISO/IEC 27001, which also eases cyber insurance renewal.
- The operational benefit is greater resilience of the time-critical transport and customs processes, reducing the likelihood and impact of disruptive incidents.

## 9. Indicative costs and resources

The costs are modest because the tooling is already licensed.

- Licensing is a sunk cost, as Microsoft 365 E5 and Entra ID P2 are already in place.
- Azure infrastructure runs within the existing credit window, with the lab servers deallocated when idle to control spend.
- The principal investment is the structured effort of the project across its planned layers, delivered by the internal security function with managed-service support.
- A contingency allowance covers any remediation tooling identified during hardening and audit.

No material new capital expenditure is required to deliver the recommended option.

## 10. Risks to the initiative

The initiative itself carries delivery risks that are managed as follows.

- Scope creep is managed by fixing the scope statement on Day 2 and treating changes formally.
- Resource constraint, given a single internal function, is managed by sequencing the work in layers and using the managed-service provider for support.
- Evidence integrity is protected by using only real control evidence, such as actual CIS-CAT scores and live detections, and never invented figures.
- Cost overrun on Azure is managed by deallocating idle virtual machines, staying within the credit, and keeping the budget alert active.

## 11. Success criteria and KPIs

Success is judged against the following measures.

- An approved ISMS scope statement, risk register and Statement of Applicability are in place.
- Measured CIS-CAT hardening improvements are recorded for both endpoints.
- Identity, hardening and detection controls each carry a formal control-test record.
- At least one real Sentinel incident is run end to end and documented.
- A mock internal audit is completed with findings, root-cause analysis and corrective actions.
- Implemented controls are mapped to all four target frameworks.

## 12. Governance and roles

The initiative is governed through defined accountabilities.

- The Managing Director is the executive sponsor and owns the business case and residual risk acceptance.
- The ISMS Project Lead directs the programme, maintains the risk register and coordinates delivery.
- The Operations, Finance and Commercial Directors act as interested parties and asset owners for their functions.
- The managed-service provider supports technical implementation under the direction of the internal function.

A formal interested-parties register is produced on Day 2.

## 13. Recommendation and approval

It is recommended that senior leadership approve Option 4, the implementation of a full ISO/IEC 27001-aligned ISMS built on the existing Microsoft environment, and authorise the project to proceed to the governance layer. Approval of this business case constitutes authority to produce the ISMS scope statement and the supporting governance artefacts.

| Approval | Name and role | Date | Signature |
| --- | --- | --- | --- |
| Prepared by | ISMS Project Lead | 2026-11-23 | (simulated) |
| Approved by | Managing Director (Sponsor) | | (simulated) |
