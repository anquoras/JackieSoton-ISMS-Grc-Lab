# NIST CSF 2.0 Profile: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. Current-state ratings reflect the controls actually built and evidenced in the Layer A, B and C artefacts cited against each category.

## Document control

| Field | Value |
| --- | --- |
| Document title | NIST CSF 2.0 Profile: JackieSoton Logistics Ltd |
| Reference | ASR-CSF-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| Related documents | Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), the policy suite (GOV-POL-001 to 008), the Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET), Incident_Response_Plan.md (IR-PLAN-001), Business_Impact_Analysis.md (BIA-001), BCP_DR_Plan.md (BCP-DR-001), Statement of Applicability, UK NIS CAF mapping, Cyber Essentials self-assessment |

## 1. Purpose and scope

This profile expresses JackieSoton Logistics Ltd's cybersecurity posture against the NIST Cybersecurity Framework (CSF) 2.0. It records a current profile (the outcomes the organisation achieves today) and a target profile (the outcomes it aims to achieve), identifies the gap between them, and names the action that closes each gap. It gives the portfolio a second, outcome-based view of the control set alongside the ISO/IEC 27001 Statement of Applicability, and its gaps feed the corrective-action register.

The scope is the ISMS scope (GOV-SC-001). The assessment is made at the level of the 22 CSF 2.0 Categories across the six Functions (Govern, Identify, Protect, Detect, Respond, Recover), which is proportionate for an organisation of this size and keeps the profile legible while still being specific.

## 2. Method

The CSF 2.0 Core organises cybersecurity outcomes into Functions, Categories and Subcategories. This profile assesses each Category, citing the evidence from the Layer A, B and C work, and assigns a current and a target implementation rating. It also states an overall organisational Tier, which in CSF 2.0 describes the rigour of cybersecurity risk governance and management practices across the organisation rather than the status of any single outcome.

### 2.1 Implementation rating

| Rating | Meaning |
| --- | --- |
| None | The outcome is not addressed |
| Partial | Some elements are in place but with significant gaps, or defined but not yet operating |
| Largely | Most elements are in place and operating, with minor gaps |
| Fully | The outcome is achieved, operating and evidenced |

### 2.2 CSF 2.0 Tiers

| Tier | Name | Characterisation |
| --- | --- | --- |
| 1 | Partial | Ad hoc, reactive risk management; limited awareness |
| 2 | Risk Informed | Risk management practices approved but not established organisation-wide |
| 3 | Repeatable | Formal, organisation-wide practices, regularly updated and repeatable |
| 4 | Adaptive | Risk-informed, continuously improving, adaptive practices |

## 3. Overall Tier assessment

The organisation's current overall Tier is assessed as Tier 2 (Risk Informed) moving towards Tier 3, and the target is Tier 3 (Repeatable).

The technical functions (Protect, Detect, Respond) already show Tier 3 characteristics: the controls are built to documented runbooks, validated by control-test records and an attack simulation, and repeatable. The governance and improvement outcomes are the constraint on the overall Tier: the policy suite, risk management and context are documented (Tier 3), but oversight through management review, the security-awareness programme, supplier assurance and the corrective-action and KPI/KRI machinery are defined rather than yet operating, which holds the organisation-wide practice at Tier 2. Reaching Tier 3 depends on operating these governance cycles, not on building more technical control. This is consistent with the project being a build-and-document portfolio whose assurance layer (Layer D) is now being completed.

## 4. The profile by function

Each table gives the Category, its outcome, the current and target rating, the evidence, and the gap with its planned action.

### 4.1 Govern (GV)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| GV.OC Organizational Context | Mission, stakeholders and requirements are understood | Fully | Fully | GOV-CP-001, GOV-OC-001, GOV-SC-001, GOV-IP-001 | None material |
| GV.RM Risk Management Strategy | Risk appetite and risk management are established | Fully | Fully | GOV-RM-001 (5x5 scales, appetite, thresholds) | None material |
| GV.RR Roles, Responsibilities and Authorities | Security roles and authorities are set | Largely | Fully | Policy suite roles, IR-PLAN-001 §3, asset-owner mapping | Single-person function limits segregation; formalise role separation as the organisation grows |
| GV.PO Policy | Security policy is established and communicated | Fully | Fully | Policy suite GOV-POL-001 to 008 | Communicate and obtain acceptance as an operating cycle |
| GV.OV Oversight | Risk management is reviewed and adjusted | Partial | Largely | Management-review intent in the policies; KPI/KRI dashboard pending | Run management reviews on cadence; build the KPI/KRI dashboard (Day 22) |
| GV.SC Cybersecurity Supply Chain Risk Management | Supplier risk is managed | Partial | Largely | GOV-RTP-001 §3.8, supplier assets (MSP, Microsoft, HMRC CDS) in GOV-AR-001 | Implement supplier assurance, security clauses and monitored MSP accounts (R-04, R-30) |

### 4.2 Identify (ID)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| ID.AM Asset Management | Assets are inventoried and managed | Fully | Fully | GOV-AR-001 (28 valued assets), Defender device inventory | Keep the register current at management review |
| ID.RA Risk Assessment | Risk is identified, analysed and prioritised | Fully | Fully | GOV-RR-001 (30 scored risks), GOV-TM-001 (STRIDE) | Re-score as treatments complete |
| ID.IM Improvement | Improvements are identified across the functions | Partial | Largely | Lessons loops in IR-PLAN-001 and IR-001; TT-ICO-001 and BCP-DR-001 gaps raised | Stand up the corrective-action register and track actions to closure (Day 21) |

