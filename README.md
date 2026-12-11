# JackieSoton Logistics Ltd: Security Lab & ISO 27001-Aligned ISMS

A simulated blue-team and GRC engagement for a fictional UK logistics operator. A real Microsoft security environment is built and hardened, then wrapped in a full information security management system (ISMS), so every governance artefact cites real control evidence instead of invented figures.

> Simulated learning project on fictional data. JackieSoton Logistics Ltd is a fictional company. The Microsoft environment is real and owned by the author, but all business facts are invented and every document is labelled as simulated. A mock internal audit is **not** ISO 27001 certification.

## What this project is

The portfolio demonstrates end-to-end security capability by combining two things that are usually shown separately. The first is a working Microsoft defensive environment, including Entra ID identity hardening, CIS-benchmarked Windows endpoints, and detection engineering in Microsoft Defender XDR and Microsoft Sentinel. The second is the governance, risk and compliance system that sits around it, including a risk register, policies, incident and continuity response, and framework assurance. Because the environment is real, each control produces genuine evidence, such as before-and-after CIS-CAT scores, live Conditional Access policies and working KQL detections.

The subject is JackieSoton Logistics Ltd, a fictional Southampton-based road freight, warehousing and freight-forwarding operator of around 180 staff. Its full description lives in [01-govern/Company_Profile.md](01-govern/Company_Profile.md).

## Frameworks in scope

ISO/IEC 27001:2022 · NIST CSF 2.0 · UK NIS (NCSC Cyber Assessment Framework) · Cyber Essentials v3.3

## Technologies and tooling

- Identity is built on Microsoft Entra ID P2, using Conditional Access, Privileged Identity Management and Identity Protection.
- Endpoints are managed with Microsoft Intune security baselines, device compliance policies and EDR onboarding, while the Windows Server baseline is applied through the Microsoft Security Compliance Toolkit with LGPO and measured with Policy Analyzer.
- Detection runs in Microsoft Defender XDR and Microsoft Sentinel, with scheduled analytics rules written in KQL, a break-glass watchlist, a custom monitoring workbook, and an automation rule that drives a Logic Apps notification playbook.
- The platform sits on Microsoft Azure, spanning the subscription and resource group, Windows Server 2022 and Windows 11 virtual machines, virtual networks, disk snapshots for rollback, role-based access control and a Cost Management budget.
- Administration and evidence collection use PowerShell, Microsoft Graph PowerShell and the Azure CLI.
- Supporting tooling includes draw.io for the data-flow diagrams and Git with GitHub for version control.

## Skills demonstrated

- Detection engineering end to end, from connector onboarding and coverage validation through KQL analytics rules, entity mapping and MITRE ATT&CK tagging to SOAR automation.
- Identity and access hardening on Zero Trust lines, including just-in-time privileged access and risk-based Conditional Access.
- Endpoint hardening against recognised baselines with before-and-after measurement and documented residual-risk acceptance.
- Information security governance to ISO 27001, including STRIDE threat modelling, a scored risk register, a treatment plan and a Statement of Applicability.
- Multi-framework assurance, mapping one control set across ISO 27001, NIST CSF 2.0, the NCSC CAF and Cyber Essentials.
- Incident response, business impact analysis and continuity planning exercised against the live environment.

## How the work is structured: four layers

The project runs as four layers. Layer B is the technical build; layers A, C and D are the GRC wrapper around it.

- Layer A, Govern, establishes why the ISMS exists and what it protects, through the business case, ISMS scope, risk methodology, asset register, STRIDE threat model, scored risk register, treatment plan and policies.
- Layer B, Build, implements and tests the technical controls, covering Entra identity hardening, CIS endpoint hardening with measured CIS-CAT deltas, and Defender XDR plus Sentinel detection validated by attack simulation.
- Layer C, Operate and respond, exercises the controls through a real Sentinel incident, a business impact analysis, business continuity and disaster recovery plans, and an ICO breach-notification tabletop.
- Layer D, Assure and report, maps controls to the four frameworks and an ISO 27001 Statement of Applicability, then runs a mock internal audit with corrective actions, a traceability matrix and a KPI/KRI dashboard.

## Repository layout

```
.
├── 00-overview/              # Charter, architecture, assumptions
├── 01-govern/                # Business case, company profile, ISMS scope, risk, threat model, policies
│   ├── Policies/
│   └── Procedures/
├── 02-build/                 # Technical controls and real evidence
│   ├── identity/             # Conditional Access, PIM, control-test records
│   ├── hardening/            # CIS-CAT before/after, Intune baselines
│   └── detection/            # KQL rules, workbook, playbook, attack-sim write-ups
├── 03-operate/               # IR plan, BIA, BCP/DR, ICO tabletop
├── 04-assure/                # NIST CSF, NIS CAF, Cyber Essentials, ISO 27001 SoA, audit, CAPA
├── 05-reporting/             # Dashboard, executive summary, readiness report, CV entry
├── evidence/                 # Sanitised screenshots and logs
└── README.md
```

Some working files are kept local only and are deliberately not committed, including the project plan, the contributor context and working rules, and any note holding real tenant or subscription identifiers.

## Evidence and publishing hygiene

All evidence is real and never invented. Screenshots and logs are sanitised before committing, and real tenant IDs, object IDs, public IP addresses and secrets are kept out of the repository. Every document is labelled as a simulated engagement on fictional data.

## Status

Work in progress. The environment is fully provisioned. Layer A (Govern) is complete, and Layer B (Build) is largely complete: Entra identity hardening, Windows endpoint hardening and the Defender XDR plus Sentinel detection stack are built and producing real evidence. Detection validation by attack simulation, and Layers C and D, remain.
