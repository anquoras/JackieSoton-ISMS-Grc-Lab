# Reading Guide: How to Navigate This Repository

This repository holds about 50 documents and more than 70 evidence files, so it can look overwhelming on first visit. This guide tells you what the project is, which files to open first for the time you have, and how the documents connect to each other.

> JackieSoton Logistics Ltd is a fictional company. The Microsoft environment behind it (tenant, Azure subscription, two virtual machines) was real and owned by the author, so the configurations, test results, detections and screenshots are genuine. The business facts, people and figures about the company are invented. A mock internal audit is not ISO 27001 certification.

## 1. The project in one minute

A real Microsoft security environment was built, hardened and monitored, then wrapped in an information security management system (ISMS) aligned to ISO/IEC 27001:2022. The point of the project is traceability: every business risk is linked to the control that treats it, the test that proves the control works, and the real evidence from the live environment.

The work runs in four layers, and the numbered folders follow them:

| Layer | Question it answers | Folder |
| --- | --- | --- |
| A. Govern | What must be protected, and from what? | `01-govern/` |
| B. Build | Which controls were built, and do they work? | `02-build/` |
| C. Operate and respond | What happens when something goes wrong? | `03-operate/` |
| D. Assure and report | How does it measure against the standards? | `04-assure/`, `05-reporting/` |

Headline results, all taken from real evidence:

| Area | Result |
| --- | --- |
| Control testing | 12 control tests; every one passed or was formally risk-accepted (one) |
| Server hardening | SRV01 baseline compliance raised from 16% to 90% |
| Client hardening | CLIENT01 baseline compliance raised from 13% to 77% |
| Detection | 6 of 6 custom Sentinel detection rules fired during a controlled attack simulation |
| ISO 27001 coverage | All 93 Annex A controls assessed: 28 Implemented, 50 Partially, 8 Planned, 7 Not applicable |
| Mock internal audit | 1 major and 4 minor nonconformities, 4 observations; assessed as not yet ready for certification, with a defined path |

The verdicts are deliberately honest. Where something is Partial, a Gap, or not ready, the documents say so and name the action that fixes it.

## 2. Choose your reading path

Pick the row that matches you. Each path is ordered, so stop whenever you have seen enough.

| If you are | Time | Open these, in order |
| --- | --- | --- |
| A recruiter or non-technical reader | 5 minutes | [Portfolio_Summary.md](05-reporting/Portfolio_Summary.md), then [Executive_Summary.md](05-reporting/Executive_Summary.md) |
| A hiring manager or GRC practitioner | 30 minutes | [Executive_Summary.md](05-reporting/Executive_Summary.md), [Risk_Register.md](01-govern/Risk_Register.md) (skim the table), [Mock_Internal_Audit_Report.md](04-assure/Mock_Internal_Audit_Report.md), [Certification_Readiness_Report.md](05-reporting/Certification_Readiness_Report.md) |
| A SOC analyst or detection engineer | 30 to 45 minutes | [Analytics_Rules_Workbook_Playbook_Runbook.md](02-build/detection/Analytics_Rules_Workbook_Playbook_Runbook.md) (the rule catalogue and KQL), [Attack_Simulation_Runbook.md](02-build/detection/Attack_Simulation_Runbook.md), [Detection_Control_Test_Records.md](02-build/detection/control-tests/Detection_Control_Test_Records.md), [IR-001_Attempted_Account_Takeover.md](03-operate/Incident_Writeups/IR-001_Attempted_Account_Takeover.md) |
| An identity or endpoint engineer | 30 minutes | [Identity_Control_Test_Records.md](02-build/identity/control-tests/Identity_Control_Test_Records.md), [Entra_Identity_Hardening_Runbook.md](02-build/identity/Entra_Identity_Hardening_Runbook.md), [Secure_Configuration_Control_Test_Records.md](02-build/hardening/control-tests/Secure_Configuration_Control_Test_Records.md), [SRV01_Secure_Configuration_Runbook.md](02-build/hardening/SRV01_Secure_Configuration_Runbook.md) |
| An ISO 27001 auditor or assessor | 1 hour or more | [Statement_of_Applicability.md](04-assure/Statement_of_Applicability.md), [ISO27001_Clause_4-10_Gap_Assessment.md](04-assure/ISO27001_Clause_4-10_Gap_Assessment.md), [Mock_Internal_Audit_Report.md](04-assure/Mock_Internal_Audit_Report.md), [Corrective_Action_Register.md](04-assure/Corrective_Action_Register.md), [Management_Review_Minutes.md](04-assure/Management_Review_Minutes.md), [Traceability_Matrix.md](04-assure/Traceability_Matrix.md) |

## 3. How the pieces connect

Almost every document is one link in the same chain. Once you see the chain, the number of files stops mattering.