### 4.3 Protect (PR)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| PR.AA Identity Management, Authentication and Access Control | Access is limited to authorised users | Fully | Fully | BLD-IAM-001/002/003, CTR-IAM-001 to 008 Pass (MFA, CA, PIM, Identity Protection, break-glass) | Enforce CA06/CA07 after the observation window; keep CA04 risk-acceptance under review |
| PR.AT Awareness and Training | People are trained for their security role | Partial | Largely | GOV-POL-003 acceptable use, R-28 treatment | Deliver and record the awareness programme and phishing simulations |
| PR.DS Data Security | Data is protected at rest, in transit and in use | Partial | Largely | M365 native retention, encryption in transit; GOV-POL-004 | Implement sensitivity labelling, DLP and restriction of external/anonymous sharing (R-11, R-12, R-22; the TT-ICO-001 gap) |
| PR.PS Platform Security | Hardware and software are managed securely | Largely | Fully | BLD-CFG-001/002/003, CTR-CFG-001/002 Pass; Defender, ASR, baselines | Promote ASR from Audit to Block; formalise a patch cadence |
| PR.IR Technology Infrastructure Resilience | Resilience supports availability | Partial | Largely | BCP-DR-001, BIA-001; snapshot and native-recovery mechanisms | Put VM and accounting recovery points on a scheduled, tested cadence (R-23) |

### 4.4 Detect (DE)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| DE.CM Continuous Monitoring | Assets are monitored to find anomalies | Largely | Fully | BLD-DET-001, CTR-DET-001 Pass (Sentinel coverage); workbook | Add an OfficeActivity sharing/anonymous-link rule and the registry table to close named monitoring gaps |
| DE.AE Adverse Event Analysis | Anomalies are analysed to characterise events | Largely | Fully | BLD-DET-002, CTR-DET-002 Pass (six analytics rules, entity mapping, correlation, playbook enrichment) | Tune AR-01 per the recorded observations; mature correlation |

### 4.5 Respond (RS)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| RS.MA Incident Management | The response plan is executed | Largely | Fully | IR-PLAN-001, IR-001 (worked incident) | Exercise annually; run on a true-positive when one occurs |
| RS.AN Incident Analysis | Investigation supports response and recovery | Largely | Fully | IR-001 hunting queries and determination; IR-PLAN-001 §10 evidence handling | Broaden hunting playbooks as telemetry grows |
| RS.CO Incident Response Reporting and Communication | Response is coordinated and reported | Largely | Fully | IR-PLAN-001 §9, TT-ICO-001 (ICO path), JSL-Notify-Enrich playbook | Confirm the out-of-hours and external communication paths as operational data |
| RS.MI Incident Mitigation | Incidents are contained and eradicated | Partial | Largely | IR-PLAN-001 §8 containment actions; playbook holds no write by design | Active-response automation deferred as a future enhancement; containment currently manual under PIM |

### 4.6 Recover (RC)

| Category | Outcome | Current | Target | Evidence | Gap and planned action |
| --- | --- | --- | --- | --- | --- |
| RC.RP Incident Recovery Plan Execution | Recovery is executed to restore service | Partial | Largely | BCP-DR-001 §7 recovery procedures anchored in real mechanisms | Perform and record a restore test; close the scheduled-recovery-point gap (R-23) |
| RC.CO Incident Recovery Communication | Recovery is communicated to stakeholders | Largely | Largely | BCP-DR-001 §6 communications; IR-PLAN-001 §9 | Keep contact lists and templates current as operational data |

## 5. Gap summary and priority actions

The profile shows a strong technical posture (Protect, Detect, Respond at or near target) and a governance and resilience layer that is documented but not yet operating. The gaps below are the priority actions and are entered in the corrective-action register (Day 21); several already appear there from the Layer C work.

- Operate the oversight cycle: run management reviews and build the KPI/KRI dashboard (GV.OV; Day 22).
- Implement supplier assurance and monitored MSP accounts (GV.SC; R-04, R-30).
- Deliver and evidence the security-awareness programme and phishing simulations (PR.AT; R-28).
- Implement sensitivity labelling, DLP and restriction of external and anonymous sharing (PR.DS; R-11, R-12, R-22; the TT-ICO-001 lesson).
- Promote the attack surface reduction rules from Audit to Block and formalise patching (PR.PS; R-07, R-15, R-25).
- Put recovery points on a scheduled, tested cadence and run a restore test (PR.IR, RC.RP; R-23).
- Stand up the corrective-action register so improvements are tracked to closure (ID.IM; Day 21).

## 6. Relationship to the other frameworks

This profile is one of four assurance views built over the same control set. The ISO/IEC 27001 Statement of Applicability records the Annex A controls and their justification; the UK NIS Cyber Assessment Framework mapping (adopted voluntarily) and the Cyber Essentials v3.3 self-assessment give the UK-specific views. The gaps identified here are consistent across those views, and the actions above resolve them once, with the evidence shared across all four mappings.

## 7. Maintenance

The profile is reviewed at each management review and whenever the control set or the risk picture changes materially, and the current ratings are re-assessed as the gap actions complete, so the profile tracks real progress rather than intent. It holds no real tenant, subscription or object identifiers.
