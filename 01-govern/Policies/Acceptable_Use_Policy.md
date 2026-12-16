# Acceptable Use Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Acceptable Use Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-003 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | HR Manager |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), Access Control Policy (GOV-POL-002), Data Classification and Handling Policy (GOV-POL-004), Incident Management Policy (GOV-POL-007), Risk_Register.md (GOV-RR-001) |

## 1. Purpose

This policy defines the acceptable use of the company's information, devices and services, so that users understand their responsibilities and the company reduces the risk from everyday use and from human error. It implements Annex A controls A.5.10 (acceptable use of information and other associated assets), A.6.3 (awareness), A.6.7 (remote working) and A.8.1 (user endpoint devices).

## 2. Scope

This policy applies to all employees, contractors and third parties who use company information, accounts, devices (including office laptops, driver mobile devices, handheld scanners and shared warehouse workstations) or Microsoft 365 and line-of-business services.

## 3. Policy statements

- Company information, accounts and devices are used for legitimate business purposes, and reasonable personal use does not compromise security, capacity or the company's obligations.
- Users protect their credentials and authentication methods, never share them, and complete multi-factor authentication when prompted. Suspected credential compromise is reported immediately (GOV-POL-007).
- Users do not attempt to bypass security controls, disable endpoint protection, or install unauthorised software on managed devices.
- Information is handled according to its classification (GOV-POL-004). Company information is shared only through approved channels, and external and anonymous sharing links are not used for files containing personal, financial or confidential data.
- Email and messages are treated with caution: users verify unexpected requests, particularly requests to change payment or bank details, through a separate channel (treating R-03), and report suspected phishing.
- Mobile and remote working follows the company's controls: devices are kept updated and encrypted, are locked when unattended, and access company services only through the managed, conditional-access-protected path. A lost or stolen device is reported at once so it can be wiped (treating R-13).
- Shared warehouse and depot workstations are used only for their operational purpose, are not left signed in unattended, and are subject to enhanced logging so activity can be attributed as far as possible (treating R-09).
- Users complete the security awareness required of their role and act on it (treating R-28).

## 4. Roles and responsibilities

- The HR Manager owns this policy and the awareness programme, and includes acceptance of the policy in onboarding.
- Managers reinforce acceptable use in their teams and address breaches.
- The ISMS Project Lead provides the technical controls that support acceptable use and the reporting channel for incidents.
- All users read, accept and follow this policy.

## 5. Implementation and evidence

Acceptable use is supported by the technical controls in the access control, secure configuration and detection builds: MFA and Conditional Access (BLD-IAM-001, CTR-IAM), endpoint hardening and Defender with Tamper Protection and attack surface reduction (BLD-CFG-002, BLD-CFG-003, CTR-CFG-002), and the incident reporting and detection path (IR-PLAN-001, BLD-DET-002). Tamper Protection, demonstrated during the attack simulation to block a local attempt to disable Defender (CTR-DET-002), enforces the statement that users and local administrators do not disable endpoint protection. Awareness is delivered as an operational programme and recorded by HR.

## 6. Compliance and exceptions

Compliance is monitored through the detection and logging controls and through awareness completion records. Exceptions are authorised by the ISMS Project Lead and recorded. A breach of this policy may result in disciplinary action.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Acceptable use of assets | A.5.10 | GV.RM, PR.AA | R-09, R-28 |
| Awareness and human factors | A.6.3 | PR.AT | R-01, R-28 |
| Remote working and endpoint use | A.6.7, A.8.1 | PR.AA, PR.PS | R-13 |

## 8. Review

This policy is reviewed at least annually and on significant change, and is reinforced through the awareness programme. It holds no real tenant, subscription or object identifiers.
