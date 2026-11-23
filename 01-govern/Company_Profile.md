# Company Profile: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Company Profile: JackieSoton Logistics Ltd |
| Reference | GOV-CP-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-23 |
| Next review | 2027-11-23 (annual) |
| Related documents | Business_Case.md (GOV-BC-001), ISMS_Scope_Statement (GOV-SC-001, Day 2) |

## 1. Purpose

This profile is the authoritative description of JackieSoton Logistics Ltd. It fixes the organisational facts that later ISMS artefacts depend on, including the ISMS scope statement, the asset register, the risk register, the business impact analysis and the Statement of Applicability. Where a later document needs a figure about the business, it cites this profile rather than restating it.

## 2. Company overview

JackieSoton Logistics Ltd is a privately owned UK road freight and logistics operator founded in 2009 and headquartered in Southampton. The company grew out of container haulage work for the Port of Southampton and now combines haulage, warehousing and customs-cleared freight forwarding into a single third-party logistics (3PL) offering. It is a medium-sized enterprise under the Companies Act 2006 thresholds, employing around 180 staff and reporting indicative annual turnover of approximately £24 million.

The company competes on reliability, customs expertise and proximity to a major deep-water port. Its strategic goals are to retain blue-chip retail and manufacturing accounts, to win public-sector and framework contracts that increasingly demand demonstrable security assurance, and to keep its freight operations running without interruption.

## 3. Services and operations

The company delivers four related services.

- Container haulage moves import and export containers between the Port of Southampton and customer sites across England, forming the original and largest part of the business.
- Palletised freight distribution carries general goods on scheduled trunk routes between the Southampton hub and the regional depots, with final-mile delivery to retail and trade customers.
- Freight forwarding and customs clearance handle import and export documentation, including declarations through HMRC's Customs Declaration Service, for customers that lack in-house customs capability.
- Contract warehousing and 3PL provide bonded and general storage, pick and pack, and inventory management from the port-side warehouse on behalf of client brands.

Operations run on a two-shift pattern, six days a week, and are coordinated from the Southampton transport office. Delivery performance, vehicle utilisation and customs turnaround are the operational metrics the business watches most closely.

## 4. Organisational structure and headcount

The company employs approximately 180 people. Headcount is distributed as follows.

- Around 110 HGV drivers operate the fleet, working mainly away from company premises and relying on mobile devices and handheld scanners.
- Around 40 warehouse and operations staff work on-site at the port-side warehouse and the depots.
- Around 30 office, management and support staff cover transport planning, customs, finance, human resources, sales and IT, and work on a hybrid pattern.

A small senior leadership team reports to the Managing Director and comprises the Operations Director, the Finance Director and the Commercial Director. IT and information security are presently a single internal function supported by an outsourced managed service provider.

## 5. Sites and physical footprint

The company operates from four locations.

- The Southampton head office houses senior management, transport planning, customs, finance and the IT function.
- The port-side warehouse near the Port of Southampton provides bonded and general storage and is the main 3PL fulfilment site.
- The Birmingham depot serves the Midlands trunk network as a cross-dock and driver base.
- The Leeds depot serves the North of England on the same model.

Office staff work a hybrid pattern of two to three days on-site. Drivers are mobile and rarely visit head office. Warehouse and depot staff are on-site for their full shift.

## 6. Information and data types held

The company processes several categories of information, which drives its regulatory exposure and its asset and risk registers.

- Customer and commercial data covers account records, contracts, pricing and consignment and shipment details for client goods.
- Driver and operational data covers driving licences, tachograph records, driver medical fitness, vehicle telematics and GPS position data.
- Employee data covers human resources records, payroll and limited bank details for staff.
- Payment and financial data covers customer invoicing and a limited volume of card and bank details processed for account settlement.
- Customs data covers import and export declarations and associated commercial documentation submitted to HMRC.
- Security and monitoring data covers CCTV at the warehouse and depots and access-control logs.

Personal data in these categories brings the company within the scope of the UK GDPR and the Data Protection Act 2018.

## 7. IT and cloud environment

The company runs a cloud-first Microsoft environment, which is the real environment this portfolio builds and hardens.

- Identity and productivity run on Microsoft 365 E5 with Microsoft Entra ID P2, providing Conditional Access, Privileged Identity Management and Identity Protection.
- Cloud infrastructure runs on Microsoft Azure, hosting the lab servers and the security tooling.
- Endpoints comprise Windows Server 2022 (SRV01) and Windows 11 Pro (CLIENT01) in the lab, standing in for the wider server and desktop estate, with mobile devices and handheld scanners used by drivers and warehouse staff.
- Security operations run on Microsoft Defender XDR feeding Microsoft Sentinel, which provides detection, analytics and incident response.
- Line-of-business systems comprise a software-as-a-service transport management system (TMS), a warehouse management system (WMS), a telematics platform and an accounting package.

Office productivity, email and file storage are delivered through Microsoft 365, and the company has no significant on-premises data centre.

## 8. Working model

The company operates a mixed working model that shapes its threat exposure. Office staff work a hybrid pattern and connect from home and from company sites, which makes identity and device controls the primary perimeter. Drivers work almost entirely off-site on mobile devices, which raises the importance of mobile device management and secure access to the TMS. Warehouse and depot staff work on-site with shared operational workstations, which raises the importance of physical and shared-account controls.

## 9. Key business processes and indicative criticality

The following processes are the ones whose disruption would most affect the business. Indicative criticality is recorded here to seed the Day 14 business impact analysis, where recovery objectives are set formally.

- Container and freight dispatch and transport planning is the revenue-generating core and is assessed as very high criticality, since an outage halts deliveries within hours.
- Customs declaration and clearance is high criticality, because delayed declarations hold goods at the port and incur demurrage charges.
- Warehouse management and order fulfilment is high criticality for 3PL clients that depend on timely pick and pack.
- Invoicing and finance is medium criticality, since short delays are tolerable but sustained outages affect cash flow.
- Human resources and payroll is medium criticality with a monthly peak around payroll runs.

## 10. Regulatory and contractual context

The company operates within several external obligations.

- UK GDPR and the Data Protection Act 2018 govern the personal data the company holds for customers, drivers and employees, and bring a 72-hour breach-notification duty to the Information Commissioner's Office where the threshold is met.
- Cyber Essentials certification is increasingly required by retail customers and public-sector buyers as a condition of tendering, which makes the five technical controls a commercial necessity.
- Customer security questionnaires and cyber insurance conditions require evidence of access control, patching, backup and incident response.
- The UK NIS Regulations and the NCSC Cyber Assessment Framework apply in full only to designated operators of essential services, which a general road haulier is not. The company adopts the CAF as a voluntary best-practice benchmark rather than as a statutory obligation.
- ISO/IEC 27001:2022 is pursued as a management-system framework and a commercial differentiator, assessed here through a mock internal audit rather than certification.

## 11. Indicative financials

The following figures are illustrative and support the business case only.

- Annual turnover is approximately £24 million.
- The company is profitable but operates on the thin margins typical of road haulage, which makes operational downtime and customs delay materially costly.
- An indicative annual information security budget of around £60,000 covers licensing, the managed service provider and tooling, separate from this improvement project.

## 12. Use of this profile

Later ISMS documents reference this profile by its reference GOV-CP-001 and section number rather than repeating its content. Any change to the company facts is made here first and then cascaded, so that the asset register, risk register and business impact analysis remain consistent with a single source of truth.
