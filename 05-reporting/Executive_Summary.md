# Executive Summary: Information Security Programme, JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. A mock internal audit is not ISO 27001 certification.

## Document control

| Field | Value |
| --- | --- |
| Document title | Executive Summary: Information Security Programme |
| Reference | REP-ES-001 |
| Version | 1.0 |
| Status | Issued (simulated ISMS) |
| Classification | Internal |
| Prepared by | ISMS Project Lead |
| Audience | Managing Director and senior management (simulated) |
| Date | 2026-12-16 |
| Related documents | the full ISMS document set in folders 01-govern to 05-reporting |

## 1. Purpose of this summary

This summary gives senior management a one-read view of the information security programme: what was done, where the organisation stands, what the main risks are, and what is recommended next. The detail sits in the referenced artefacts; this document is the management-level account.

## 2. What the programme delivered

The organisation established a working information security management system and the technical controls it governs, and evidenced both with real data rather than assertions.

- A governance foundation was put in place: the business case, the ISMS scope, a risk assessment methodology, an asset register of 28 valued assets, a STRIDE threat model, a scored register of 30 risks, a treatment plan and a suite of eight approved policies.
- The Microsoft environment was hardened and the controls were tested. Identity was secured with multi-factor authentication, Conditional Access, just-in-time privileged access and risk-based protection, all passing their control tests. Windows endpoints were hardened against recognised baselines, moving the server from 16 to 90 percent and the client from 13 to 77 percent baseline compliance. Detection was engineered in Microsoft Sentinel with six analytics rules, a monitoring workbook and an automated response playbook, all validated end to end by a controlled attack simulation.
- The controls were exercised, not just built: a real security incident was worked through the incident response plan, a business impact analysis and continuity and disaster-recovery plans were produced, and an ICO breach-notification tabletop was run.
- The control set was assured against four frameworks (ISO/IEC 27001:2022, NIST CSF 2.0, the NCSC Cyber Assessment Framework and Cyber Essentials v3.3), a Statement of Applicability was produced across all 93 Annex A controls, and a mock internal audit, a corrective-action register and a risk-control-evidence traceability matrix were completed.

## 3. Where the organisation stands

The security posture is strong where it matters most to a logistics operator, and the remaining work is a defined, short list rather than a broad weakness.

- Strengths: identity and access control, privileged access management, endpoint and server hardening, logging, monitoring and detection, and incident response are all implemented and evidenced. These are the controls that defend against the most likely attacks, account takeover, ransomware and privilege abuse.
- The ISMS is well documented and its risk picture is complete and traceable. Every one of the 30 risks is treated and linked to evidence.
- The gap is concentrated in the management cycles and a few specific controls: the internal audit, management review and corrective-action cycles are only now starting to operate (raised as a single major audit finding), security awareness training has not yet been delivered, backups are not yet scheduled and restore-tested, anonymous external file sharing is not restricted and there is no data loss prevention, and supplier security assurance is not yet in place.

## 4. The main risks to be aware of

Three residual exposures warrant management attention now.

- Data exposure through sharing. Company and personal data, including payroll and special-category data, can currently be shared through anonymous links, and there is no data loss prevention control. This is the highest-priority remediation and is the same weakness the breach tabletop demonstrated.
- Recovery readiness. Backups rely on platform retention and ad-hoc copies rather than a scheduled, tested regime, so recovery from a ransomware or data-loss event is not yet assured against the agreed recovery times.
- The human factor. Security awareness training has not been delivered, which leaves phishing, the most common attack route, insufficiently addressed.

## 5. Recommendation

The programme recommends proceeding to operate the management cycles and to close the short list of control gaps, in this order of priority: restrict external and anonymous sharing and plan data loss prevention; deliver security awareness training and a phishing simulation; implement scheduled, tested backups; and stand up the management review and internal audit cadence that the corrective-action register and KPI dashboard now support. Each action has an owner and a target date in the corrective-action register. On present evidence the organisation is not yet ready for an ISO 27001 certification audit, but the distance to readiness is a small, well-understood set of operating activities, not missing controls or documentation.

## 6. Closing statement

The organisation moved in a single programme from no formal security management to a hardened, monitored environment wrapped in a documented, risk-driven ISMS with real control evidence. Completing the management cycles and the short remediation list would bring it to certification readiness and, more importantly, would reduce the real residual risk to the business to within its stated appetite.
