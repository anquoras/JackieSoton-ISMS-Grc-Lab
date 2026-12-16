# ICO Breach-Notification Tabletop Exercise: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. This is a desktop exercise on a simulated personal-data exposure. No personal data was actually exposed, no notification was sent to the Information Commissioner's Office, and the accompanying ICO notification (Mock_ICO_Notification.md) is a training artefact that is never sent.

## Document control

| Field | Value |
| --- | --- |
| Document title | ICO Breach-Notification Tabletop Exercise: JackieSoton Logistics Ltd |
| Reference | TT-ICO-001 |
| Version | 1.0 |
| Status | Completed exercise record (simulated ISMS) |
| Classification | Internal |
| Owner | ISMS Project Lead (acting data protection point of contact) |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or after any real breach or significant change |
| Related documents | Incident_Response_Plan.md (IR-PLAN-001), Breach_Register.md (BR-001), Mock_ICO_Notification.md, Risk_Register.md (GOV-RR-001), Company_Profile.md (GOV-CP-001), Asset_Register.md (GOV-AR-001), Statement of Applicability |

## 1. Purpose and scope

This exercise tests JackieSoton Logistics Ltd's ability to assess a suspected personal-data breach, decide whether it is notifiable, and meet the UK GDPR notification duties within the statutory window. It exercises the breach-decision path defined in the incident response plan (IR-PLAN-001 §9), which runs in parallel with the technical response, and it produces the two artefacts that path requires: a breach register entry (BR-001) and a mock ICO notification.

The exercise is a facilitated tabletop on a single simulated scenario. It covers the assessment of the breach under UK GDPR Article 4(12), the risk-to-individuals assessment, the Article 33 decision to notify the Information Commissioner's Office (ICO) within 72 hours, the Article 34 decision on notifying affected individuals, and the containment and remedial actions. It satisfies the testing requirement for incident and breach handling (A.5.24, A.5.26) and addresses risk R-24 (failure to detect, assess and notify a qualifying breach within 72 hours), together with the data-exposure risks R-22, R-11 and R-12.

## 2. Exercise format and participants

The exercise is run as a tabletop: participants work through a scenario delivered as timed injects and record their decisions, without taking any action in the live environment. In the lab a single person holds the roles; the roles are kept distinct so the decision path is clear and so the exercise scales to a real team.

| Role (IR-PLAN-001 §3) | Exercise responsibility |
| --- | --- |
| Facilitator | Delivers the injects and keeps time against the 72-hour clock |
| Incident Response Lead | Directs the technical response and containment |
| Data protection decision-maker | Owns the breach assessment and the Article 33 and 34 decisions (ISMS Project Lead acting as data protection point of contact) |
| System owner | Executes containment in Microsoft 365 (sharing, audit log export) |
| Management and communications | Approves external communication and the notification decision |

The company has assessed that it is not required to appoint a statutory Data Protection Officer under UK GDPR Article 37, as its core activities do not consist of large-scale processing of special-category data or large-scale regular monitoring. A named data protection point of contact holds the responsibility instead. This assessment is itself reviewed if processing changes.

## 3. Scenario

The scenario is a confidentiality breach caused by the misconfiguration of a Microsoft 365 sharing link, which maps to risk R-22 (external oversharing or anonymous links in SharePoint and OneDrive) acting on employee personal data (AST-15).

A member of the finance team needed to send the monthly payroll reconciliation workbook to the external payroll bureau. Instead of sharing it with named recipients, they created an "Anyone with the link" sharing link on the SharePoint document library folder that held the file, so the link opened the data without any sign-in. The workbook contained the personal data of approximately 180 employees: full name, home address, date of birth, National Insurance number, gross salary, and bank sort code and account number for BACS payment. A subset of approximately 25 driver records also carried a fitness-to-work and sickness-absence column, which is health data and therefore special-category personal data under UK GDPR Article 9.

## 4. Exercise injects and timeline

The injects below were delivered in sequence. All times are simulated and used to drive the 72-hour assessment.

| Time (simulated) | Inject |
| --- | --- |
| 2026-12-04 09:20 | The "Anyone with the link" link is created and emailed to the payroll bureau |
| 2026-12-06 and 2026-12-09 | The Microsoft 365 audit log later shows the file accessed from two external IP addresses that are not the bureau and not the company, in addition to the bureau's own access |
| 2026-12-15 11:30 | The payroll bureau queries why the link did not require them to sign in, prompting an internal review |
| 2026-12-15 14:00 | The review confirms the link was open to anyone and that the audit log shows access from two unidentified external addresses. The company becomes aware of a likely personal-data breach. The 72-hour clock starts |
| 2026-12-16 | This tabletop is convened to assess and decide |
| 2026-12-18 14:00 | Statutory deadline for an Article 33 notification to the ICO, 72 hours after awareness |

The point of becoming aware is taken as 2026-12-15 14:00, when the review established a reasonable degree of certainty that a breach had occurred, not the earlier moment the link was created. This is consistent with the ICO's position that the 72-hour clock runs from awareness of a likely breach.

## 5. Breach assessment

### 5.1 Is this a personal-data breach?

Yes. A personal-data breach is a breach of security leading to the accidental or unlawful destruction, loss, alteration, unauthorised disclosure of, or access to, personal data (UK GDPR Article 4(12)). Here there was unauthorised access to and potential disclosure of personal data through the open link. It is a breach of confidentiality. There is no evidence of alteration (integrity) or loss (availability) of the data.

### 5.2 Risk to individuals

The risk to the rights and freedoms of the affected individuals is assessed using the factors the ICO and ENISA recommend: the type and sensitivity of the data, the volume and the number of individuals, the ease of identification, the severity of possible consequences, and any mitigating factors.

