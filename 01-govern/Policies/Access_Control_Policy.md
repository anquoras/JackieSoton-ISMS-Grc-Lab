# Access Control Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The controls in this policy are implemented and tested in that environment; the evidence is cited in section 5.

## Document control

| Field | Value |
| --- | --- |
| Document title | Access Control Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-002 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), Entra identity hardening runbook (BLD-IAM-001), PIM runbook (BLD-IAM-002), Identity Protection runbook (BLD-IAM-003), identity control-test records (CTR-IAM-001 to 008), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001 §3.1) |

## 1. Purpose

This policy sets the rules for granting, managing and revoking access to the company's information and systems, so that access is limited to authorised users and processes on the principles of least privilege and need to know. It implements the identity and access management treatment in GOV-RTP-001 §3.1 and Annex A controls A.5.15 to A.5.18, A.8.2 and A.8.5.

## 2. Scope

This policy applies to all identities (user, administrative, service and break-glass), all systems reached through Microsoft Entra ID, and all people who are granted access, across the ISMS scope (GOV-SC-001).

## 3. Policy statements

- Access is granted on least privilege and need to know, and only after authorisation by the relevant system or data owner.
- Every user authenticates with a unique identity. Shared accounts are avoided, and where a shared operational workstation is unavoidable, compensating logging and attribution controls are applied (GOV-POL-006, treating R-09).
- Multi-factor authentication is required for all users, and phishing-resistant MFA is required for privileged roles, enforced through Conditional Access rather than optional per-user settings.
- Access is governed by Conditional Access conditions on user, device and location, and legacy and basic authentication protocols that bypass these controls are blocked at the tenant.
- Privileged access is granted just in time through Privileged Identity Management, with no standing administrative rights, and activation requires MFA, justification and, for the highest-tier role, approval. Two break-glass accounts hold permanent emergency access outside Conditional Access and are controlled, monitored and tested.
- Sign-in risk and user risk are evaluated by Identity Protection, and risk-based Conditional Access requires additional verification or a secure password change for risky sign-ins.
- Access is reviewed periodically and on any change of role, and is revoked promptly on leaving or when no longer required (joiner, mover and leaver control).
- Changes to Conditional Access and privileged-role configuration are change-controlled, tested in report-only before enforcement, and logged and alerted on.

## 4. Roles and responsibilities

- The ISMS Project Lead owns identity and access configuration, maintains Conditional Access and PIM, and runs the periodic access review.
- System and data owners authorise access to their systems and data and confirm it at review.
- Managers initiate access requests and notify changes of role and leavers.
- All users protect their credentials and authentication methods and report suspected compromise.

## 5. Implementation and evidence

The procedures that operationalise this policy are the identity build runbooks, and the controls are evidenced by the identity control-test records.

- Authentication, Conditional Access and the break-glass design are implemented through BLD-IAM-001 and evidenced by CTR-IAM-001 to 006 (all-user MFA, legacy-auth block, phishing-resistant MFA for privileged roles, device-compliance and location conditions, break-glass availability and exclusion).
- Just-in-time privileged access is implemented through BLD-IAM-002 and evidenced by CTR-IAM-007 (PIM eligible roles, activation with MFA, justification and approval, no standing admin).
- Risk-based access is implemented through BLD-IAM-003 and evidenced by CTR-IAM-008 (user-risk and sign-in-risk Conditional Access).

## 6. Compliance and exceptions

Compliance is verified through the control-test records and the periodic access review. Any exception (for example a location policy retained in report-only) is risk-assessed, time-bound and recorded in the risk register with an acceptance at the appropriate authority (GOV-RM-001 §7), as was done for CTR-IAM-004.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Access control and identity management | A.5.15, A.5.16, A.5.17, A.5.18 | PR.AA | R-01, R-02, R-06, R-19, R-21, R-29 |
| Privileged and authentication information | A.8.2, A.8.5 | PR.AA | R-02, R-19, R-20 |

## 8. Review

This policy is reviewed at least annually and on significant change, and is updated when the identity controls or their test records change. It holds no real tenant, subscription or object identifiers.
