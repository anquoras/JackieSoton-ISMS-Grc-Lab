# UK NIS Cyber Assessment Framework Mapping: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. The CAF is applied here voluntarily as a capability benchmark, not because the organisation is a regulated operator. Achievement statements reflect the controls actually built and evidenced in the Layer A, B and C artefacts cited against each outcome.

## Document control

| Field | Value |
| --- | --- |
| Document title | UK NIS Cyber Assessment Framework Mapping: JackieSoton Logistics Ltd |
| Reference | ASR-CAF-001 |
| Version | 1.0 |
| Status | Approved for the simulated ISMS |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-16 |
| Next review | 2027-12-16 (annual) or on significant change |
| CAF version | NCSC Cyber Assessment Framework v3.2 structure (4 objectives, 14 principles, 39 contributing outcomes) |
| Related documents | NIST_CSF_2.0_Profile.md (ASR-CSF-001), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), the policy suite (GOV-POL-001 to 008), the Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET), Incident_Response_Plan.md (IR-PLAN-001), Business_Impact_Analysis.md (BIA-001), BCP_DR_Plan.md (BCP-DR-001), ICO_Breach_Tabletop.md (TT-ICO-001), the Statement of Applicability, Cyber_Essentials_v3.3_Self_Assessment.md (ASR-CE-001) |

## 1. Purpose and scope

This document maps JackieSoton Logistics Ltd's cybersecurity posture to the UK National Cyber Security Centre's Cyber Assessment Framework (CAF). It records, for each of the 39 contributing outcomes, an achievement level with its supporting evidence and the gap that remains, and it draws the picture together at principle and objective level.

The scope is the ISMS scope (GOV-SC-001). The assessment is made at the level of the contributing outcome, which is the level the CAF is designed to be assessed at, so the result is specific enough to use as assurance evidence and to feed the corrective-action register.

### 1.1 Applicability statement

The UK Network and Information Systems Regulations place CAF-based duties on operators of essential services and on relevant digital service providers in defined sectors (energy, transport subsectors such as aviation, maritime and rail, water, health, digital infrastructure and certain digital services). JackieSoton Logistics Ltd is a small road-haulage and warehousing operator and is not designated under those Regulations, so the CAF is not a statutory obligation for it. The organisation adopts the CAF voluntarily because it is the most mature UK outcome-based security framework and because road freight supports supply chains that intersect regulated sectors. This mapping is therefore a self-assessment benchmark, not a regulatory submission, and no competent authority is involved. This is stated plainly so the artefact is not mistaken for a compliance claim against the Regulations.

## 2. Method

Each contributing outcome is assessed against the CAF achievement scale and cited to the real evidence produced in the build. The CAF uses indicators of good practice to decide the level; those indicators are summarised in the gap column rather than reproduced in full. Where the real CAF defines an outcome on a two-point scale (Achieved or Not Achieved only), that is noted; the remainder use the three-point scale below.

### 2.1 Achievement scale

| Level | Meaning |
| --- | --- |
| Achieved (A) | All the indicators of good practice for the outcome are met and evidenced |
| Partially Achieved (PA) | The outcome is partly met: some indicators are in place, others are not, or the practice is defined but not yet operating |
| Not Achieved (NA) | The indicators are largely absent |

### 2.2 Summary of results

| Objective | Outcomes | Achieved | Partially Achieved | Not Achieved |
| --- | --- | --- | --- | --- |
| A Managing security risk | 7 | 3 | 4 | 0 |
| B Protecting against cyber attack | 20 | 9 | 10 | 1 |
| C Detecting cyber security events | 7 | 4 | 3 | 0 |
| D Minimising the impact | 5 | 1 | 4 | 0 |
| Total | 39 | 17 | 21 | 1 |

The shape matches the NIST CSF 2.0 profile (ASR-CSF-001): a strong protect-and-detect core resting on identity, platform and monitoring controls, and a thinner governance, data-security and resilience layer that is documented but not yet operating as a repeatable cycle. The single Not Achieved outcome (backups, B5.c) is the most material gap and is the same scheduled-recovery-point gap recorded as risk R-23.

## 3. Objective A: Managing security risk