- Type and sensitivity. The data includes financial identifiers (National Insurance number, bank sort code and account number) and home addresses, which together enable identity theft and financial fraud. It also includes special-category health data (sickness absence) for approximately 25 driver records, which raises the sensitivity further.
- Volume and individuals. Approximately 180 individuals and one record each, the full workforce, including the special-category subset.
- Ease of identification. The individuals are directly identified by name and address; no pseudonymisation or encryption protected the file.
- Severity of consequences. Material risk of financial fraud and identity theft from the financial identifiers, and risk of distress and potential discrimination from the health data.
- Mitigating factors. The access that is confirmed beyond the intended bureau is limited to two unidentified addresses over a nine-day window; there is no evidence the data was copied or further distributed, but that cannot be ruled out, and the data was not encrypted.

The assessment is that the breach is likely to result in a risk to individuals, and for the financial and special-category elements it reaches the high-risk threshold.

### 5.3 Notification decisions

- Article 33 (ICO). A notification to the ICO is required. The breach is likely to result in a risk to the rights and freedoms of individuals, so the exemption in Article 33(1) does not apply. The notification must be made without undue delay and not later than 72 hours after awareness, by the deadline of 2026-12-18 14:00. The notification content is drafted in Mock_ICO_Notification.md.
- Article 34 (individuals). The breach is likely to result in a high risk to individuals, driven by the financial identifiers and the special-category health data, so the affected individuals are also informed without undue delay. The communication describes the breach in clear language, the likely consequences, the measures taken, and the steps individuals should take (for example vigilance for fraud and, where appropriate, contacting their bank). None of the Article 34(3) exemptions applies: the data was not rendered unintelligible by encryption, and no subsequent measure has removed the high risk.

## 6. Containment and remedial actions

The technical response is run under the incident response plan (IR-PLAN-001 §8, data-exposure actions) and recorded as incident comments. The exercise agreed the following actions.

- Contain. Remove the "Anyone with the link" sharing link immediately and set the library to allow sharing only with specific, authenticated people. Preserve the Microsoft 365 audit log evidence by exporting the AnonymousLinkUsed and FileAccessed events for the file before anything is changed.
- Establish scope. From the audit log, confirm which file versions were exposed, the full list of access events, and the external addresses, and attempt to attribute the two unidentified addresses.
- Eradicate the cause. Disable organisation-wide "Anyone" (anonymous) sharing links, or restrict them to exclude libraries that hold HR, finance and personal data, so the same error cannot recur, and review other libraries for existing anonymous links.
- Support individuals. Inform the affected staff (Article 34), advise vigilance against fraud and phishing, and give guidance on monitoring bank accounts, since bank details were exposed.
- Record. Create the breach register entry (BR-001) and submit the ICO notification before the deadline.

## 7. Exercise observations and lessons

The exercise surfaced the following, recorded honestly as findings rather than a clean pass.

- The breach-decision path in IR-PLAN-001 §9 worked: the parallel assessment reached an Article 33 decision well inside the 72-hour window, and the register and notification artefacts were produced.
- The preventive control was missing. The tenant allowed "Anyone with the link" anonymous sharing, which made the error possible. Restricting external sharing to authenticated, specific people is a Cyber Essentials and good-practice control that was not configured in the lab build. This is recorded as a gap and a corrective action, and it is the practical treatment of R-22.
- Detection relied on a human query from the bureau, not on a control. No data-loss-prevention policy or sharing alert was in place, so the exposure ran for nine days before discovery. The Microsoft 365 OfficeActivity table was connected to Sentinel but carried no data at the detection build (CTR-DET-001), because no Office activity had yet occurred; a sharing-and-anonymous-link analytics rule over OfficeActivity (SharingSet, AnonymousLinkUsed) is a realistic future detection and is noted for BLD-DET-002.
- The data was held in clear in the workbook. Sensitivity labelling and encryption of files holding financial and special-category data would have reduced the risk and could have met an Article 34(3)(a) exemption; this is a future enhancement.
- Awareness. The root cause was a user sharing error, which reinforces the security-awareness treatment for R-28.

## 8. Corrective actions

The following are entered in the Layer D corrective-action register and tracked to completion.

- Restrict Microsoft 365 external sharing to authenticated, specific people, and remove or restrict anonymous "Anyone with the link" sharing, prioritising libraries that hold HR, finance and personal data (treats R-22).
- Add a Sentinel analytics rule over OfficeActivity for anonymous-link creation and use, so a future overshare is detected rather than reported by a third party (supports R-22, R-11, R-24).
- Introduce sensitivity labelling and data-loss-prevention for files holding financial and special-category personal data (treats R-11, R-12).
- Repeat the breach-notification tabletop annually and after any change to the processing, and keep the breach register current (treats R-24).

## 9. Control and framework mapping

| This exercise supports | ISO/IEC 27001:2022 Annex A | UK legal basis | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- | --- |
| Assessment and decision on events | A.5.25 | UK GDPR Art 4(12) | RS.AN | R-24 |
| Response to incidents, including breach handling | A.5.24, A.5.26 | UK GDPR Art 33, 34 | RS.CO, RS.MA | R-24, R-22 |
| Privacy and protection of PII | A.5.34 | DPA 2018, UK GDPR | GV.OC | R-11, R-12 |
| Information transfer and sharing controls | A.5.14, A.8.12 | UK GDPR Art 5(1)(f) | PR.DS | R-22, R-11 |
| People reporting of events | A.6.8 | n/a | RS.CO | R-28 |

## 10. Maintenance

This exercise record and its artefacts are reviewed annually and after any real breach. The breach register (BR-001) is a living document, updated for any future breach or near miss. The documents hold no real personal data, tenant identifiers or contact details; the data protection contact details and any real notification correspondence are held as live operational data outside the repository.
