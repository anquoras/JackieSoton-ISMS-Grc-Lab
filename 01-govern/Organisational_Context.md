# Organisational Context: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author.

## Document control

| Field | Value |
| --- | --- |
| Document title | Organisational Context: JackieSoton Logistics Ltd |
| Reference | GOV-OC-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-25 |
| Next review | 2026-02-25 (quarterly in year one, then annual) |
| Related documents | Company_Profile.md (GOV-CP-001), Business_Case.md (GOV-BC-001), ISMS_Scope_Statement.md (GOV-SC-001), Interested_Parties_Register.md (GOV-IP-001) |

## 1. Purpose and scope of this document

This document satisfies Clause 4.1 of ISO/IEC 27001:2022, which requires the organisation to determine the external and internal issues relevant to its purpose and that affect its ability to achieve the intended outcomes of the information security management system (ISMS). It records the context in which JackieSoton Logistics Ltd operates, so that the ISMS scope, the interested-parties register, the risk assessment and the Statement of Applicability rest on a documented understanding of the operating environment rather than on assumption.

The issues recorded here feed three downstream artefacts. They bound the ISMS scope statement (GOV-SC-001). They inform the needs and expectations captured in the interested-parties register (GOV-IP-001). They seed the threat and risk picture built in the risk assessment methodology and risk register. Company facts are taken from the company profile (GOV-CP-001) and cited rather than restated.

## 2. Method

External issues are determined using a PESTLE structure (political, economic, social, technological, legal and environmental) extended with a sector threat-landscape view, because the information security issues that matter most to a logistics operator arise from the threat environment as much as from the macro environment. Internal issues are determined across organisational structure, technology architecture, people and working models, culture, resources and strategic direction. Each issue is classified as an opportunity, a threat, or both, and is given a stated relevance to the ISMS. The determination is reviewed at each management review and whenever a significant change occurs in the business or its environment.

## 3. External issues

### 3.1 Political and legal

The United Kingdom data protection regime, comprising the UK GDPR and the Data Protection Act 2018, governs the personal data the company holds for customers, drivers and employees, and imposes a 72-hour breach-notification duty to the Information Commissioner's Office where the statutory threshold is met (GOV-CP-001 §10). This is the single largest compliance driver for the ISMS.

Cyber Essentials certification is increasingly a precondition for tendering with retail customers and public-sector buyers, which turns the five technical controls from a good practice into a commercial requirement.

The UK Network and Information Systems Regulations and the NCSC Cyber Assessment Framework apply in full only to designated operators of essential services, which a general road haulier is not. The company adopts the Cyber Assessment Framework as a voluntary best-practice benchmark rather than as a statutory obligation, which keeps the benefit while avoiding an overstated legal position.

Customs activity is conducted through HMRC's Customs Declaration Service, which brings an external governmental interface and its availability and accuracy obligations into the operating environment.

### 3.2 Economic

Road haulage operates on thin margins (GOV-CP-001 §11), so operational downtime, customs delay and demurrage charges are materially costly, and the information security budget competes directly with operational spend. This constrains the pace and scale of control implementation and makes cost-effective, high-assurance Microsoft-native controls attractive.

Customer security assurance is now a condition of winning and retaining revenue, so security spend is defensible as a commercial enabler rather than only as a cost.

### 3.3 Social

The company depends on a largely mobile, non-office workforce of around 110 drivers (GOV-CP-001 §4) whose security awareness and device discipline sit outside the traditional office perimeter. Hybrid working for office staff and shared workstations for warehouse and depot staff widen the human attack surface and raise the importance of awareness training and identity controls.

### 3.4 Technological

The company runs a cloud-first Microsoft environment (GOV-CP-001 §7) built on Microsoft 365 E5, Microsoft Entra ID P2, Microsoft Azure, Microsoft Defender XDR and Microsoft Sentinel. This concentrates risk and assurance on identity and on the Microsoft platform, which makes identity hardening the primary perimeter and gives the ISMS a strong native toolset for enforcement and detection.

Line-of-business operations depend on software-as-a-service systems (transport management, warehouse management, telematics and accounting), which places critical processing outside the company's direct technical control and raises supplier assurance in importance.

The sector is a target for operational-technology and telematics compromise, and for rapidly evolving attacker tooling, which keeps detection engineering and patching relevant.

### 3.5 Environmental

Physical operations are concentrated at a port-side warehouse and at road depots (GOV-CP-001 §5), where severe weather, port disruption and site access events can interrupt the physical movement of goods and, by extension, the information systems that coordinate them. This informs the business continuity and disaster recovery work in Layer C.

### 3.6 Legal and contractual (specific obligations)

Customer security questionnaires and cyber insurance conditions require demonstrable evidence of access control, patching, backup and incident response. These contractual expectations are treated as compliance obligations in the interested-parties register (GOV-IP-001) even where they are not statutory.

ISO/IEC 27001:2022 is pursued as a management-system framework and a commercial differentiator, assessed here through a mock internal audit rather than through certification.

### 3.7 Sector threat landscape

