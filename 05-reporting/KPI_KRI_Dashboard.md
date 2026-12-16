# KPI and KRI Dashboard: JackieSoton Logistics Ltd ISMS

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. Every value below is drawn from the real control-test records, configuration evidence and assurance artefacts cited; none is invented.

## Document control

| Field | Value |
| --- | --- |
| Document title | KPI and KRI Dashboard: JackieSoton Logistics Ltd ISMS |
| Reference | REP-KPI-001 |
| Version | 1.0 |
| Status | Issued (simulated ISMS) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Reporting date | 2026-12-16 |
| Reporting period | Project to date (build and assurance, 2026-11 to 2026-12) |
| Next report | At each management review |
| Related documents | the CTR records (CTR-IAM, CTR-CFG, CTR-DET), Statement_of_Applicability.md (ASR-SOA-001), ISO27001_Clause_4-10_Gap_Assessment.md (ASR-GAP-001), Mock_Internal_Audit_Report.md (ASR-AUD-001), Corrective_Action_Register.md (ASR-CAPA-001), Risk_Register.md (GOV-RR-001), the four framework views (ASR-CSF-001, ASR-CAF-001, ASR-CE-001) |

## 1. Purpose

This dashboard gives management a measured view of the ISMS. Key performance indicators (KPIs) show how well the security controls and the management system are performing. Key risk indicators (KRIs) show where residual risk sits and give early warning of exposure. Together they are the primary input to the clause 9.1 monitoring requirement and to the management review, and they help close the major nonconformity NC-01 by making ISMS performance measurable.

## 2. How to read the dashboard

Each indicator has a target, a current value and a RAG status. Green means the target is met, Amber means close or in progress, Red means a material gap. The current values are taken from the cited evidence as at the reporting date. A small number of operational metrics depend on a live query of the Sentinel workspace; the queries to refresh them are in the appendix, and the values shown are the last measured figures from the build.

## 3. Key performance indicators

| # | KPI | Target | Current | RAG | Source |
| --- | --- | --- | --- | --- | --- |
| K1 | Control-test pass rate (Layer B) | 100% of executed tests Pass or risk-accepted | 12 of 12 Pass, 1 risk-accepted (CTR-IAM-004) | Green | CTR-IAM, CTR-CFG, CTR-DET |
| K2 | SRV01 secure-configuration baseline compliance | 90% or above | 90% (299 of 334), up from 16% | Green | CTR-CFG-001 |
| K3 | CLIENT01 secure-configuration baseline compliance | 90% or above | 77% (327 of 425), up from 13% | Amber | CTR-CFG-002 |
| K4 | Multi-factor authentication coverage | 100% of users | 100% enforced by CA01 (break-glass excluded by design) | Green | CTR-IAM-001 |
| K5 | Privileged roles under just-in-time control | 100% of admin roles | All admin roles via PIM; no standing Global Admin except break-glass | Green | CTR-IAM-007 |
| K6 | Legacy authentication blocked | Blocked | Blocked and verified | Green | CTR-IAM-002 |
| K7 | Analytics-rule detection coverage | All planned rules firing | 6 of 6 rules validated by attack simulation, playbook confirmed end to end | Green | CTR-DET-002 |
| K8 | Telemetry source coverage | Identity and endpoint sources connected | Entra, Defender XDR and M365 connected; coverage KQL confirms data | Green | CTR-DET-001 |
| K9 | SoA control implementation (of applicable) | Rising towards target | 28 of 86 Implemented (33%); 78 of 86 addressed including Partially (91%) | Amber | ASR-SOA-001 |
| K10 | Management-system clause conformity | Rising towards full | 9 of 25 Met (36%); 21 of 25 Met or Partial (84%) | Amber | ASR-GAP-001 |
| K11 | Corrective actions on schedule | No overdue actions | 0 overdue; 3 of 14 already Closed | Green | ASR-CAPA-001 |
| K12 | Security awareness training completion | 100% of staff | 0% (programme not yet delivered) | Red | ASR-CAPA-001 CA-002 |

## 4. Key risk indicators

