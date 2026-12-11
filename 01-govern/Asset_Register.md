# Asset Register: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Asset Register: JackieSoton Logistics Ltd |
| Reference | GOV-AR-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Company_Profile.md (GOV-CP-001), ISMS_Scope_Statement.md (GOV-SC-001), Risk_Assessment_Methodology.md (GOV-RM-001), STRIDE threat model (GOV-TM-001), Risk Register (GOV-RR-001) |

## 1. Purpose

This register is the inventory of the information and supporting assets within the ISMS scope (GOV-SC-001). It identifies each asset, assigns an owner, and values it for confidentiality, integrity and availability, so that the STRIDE threat model (GOV-TM-001) and the risk register (GOV-RR-001) can be built against a documented and valued asset base. It supports Clause 8.1 operational planning and control, and it reflects the control objective of Annex A 5.9, inventory of information and other associated assets. Asset facts are taken from the company profile (GOV-CP-001) and the scope statement rather than restated.

## 2. Scope and method

The register covers the in-scope assets across six types: identity and cloud platform, endpoints, information assets, line-of-business software-as-a-service systems, people, and key suppliers. Each asset is valued on the 1 to 5 scale defined in the risk assessment methodology (GOV-RM-001 §5), for each of confidentiality (C), integrity (I) and availability (A). The overall asset value is the highest of the three ratings, on the principle that an asset is only as protected as its most demanding security property. For people assets, value reflects the availability of skills and knowledge and the sensitivity of information those people hold. For supplier assets, value reflects the service and the level of access the supplier provides. Each asset names a risk owner from the leadership and functional roles described in GOV-CP-001 §4.

Ratings are indicative at this stage and are confirmed during the risk assessment. The register excludes the specific tenant, subscription and object identifiers of the real environment, in line with the project's publishing hygiene.

## 3. Valuation key

Confidentiality, integrity and availability are each rated 1 to 5 using the impact scale in GOV-RM-001 §5, where 1 is insignificant consequence if the property is lost and 5 is severe. Overall value bands follow the same scale: 5 is critical, 4 is major, 3 is moderate, 2 is minor and 1 is insignificant.

## 4. Asset register

### 4.1 Identity and cloud platform

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-01 | Microsoft Entra ID P2 directory | Identity service | ISMS Project Lead (IT function) | M365 tenant | 4 | 5 | 5 | 5 | Primary identity perimeter; compromise enables tenant-wide access |
| AST-02 | Azure subscription (rg-lab and tooling) | Cloud platform | ISMS Project Lead (IT function) | Azure, Sweden Central | 4 | 4 | 4 | 4 | Hosts lab servers and security tooling; cost and credit sensitive |
| AST-03 | Microsoft 365 E5 tenant (Exchange, SharePoint, OneDrive, Teams) | Productivity platform | ISMS Project Lead (IT function) | M365 tenant | 4 | 4 | 5 | 5 | Email, files and collaboration; core to all office functions |
| AST-04 | Microsoft Sentinel workspace | Security monitoring (SIEM) | ISMS Project Lead (IT function) | Azure | 4 | 5 | 4 | 5 | Holds security log data; integrity underpins detection and evidence |
| AST-05 | Microsoft Defender XDR | Security tooling | ISMS Project Lead (IT function) | M365 and endpoints | 3 | 4 | 4 | 4 | Detection and response across identity, endpoint and cloud |
| AST-06 | Privileged administrator accounts | Identity (privileged) | ISMS Project Lead (IT function) | Entra ID | 5 | 5 | 4 | 5 | Global and privileged roles; highest-value credential target |
| AST-07 | Conditional Access and PIM configuration | Security configuration | ISMS Project Lead (IT function) | Entra ID | 3 | 5 | 4 | 5 | Enforces access policy; unauthorised change weakens all access control |

### 4.2 Endpoints

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-08 | SRV01 (Windows Server 2022) | Server endpoint | ISMS Project Lead (IT function) | Azure, Sweden Central VNet | 4 | 4 | 4 | 4 | Lab server standing in for the server estate; hardening target |
| AST-09 | CLIENT01 (Windows 11 Pro) | Client endpoint | ISMS Project Lead (IT function) | Azure, vnet-swedencentral-3 | 3 | 3 | 3 | 3 | Lab client standing in for the desktop estate; hardening target |
| AST-10 | Mobile devices and handheld scanners | Mobile endpoints | Operations Director | Mobile / off-site | 3 | 3 | 4 | 4 | Used by drivers and warehouse staff; primary off-site access to the TMS |
| AST-11 | Office laptops (hybrid staff) | Client endpoints | ISMS Project Lead (IT function) | Head office and remote | 3 | 3 | 3 | 3 | Hybrid working devices; identity and device controls apply |
| AST-12 | Shared warehouse and depot workstations | Shared endpoints | Operations Director | Warehouse and depots | 3 | 3 | 4 | 4 | Shared accounts raise access-control and attribution risk |

