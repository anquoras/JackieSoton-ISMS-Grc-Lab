# Interested Parties Register: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Interested Parties Register: JackieSoton Logistics Ltd |
| Reference | GOV-IP-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Company_Profile.md (GOV-CP-001), Organisational_Context.md (GOV-OC-001), ISMS_Scope_Statement.md (GOV-SC-001) |

## 1. Purpose

This document satisfies Clause 4.2 of ISO/IEC 27001:2022, which requires the organisation to determine the interested parties relevant to the ISMS, the requirements of those parties relevant to information security, and which of those requirements will be addressed through the ISMS. It records the parties, their needs and expectations, whether each expectation is a compliance obligation, and how the ISMS responds. It works alongside the organisational context (GOV-OC-001), which determines the issues, and the scope statement (GOV-SC-001), which these parties and their requirements help to bound.

## 2. Method

Interested parties are identified from the organisational context and the company profile, covering internal parties, customers and partners, suppliers and providers, regulators and authorities, and the wider community. For each party the register records its primary needs and expectations relevant to information security, classifies each expectation as a statutory, contractual or voluntary obligation, and states how the ISMS addresses it. An expectation is marked as a compliance obligation where it arises from law, regulation or a binding contract, and these become inputs to the risk assessment and the Statement of Applicability. The register is reviewed at each management review and whenever parties or their requirements change.

## 3. Interested parties register

| Ref | Interested party | Category | Needs and expectations | Compliance obligation | How the ISMS addresses it |
| --- | --- | --- | --- | --- | --- |
| IP-01 | Managing Director and senior leadership | Internal | Protection of revenue and reputation, demonstrable return on security investment, continuity of operations, informed risk decisions | Voluntary (governance) | ISMS governance, management review, the business case (GOV-BC-001), and the KPI and KRI dashboard reporting risk and control performance |
| IP-02 | Employees (office, management and support staff) | Internal | Protection of their personal and payroll data, clear and usable security policies, a safe working environment | Statutory (UK GDPR, DPA 2018) | Access control, data protection controls, the acceptable use and data classification policies, and awareness training |
| IP-03 | HGV drivers (mobile workforce) | Internal | Secure and low-friction access to the transport management system, protection of driver and operational data, workable mobile controls | Statutory and contractual | Mobile device management, Conditional Access, identity hardening and targeted awareness suited to off-site working |
| IP-04 | Warehouse and depot staff | Internal | Reliable and secure shared workstations, physical and access controls that fit shift working | Contractual | Shared-account and physical controls, secure configuration, and endpoint hardening on representative devices |
| IP-05 | Customers (blue-chip retail and manufacturing accounts) | Customer | Confidentiality and integrity of their commercial and consignment data, continuity of service, evidence of assurance through security questionnaires | Contractual | Access control, supplier-facing assurance evidence, Cyber Essentials alignment and incident response capability |
| IP-06 | Public-sector and framework buyers | Customer | Demonstrable certification and assurance (Cyber Essentials, movement towards ISO/IEC 27001) as a tender precondition | Contractual | Cyber Essentials v3.3 self-assessment, the ISO 27001 Statement of Applicability and the certification-readiness report |
| IP-07 | Third-party logistics clients (client brands) | Customer | Protection of client-owned goods data and inventory information held on their behalf, timely fulfilment | Contractual | Scope boundary controls on client data, access control and business continuity for fulfilment |
| IP-08 | Outsourced managed service provider | Supplier | Clear security requirements, defined privileged access, coordinated incident handling | Contractual | Supplier assurance, privileged access management, PIM, logging and monitoring of provider activity |
| IP-09 | Microsoft (cloud platform provider) | Supplier | Appropriate and licensed use of the platform under the shared-responsibility model | Contractual | Correct tenant and subscription configuration, Conditional Access, and the shared-responsibility boundary in GOV-SC-001 |
| IP-10 | SaaS line-of-business providers (TMS, WMS, telematics, accounting) | Supplier | Secure integration and account use, protection of exchanged data | Contractual | Supplier assurance, secure configuration, identity and access controls at the integration boundary |
| IP-11 | Information Commissioner's Office | Regulator | Lawful processing of personal data and notification of qualifying breaches within 72 hours | Statutory (UK GDPR, DPA 2018) | Data protection controls, the incident response plan and the ICO breach-notification process and tabletop |
| IP-12 | HMRC | Regulator | Accurate and timely customs declarations and secure use of the Customs Declaration Service | Statutory | Integrity and availability controls on customs data and secure handling of CDS credentials and exchange |
| IP-13 | Cyber insurer | Partner | Evidence of access control, patching, backup and incident response as a condition of cover | Contractual | Control-test evidence across identity, endpoint hardening, backup and incident response |
| IP-14 | Internal and external auditors and certification body | Assurance | Objective evidence that controls operate, a defined scope, and traceable records | Voluntary (assurance) | The Statement of Applicability, control-test records, the mock internal audit, the corrective-action register and the traceability matrix |
| IP-15 | Suppliers and subcontract hauliers | Supplier | Clear expectations for secure data exchange and access where granted | Contractual | Supplier assurance and access control at the data-exchange boundary |
| IP-16 | Local community and general public | Community | Responsible handling of personal and CCTV data and minimal disruption from security incidents | Statutory and voluntary | Data protection controls on monitoring data and business continuity to limit disruption |

## 4. From expectations to ISMS requirements

The expectations marked as statutory or contractual obligations in the register are treated as ISMS requirements and are carried forward in three ways. They are reflected in the ISMS scope (GOV-SC-001), so that the parties and interfaces that generate them sit on the correct side of the boundary. They are inputs to the risk assessment, so that a failure to meet a material expectation is represented as a scored risk with an owner and a treatment. They are traced in the Statement of Applicability and the traceability matrix, so that each obligation can be linked to the control and the evidence that satisfy it. Voluntary expectations, principally those of leadership and the assurance parties, shape the governance and reporting of the ISMS rather than generating external compliance duties.

## 5. Maintenance

This register is reviewed at each management review and updated whenever a new party, contract, regulator interaction or significant expectation arises. Any change is cascaded to the scope statement and the risk assessment so that the ISMS continues to address the current needs of its interested parties.