### 3.1 Principle A1: Governance

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| A1.a Board direction | Achieved | GOV-BC-001 business case and GOV-POL-001 Information Security Policy approved by the Managing Director; security objectives set | Director-level direction exists; evidence it is reviewed on cadence will follow from management reviews |
| A1.b Roles and responsibilities | Partially Achieved | Role definitions in the policy suite and IR-PLAN-001 §3; asset-owner mapping in GOV-AR-001 | A single-person security function limits segregation of duties; formalise role separation and cover as the organisation grows |
| A1.c Decision-making | Partially Achieved | Risk appetite and decision thresholds in GOV-RM-001; risk-acceptance decisions recorded (for example CA04) | Decisions are evidenced but the governance forum that makes them is not yet meeting on cadence (GV.OV gap) |

### 3.2 Principle A2: Risk management

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| A2.a Risk management process | Achieved | GOV-RM-001 methodology (5x5 scales, four impact dimensions, appetite), GOV-RR-001 with 30 scored risks, GOV-TM-001 STRIDE threat model, GOV-RTP-001 treatment plan | Process is defined and populated; re-score as treatments complete |
| A2.b Assurance | Partially Achieved | Layer B control-test records (CTR-IAM, CTR-CFG, CTR-DET) and this assurance layer provide first-line evidence | No independent assurance yet; the mock internal audit (Day 20) and the KPI/KRI dashboard (Day 22) will provide ongoing assurance |

### 3.3 Principle A3: Asset management

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| A3.a Asset management | Achieved | GOV-AR-001 register of 28 valued assets with owners and classification; Defender device inventory for the two managed hosts | Keep the register current at each management review; link it to the configuration baselines |

### 3.4 Principle A4: Supply chain

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| A4.a Supply chain | Partially Achieved | Supplier dependencies identified as assets (managed service provider, Microsoft, HMRC CDS, telematics and TMS vendors) in GOV-AR-001; supplier risks R-04 and R-30 and treatment theme GOV-RTP-001 §3.8 | No supplier security assurance, contractual security clauses or monitored MSP access yet; implement supplier assurance and least-privilege, monitored MSP accounts (R-04, R-30) |

## 4. Objective B: Protecting against cyber attack

### 4.1 Principle B1: Service protection policies, processes and procedures

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B1.a Policy, process and procedure development | Achieved | Policy suite GOV-POL-001 to 008, each mapped to controls and risks; implementing runbooks serve as procedures | Maintain under version control and review on cadence |
| B1.b Policy, process and procedure implementation | Partially Achieved | Technical policies are implemented and evidenced in Layer B; acceptable use, data classification and awareness depend on people | Communicate policies, obtain recorded acceptance, and operate the behavioural controls (links to B6) |

### 4.2 Principle B2: Identity and access control

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B2.a Identity verification, authentication and authorisation | Achieved | BLD-IAM-001/002, CTR-IAM-001 to 005 Pass: MFA enforced, Conditional Access policies, phishing-resistant path for admins, legacy authentication blocked | Enforce CA06/CA07 after the observation window |
| B2.b Device management | Partially Achieved | Conditional Access device filters and compliance signals; Intune baselines on the two managed hosts (BLD-CFG-003) | Device-compliance enforcement is partial; bring any further endpoints under management and enforce compliance as a grant control |
| B2.c Privileged user management | Achieved | BLD-IAM-003, CTR-IAM-006/007 Pass: PIM just-in-time activation, approval and justification for privileged roles; break-glass accounts controlled and monitored | Keep access reviews running as an operating cycle |
| B2.d Identity and access management | Achieved | Entra ID as the single identity plane; Identity Protection risk policies (CTR-IAM-008); joiners/movers/leavers governed by GOV-POL-002 | Operate periodic access recertification and evidence it |

