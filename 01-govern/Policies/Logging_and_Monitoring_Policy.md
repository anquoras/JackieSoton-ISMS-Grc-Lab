# Logging and Monitoring Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The controls in this policy are implemented and tested in that environment; the evidence is cited in section 5.

## Document control

| Field | Value |
| --- | --- |
| Document title | Logging and Monitoring Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-006 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), Defender and Sentinel onboarding runbook (BLD-DET-001), analytics rules runbook (BLD-DET-002), detection control-test records (CTR-DET-001, CTR-DET-002), Incident Management Policy (GOV-POL-007), Risk_Treatment_Plan.md (GOV-RTP-001 §3.3) |

## 1. Purpose

This policy sets the requirements for logging security-relevant events, protecting the log record, and monitoring it for signs of compromise, so that incidents are detected and can be investigated. It implements the logging and detection treatment in GOV-RTP-001 §3.3 and Annex A controls A.8.15 (logging) and A.8.16 (monitoring activities).

## 2. Scope

This policy applies to the identity, endpoint and cloud-service telemetry within the ISMS scope: Microsoft Entra ID sign-in, audit and risk logs, Microsoft 365 activity, and Microsoft Defender for Endpoint device telemetry from SRV01 and CLIENT01, centralised in the Microsoft Sentinel workspace.

## 3. Policy statements

- Security-relevant events are logged, including authentication and sign-in, privileged activity and configuration change, endpoint process, logon and network events, and detection alerts.
- Logs are centralised in the Microsoft Sentinel workspace and retained for a defined period (90 days in the current configuration) so that an incident can be investigated and evidence preserved beyond the reach of a compromised endpoint.
- Access to the logging platform is restricted on least privilege, and the integrity of the log record is protected; any attempt to disable or tamper with logging is itself a monitored and alertable event (treating R-10).
- The environment is monitored by analytics rules that detect identity and endpoint attacks, each resting on a log source confirmed to carry data, and each raising an incident with the entities involved.
- Incidents raised by monitoring are triaged and handled under the incident management policy (GOV-POL-007), and a notification playbook ensures no custom-rule incident goes unseen.
- Detection coverage and rule performance are reviewed, and rules are tuned from incident and exercise lessons.
- Monitoring is conducted for security purposes in a manner consistent with the company's privacy obligations and the acceptable use policy.

## 4. Roles and responsibilities

- The ISMS Project Lead owns the logging and monitoring configuration, the analytics rules and the workspace, and reviews coverage.
- The analyst role triages the incidents the monitoring raises.
- System owners ensure their systems forward the required telemetry.

## 5. Implementation and evidence

The logging and monitoring controls are implemented through the detection build and evidenced by the detection control-test records.

- Telemetry onboarding and centralisation are implemented through BLD-DET-001 and evidenced by CTR-DET-001 (Pass), which confirmed live data in the endpoint and identity tables in the Sentinel workspace and the 90-day retention.
- The six analytics rules, the monitoring workbook and the notification playbook are implemented through BLD-DET-002, and their detection was validated end to end by the attack simulation and recorded in CTR-DET-002 (Pass), including the rule that detects an attempt to tamper with Defender (AR-06) and the rule for hardening and logging tampering (AR-03), which operationalise the protection of the log and control record.

## 6. Compliance and exceptions

Compliance is verified through the detection control-test records and the coverage review. A gap in a log source (for example a table not yet ingested) is recorded with the reason and a plan, as was done for the registry table and the Office activity table. Exceptions are authorised by the ISMS Project Lead and recorded.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Logging of security events | A.8.15 | DE.CM, PR.PS | R-10 |
| Monitoring and detection | A.8.16 | DE.CM, DE.AE | R-01, R-02, R-07, R-10, R-15 |

## 8. Review

This policy is reviewed at least annually and on significant change, and is updated as detection coverage and rules change. It holds no real tenant, subscription or object identifiers.
