# Personal Data Breach Register: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The single entry below records a desktop exercise (TT-ICO-001); no personal data was exposed and no notification was sent.

## Document control

| Field | Value |
| --- | --- |
| Document title | Personal Data Breach Register: JackieSoton Logistics Ltd |
| Reference | BR-001 |
| Version | 1.0 |
| Status | Live register (simulated ISMS) |
| Classification | Internal |
| Owner | ISMS Project Lead (acting data protection point of contact) |
| Date issued | 2026-12-16 |
| Next review | Reviewed at each management review and on every breach or near miss |
| Related documents | ICO_Breach_Tabletop.md (TT-ICO-001), Mock_ICO_Notification.md, Incident_Response_Plan.md (IR-PLAN-001), Risk_Register.md (GOV-RR-001) |

## 1. Purpose

This register is the organisation's record of personal-data breaches and near misses, maintained to meet the accountability requirement of UK GDPR Article 5(2) and the documentation duty of Article 33(5), which requires a controller to document all personal-data breaches whether or not they are notified. It supports the incident response plan (IR-PLAN-001 §9) and ISO/IEC 27001 Annex A 5.24 to 5.28. Each entry records the facts of the breach, the risk assessment, the notification decisions and the actions taken, so the record stands as evidence of the decision and its basis.

## 2. How to use this register

Every suspected personal-data breach is logged here as soon as it is assessed, including those decided as not notifiable, with the reasoning recorded. The register is the authoritative log; the detailed assessment for a significant breach is held in a linked exercise record or incident write-up. Entries are never deleted; a correction is made by a dated note. The register holds no personal data of the affected individuals and no real tenant identifiers.

## 3. Register fields

Each entry records the following: a reference, the dates the breach occurred, was discovered and awareness was established; a description and the breach type (confidentiality, integrity or availability); the categories of personal data and whether any is special category; the approximate numbers of data subjects and records; the cause; the risk-to-individuals assessment; whether the ICO was notified under Article 33 with the deadline and the date notified; whether individuals were informed under Article 34; the containment and remedial actions; the current status; and the owner.

## 4. Register

### Entry BR-2026-001

| Field | Value |
| --- | --- |
| Reference | BR-2026-001 |
| Entry type | Tabletop exercise (simulated; TT-ICO-001). No actual breach occurred |
| Date breach occurred | 2026-12-04 (link created); unauthorised external access on 2026-12-06 and 2026-12-09 |
| Date discovered | 2026-12-15 11:30 (payroll bureau query prompted a review) |
| Date awareness established | 2026-12-15 14:00 (review confirmed the open link and unidentified external access) |
| Description | An "Anyone with the link" Microsoft 365 sharing link was created on a SharePoint library holding the monthly payroll reconciliation workbook, allowing access without sign-in. The audit log showed access from two external addresses that were not the payroll bureau or the company |
| Breach type | Confidentiality (unauthorised access and potential disclosure). No integrity or availability impact |
| Categories of personal data | Name, home address, date of birth, National Insurance number, gross salary, bank sort code and account number; and fitness-to-work / sickness-absence data for a subset |
| Special category | Yes. Health data (sickness absence) for approximately 25 driver records (UK GDPR Article 9) |
| Data subjects affected | Approximately 180 (the full workforce) |
| Records affected | Approximately 180 records (one per individual) |
| Cause | Misconfigured external sharing link (user error), enabled by the tenant permitting anonymous "Anyone" links. Risk R-22 acting on AST-15 |
| Risk to individuals | High. Financial identifiers enable identity theft and financial fraud; special-category health data adds distress and potential discrimination; data held in clear, no encryption or pseudonymisation |
| ICO notifiable (Article 33) | Yes |
| Article 33 deadline | 2026-12-18 14:00 (72 hours after awareness) |
| ICO notified | Mock notification prepared within the window (Mock_ICO_Notification.md). Not actually sent, as this is a simulated exercise |
| Individuals informed (Article 34) | Yes (decision). High risk to individuals; no Article 34(3) exemption applies |
| Containment and remedial actions | Sharing link removed; library restricted to specific authenticated people; audit log evidence preserved; anonymous sharing to be disabled or restricted tenant-wide; affected individuals to be advised on fraud vigilance. Corrective actions tracked in the Layer D register |
| Status | Closed as an exercise. Corrective actions open in the Layer D corrective-action register |
| Owner | ISMS Project Lead (data protection point of contact) |

## 5. Summary

One entry is recorded, a tabletop exercise (BR-2026-001). It is a notifiable confidentiality breach under the simulated scenario, assessed as high risk to individuals, with both an Article 33 ICO notification and Article 34 individual notification decided. No real breach has occurred. The register will record any future breach or near miss on the same basis, including any decided as not notifiable, with the reasoning retained for accountability.