### 4.3 Principle B3: Data security

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B3.a Understanding data | Partially Achieved | GOV-POL-004 four-level classification scheme; data flows and crown-jewel data identified in GOV-CP-001 and GOV-AR-001 | Classification is defined but not yet applied as labels to live data; apply sensitivity labelling |
| B3.b Data in transit | Achieved | TLS enforced across M365 and Azure services; RDP restricted to the owner IP; no plaintext transport in scope | Maintain as configuration baselines |
| B3.c Stored data | Partially Achieved | Platform encryption at rest (Azure Storage, M365); access-controlled stores | No sensitivity labelling or data loss prevention, and anonymous external sharing is not restricted; the SharePoint admin centre shows both sharing sliders at "Anyone" (images/ce_sharepoint_external_sharing.png) and the tenant's current E3 state gates DLP behind a licence (images/ce_purview_compliance_e3_gated.png). R-11, R-12, R-22; the TT-ICO-001 lesson; implement labelling, DLP and sharing restrictions |
| B3.d Mobile data | Partially Achieved | Conditional Access constrains access from unmanaged devices; no corporate mobile fleet in scope | If mobile access to crown-jewel data is introduced, add app protection policies |
| B3.e Media and equipment sanitisation | Partially Achieved | Cloud-hosted estate; Azure-managed disk lifecycle; demonstrated snapshot create-and-delete in BLD-CFG-001/002 | Document a sanitisation and secure-disposal procedure for any physical media and for VM decommissioning |

### 4.4 Principle B4: System security

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B4.a Secure by design | Partially Achieved | Segmented VNets, RDP restricted to owner IP, auto-shutdown, least-exposure design recorded in the environment notes | No formal architecture security review; document the trust boundaries and a design review step |
| B4.b Secure configuration | Achieved | BLD-CFG-001/002, CTR-CFG-001/002 Pass: CIS-aligned hardening with before/after CIS-CAT scores, Policy Analyzer baselines, Defender and ASR configured | Promote ASR rules from Audit to Block (R-07, R-15, R-25) |
| B4.c Secure management | Partially Achieved | Privileged access through PIM; management restricted to the owner IP; administration over controlled paths | Formalise a secure-administration standard and jump-host pattern if the estate grows |
| B4.d Vulnerability management | Partially Achieved | Defender vulnerability signals; CIS-CAT findings remediated and evidenced | No scheduled patch cadence or recurring vulnerability-scan cycle yet; formalise patch and vulnerability management (links to Cyber Essentials security update management) |

### 4.5 Principle B5: Resilient networks and systems

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B5.a Resilience preparation | Partially Achieved | BIA-001 with MTPD, RTO and RPO per process; single points of failure identified in BIA-001 §7 | Resilience requirements are understood; the mechanisms that meet them are not all in place yet (see B5.c) |
| B5.b Design for resilience | Partially Achieved | Microsoft platform resilience inherited; BCP-DR-001 recovery procedures anchored in real mechanisms (snapshot, native retention, recycle bin) | Reduce reliance on single components; validate platform resilience assumptions against the RTOs |
| B5.c Backups | Not Achieved | Native M365 retention and recycle bin, Sentinel 90-day retention, and demonstrated one-off OS-disk snapshots exist, but there is no scheduled, tested backup regime meeting the BIA recovery points | This is the most material gap (R-23). Put VM and accounting recovery points on a scheduled cadence (for example Azure Backup) and run a tested restore; closing it moves the outcome to Achieved |

### 4.6 Principle B6: Staff awareness and training

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| B6.a Cyber security culture | Partially Achieved | GOV-POL-003 acceptable use sets expected behaviour; incident reporting routes defined | Culture is set on paper but not yet reinforced by an operating programme; links to A1.a direction |
| B6.b Cyber security training | Partially Achieved | Training and phishing-simulation requirement defined (R-28 treatment, GOV-POL-003) | Deliver and record induction and refresher training and phishing simulations (PR.AT gap) |

## 5. Objective C: Detecting cyber security events

### 5.1 Principle C1: Security monitoring

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| C1.a Monitoring coverage | Achieved | BLD-DET-001, CTR-DET-001 Pass: Sentinel ingests Entra sign-in and audit logs, Defender XDR and activity logs; coverage KQL evidences the connected sources | Add OfficeActivity sharing and anonymous-link telemetry to close the named gap behind TT-ICO-001 |
| C1.b Securing logs | Achieved | Logs centralised in the Sentinel Log Analytics workspace under Azure RBAC with 90-day retention; separation from the monitored identities | Confirm retention and access review as an operating cycle |
| C1.c Generating alerts | Achieved | BLD-DET-002, CTR-DET-002 Pass: six analytics rules (AR-01 to AR-06) with entity mapping and the JSL-Notify-Enrich playbook | Tune AR-01 per recorded observations |
| C1.d Identifying security incidents | Achieved | Incidents raised and triaged in Sentinel; worked in IR-001 and the attack simulation; incident queue evidenced | Maintain triage as an operating cycle and record false-positive tuning |
| C1.e Monitoring tools and skills | Partially Achieved | The owner operates Sentinel and Defender with demonstrated KQL hunting (IR-001) | Single-person monitoring with no formal shift cover or out-of-hours arrangement; define coverage and escalation as the organisation grows |

