# Incident Response Plan: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. This plan governs the response to information security incidents in the simulated environment; a worked run of it is recorded in the incident write-up IR-001.

## Document control

| Field | Value |
| --- | --- |
| Document title | Incident Response Plan: JackieSoton Logistics Ltd |
| Reference | IR-PLAN-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead (acting Incident Response Lead) |
| Date issued | 2026-12-14 |
| Next review | 2027-12-14 (annual) or after any major incident |
| Related documents | Detection runbooks (BLD-DET-001, BLD-DET-002), Attack_Simulation_Runbook.md (BLD-SIM-001), Detection control-test records (CTR-DET-001, CTR-DET-002), Incident write-ups (03-operate/Incident_Writeups, IR-001 onward), ICO breach-notification tabletop (03-operate/Tabletop_ICO_Notification), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Business_Impact_Analysis.md (BIA-001), BCP_DR_Plan.md (BCP-DR-001), Statement of Applicability |

## 1. Purpose and scope

This plan defines how JackieSoton Logistics Ltd detects, triages, responds to, recovers from and learns from information security incidents affecting its Microsoft 365 and Azure environment and the data it holds. It turns the detection and response controls built in Layer B (the Microsoft Sentinel analytics rules AR-01 to AR-06, the Defender XDR incident queue, and the JSL-Notify-Enrich notification playbook) into a repeatable, auditable response process.

The scope is the information assets in the asset register (GOV-AR-001): the Entra ID directory and accounts, the Microsoft 365 services and the fulfilment and customer data they hold, the two lab hosts SRV01 and CLIENT01, the Microsoft Sentinel workspace jackie-sentinel, and the operator endpoints and identities. It covers security incidents of all origins (external attack, insider action, misconfiguration, malware, data exposure), and it defines when an incident becomes a personal-data breach that triggers the separate ICO notification process.

This plan satisfies the incident management controls of ISO/IEC 27001:2022 Annex A (A.5.24 to A.5.28, A.6.8) and operationalises the NIST CSF 2.0 Respond and Recover functions. It aligns the response lifecycle to NIST SP 800-61 and ISO/IEC 27035.

## 2. Objectives and principles

The response aims, in order of priority, to protect people and personal data, preserve the integrity and availability of fulfilment operations, contain and eradicate the threat, recover normal service, and capture evidence and lessons.

The guiding principles are these.

- Act on a defined severity, not on noise. Every alert is triaged against the classification in section 4 before effort is committed.
- Contain before eradicating, and preserve evidence before containing where the two conflict and the delay is safe.
- Keep a single source of truth. The Sentinel or Defender incident is the record of the response; actions and decisions are commented onto it in time order.
- Decide personal-data breach early. The clock for a regulator notification can start before the technical response is finished, so the breach assessment runs in parallel (section 9).
- Least privilege in response. Response actions that need elevated rights are performed under PIM just-in-time activation, and active-response automation is granted only the permissions it needs.
- Record honestly. A false positive, an authorised test and a near miss are all recorded with their determination; the value is in the decision and its evidence, not in a dramatic outcome.

## 3. Roles and responsibilities

JackieSoton is a small operator, so one person may hold several roles; the roles are kept distinct so the responsibilities are clear and so the plan scales.

- Incident Response Lead. Owns the incident end to end, sets and revises the severity, authorises containment and recovery actions, and signs off closure. In the lab this is the ISMS Project Lead.
- Analyst. Performs the triage and investigation in Sentinel and the Defender portal, runs the hunting queries, and proposes containment.
- System owner. Executes approved changes on the affected system (identity, endpoint or service), under PIM activation where elevation is needed.
- Data protection decision-maker. Assesses whether a personal-data breach occurred and owns the ICO and data-subject notification decision (section 9). In the lab this is the ISMS Project Lead acting as the data protection point of contact.
- Management and communications. Approves external communication and, for a real company, informs affected customers and the leadership. Recorded here for completeness.

An out-of-hours contact path and a contact list are maintained separately as live operational data and are not committed to the repository.

## 4. Incident definition and classification

An event is any observable occurrence in the environment. An alert is an event flagged by a detection as potentially significant. An incident is one or more alerts that a triage confirms as a genuine or suspected security event needing a response. A personal-data breach is an incident that leads to accidental or unlawful destruction, loss, alteration, unauthorised disclosure of, or access to personal data (UK GDPR Article 4(12)).

Severity is set at triage and revised as understanding improves. It drives the response time and the escalation.

