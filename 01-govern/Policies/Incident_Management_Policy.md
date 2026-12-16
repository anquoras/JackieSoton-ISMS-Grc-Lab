# Incident Management Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Incident Management Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-007 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or after any major incident |
| Related documents | Information Security Policy (GOV-POL-001), Incident_Response_Plan.md (IR-PLAN-001), Incident write-up IR-001, ICO breach-notification tabletop (TT-ICO-001), Breach_Register.md (BR-001), Logging and Monitoring Policy (GOV-POL-006), Risk_Treatment_Plan.md (GOV-RTP-001 §3.7) |

## 1. Purpose

This policy sets the requirements for managing information security incidents and personal-data breaches, so that they are detected, reported, assessed, responded to and learned from, and so that regulatory notification obligations are met. It implements the incident response treatment in GOV-RTP-001 §3.7 and Annex A controls A.5.24 to A.5.28 and A.6.8.

## 2. Scope

This policy applies to all information security incidents affecting the ISMS scope, of any origin (external attack, insider action, misconfiguration, malware, data exposure), and to all people who may detect or report one.

## 3. Policy statements

- A governed incident response process is maintained, planned and resourced in advance, and set out in the incident response plan (IR-PLAN-001).
- Every person reports a suspected incident promptly through the defined channel; reporting in good faith is encouraged and is never penalised (A.6.8).
- Incidents are assessed and classified by severity at triage and are responded to within the target times for their severity, with the Sentinel or Defender incident kept as the single source of truth.
- The response contains, eradicates and recovers from the incident, preserving evidence where it can be done safely, and uses just-in-time privileged access for actions that need elevation.
- Whether an incident is a personal-data breach is decided early and in parallel with the technical response. Where a breach is likely to result in a risk to individuals, the company notifies the Information Commissioner's Office without undue delay and not later than 72 hours after becoming aware (UK GDPR Article 33), and where the risk is high it also informs the affected individuals (Article 34).
- All personal-data breaches are recorded in the breach register (BR-001), whether or not they are notified, with the decision and its basis retained for accountability (Article 33(5)).
- Every incident is followed by a review that captures the timeline, the root cause and the lessons, and raises corrective actions that are tracked to completion and fed back into detection and controls.
- The incident and breach process is exercised at least annually.

## 4. Roles and responsibilities

- The ISMS Project Lead is the Incident Response Lead and the data protection point of contact, owns this policy and the response plan, and decides notification.
- The analyst triages and investigates; system owners execute approved containment and recovery.
- Management approves external communication and is informed of high-severity incidents.
- All users report suspected incidents promptly.

## 5. Implementation and evidence

The procedure that operationalises this policy is the incident response plan (IR-PLAN-001), which defines the lifecycle, severity classification, roles, detection sources, triage, containment and recovery actions, the breach-notification interface and the metrics. The process has been exercised and evidenced.

- The first worked incident, IR-001, ran a real detection (the Day 12 account-takeover case) through the full process and reached a benign-positive determination with hunting evidence, demonstrating triage, scoping and the determination record.
- The ICO breach-notification tabletop (TT-ICO-001) exercised the breach-decision path on a simulated exposure, producing a breach register entry (BR-001) and a mock ICO notification within the 72-hour window, demonstrating the Article 33 and 34 decisions.
- Detection and notification are provided by the monitoring controls (GOV-POL-006, BLD-DET-002, CTR-DET-002) and the notification playbook.

## 6. Compliance and exceptions

Compliance is verified through the incident records, the breach register, the exercise records and the corrective-action register. There are no standing exceptions to the duty to report and assess incidents. The out-of-hours contact path and contact list are held as live operational data.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | UK legal basis | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- | --- |
| Incident management planning and response | A.5.24, A.5.26 | UK GDPR Art 33, 34 | RS.MA, RS.CO | R-24 |
| Assessment and decision on events | A.5.25 | UK GDPR Art 4(12) | RS.AN | R-24 |
| Learning from incidents | A.5.27 | n/a | ID.IM | all monitored risks |
| Collection of evidence | A.5.28 | n/a | RS.AN | R-10 |
| People reporting of events | A.6.8 | n/a | RS.CO | R-28 |

## 8. Review

This policy is reviewed at least annually and after any major incident, and is updated with the lessons from each exercise and real incident. It holds no real tenant, subscription or object identifiers.