The logistics and haulage sector faces ransomware aimed at halting dispatch and warehouse operations for extortion, business email compromise and invoice fraud targeting the finance function, phishing and credential theft against a dispersed mobile workforce, and supply-chain and third-party compromise through SaaS providers and the managed service provider. These threat types are carried into the STRIDE threat model and the risk register.

## 4. Internal issues

### 4.1 Organisational structure and governance

A small senior leadership team reports to the Managing Director, who sponsors the ISMS (GOV-BC-001). IT and information security are presently a single internal function supported by an outsourced managed service provider (GOV-CP-001 §4). This concentrates security accountability narrowly and creates key-person and capacity risk, while also making governance decisions quick to take and sponsorship visible.

### 4.2 Technology architecture

The cloud-first Microsoft estate (GOV-CP-001 §7) means there is no significant on-premises data centre to defend, which simplifies the physical and infrastructure scope but concentrates the organisation's exposure on identity, on tenant configuration and on the correct use of the Microsoft 365 and Azure platforms.

### 4.3 People and working models

Three working models coexist and each shapes exposure differently (GOV-CP-001 §8). Office staff work a hybrid pattern, which makes identity and device controls the primary perimeter. Drivers work almost entirely off-site on mobile devices, which raises the importance of mobile device management and secure access to the transport management system. Warehouse and depot staff use shared on-site workstations, which raises the importance of physical and shared-account controls.

### 4.4 Culture and awareness

Security maturity is developing rather than established, and the workforce is operationally focused and time-pressured, which means controls must be low-friction and supported by targeted awareness if they are to be adopted rather than bypassed.

### 4.5 Resources

An indicative annual information security budget of around £60,000 covers licensing, the managed service provider and tooling (GOV-CP-001 §11), separate from this improvement project. Finite budget and a single internal function constrain how much can be implemented and operated at once, which makes prioritisation by risk essential.

### 4.6 Strategic direction

The company's strategic goals are to retain blue-chip retail and manufacturing accounts, to win public-sector and framework contracts that increasingly demand demonstrable security assurance, and to keep freight operations running without interruption (GOV-CP-001 §2). The ISMS is positioned as a direct enabler of all three goals, which aligns information security with business strategy and strengthens the case for sustained investment.

## 5. Summary of issues

The following table consolidates the issues for management review. Effect is recorded as opportunity (O), threat (T), or both.

| Ref | Issue | Type | Effect | ISMS relevance |
| --- | --- | --- | --- | --- |
| EXT-01 | UK GDPR and DPA 2018, including the ICO 72-hour breach duty | External, legal | T | Primary driver for data protection controls and incident response |
| EXT-02 | Cyber Essentials as a tender precondition | External, legal | O/T | Makes the five technical controls a commercial requirement |
| EXT-03 | NIS and NCSC CAF as a voluntary benchmark | External, political | O | Adopted as best practice, not as statutory duty |
| EXT-04 | HMRC Customs Declaration Service dependency | External, political | T | Availability and accuracy of a government interface |
| EXT-05 | Thin haulage margins and budget pressure | External, economic | T | Constrains pace and scale of control implementation |
| EXT-06 | Customer assurance as a revenue condition | External, economic | O | Justifies security spend as a commercial enabler |
| EXT-07 | Mobile and hybrid workforce exposure | External, social | T | Raises awareness, identity and device control importance |
| EXT-08 | Cloud-first Microsoft platform concentration | External, technological | O/T | Identity as primary perimeter; strong native toolset |
| EXT-09 | SaaS line-of-business dependency | External, technological | T | Critical processing outside direct technical control |
| EXT-10 | Physical and port disruption | External, environmental | T | Feeds business continuity and disaster recovery |
| EXT-11 | Contractual and insurer security requirements | External, legal | T | Treated as compliance obligations in GOV-IP-001 |
| EXT-12 | Sector threat landscape (ransomware, BEC, phishing, supply chain) | External, threat | T | Seeds the STRIDE model and risk register |
| INT-01 | Single internal IT/security function plus MSP | Internal, structural | O/T | Key-person and capacity risk; quick governance |
| INT-02 | Cloud-first architecture, no on-premises data centre | Internal, technological | O/T | Simplifies physical scope; concentrates identity exposure |
| INT-03 | Three concurrent working models | Internal, people | T | Each requires a distinct control emphasis |
| INT-04 | Developing security culture | Internal, culture | T | Controls must be low-friction and supported by awareness |
| INT-05 | Finite budget and single function | Internal, resources | T | Requires prioritisation of controls by risk |
| INT-06 | Strategic goals of retention, growth and continuity | Internal, strategic | O | Aligns the ISMS with business strategy |

## 6. Use of this context

The ISMS scope statement (GOV-SC-001) is bounded with reference to these issues. The interested-parties register (GOV-IP-001) expands the external and internal parties implied here into needs, expectations and obligations. The risk assessment carries EXT-12 and the people and supplier issues into scored risk scenarios. This context is reviewed at each management review and updated whenever a material change in the business or its environment occurs, with any change cascaded to the dependent documents.