```text
Company and context        01-govern   Who the company is, what is in scope
        |
Risks (R-01 to R-30)       01-govern   What could go wrong, scored 5x5
        |
Treatment plan             01-govern   Which control will reduce each risk
        |
Build runbook (BLD-...)    02-build    How the control was built in the real environment
        |
Control test (CTR-...)     02-build    Did it work? Pass, Partial or Fail, with evidence
        |
Evidence                   images/, evidence/   Sanitised screenshots and exports
        |
Operate and respond        03-operate  Incident, continuity and breach exercises
        |
Framework views            04-assure   The same controls mapped to ISO 27001, NIST CSF, NCSC CAF, Cyber Essentials
        |
Audit and corrective action 04-assure  Findings, root causes, owners and due dates
        |
Reporting                  05-reporting  KPIs and KRIs, executive summary, readiness verdict
```

### Worked example: follow one risk end to end

Risk R-01 is credential phishing that leads to account takeover. You can follow it through the whole repository:

1. [Risk_Register.md](01-govern/Risk_Register.md) scores R-01 at 16 (High) and sets a target residual of 8 (Medium).
2. [Risk_Treatment_Plan.md](01-govern/Risk_Treatment_Plan.md) chooses multi-factor authentication, Conditional Access and Identity Protection as the treatment.
3. [Entra_Identity_Hardening_Runbook.md](02-build/identity/Entra_Identity_Hardening_Runbook.md) (BLD-IAM-001) builds Conditional Access policy CA01, which requires MFA for all users.
4. [Identity_Control_Test_Records.md](02-build/identity/control-tests/Identity_Control_Test_Records.md) records test CTR-IAM-001 as Pass.
5. [evidence/ca-policies-asbuilt-SANITISED.json](evidence/ca-policies-asbuilt-SANITISED.json) is the sanitised export of the policies as built.
6. Detection rule AR-01 (password spray) in the analytics runbook watches for the same attack, and it fired during the attack simulation recorded in CTR-DET-002.
7. [IR-001_Attempted_Account_Takeover.md](03-operate/Incident_Writeups/IR-001_Attempted_Account_Takeover.md) works a real incident raised by that rule through the incident response plan.
8. [Traceability_Matrix.md](04-assure/Traceability_Matrix.md) shows the R-01 row: controls A.5.17 and A.8.5, verdict Pass, residual 8 (Medium), and the open action that remains (staff awareness training).

Every one of the 30 risks can be followed the same way using the traceability matrix as the index.

## 4. Folder map

| Folder | What it contains | Start with |
| --- | --- | --- |
| `00-overview/` | Reserved for overview material; currently empty, because the overview lives in the README and this guide | [README.md](README.md) |
| `01-govern/` | Business case, company profile, scope, context, interested parties, risk method, asset register, STRIDE threat model, risk register, treatment plan | [Company_Profile.md](01-govern/Company_Profile.md), then [Risk_Register.md](01-govern/Risk_Register.md) |
| `01-govern/Policies/` | Eight policies: the apex Information Security Policy and seven topic policies, each tied to the control it governs | [Information_Security_Policy.md](01-govern/Policies/Information_Security_Policy.md) |
| `02-build/identity/` | Entra ID hardening, privileged identity management, Identity Protection, and their control tests | `control-tests/Identity_Control_Test_Records.md` |
| `02-build/hardening/` | Windows Server and Windows 11 hardening, attack surface reduction, and their control tests with before-and-after scores | `control-tests/Secure_Configuration_Control_Test_Records.md` |
| `02-build/detection/` | Defender XDR and Sentinel onboarding, six KQL detection rules, workbook, response playbook, attack simulation, and their control tests | `control-tests/Detection_Control_Test_Records.md` |
| `03-operate/` | Incident response plan, a worked incident, business impact analysis, continuity and disaster recovery plan | [Incident_Response_Plan.md](03-operate/Incident_Response_Plan.md) |
| `03-operate/Tabletop_ICO_Notification/` | A UK GDPR 72-hour breach-notification exercise, a breach register and a mock ICO notification that was never sent | [ICO_Breach_Tabletop.md](03-operate/Tabletop_ICO_Notification/ICO_Breach_Tabletop.md) |
| `04-assure/` | Framework mappings, Statement of Applicability, clause gap assessment, mock audit, audit programme, management review, corrective actions, traceability matrix | [Mock_Internal_Audit_Report.md](04-assure/Mock_Internal_Audit_Report.md) |
| `05-reporting/` | KPI and KRI dashboard, executive summary, certification-readiness report, portfolio summary | [Executive_Summary.md](05-reporting/Executive_Summary.md) |
| `images/` | Sanitised screenshots cited as evidence by the documents | See section 6 |
| `evidence/` | Sanitised configuration exports and measurement files | See section 6 |

## 5. Decoding the references

Documents cite each other by short reference codes. This table decodes them.

