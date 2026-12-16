# Secure Configuration Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The controls in this policy are implemented and tested in that environment; the evidence is cited in section 5.

## Document control

| Field | Value |
| --- | --- |
| Document title | Secure Configuration Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-008 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), SRV01 hardening runbook (BLD-CFG-001), CLIENT01 Intune hardening runbook (BLD-CFG-002), CLIENT01 ASR and CFA runbook (BLD-CFG-003), secure configuration control-test records (CTR-CFG-001, CTR-CFG-002), Risk_Treatment_Plan.md (GOV-RTP-001 §3.2) |

## 1. Purpose

This policy sets the requirements for configuring systems securely, keeping them hardened against a recognised baseline, and managing technical vulnerabilities, so that the attack surface is reduced and exploitation is made harder. It implements the endpoint and configuration treatment in GOV-RTP-001 §3.2 and Annex A controls A.8.9 (configuration management), A.8.8 (management of technical vulnerabilities) and A.8.7 (protection against malware).

## 2. Scope

This policy applies to the servers and client devices within the ISMS scope, represented in the lab by SRV01 (Windows Server 2022) and CLIENT01 (Windows 11), standing in for the wider server and desktop estate, and to the endpoint protection controls on them.

## 3. Policy statements

- Systems are configured to a documented secure baseline before use: the Microsoft Security Baseline for the server and the Intune security baseline for Windows clients, with deviations recorded and justified.
- The configuration is measured against the baseline, and the before-and-after state and the residual deviations are recorded as evidence, so that hardening is demonstrated rather than assumed.
- Each residual deviation from the baseline is explained, and any deliberately weaker-than-baseline setting is risk-assessed and accepted at the appropriate authority and recorded (for example the settings retained for Azure remote management).
- Endpoints run Microsoft Defender for Endpoint in active mode with real-time protection, with Tamper Protection enabled so that the protection cannot be disabled locally, and with attack surface reduction rules and controlled folder access applied.
- Changes to the baseline or to endpoint protection are change-controlled and are delivered through the managed channel (Microsoft Security Compliance Toolkit for the server, Intune for the client), not by ad hoc local change, with a rollback point taken before a significant change.
- Technical vulnerabilities are identified and remediated on a risk-based timescale through patching and configuration, and systems are kept supported and up to date.
- Administrative and recovery access to systems is retained safely (a break-glass local administrator and an out-of-band recovery path), so that a hardening change cannot lock out all management, a lesson recorded in the client hardening runbook.

## 4. Roles and responsibilities

- The ISMS Project Lead owns this policy, the baselines and the endpoint protection configuration, and runs the measurement and evidence capture.
- The managed service provider supports patching and configuration.
- System owners confirm the configuration of their systems at review.

## 5. Implementation and evidence

The secure configuration controls are implemented through the hardening runbooks and evidenced by the secure configuration control-test records.

- The server baseline is implemented through BLD-CFG-001 and evidenced by CTR-CFG-001 (Pass): Policy Analyzer measured 282 settings not compliant before and 35 residual after, 247 settings remediated (16 per cent to 90 per cent compliant), with the residuals and the two risk-accepted deviations explained.
- The client baseline is implemented through BLD-CFG-002 and evidenced by CTR-CFG-002 (Pass): the Intune security baseline raised compliance from 12.7 per cent to 76.9 per cent (273 settings remediated, no regressions), with the on-device verification of Defender and virtualisation-based security.
- Attack surface reduction and controlled folder access are implemented through BLD-CFG-003 and recorded in CTR-CFG-002: a dedicated Intune ASR policy, confirmed on the device, with the rules in Audit across the observation window and the higher-value rules promoted to Block afterwards. Tamper Protection blocking a local change to Defender was demonstrated in the attack simulation (CTR-DET-002).

## 6. Compliance and exceptions

Compliance is verified through the before-and-after measurement and the control-test records, re-run after significant change. Every deviation from the baseline is recorded, and a deliberately weaker setting is risk-assessed, time-bound and accepted at the appropriate authority (GOV-RM-001 §7). Exceptions are authorised by the ISMS Project Lead and recorded.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Secure configuration management | A.8.9 | PR.PS, ID.AM | R-18, R-25, R-29 |
| Management of technical vulnerabilities | A.8.8 | ID.RA, PR.PS | R-18, R-25 |
| Protection against malware | A.8.7 | PR.PS, DE.CM | R-07, R-15 |

## 8. Review

This policy is reviewed at least annually and on significant change, and is updated as the baselines, the ASR rule set and the control-test records change. It holds no real tenant, subscription or object identifiers.