### 5.2 Principle C2: Proactive security event discovery

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| C2.a System abnormalities for attack detection | Achieved | Identity Protection risk detections, UEBA-style signals and the analytics rules detect abnormal authentication and activity; demonstrated in IR-001 | Extend abnormality detection to data-sharing and endpoint behaviour as telemetry grows |
| C2.b Proactive attack discovery | Partially Achieved | Ad hoc threat hunting demonstrated in IR-001 (source-IP and success-account hunts) | No scheduled, hypothesis-led hunting programme; establish a recurring hunt cadence with recorded hypotheses |

## 6. Objective D: Minimising the impact of cyber security incidents

### 6.1 Principle D1: Response and recovery planning

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| D1.a Response plan | Achieved | IR-PLAN-001 aligned to NIST SP 800-61 and ISO/IEC 27035, with roles, severities and the ICO path; exercised in IR-001 and the ICO tabletop | Review annually and after each real incident |
| D1.b Response and recovery capability | Partially Achieved | BCP-DR-001 recovery procedures and BIA-001 objectives; containment through PIM and Conditional Access demonstrated | Recovery capability depends on the backup gap (B5.c, R-23); active-response automation deferred by design |
| D1.c Testing and exercising | Partially Achieved | One incident worked end to end (IR-001) and one ICO notification tabletop (TT-ICO-001) | No scheduled exercise calendar and no tested restore yet; establish an annual exercise plan and run a restore test |

### 6.2 Principle D2: Lessons learned

| Outcome | Level | Evidence | Gap and planned action |
| --- | --- | --- | --- |
| D2.a Incident root cause analysis | Partially Achieved | IR-001 and TT-ICO-001 record root causes and honest findings; lessons-learned sections in IR-PLAN-001 | Formal Five Whys root-cause analysis is being applied in the corrective-action register (Day 21) |
| D2.b Using incidents to drive improvements | Partially Achieved | Gaps from IR-001, TT-ICO-001 and BCP-DR-001 are raised and carried into this assurance layer | Stand up the corrective-action register and track actions to closure so improvement becomes a repeatable cycle (ID.IM gap; Day 21) |

## 7. Gap summary and priority actions

The CAF mapping confirms the picture from the NIST CSF profile and sharpens it to a small set of outcomes. The priority actions below are entered in the corrective-action register (Day 21); several already appear there from the Layer C work.

- Put recovery points on a scheduled, tested cadence and run a restore test, which is the one Not Achieved outcome (B5.c, D1.b, D1.c; R-23).
- Implement supplier assurance and monitored, least-privilege MSP access (A4.a; R-04, R-30).
- Implement sensitivity labelling, data loss prevention and restriction of external and anonymous sharing (B3.a, B3.c; R-11, R-12, R-22; the TT-ICO-001 lesson).
- Deliver and evidence the security-awareness programme and phishing simulations (B6.a, B6.b; R-28).
- Formalise patch and vulnerability management on a cadence (B4.d), and promote the attack surface reduction rules from Audit to Block (B4.b; R-07, R-15, R-25).
- Operate the oversight and assurance cycle: management reviews, the corrective-action register and the KPI/KRI dashboard (A1.c, A2.b, D2.b; Days 20 to 22).
- Establish scheduled threat hunting and an incident exercise calendar (C2.b, D1.c).

## 8. Relationship to the other frameworks

This mapping is one of four assurance views over the same control set. The NIST CSF 2.0 profile (ASR-CSF-001) gives the outcome-based management view, the ISO/IEC 27001 Statement of Applicability records the Annex A control decisions, and the Cyber Essentials v3.3 self-assessment (ASR-CE-001) gives the UK baseline-controls view. The gaps identified here are consistent across those views, and the actions above resolve them once, with the evidence shared across all four mappings.

## 9. Maintenance

This mapping is reviewed at each management review and whenever the control set or the risk picture changes materially. Achievement levels are re-assessed as the gap actions complete, so the mapping tracks real progress rather than intent. It holds no real tenant, subscription or object identifiers.