| Severity | Definition | Example | Target response start |
| --- | --- | --- | --- |
| Critical (S1) | Confirmed compromise with active impact to personal data, admin control or fulfilment availability | Admin account takeover, ransomware encrypting data, confirmed data exfiltration | Immediate |
| High (S2) | Confirmed or strongly suspected compromise without yet-confirmed wide impact | Credential theft detected, successful intrusion on one host, Defender tampering by an unknown actor | Within 1 hour |
| Medium (S3) | Suspicious activity that may be a precursor or a contained attempt | Password spray detected, impossible travel, blocked exploitation attempt | Within 4 hours |
| Low (S4) | Minor or benign, including authorised tests and expected activity | A simulated test firing a detection, a single policy-violation alert | Within 1 business day |

The six analytics rules map to a starting severity: AR-03, AR-05 and AR-06 open at High and AR-01, AR-02 and AR-04 at Medium, as built in BLD-DET-002, and triage promotes or demotes from there.

## 5. The incident response lifecycle

The response follows four phases (NIST SP 800-61, consistent with ISO/IEC 27035).

Preparation. The standing controls that make response possible: the Sentinel analytics rules and watchlist, the Defender XDR connectors and endpoint telemetry, the notification playbook, the break-glass accounts, PIM for just-in-time elevation, the device and identity hardening baselines, and this plan with its classification and roles. Preparation is evidenced by Layer B (CTR-IAM, CTR-CFG, CTR-DET).

Detection and analysis. An incident is raised by an analytics rule (AR-01 to AR-06), a Defender XDR detection, the native Defender for Endpoint EDR, or a human report. The analyst confirms it is genuine, sets the severity, and establishes scope: which accounts, hosts, IPs and data are involved, whether any action succeeded, and over what time window. The procedure is in section 7.

Containment, eradication and recovery. Containment limits the spread (disable an account, revoke sessions, isolate a host, block an IP). Eradication removes the cause (reset credentials, remove persistence, close the exploited gap). Recovery restores normal, verified service and confirms the threat is gone. The standard actions are in section 8.

Post-incident activity. A review captures the timeline, the root cause, what worked, what did not, and the corrective actions, which are entered in the corrective-action register (Layer D). Metrics (section 11) are updated. Lessons feed back into Preparation, including detection tuning in BLD-DET-002.

## 6. Detection sources

Incidents are detected from the telemetry centralised in BLD-DET-001 and the detections built in BLD-DET-002.

- The six custom Sentinel analytics rules AR-01 to AR-06, covering identity attacks (spray and brute force, impossible travel, break-glass sign-in) and endpoint attacks (hardening and logging tampering, suspicious PowerShell, Defender tampering). Validated end to end in CTR-DET-002.
- Microsoft Defender XDR incidents and the native Defender for Endpoint EDR detections, which run alongside the custom rules and can corroborate them (as seen in CTR-DET-002, where one encoded-PowerShell behaviour was caught by both AR-04 and the native EDR).
- Microsoft Entra ID Protection risk detections (AADUserRiskEvents, AADRiskyUsers), surfaced through CA06 and CA07 and the workbook.
- The JSL-Notify-Enrich automation playbook, which on any JSL incident notifies the operator and writes an enrichment comment, so that no custom-rule incident sits unseen.
- Human reports, for events no detection covers.

## 7. Triage and analysis procedure

On a new incident, the analyst works through the following, recording each step as an incident comment.

- Read the incident: the rule or detection that fired, the entities (account, host, IP, process), the time window, and the playbook enrichment.
- Confirm it is genuine. Separate an authorised test or known-good activity from a real event. Check whether the source IP, account or process is already known and expected.
- Establish scope with hunting. Determine which accounts and hosts are affected, and crucially whether any malicious action succeeded. For an identity incident, the key question is whether a failed-attempt pattern was followed by a successful sign-in from the same source to a targeted account, and whether that source is otherwise legitimate.
- Set or revise the severity (section 4).
- Decide the personal-data breach question (section 9) in parallel if any personal data is potentially involved.
- Record a determination: true positive, benign positive (real activity, authorised or expected), or false positive (the detection misfired), with the evidence.

Representative hunting queries are kept with the detection runbook (BLD-DET-002) and the simulation runbook (BLD-SIM-001); the worked queries for the first incident are in IR-001.

## 8. Containment, eradication and recovery actions

The actions below are the standard playbook; the response selects those that fit the incident. Actions needing elevation are performed under PIM activation. Active-directory-write actions are performed by the operator, not by the notification playbook, which holds no write permission by design.

