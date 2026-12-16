# Backup Policy: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Backup Policy: JackieSoton Logistics Ltd |
| Reference | GOV-POL-005 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Approved by | Managing Director |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Information Security Policy (GOV-POL-001), Business_Impact_Analysis.md (BIA-001), BCP_DR_Plan.md (BCP-DR-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001 §3.7) |

## 1. Purpose

This policy sets the requirements for backing up and recovering information so that the company can restore its data and services within the recovery objectives set in the business impact analysis (BIA-001) after a loss, corruption or ransomware event. It implements the backup and continuity treatment in GOV-RTP-001 §3.7 and Annex A controls A.8.13 (information backup), A.8.14 (redundancy of processing facilities) and A.5.29 (information security during disruption).

## 2. Scope

This policy applies to the data and systems within the ISMS scope whose loss would affect a critical process (BIA-001): Microsoft 365 data (Exchange, SharePoint, OneDrive, Teams), the Entra ID directory configuration, the Azure virtual machines SRV01 and CLIENT01, the Microsoft Sentinel workspace, and the data held in the line-of-business SaaS systems under the shared-responsibility model.

## 3. Policy statements

- Each system within scope has a defined recovery point objective (RPO) and recovery time objective (RTO), taken from the business impact analysis (BIA-001 §6), and the backup arrangements are designed to meet them.
- Microsoft 365 data is protected by the platform's native retention, version history and recycle bin, which provide a near-real-time recovery point for cloud-resident data; the configured retention windows are confirmed and recorded so the achievable RPO is known.
- Entra ID directory objects are recoverable from the soft-deleted state within the retention window, and the identity configuration is rebuildable from the identity build runbooks.
- The Azure virtual machines are protected by a scheduled recovery point (a periodic disk snapshot or Azure Backup), in addition to any ad hoc pre-change snapshot, so that a current recovery point exists independently of a planned change.
- The company-held data in the SaaS systems is recovered by the vendor under the service agreement; where the vendor RPO does not meet the business requirement, a periodic company-held export is taken (for example the pre-payroll-run export in BCP-DR-001 §5).
- Backups and recovery points are protected against the same event they guard against: they are isolated or immutable where supported, so that ransomware or an administrative compromise cannot destroy them, and access to them follows least privilege.
- Recovery is tested on a defined cadence, at least annually, and the test result, including any RTO or RPO shortfall, is recorded; an untested backup is not relied upon.

## 4. Roles and responsibilities

- The ISMS Project Lead owns this policy, the backup configuration and the restore testing.
- System owners confirm the recovery objectives for their systems and participate in restore tests.
- The managed service provider supports the implementation and testing of backups.
- All users store business information in the managed, backed-up locations rather than only on local devices.

## 5. Implementation and evidence

The recovery mechanisms available in the environment are set out and, where demonstrated, evidenced in the continuity documents. Microsoft 365 and Entra native recovery, the Azure disk-snapshot path (demonstrated as a rollback point in BLD-CFG-001 and BLD-CFG-002), the Sentinel 90-day retention (BLD-DET-001) and the rebuild-from-runbook route for configuration are described in BCP-DR-001 §7. The principal outstanding action required by this policy, moving the virtual machine and accounting recovery points onto a scheduled, tested cadence, is recorded in BCP-DR-001 §10 and the corrective-action register as the practical treatment of R-23.

## 6. Compliance and exceptions

Compliance is verified by the annual restore test and by confirmation that a current recovery point exists for each in-scope system. Any system whose backup does not yet meet its RPO or RTO is recorded as a gap with a remediation date. Exceptions are authorised by the ISMS Project Lead and recorded.

## 7. Control, risk and framework mapping

| This policy delivers | ISO/IEC 27001:2022 Annex A | NIST CSF 2.0 | Risks (GOV-RR-001) |
| --- | --- | --- | --- |
| Information backup | A.8.13 | PR.DS, RC.RP | R-15, R-23 |
| Redundancy of processing facilities | A.8.14 | PR.IR, RC.RP | R-16, R-17 |
| Security during disruption | A.5.29 | RC.RP | R-15, R-23 |

## 8. Review

This policy is reviewed at least annually and on significant change, and is updated as the scheduled backup and restore testing are implemented. It holds no real tenant, subscription or object identifiers.
