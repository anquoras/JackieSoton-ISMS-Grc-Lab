# MOCK ICO Personal Data Breach Notification (NEVER SENT)

> Simulated learning artefact on fictional data. This is a training mock of a notification to the Information Commissioner's Office, produced in the ICO breach-notification tabletop (TT-ICO-001). JackieSoton Logistics Ltd is a fictional company; no personal data was exposed and this notification has not been and will never be submitted to the ICO. Contact details are placeholders; no real personal data or identifiers appear.

## Document control

| Field | Value |
| --- | --- |
| Document title | Mock ICO Personal Data Breach Notification |
| Reference | Mock notification for BR-2026-001 |
| Version | 1.0 |
| Status | Training mock, never sent |
| Classification | Internal |
| Owner | ISMS Project Lead (acting data protection point of contact) |
| Date issued | 2026-12-16 |
| Related documents | ICO_Breach_Tabletop.md (TT-ICO-001), Breach_Register.md (BR-001, entry BR-2026-001) |

## About this mock

This draft follows the structure of the ICO's personal data breach report (the fields a controller completes when reporting under UK GDPR Article 33). In a real event the report is submitted through the ICO's online reporting service or breach helpline within 72 hours of awareness, which for this scenario would be by 2026-12-18 14:00. The draft is completed to demonstrate the organisation can produce a timely, complete notification; it is not sent.

## Section 1: Your organisation

| Field | Response |
| --- | --- |
| Organisation name | JackieSoton Logistics Ltd (fictional) |
| Sector | Transport and logistics (road freight, warehousing, freight forwarding) |
| Reporting on behalf of | The organisation as data controller |
| Your role | Data protection point of contact (ISMS Project Lead) |
| Contact details | Held as live operational data; placeholder for the mock |
| Is a Data Protection Officer appointed? | No. The organisation is not required to appoint a DPO under UK GDPR Article 37; a named data protection point of contact holds the responsibility |

## Section 2: About the breach

| Field | Response |
| --- | --- |
| What has happened? | An internal Microsoft 365 sharing link for a payroll reconciliation file was created as an "Anyone with the link" link, allowing access to the file without sign-in. The file held employee personal data. The audit log shows the file was accessed from two external addresses that were not the intended recipient (an external payroll bureau) or the organisation |
| Type of breach | Confidentiality (unauthorised access and potential disclosure of personal data) |
| When did the breach happen? | The link was created on 2026-12-04; unauthorised external access is recorded on 2026-12-06 and 2026-12-09 |
| When did you become aware? | 2026-12-15 14:00, when a review prompted by a query from the payroll bureau confirmed the open link and the external access |
| Why is the report being made now / any delay? | The report is made within 72 hours of awareness. There is no delay beyond the statutory window; the gap between the link being created and discovery is explained by the absence of a sharing alert, which is addressed as a corrective action |
| Cause | Misconfiguration of an external sharing link (human error), enabled by the tenant permitting anonymous sharing links |

## Section 3: The personal data involved

| Field | Response |
| --- | --- |
| Categories of personal data | Full name, home address, date of birth, National Insurance number, gross salary, and bank sort code and account number |
| Special-category or criminal-offence data | Yes. Health data (fitness-to-work and sickness-absence records) for a subset of approximately 25 driver records (UK GDPR Article 9) |
| Approximate number of data subjects affected | Approximately 180 (the organisation's full workforce) |
| Approximate number of personal data records concerned | Approximately 180 (one record per individual) |
| Categories of data subject | Employees (office, warehouse and driver staff) |

## Section 4: Likely consequences

The breach is likely to result in a high risk to the affected individuals. The combination of name, home address, National Insurance number and bank details creates a material risk of identity theft and financial fraud. The health data for the driver subset carries a risk of distress and potential discrimination. The data was held in clear, with no encryption or pseudonymisation, and access by two unidentified external parties is confirmed, so further use or distribution cannot be excluded.

## Section 5: Measures taken or proposed

| Field | Response |
| --- | --- |
| Containment | The sharing link was removed and the library restricted to specific, authenticated recipients. The audit log evidence was preserved before changes were made |
| Eradication | Anonymous "Anyone with the link" sharing is being disabled or restricted tenant-wide, and other libraries are being reviewed for existing anonymous links |
| Measures to protect individuals | Affected individuals are being informed under Article 34 and advised to be vigilant against fraud and phishing and to monitor their bank accounts |
| Measures to prevent recurrence | External sharing restricted to authenticated specific people; a sharing and anonymous-link detection to be added; sensitivity labelling and data-loss-prevention for files holding financial and special-category data; and renewed staff awareness on secure sharing |

## Section 6: Informing the individuals (Article 34)

| Field | Response |
| --- | --- |
| Have you told the affected individuals, or do you intend to? | Yes. The breach is likely to result in a high risk to individuals, so they are being informed without undue delay |
| How will you tell them? | A direct communication to each affected employee in clear language, describing the breach, the likely consequences, the measures taken, and the steps they should take |
| If not, why not? | Not applicable; the individuals are being informed. No Article 34(3) exemption applies, as the data was not rendered unintelligible by encryption and no later measure has removed the high risk |

## Section 7: Any other information

The organisation maintains a personal-data breach register (BR-001) and logs this event as entry BR-2026-001. The breach was handled under the incident response plan (IR-PLAN-001), with the breach assessment run in parallel with the technical response. The corrective actions are tracked to completion in the organisation's corrective-action register.

---

End of mock notification. This document is a training artefact and is never sent to the ICO.