| Code | Meaning | Where it lives |
| --- | --- | --- |
| GOV-xx-001 | Governance document (for example GOV-RR-001 risk register) | `01-govern/` |
| GOV-POL-001 to 008 | The eight policies | `01-govern/Policies/` |
| BLD-IAM, BLD-CFG, BLD-DET, BLD-SIM | Build runbooks for identity, configuration hardening, detection and attack simulation | `02-build/` |
| CTR-IAM, CTR-CFG, CTR-DET | Control-test records: the Pass, Partial or Fail result for each built control | `02-build/*/control-tests/` |
| IR-PLAN-001, IR-001 | Incident response plan and the first worked incident | `03-operate/` |
| BIA-001, BCP-DR-001 | Business impact analysis and the continuity and disaster recovery plan | `03-operate/` |
| TT-ICO-001, BR-001 | Breach-notification tabletop and breach register | `03-operate/Tabletop_ICO_Notification/` |
| ASR-xxx-001 | Assurance document (for example ASR-SOA-001 Statement of Applicability, ASR-AUD-001 mock audit) | `04-assure/` |
| REP-xxx-001 | Reporting document | `05-reporting/` |
| R-01 to R-30 | Risks in the risk register | `01-govern/Risk_Register.md` |
| T-xx, AST-xx | Threats in the threat model and assets in the asset register | `01-govern/` |
| A.5.x to A.8.x | ISO/IEC 27001:2022 Annex A controls | `04-assure/Statement_of_Applicability.md` |
| CA01 to CA07 | Conditional Access policies built in Entra ID | `02-build/identity/` |
| AR-01 to AR-06 | Sentinel analytics (detection) rules | `02-build/detection/` |
| NC-xx, OBS-xx | Audit nonconformities and observations | `04-assure/Mock_Internal_Audit_Report.md` |
| CA-001 to CA-014 | Corrective actions (not to be confused with the CA01 policies) | `04-assure/Corrective_Action_Register.md` |
| SRV01, CLIENT01 | The Windows Server 2022 and Windows 11 virtual machines (Azure names RGServer and Client01) | Throughout |

## 6. Reading the evidence

Screenshots in `images/` are grouped by filename prefix. Most are cited by filename in the document that relies on them, so the fastest way to understand a screenshot is to search the repository for its filename.

| Prefix | What the screenshots show | Relates to |
| --- | --- | --- |
| `CA0x_`, `MFA_`, `breakglass_`, `Ca07_`, `Set_user_high_risk_`, `Login_using_credentials_in_Tor_` | Conditional Access enforcement, break-glass exclusion, and risk-based policies tested with real sign-ins | Identity control tests (CTR-IAM) |
| `Activated_role_`, `Allocate_admin_`, `Set-activiation-rules-`, `dashboard_activate_role_`, `force_update_password_` | Just-in-time privileged access through PIM | CTR-IAM-007 |
| `Client01_`, `Disk_Snapshot_`, `Install_Defender_` | Endpoint hardening status, compliance, rollback snapshot and Defender installation | Secure configuration control tests (CTR-CFG) |
| `Det_`, `det_` | Sentinel workspace, data connectors, coverage query, detection rules, workbook, playbook and automation | Detection control tests (CTR-DET) |
| `sim_` | Incidents and the notification email produced by the attack simulation | CTR-DET-002 |
| `ir001_` | Threat-hunting queries and the incident behind the worked incident | IR-001 |
| `ce_` | Read-only captures of external sharing, network rules, Defender plans and licensing state | Cyber Essentials self-assessment and the mock audit |
| `Threat_Model_DFD_ver1.png` | The data-flow diagram with trust boundaries (editable source in `01-govern/`) | Threat model |

Files in `evidence/` are machine exports rather than pictures:

- The `*-policyanalyzer-before` and `*-after` files (.tsv and .xlsx) are the measured before-and-after baseline compliance of each machine, the source of the 16% to 90% and 13% to 77% figures.
- The `*-asbuilt-SANITISED.json` and `pim-*` files are exports of Conditional Access, risk policies and privileged role assignments as they were actually configured.
- `Det_coverage-SANITISED.csv` is the output of the query that proved each log source was flowing into Sentinel.
- `workbook-lab-detection-SANITISED.json` is the definition of the custom monitoring workbook.

All evidence is sanitised before it is committed. Tenant and subscription identifiers, object IDs, public IP addresses and user names are removed or masked, which is why some screenshots show blacked-out areas.

## 7. Real, simulated, and deliberately absent

- The Microsoft 365 tenant, Entra ID, Azure subscription, both virtual machines, every policy, detection rule and test result are real.
- The company, its staff, customers, figures, sites and the people named in role titles are fictional, and every document carries a banner saying so.
- The attack simulation used benign, controlled techniques against the author's own test accounts and machines only.
- The breach notification to the ICO is a training mock and was never sent.
- The mock internal audit and management review were carried out by the same person who built the environment, which limits independence; the documents state this openly.
- Working notes, raw unsanitised exports and any file holding real identifiers are kept out of the repository on purpose.

## 8. Tips for reading any document

- Every document opens with a document-control table giving its reference code, version, status, date and related documents. The related-documents row is the quickest way to jump to the next link in the chain.
- A runbook explains how a control was built, step by step, including the commands that were run. A control-test record states whether the control worked, with the evidence. If you only have time for one, read the control-test record.
- The dates in the documents are the real dates the work was done, between November and December 2026.
- Ratings such as Partial, Gap, Planned or Not yet ready are intentional and evidence-based. Each one names the corrective action, owner and due date that address it in the [Corrective_Action_Register.md](04-assure/Corrective_Action_Register.md).