| # | KRI | Threshold (green) | Current | RAG | Risk link |
| --- | --- | --- | --- | --- | --- |
| R1 | Residual risks above appetite (High or Critical) | 0 | 0 at target residual; treatments partial so some not yet at target | Amber | GOV-RR-001 |
| R2 | Open major nonconformities | 0 | 1 (NC-01, check-act cycle) | Red | ASR-AUD-001 |
| R3 | Open minor nonconformities | Trending to 0 | 4 (NC-02 to NC-05), all with owned actions | Amber | ASR-CAPA-001 |
| R4 | Anonymous external sharing enabled | Disabled | Enabled ("Anyone" links allowed) | Red | R-22; CA-004 |
| R5 | Data loss prevention policies active | 1 or more | 0 (and gated by the current E3 licence) | Red | R-11, R-12; CA-004 |
| R6 | Backup restore tested against the BIA objectives | Tested within 12 months | Not tested; no scheduled regime | Red | R-23; CA-003 |
| R7 | Attack surface reduction in Block mode | Block | Audit only | Amber | R-07, R-15; CA-010 |
| R8 | Patch cadence evidenced (14-day for high and critical) | Evidenced | Not evidenced on the VMs | Amber | R-25; CA-011 |
| R9 | Active unresolved identity risk detections | 0 | 0 (test detections reviewed and dismissed) | Green | CTR-IAM-008 |
| R10 | Supplier security assessments completed | All in-scope suppliers | 0 completed | Amber | R-04, R-30; CA-005 |
| R11 | Overdue breach-notification exercise | Current | Tabletop completed; annual repeat scheduled | Green | R-24; CA-009 |

## 5. Commentary

The KPIs show a strong, well-evidenced technical build: control tests pass, the server baseline is at target, identity and detection controls are fully operating, and the corrective-action process has already closed three items with none overdue. The amber KPIs (CLIENT01 baseline at 77 percent, SoA implementation at 33 percent, clause conformity at 36 percent) reflect controls that are addressed but not yet fully implemented or operating, which is expected at the end of a build-and-document project.

The KRIs concentrate the real residual exposure into a small, named set: the check-act cycle (R2), the data-plane controls of anonymous sharing and data loss prevention (R4, R5), and backup testing (R6). These are the three Red areas and each has an owned corrective action (CA-001, CA-004, CA-003). The amber KRIs (ASR in Audit, patch cadence, supplier assessments) are hardening and assurance improvements already scheduled. Awareness (K12, Red) is the one clearly missing operational control and is the highest-value quick win for risk reduction.

## 6. Appendix: live-refresh queries

The operational metrics can be refreshed by running the following read-only KQL in the Sentinel workspace. They are drafts for the owner to run; nothing here is executed against the live workspace by the author of this document. The figures in the tables above are the last measured values from the build and should be re-stated from these queries at each management review while the workspace remains available.

Ingestion volume over the last 30 days, by table:

```kql
Usage
| where TimeGenerated > ago(30d)
| where IsBillable == true
| summarize GB = round(sum(Quantity) / 1000, 2) by DataType
| sort by GB desc
```

Security incidents raised over the last 30 days, by severity:

```kql
SecurityIncident
| where TimeGenerated > ago(30d)
| summarize arg_max(TimeGenerated, Severity, Status) by IncidentNumber
| summarize count() by Severity
```

Sign-in outcome ratio over the last 30 days (interactive and non-interactive):

```kql
union SigninLogs, AADNonInteractiveUserSignInLogs
| where TimeGenerated > ago(30d)
| extend Outcome = iff(ResultType == "0", "Success", "Failure")
| summarize count() by Outcome
```

Analytics-rule alert volume over the last 30 days, by rule:

```kql
SecurityAlert
| where TimeGenerated > ago(30d)
| where ProviderName == "ASI Scheduled Alerts"
| summarize Alerts = count() by AlertName
| sort by Alerts desc
```

## 7. Maintenance

This dashboard is refreshed for each management review and whenever a corrective action closes, so the RAG picture tracks real progress. As the KRIs move from Red and Amber towards Green, the residual-risk position in GOV-RR-001 is re-scored. The dashboard holds no real tenant, subscription or object identifiers.
