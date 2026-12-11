# ISMS Scope Statement: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | ISMS Scope Statement: JackieSoton Logistics Ltd |
| Reference | GOV-SC-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Company_Profile.md (GOV-CP-001), Organisational_Context.md (GOV-OC-001), Interested_Parties_Register.md (GOV-IP-001), Business_Case.md (GOV-BC-001) |

## 1. Purpose

This document satisfies Clause 4.3 of ISO/IEC 27001:2022, which requires the organisation to determine the boundaries and applicability of the information security management system (ISMS) to establish its scope. It defines what the ISMS covers and what it excludes, with justification, so that the risk assessment, the Statement of Applicability, the control-test evidence and the mock internal audit are all assessed against a fixed and defensible boundary. The scope is determined with reference to the organisational context (GOV-OC-001), the needs of interested parties (GOV-IP-001), and the organisation's interfaces and dependencies, as Clause 4.3 requires.

## 2. Scope statement

The ISMS of JackieSoton Logistics Ltd covers the protection of the confidentiality, integrity and availability of the information and information systems that support the company's core logistics operations: container haulage, palletised freight distribution, freight forwarding and customs clearance, and contract warehousing and third-party logistics. The ISMS applies to the company's cloud-first Microsoft environment, to the people who operate it across all four sites and in mobile and remote working, and to the information assets processed within it. It operates from the Southampton head office and extends to the port-side warehouse, the Birmingham depot, the Leeds depot, and remote and mobile workers. The ISMS is managed by the internal IT and information security function with support from the outsourced managed service provider, and it is pursued against ISO/IEC 27001:2022 as a management-system framework.

## 3. Scope boundaries

The scope is defined across four dimensions.

### 3.1 Organisational boundary

The ISMS covers all business functions of JackieSoton Logistics Ltd that create, process, store or transmit the company's information: transport planning and dispatch, customs and freight forwarding, warehousing and fulfilment, finance and invoicing, human resources, sales, and the internal IT and information security function (GOV-CP-001 §4). It covers all workforce categories that interact with company information: office and management staff, warehouse and depot staff, and the mobile driver fleet, together with contractors and the managed service provider acting on the company's behalf.

### 3.2 Physical and geographic boundary

The ISMS covers the four company locations and the remote and mobile working that the business model depends on (GOV-CP-001 §5, §8).

- The Southampton head office, which houses senior management, transport planning, customs, finance and the IT function.
- The port-side warehouse near the Port of Southampton, the main third-party logistics fulfilment site.
- The Birmingham depot serving the Midlands trunk network.
- The Leeds depot serving the North of England.
- Remote and mobile working, covering hybrid office staff connecting from home and the mobile driver fleet operating from vehicles on handheld and mobile devices.

### 3.3 Technological boundary

The ISMS covers the cloud-first Microsoft environment that is the real environment this portfolio builds and hardens (GOV-CP-001 §7).

- Identity and productivity on Microsoft 365 E5 with Microsoft Entra ID P2, including Conditional Access, Privileged Identity Management and Identity Protection.
- Cloud infrastructure on Microsoft Azure hosting the lab servers and the security tooling.
- Endpoints comprising Windows Server 2022 (SRV01) and Windows 11 Pro (CLIENT01), standing in for the wider server and desktop estate, together with the mobile devices and handheld scanners used by drivers and warehouse staff.
- Security operations on Microsoft Defender XDR feeding Microsoft Sentinel for detection, analytics and incident response.
- Company data held within Microsoft 365, including email, file storage and collaboration.

The two lab virtual machines, SRV01 and CLIENT01, are a real but representative subset that stands in for the wider endpoint estate for the purpose of building and evidencing controls. This representative standing is labelled as simulated and is the only simulated element of the scope.

### 3.4 Information boundary

The ISMS covers all categories of information the company processes (GOV-CP-001 §6): customer and commercial data, driver and operational data, employee data, payment and financial data, customs data, and security and monitoring data. Personal data within these categories brings the ISMS within the obligations of the UK GDPR and the Data Protection Act 2018.

## 4. Interfaces and dependencies

Clause 4.3 requires interfaces and dependencies between the organisation's own activities and those of other organisations to be considered. The following sit at the scope boundary and are managed through supplier assurance and interface controls rather than being brought inside the ISMS.

- The outsourced managed service provider, which supports the internal IT and information security function and has privileged access to company systems. It is in scope as a supplier relationship and for the access it holds, while its own internal management system is out of scope.
- The software-as-a-service line-of-business systems: the transport management system, the warehouse management system, the telematics platform and the accounting package. The company's use, configuration, data and access to these systems is in scope; the providers' internal operations and infrastructure are out of scope and are addressed through supplier assurance.
- Microsoft as the cloud platform provider for Microsoft 365 and Azure. The company's tenant, subscription, configuration and data are in scope; Microsoft's underlying platform and data-centre operations are out of scope under the shared-responsibility model.
- HMRC's Customs Declaration Service, a government interface used for import and export declarations. The company's submissions, credentials and data exchange are in scope; the HMRC service itself is out of scope.
- Client-owned goods systems and data exchanged for third-party logistics, which are in scope only to the extent the company stores or processes that information.

## 5. Exclusions and justification

The following are explicitly excluded from the ISMS scope. No Annex A control is excluded on the basis of these scope exclusions without separate justification recorded in the Statement of Applicability.

- The internal management systems and infrastructure of the managed service provider and of the SaaS providers are excluded, because they are outside the company's direct control and are addressed through contractual supplier assurance rather than direct control implementation.
- Microsoft's underlying cloud platform and data-centre operations are excluded under the shared-responsibility model, because responsibility for them rests with the provider and is evidenced through the provider's own certifications.
- The HMRC Customs Declaration Service platform is excluded as a third-party government service, with only the company's interface to it in scope.
- Client-owned IT systems located on client premises are excluded, because the company neither owns nor administers them.
- Physical port infrastructure and public road networks are excluded, because they are outside company ownership and control, while their disruption is carried into the business continuity and disaster recovery analysis as an external dependency.

## 6. Availability of the scope

In a certificated ISMS, this scope statement would be documented information available to interested parties and stated on the certificate. In this portfolio it is maintained as a controlled document in the governance set and cited by the risk assessment, the Statement of Applicability and the mock internal audit. Any change to the company facts, context or interfaces is reflected here and cascaded to the dependent documents so that the assessed boundary remains consistent with a single source of truth.