### 4.3 Information assets

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-13 | Customer and commercial data | Information | Commercial Director | M365, TMS, WMS | 4 | 4 | 4 | 4 | Accounts, contracts, pricing, consignment and shipment detail |
| AST-14 | Driver and operational data | Information | Operations Director | TMS, telematics, M365 | 4 | 4 | 4 | 4 | Licences, tachograph, medical fitness, telematics and GPS position |
| AST-15 | Employee data | Information (personal) | HR Manager | M365, HR and payroll | 5 | 4 | 3 | 5 | HR records, payroll and limited staff bank details; special category elements |
| AST-16 | Payment and financial data | Information (personal and financial) | Finance Director | Accounting package, M365 | 5 | 5 | 3 | 5 | Customer card and bank details; integrity critical to settlement |
| AST-17 | Customs declaration data | Information (regulated) | Operations Director | HMRC CDS, M365 | 4 | 5 | 5 | 5 | Import and export declarations; integrity and availability drive demurrage exposure |
| AST-18 | Security and monitoring data (CCTV, access logs) | Information (personal) | Operations Director | Warehouse and depots | 4 | 4 | 3 | 4 | CCTV and access-control logs; personal data under UK GDPR |

### 4.4 Line-of-business software-as-a-service

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-19 | Transport Management System (TMS) | SaaS application | Operations Director | Third-party SaaS | 4 | 5 | 5 | 5 | Coordinates dispatch and transport planning; outage halts deliveries |
| AST-20 | Warehouse Management System (WMS) | SaaS application | Operations Director | Third-party SaaS | 4 | 4 | 5 | 5 | Pick, pack and inventory for 3PL clients |
| AST-21 | Telematics platform | SaaS application | Operations Director | Third-party SaaS | 3 | 4 | 4 | 4 | Vehicle tracking and driver operational data |
| AST-22 | Accounting package | SaaS application | Finance Director | Third-party SaaS | 4 | 5 | 3 | 5 | Invoicing and financial records; integrity critical |

### 4.5 People

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-23 | Office, management and support staff | People | HR Manager | Head office and remote | 3 | 3 | 4 | 4 | Hold commercial and personal data; key-person knowledge in a small function |
| AST-24 | HGV drivers (mobile workforce) | People | Operations Director | Mobile / off-site | 2 | 3 | 4 | 4 | Availability central to delivery; primary target for mobile phishing |
| AST-25 | Warehouse and depot staff | People | Operations Director | Warehouse and depots | 2 | 3 | 3 | 3 | Operate shared workstations and fulfilment processes |

### 4.6 Key suppliers

| ID | Asset | Type | Owner | Location / scope | C | I | A | Value | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| AST-26 | Managed service provider | Supplier (privileged) | ISMS Project Lead (IT function) | External | 5 | 4 | 4 | 5 | Holds privileged access to company systems; supplier assurance applies |
| AST-27 | Microsoft (cloud platform provider) | Supplier (platform) | ISMS Project Lead (IT function) | External | 4 | 4 | 5 | 5 | Shared-responsibility platform dependency for M365 and Azure |
| AST-28 | HMRC Customs Declaration Service | Supplier (government interface) | Operations Director | External | 3 | 5 | 5 | 5 | Government interface for customs; availability drives clearance and demurrage |

## 5. Summary

The register holds 28 assets. Twelve are valued at 5 (critical), chiefly the identity and cloud platform, the regulated and financial information assets, the core line-of-business systems, and the privileged suppliers. The valuation confirms that the organisation's highest-value assets are concentrated in identity, in the Microsoft platform, and in a small number of SaaS systems and suppliers, which is consistent with the cloud-first context in GOV-OC-001 and directs the risk assessment and control effort towards identity hardening, supplier assurance and the availability of core logistics systems.

## 6. Maintenance

The register is reviewed at each management review and updated whenever an asset is added, retired, or materially changed, or when its value changes. Each change is reflected here and carried into the risk register so that the two remain consistent. The register deliberately holds no real tenant, subscription or object identifiers; those are kept in the local untracked environment note.