Identity incidents (account takeover, spray, risky sign-in).
- Contain: disable the account or block sign-in, revoke the account's refresh tokens and sessions, and block the source IP at Conditional Access (a named location) if it is hostile and not shared with legitimate users.
- Eradicate: reset the password, re-register or reset the authentication methods, and review and remove any attacker-added methods, app consents or mailbox rules.
- Recover: re-enable the account with phishing-resistant MFA enforced, confirm no residual access, and monitor for re-attempts.

Endpoint incidents (malware, suspicious execution, tampering).
- Contain: isolate the device in Defender for Endpoint, and stop the malicious process.
- Eradicate: remove the malware and any persistence, confirm Tamper Protection and Defender are intact, and re-apply the configuration baseline if it was reverted.
- Recover: release the device from isolation after a clean scan, and confirm the ASR and Defender controls are back in force.

Data exposure incidents.
- Contain: remove the exposure (revoke the share, restrict the resource), and preserve the access logs.
- Eradicate and recover: close the misconfiguration, and run the personal-data breach assessment (section 9).

For a destructive incident (ransomware), recovery draws on the business continuity and disaster recovery plan (BCP-DR-001), restoring from a verified clean copy and meeting the RTO and RPO set for the affected service in the business impact analysis (BIA-001).

## 9. Communication, escalation and breach notification

Internal escalation follows the severity: S1 and S2 are escalated to the Incident Response Lead and management immediately; S3 is handled by the analyst with the Lead informed; S4 is logged.

The personal-data breach assessment runs in parallel with the technical response whenever personal data may be involved. If a breach is confirmed and it is likely to result in a risk to individuals, JackieSoton notifies the Information Commissioner's Office without undue delay and not later than 72 hours after becoming aware (UK GDPR Article 33); where the risk to individuals is high, the affected individuals are also informed (Article 34). The breach assessment, the decision and the notification content are produced through the ICO breach-notification tabletop process (03-operate/Tabletop_ICO_Notification) and recorded in the breach register. The 72-hour clock starts at awareness of a likely breach, not at the end of the technical response, which is why the assessment is not deferred.

External technical communication (to a customer, a partner or the public) is approved by management before release. Contact details and notification templates are kept as live operational data.

## 10. Evidence handling

Evidence is preserved so that an incident can be reconstructed and, if needed, support a regulatory or legal process (ISO/IEC 27001 A.5.28). The Sentinel and Defender telemetry is retained in the workspace with its own retention, outside the reach of a compromised endpoint. Incident comments record actions and decisions in time order. Exported evidence is sanitised before it leaves the controlled environment or is committed to the portfolio repository: tenant, subscription and workspace identifiers, device identifiers, IP addresses and real account names are masked, consistent with the project's publishing rules. The integrity and source of each exported item are noted in the write-up.

## 11. Post-incident review and metrics

After closure, a short review records the timeline, the root cause, the effectiveness of detection and response, and the corrective actions. Corrective actions are entered in the Layer D corrective-action register and tracked to completion; detection tuning is fed back into BLD-DET-002.

The response is measured by a small set of indicators, reported in the Layer D KPI and KRI dashboard: the number of incidents by severity and determination, the mean time to detect, the mean time to triage, the mean time to contain, the proportion of incidents enriched by the playbook, and the number of corrective actions open and overdue.

## 12. Testing and maintenance

The plan is exercised at least annually, and after any significant change to the environment or the threat landscape. The Layer B attack simulation (BLD-SIM-001) and the first worked incident (IR-001) are the first exercise. The ICO breach-notification tabletop (Day 15) exercises the breach-decision path. The plan is reviewed on the schedule in the document control block and updated with the lessons from each exercise and real incident.

## 13. Control and framework mapping

| This plan delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| A governed incident response process | A.5.24 Planning and preparation, A.5.26 Response | RS.MA, RS.AN | R-01, R-02, R-07, R-10, R-15 |
| Event assessment and decision | A.5.25 Assessment and decision on events | RS.AN-03, DE.AE | R-01, R-07, R-15 |
| Learning from incidents | A.5.27 Learning from incidents | RS.AN, ID.IM | all monitored risks |
| Evidence collection | A.5.28 Collection of evidence | RS.AN | R-10 |
| Readiness of ICT for continuity | A.5.29, A.5.30 (continuity, see BCP-DR-001 and BIA-001) | RC.RP, RC.CO | R-16, R-23 |
| Response during a disruption | A.6.8 Information security event reporting (people) | RS.CO | R-09, R-16 |

Deliverables that complete the Layer C operate-and-respond picture are the business impact analysis (BIA-001) and the business continuity and disaster recovery plan (BCP-DR-001), and the ICO breach-notification tabletop. The first worked application of this plan is IR-001 in 03-operate/Incident_Writeups.
