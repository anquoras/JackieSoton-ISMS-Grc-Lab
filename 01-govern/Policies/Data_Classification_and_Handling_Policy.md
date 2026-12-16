# Data Classification and Handling Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Data Classification and Handling Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-004 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | Commercial Director |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), Asset_Register.md (GOV-AR-001), ICO breach-notification tabletop (TT-ICO-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001 §3.4) |

## 1. Purpose

This policy defines how information is classified and handled across its life so that protection is proportionate to sensitivity and value, and so that personal and regulated data meets its legal obligations. It implements the data protection treatment in GOV-RTP-001 §3.4 and Annex A controls A.5.12 (classification of information), A.5.13 (labelling), A.5.14 (information transfer), A.8.12 (data leakage prevention) and A.5.34 (privacy and protection of PII).

## 2. Scope

This policy applies to all information the company creates, receives, processes or stores, in Microsoft 365 and in the line-of-business systems, including customer and commercial data, driver and operational data, employee data, payment and financial data, customs data, and security and monitoring data (GOV-AR-001 §4.3).

## 3. Classification scheme

The company classifies information in four levels, applied to the information regardless of medium.

- Public. Information approved for release outside the company, where disclosure causes no harm.
- Internal. Day-to-day business information for staff and authorised third parties, where disclosure causes limited harm. This is the default where no higher level applies.
- Confidential. Commercially sensitive or personal data, where disclosure causes significant harm, including customer and commercial data and most employee data.
- Restricted. The most sensitive data, where disclosure causes severe harm, including special-category personal data (such as health and sickness-absence records), payment and bank details, privileged credentials and customs data whose integrity drives regulatory exposure.

## 4. Handling rules

- Information is labelled or otherwise identified by its classification, and the handling rules follow the classification, not the system it sits in.
- Access to Confidential and Restricted information is on least privilege and need to know (GOV-POL-002), and access to HR and finance repositories is restricted to the relevant function.
- Confidential and Restricted information is shared only with authorised, authenticated recipients. External and anonymous "anyone with the link" sharing is not used for Confidential or Restricted data, and tenant sharing controls are set to enforce this (treating R-22, the control gap identified in TT-ICO-001).
- Restricted information is protected in transit and, where supported, by encryption and sensitivity labelling at rest, so that an exposure does not place the data in clear (treating R-11, R-12, and the TT-ICO-001 lesson).
- Personal data is processed lawfully, minimised to what is necessary, and retained only as long as required; a personal-data exposure is handled as a breach under the incident management policy and the ICO notification process (GOV-POL-007, TT-ICO-001).
- Information is disposed of securely at end of life according to its classification.

## 5. Roles and responsibilities

- The Commercial Director owns this policy; the Finance Director, HR Manager and Operations Director own the classification and handling of data in their areas, as recorded in the asset register.
- Information owners assign classifications and authorise access and sharing.
- The ISMS Project Lead provides and configures the technical controls (sharing restrictions, labelling, data-loss prevention) that enforce the rules.
- All users classify and handle information according to this policy.

## 6. Implementation and evidence

The asset register (GOV-AR-001) records the C, I and A valuation of each information asset and so seeds its classification. The ICO breach-notification tabletop (TT-ICO-001) exercised the consequence of a handling failure (an anonymous sharing link exposing Restricted employee data) and identified the preventive controls this policy now requires. The technical enforcement controls (restriction of external and anonymous sharing, sensitivity labelling and data-loss prevention) are planned enhancements recorded in the corrective-action register and GOV-RTP-001 §3.4; this policy is written honestly as the requirement those controls will satisfy, and the status is tracked there rather than claimed as already implemented.

## 7. Compliance and exceptions

Compliance is monitored through access and sharing reviews and, once implemented, through data-loss-prevention reporting. Exceptions are authorised by the information owner and the ISMS Project Lead and recorded. A handling failure involving personal data is handled as an incident and, where it meets the threshold, as a notifiable breach.

## 8. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | UK legal basis | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- | --- |
| Classification and labelling of information | A.5.12, A.5.13 | n/a | GV.OC, ID.AM | R-11, R-22 |
| Information transfer and leakage prevention | A.5.14, A.8.12 | UK GDPR Art 5(1)(f) | PR.DS | R-22, R-11, R-12 |
| Privacy and protection of PII | A.5.34 | UK GDPR, DPA 2018 | GV.OC | R-12, R-24 |

## 9. Review

This policy is reviewed at least annually and on significant change, and is updated as the enforcement controls are implemented and tested. It holds no real personal data, tenant or object identifiers.
