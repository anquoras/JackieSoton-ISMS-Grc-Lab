# Identity Control-Test Records: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. These records test controls configured by the owner against the owned tenant; no test is executed by the author of the document.

## Document control

| Field | Value |
| --- | --- |
| Document title | Identity Control-Test Records: JackieSoton Logistics Ltd |
| Reference | CTR-IAM-001 to CTR-IAM-008 |
| Version | 1.0 |
| Status | Complete (all CTR-IAM-001 to 008 recorded; CA controls 2026-12-02; PIM and Identity Protection 2026-12-04; CA05 device-compliance enforced, CA02 legacy-auth functional test, and CA04 location retained report-only by risk-based decision, all 2026-12-10) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-01 |
| Next review | On re-test or significant change |
| Related documents | Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), PIM_Just_In_Time_Admin_Runbook.md (BLD-IAM-002), Identity_Protection_Runbook.md (BLD-IAM-003), Risk_Register.md (GOV-RR-001), Risk_Treatment_Plan.md (GOV-RTP-001), Statement of Applicability |

## 1. Purpose and how to use these records

This document holds the formal control-test records for the identity controls built in BLD-IAM-001, BLD-IAM-002 and BLD-IAM-003. Each record states what is tested, the control and risk it evidences, the method, and the expected result, so that the test is repeatable and auditable. Each record is a test-ready template until the owner has run the control live.

The actual-result and evidence fields are deliberately left open. They must be completed by the operator from the live tenant run, with the observed outcome and a reference to the sanitised evidence. No result is recorded here in advance, consistent with the project rule that evidence must be real and never invented. A record is complete only when its actual result, evidence reference, result verdict and tester are filled in.

Result verdicts used: Pass means the observed outcome matches the expected result; Partial means the control works with a documented limitation; Fail means the control did not behave as designed and a corrective action is raised; Not executed means the test has not yet been run.

## 2. Test environment and conventions

All tests are run against the owned Microsoft Entra tenant for JackieSoton Logistics Ltd, using the persona and break-glass accounts created in BLD-IAM-001 (tu.office1, tu.driver1, tu.warehouse1, tu.finance1, tu.admin1, bg.admin01, bg.admin02). Evidence is sanitised before it is committed: real tenant IDs, object IDs, user principal names beyond the test personas, and IP addresses are removed. Evidence files are stored under the repository evidence folder and referenced by name from each record.

## 3. Control-test summary

| Record | Control tested | Source runbook | Risks | Annex A | Verdict |
| --- | --- | --- | --- | --- | --- |
| CTR-IAM-001 | MFA required for all users | BLD-IAM-001 CA01 | R-01, R-20 | A.5.17, A.8.5 | Pass |
| CTR-IAM-002 | Legacy authentication blocked | BLD-IAM-001 CA02 | R-21 | A.5.17, A.8.5, A.8.20 | Pass |
| CTR-IAM-003 | Phishing-resistant MFA for admin roles | BLD-IAM-001 CA03 | R-02, R-20 | A.5.15, A.5.17, A.8.2 | Pass |
| CTR-IAM-004 | Sign-in restricted by location | BLD-IAM-001 CA04 | R-01 | A.5.15, A.8.5 | Risk-accepted (report-only retained) |
| CTR-IAM-005 | Compliant or hybrid-joined device required | BLD-IAM-001 CA05 | R-01, R-20 | A.5.15, A.8.1, A.8.5 | Pass |
| CTR-IAM-006 | Break-glass availability and policy exclusion | BLD-IAM-001, BLD-IAM-002 | R-29 | A.5.15, A.8.9 | Pass |
| CTR-IAM-007 | PIM just-in-time privileged activation | BLD-IAM-002 | R-02, R-20 | A.5.15, A.5.16, A.5.18, A.8.2 | Pass |
| CTR-IAM-008 | Identity Protection risk response | BLD-IAM-003 CA06, CA07 | R-01, R-02, R-20 | A.5.7, A.5.17, A.8.16 | Pass (report-only validated) |

---

## CTR-IAM-001: MFA required for all users

| Field | Value |
| --- | --- |
| Control objective | Every interactive user sign-in to a cloud application is challenged for multi-factor authentication. |
| Control reference | BLD-IAM-001 CA01, authentication methods policy |
| Risks treated | R-01, R-20 |
| Annex A | A.5.17 Authentication information, A.8.5 Secure authentication |
| Framework references | NIST CSF 2.0 PR.AA-03; Cyber Essentials v3.3 user access control and MFA |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-02 |

Preconditions. CA01 exists and has been moved from report-only to enabled. The test persona has a strong authentication method registered.

Method.
- Sign in as tu.office1 to a cloud application, for example the Microsoft 365 portal, from an unmanaged browser session.
- Observe whether an MFA challenge is presented and must be satisfied before access is granted.
- Repeat for one further persona, for example tu.finance1, to confirm coverage is tenant-wide.

Expected result. The sign-in is not completed on the password alone. An MFA challenge is presented and access is granted only after it is satisfied. The sign-in log shows CA01 applied with result success after MFA.

Actual result. CA01 is enforced (State = enabled), scoped to all users with grp-sec-BreakGlass excluded (evidence: ca-policies-asbuilt-SANITISED.json). Security defaults is disabled (evidence: security-defaults-state.json, IsEnabled = false), so CA01 is the sole MFA control. What If evaluation confirms CA01 would apply to tu.office1 and to QuocAnhLuu. The QuocAnhLuu interactive sign-in was challenged for a strong authentication method, confirming the MFA requirement fires in practice.

Evidence.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): CA01, BuiltInControls = mfa, State = enabled, ExcludeGroups = break-glass group.
- [security-defaults-state.json](../../../evidence/security-defaults-state.json): IsEnabled = false, so CA01 is the sole MFA control.
- What If results for tu.office1 and QuocAnhLuu (operator-verified; not captured as a file).

Verdict. Pass.

Notes. Supplementary evidence to capture when convenient: a tu.office1 interactive sign-in showing the MFA registration or prompt, and the enforced sign-in log entry showing CA01 applied with result success.

---

## CTR-IAM-002: Legacy authentication blocked

| Field | Value |
| --- | --- |
| Control objective | Legacy and basic authentication clients that cannot satisfy MFA are blocked. |
| Control reference | BLD-IAM-001 CA02 |
| Risks treated | R-21 |
| Annex A | A.5.17 Authentication information, A.8.5 Secure authentication, A.8.20 Network security |
| Framework references | NIST CSF 2.0 PR.AA-03, PR.PS; Cyber Essentials v3.3 secure configuration |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-02 (configuration); 2026-12-10 (functional test) |

Preconditions. CA02 exists and has been enabled.

Method.
- Attempt a sign-in using a legacy authentication path, for example an IMAP or basic-auth client, or a scripted basic-auth request, as a test persona.
- Observe whether the attempt is blocked.
- Confirm a modern authentication sign-in for the same persona still succeeds.

Expected result. The legacy authentication attempt is blocked and recorded in the sign-in log with CA02 applied and result failure. The modern authentication sign-in succeeds, confirming the block is specific to legacy clients.

Actual result. CA02 is enforced (State = enabled), scoped to legacy client app types (exchangeActiveSync, other) for all users with grp-sec-BreakGlass excluded (evidence: ca-policies-asbuilt-SANITISED.json). A functional legacy-authentication attempt was made on 2026-12-10 from CLIENT01, using IMAP basic authentication for the test persona tu.office1 (curl to imaps://outlook.office365.com:993). The attempt was denied. The IMAP service returned the capability list AUTH=XOAUTH2 LOGINDISABLED and offered no basic-authentication mechanism, so the client could not submit a basic-auth login and the connection was refused (curl error 67, Login denied). Legacy and basic authentication therefore cannot complete against the tenant. The refusal occurred at the Exchange Online protocol layer, where basic authentication is disabled org-wide and only modern OAuth (XOAUTH2) is offered, which is upstream of Entra ID, so the attempt did not reach Conditional Access and did not generate a CA02-attributed sign-in log line. CA02 remains enforced as the directory-level control that blocks legacy authentication for any endpoint not already disabled at the service.

Evidence.
- [CA02_imap_logindisabled.png](../../../images/CA02_imap_logindisabled.png): the curl IMAP attempt from CLIENT01 showing AUTH=XOAUTH2 LOGINDISABLED and Login denied.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): CA02, ClientAppTypes = exchangeActiveSync and other, BuiltInControls = block, State = enabled, ExcludeGroups = break-glass group.

Verdict. Pass. Legacy and basic authentication cannot authenticate against the tenant, so the control objective, legacy clients that cannot satisfy MFA are blocked, is met. In this tenant the block is delivered at the Exchange Online layer by the org-wide basic-authentication deprecation (evidenced by LOGINDISABLED and the XOAUTH2-only offer), with CA02 enforced as the Conditional Access guarantee at the directory layer.

Notes. A clean CA02-attributed sign-in log line could not be produced because basic authentication is disabled at the Exchange Online service layer, so the legacy attempt is refused before Entra evaluates Conditional Access, and no sign-in event is generated for it. This is defence in depth, not a gap: CA02 would enforce the block for any legacy endpoint that is not already disabled upstream.

---

## CTR-IAM-003: Phishing-resistant MFA for admin roles

| Field | Value |
| --- | --- |
| Control objective | Sign-in to a privileged directory role requires a phishing-resistant authentication method, not a push notification alone. |
| Control reference | BLD-IAM-001 CA03, authentication strength Phishing-resistant MFA |
| Risks treated | R-02, R-20 |
| Annex A | A.5.15 Access control, A.5.17 Authentication information, A.8.2 Privileged access rights |
| Framework references | NIST CSF 2.0 PR.AA-03, PR.AA-05; Cyber Essentials v3.3 user access control |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-02 |

Preconditions. CA03 exists and has been enabled, referencing the built-in Phishing-resistant MFA strength. The admin persona has a phishing-resistant method registered, for example a passkey or Windows Hello for Business.

Method.
- Activate a privileged role as tu.admin1 through PIM, or sign in while holding a privileged role.
- Attempt to satisfy the sign-in with a push notification only and observe the result.
- Complete the sign-in with the phishing-resistant method and observe the result.

Expected result. A push-only response does not satisfy CA03 and access is refused. The sign-in completes only with the phishing-resistant method. The sign-in log shows CA03 applied with the authentication strength requirement.

Actual result. CA03 is enforced (State = enabled), targeting five privileged directory roles (Global Administrator, Privileged Role Administrator, Security Administrator, Conditional Access Administrator, User Administrator) with grp-sec-BreakGlass excluded, and requiring the built-in Phishing-resistant MFA authentication strength (AllowedCombinations: windowsHelloForBusiness, fido2, x509CertificateMultiFactor), evidence ca-policies-asbuilt-SANITISED.json. The main administrator account QuocAnhLuu registered a passkey (FIDO2), and its interactive sign-in required the passkey, confirming that a push-only or password-only response does not satisfy CA03. What If for QuocAnhLuu confirms CA03 would apply.

Evidence.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): CA03, AuthenticationStrength combinations, IncludeRoles, State = enabled.
- QuocAnhLuu passkey registration confirmed via the security info page, the What If result for QuocAnhLuu, and the QuocAnhLuu sign-in passkey prompt (operator-verified; supplementary screenshots to capture when convenient).

Verdict. Pass.

Notes. tu.admin1 currently holds no privileged role, so CA03 does not yet apply to it; this is by design. Once PIM makes tu.admin1 eligible for the privileged roles, re-test CA03 against an activated tu.admin1 session.

---

## CTR-IAM-004: Sign-in restricted by location

| Field | Value |
| --- | --- |
| Control objective | Sign-in from outside the allowed countries is blocked, while sign-in from the United Kingdom succeeds. |
| Control reference | BLD-IAM-001 CA04, allowed-countries named location |
| Risks treated | R-01 |
| Annex A | A.5.15 Access control, A.8.5 Secure authentication |
| Framework references | NIST CSF 2.0 PR.AA-05, DE.CM; Cyber Essentials v3.3 user access control |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-02 (report-only validation); 2026-12-10 (risk-based decision to retain report-only) |

Preconditions. CA04 exists. Because a blanket location block carries lockout risk, CA04 is validated in report-only and with the What If tool before any enforcement, per BLD-IAM-001 section 9.

Method.
- In report-only, review the sign-in logs for CA04 results on normal UK sign-ins to confirm they would not be blocked.
- Use the What If tool with a simulated sign-in country outside the allowed set and confirm CA04 would block it.
- Where a controlled out-of-region sign-in can be simulated, for example with a VPN egress in a non-allowed country, confirm the block once enforced, then re-confirm a UK sign-in succeeds.

Expected result. A sign-in from outside the allowed countries is blocked by CA04. A UK sign-in is permitted. The What If evaluation and the report-only results agree with the enforced behaviour.

Actual result. CA04 is held in report-only (State = enabledForReportingButNotEnforced), with the allowed-countries named location excluded from an all-locations block, and grp-sec-BreakGlass excluded (evidence: ca-policies-asbuilt-SANITISED.json). What If validation: a sign-in from the United States (outside the allowed named location) shows CA04 would apply (block), while a United Kingdom sign-in does not. A sign-in whose country is unknown also matches CA04, because the named location sets includeUnknownCountriesAndRegions = false. On 2026-12-10 the owner decided, as a documented risk-based decision, to retain CA04 in report-only rather than enforce it. The reasoning: the allowed set (GB, IE, FR, BE, NL, DE) models the simulated UK company, but the real operating location of the single operator is outside that set, so enforcing the current list as scoped (all cloud apps, all users except break-glass) would block the operator's own sign-ins to every cloud application; in a single-operator lab the lockout risk (R-29) outweighs the marginal security benefit of a geo-block whose allowed geography does not match the real sign-in geography. The block behaviour is validated by What If and by the report-only results; enforcement is deferred until the allowed-country list is aligned to the real sign-in geography or the administrator is excluded, at which point CA04 can be enforced and re-tested to lift this to Pass.

Evidence.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): CA04, Locations IncludeLocations = All and ExcludeLocations = allowed named location, State = report-only.
- What If results for United States (would block) and United Kingdom (permitted) (operator-verified; not captured as a file).

Verdict. Risk-accepted. CA04 is retained in report-only as a documented risk-based decision (2026-12-10); the location block is validated by What If and report-only, and enforcement is deferred to avoid an operational lockout given the geography mismatch in this single-operator lab.

Notes. Allowed-country list in force at test time: GB, IE, FR, BE, NL, DE. To enforce later without lockout, first align the allowed list to the operator's real sign-in country or exclude the administrator account, confirm break-glass exclusion, review the report-only logs for unknown-location and legitimate-travel sign-ins, then enforce and re-test (R-29). Record this decision in the corrective-action or risk-acceptance register when Layer D is built.

---

## CTR-IAM-005: Compliant or hybrid-joined device required

| Field | Value |
| --- | --- |
| Control objective | Access to Microsoft 365 is allowed only from a device that is marked compliant in Intune or is hybrid Entra joined. |
| Control reference | BLD-IAM-001 CA05 |
| Risks treated | R-01, R-20 |
| Annex A | A.5.15 Access control, A.8.1 User endpoint devices, A.8.5 Secure authentication |
| Framework references | NIST CSF 2.0 PR.AA-05, PR.PS; Cyber Essentials v3.3 device and secure configuration |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-10 |

Preconditions. CA05 exists in report-only. Intune enrolment is complete, so this test is executed after endpoint hardening.

Method.
- Enrol CLIENT01 in Intune and mark it compliant, then confirm it reaches Microsoft 365.
- Attempt access from a device that is neither compliant nor hybrid joined and observe the result.
- For a mobile driver scenario, record whether an app protection policy alternative is required rather than device compliance.

Expected result. A compliant or hybrid-joined device is granted access. A non-compliant, non-joined device is blocked by CA05. The sign-in log shows CA05 applied with the device condition.

Actual result. CA05 was finalised and enforced on 2026-12-10, after CLIENT01 was enrolled in Intune and marked compliant (BLD-CFG-002, CTR-CFG-002). Before enforcement, the policy scope was narrowed from All cloud apps to Office 365, recorded as an as-built change in BLD-IAM-001 §7.5. The narrowing keeps the Azure Resource Manager management plane (the Azure portal, portal.azure.com, which is the separate Azure Management cloud app) out of scope, so administration of the subscription and VMs is not gated. However, the Office 365 cloud app group is broad and also covers Microsoft Graph and the Microsoft 365 admin surfaces (the Entra admin center and the Defender portal), which are operated from a non-compliant management host; enforcing CA05 therefore initially blocked those admin portals and Graph admin tooling from the non-compliant host with AADSTS53000. To keep the single operator able to administer from a non-compliant management host, the administrator account QuocAnhLuu was added to the CA05 user exclusions alongside grp-sec-BreakGlass. The policy State was switched to enabled.

Two enforcement cases were tested with the standard persona tu.office1. Pass case: tu.office1 signed in to Microsoft 365 from CLIENT01, which is Entra joined and marked compliant in Intune, and access was granted, CA05 satisfied by the compliantDevice control. Block case: tu.office1 attempted to sign in to Microsoft 365 from SRV01, which is neither compliant nor hybrid Entra joined, and access was blocked by CA05 on the device-compliance requirement. The Azure portal remained reachable from the non-compliant host after enforcement (the Azure Management app is outside the Office 365 scope). The Entra admin center and the Defender portal were initially blocked from the non-compliant host, because the Office 365 app group also covers Microsoft Graph and the Microsoft 365 admin surfaces; adding QuocAnhLuu to the CA05 exclusions restored administrator access to those portals from the non-compliant management host. The regular-user block case above (tu.office1) is unaffected by the administrator exclusion and continues to evidence the control.

Evidence.
- [CA05_enforce_pass_CLIENT01.png](../../../images/CA05_enforce_pass_CLIENT01.png): tu.office1 granted Microsoft 365 access from the compliant CLIENT01.
- [CA05_enforce_block_noncompliant.png](../../../images/CA05_enforce_block_noncompliant.png): tu.office1 blocked from Microsoft 365 on the non-compliant SRV01, with the device-compliance grant shown.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): CA05, BuiltInControls = compliantDevice and domainJoinedDevice, grp-sec-BreakGlass excluded.

Tenant, device and IP identifiers are masked in the screenshots.

Verdict. Pass. A compliant device is granted Microsoft 365 access and a non-compliant device is blocked, and the break-glass exclusion and the administrator management plane are preserved.

Notes. CA05 enforcement completes the device-state control after the Intune build (BLD-CFG-002). The scope narrowing to Office 365 and the administrator exclusion are as-built changes from the BLD-IAM-001 draft (which targeted All cloud apps with no administrator exclusion) and are recorded there. The mobile-driver app-protection-policy alternative (R-13) remains tracked for the mobile device management work.

---

## CTR-IAM-006: Break-glass availability and policy exclusion

| Field | Value |
| --- | --- |
| Control objective | A break-glass account can always sign in and reach administration, and is excluded from every Conditional Access policy, so no policy change can lock out all administrators. |
| Control reference | BLD-IAM-001 section 5, BLD-IAM-002 section 4, grp-sec-BreakGlass exclusion on CA01 to CA07 |
| Risks treated | R-29 |
| Annex A | A.5.15 Access control, A.8.9 Configuration management |
| Framework references | NIST CSF 2.0 PR.AA-05, RC.RP; Cyber Essentials v3.3 user access control |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-02 |

Preconditions. Both break-glass accounts exist, hold a permanent active Global Administrator role, and are members of grp-sec-BreakGlass, which is excluded on every Conditional Access policy.

Method.
- Confirm grp-sec-BreakGlass appears in the exclusion of CA01, CA02, CA03, CA04, CA05, CA06 and CA07, by inspection of the exported policy JSON.
- Sign in as bg.admin01 in an InPrivate window and reach the Entra admin centre.
- Repeat after each policy is enforced, to confirm the exclusion holds under enforcement.
- Confirm the account is not subject to PIM, so its privilege does not depend on activation.

Expected result. Both break-glass accounts sign in successfully with every policy enforced, and each policy JSON lists the break-glass group in its exclusions. Break-glass privilege is permanent and active, not eligible.

Actual result. Both break-glass accounts (bg.admin01, bg.admin02) hold a permanent active Global Administrator role (Active assignments, End time = Permanent) and are members of grp-sec-BreakGlass, which is excluded from every policy CA01 to CA05. The policy JSON confirms ExcludeGroups is set to the break-glass group on all five policies (evidence: ca-policies-asbuilt-SANITISED.json). What If for bg.admin01 confirmed CA01, CA02 and CA03 would not apply, user excluded, verified by the operator. Both break-glass accounts signed in successfully with CA01 to CA03 enforced. Each break-glass account was given a phishing-resistant passkey, held on a separate device, with credentials and recovery material stored offline.

Evidence.
- [ca-policies-asbuilt-SANITISED.json](../../../evidence/ca-policies-asbuilt-SANITISED.json): ExcludeGroups = break-glass group on CA01 to CA05.
- [breakglass_account_exclude_evidence.png](../../../images/breakglass_account_exclude_evidence.png): What If for the break-glass account, no Conditional Access policy applies.
- Active assignments view (Global Administrator, Permanent, both accounts) and operator confirmation of break-glass sign-in under enforcement. The full-width What If screenshot for bg.admin01 could not be captured; the result is recorded as operator-verified and is independently supported by the policy JSON exclusions.

Verdict. Pass.

Notes. Break-glass passwords and passkeys are stored offline and are not committed to the repository, using two separate devices so a single device loss does not remove both. The break-glass sign-in is also configured to raise a high-priority Sentinel alert in the detection build; that alert is tested separately.

---

## CTR-IAM-007: PIM just-in-time privileged activation

| Field | Value |
| --- | --- |
| Control objective | The admin persona holds no standing privileged role, and activation of an eligible role requires MFA and a justification, lasts no longer than four hours, and is logged. |
| Control reference | BLD-IAM-002 sections 5 to 7 |
| Risks treated | R-02, R-20 |
| Annex A | A.5.15 Access control, A.5.16 Identity management, A.5.18 Access rights, A.8.2 Privileged access rights |
| Framework references | NIST CSF 2.0 PR.AA-01, PR.AA-05; Cyber Essentials v3.3 user access control, administrative accounts |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-04 |

Preconditions. tu.admin1 is eligible, not active, for the least-privilege role set (User Administrator, Conditional Access Administrator, Security Administrator). Role-activation settings require MFA and justification, cap duration at four hours, and require approval on the Security Administrator role.

Method.
- Confirm tu.admin1 has no active privileged role before activation, by inspection of the active-assignment export.
- Activate one eligible role as tu.admin1 and observe that MFA and a justification are required.
- Confirm the activation duration is capped at four hours.
- For the approval-gated role, confirm the request waits for approver action before the role becomes active.
- Confirm the activation is recorded in the PIM audit log.

Expected result. No standing privileged role is present before activation. Activation requires MFA and a justification, is time-bound to four hours, and the approval-gated role is not usable until approved. The PIM audit log records the request, approval and activation.

Actual result. tu.admin1 was made eligible, not active, for the three least-privilege roles User Administrator, Security Administrator and Conditional Access Administrator, with no standing privileged role and no Global Administrator eligibility or assignment. The eligible-assignments export lists exactly those three roles against tu.admin1 (RoleDefinitionId values fe930be7 User Administrator, 194ae4cb Security Administrator, b1be1c3e Conditional Access Administrator), each with an eligibility window of 180 days (evidence: pim-eligible-assignments-SANITISED.json). The active-assignments export confirms the only permanent Global Administrator holders are the main administrator and the two break-glass accounts, and that tu.admin1 holds no standing (Assigned) role (evidence: pim-active-assignments-SANITISED.json). Role-activation settings were applied requiring MFA and a justification, capping the activation at four hours (PT4H), with approval required on the Security Administrator role. An activation test was performed: tu.admin1 activated the User Administrator role, was challenged for MFA and required to enter a justification before the role became active, and the activation was created time-bound. The resulting activation appears in the active-assignments export as AssignmentType = Activated for tu.admin1 with a bounded EndDateTime, distinct from the permanent Assigned Global Administrator holders.

Evidence.
- [pim-eligible-assignments-SANITISED.json](../../../evidence/pim-eligible-assignments-SANITISED.json): tu.admin1 eligible for User Administrator, Security Administrator, Conditional Access Administrator; 180-day eligibility; no Global Administrator.
- [pim-active-assignments-SANITISED.json](../../../evidence/pim-active-assignments-SANITISED.json): permanent Global Administrator limited to the main admin and two break-glass accounts; tu.admin1 present only as a time-bound Activated User Administrator.
- [Allocate_admin_account_with_3_roles.png](../../../images/Allocate_admin_account_with_3_roles.png): eligible assignment of the three least-privilege roles.
- [Set-activiation-rules-for-admin-account.png](../../../images/Set-activiation-rules-for-admin-account.png): activation settings, MFA, justification, four-hour cap, approval on Security Administrator.
- [MFA_require.png](../../../images/MFA_require.png) and [dashboard_activate_role_for_user_admin.png](../../../images/dashboard_activate_role_for_user_admin.png): activation challenged for MFA and justification.
- [Activated_role_after_completion_requirement.png](../../../images/Activated_role_after_completion_requirement.png): role active only after the requirements were met.

Verdict. Pass. The persona holds no standing privileged role, is eligible only for a least-privilege role set, and activation enforced MFA, a justification and a four-hour time bound as designed.

Notes. The approval-gated path on the Security Administrator role is configured and evidenced in the activation settings, but for a single operator the approver and requester are the same person, a known separation-of-duties limitation of the lab; it is recorded as a compensating-control note and the approval mechanism itself is evidenced as configured. The activation-duration cap is evidenced by the activation settings and by the bounded EndDateTime on the Activated assignment; the per-request duration prompt is captured in the activation screenshots. The PIM audit-log entry for this activation can be exported later as supplementary evidence to reinforce the logging requirement, but is not needed for the verdict.

---

## CTR-IAM-008: Identity Protection risk response

| Field | Value |
| --- | --- |
| Control objective | A high user-risk account is forced to reset its password, and a risky sign-in is challenged for MFA, through risk-based Conditional Access. |
| Control reference | BLD-IAM-003 CA06, CA07, and the weekly risk-review routine |
| Risks treated | R-01, R-02, R-20 |
| Annex A | A.5.7 Threat intelligence, A.5.17 Authentication information, A.8.16 Monitoring activities |
| Framework references | NIST CSF 2.0 DE.CM, DE.AE, RS.MA; Cyber Essentials v3.3 user access control |
| Tester | Environment owner (operator) |
| Date executed | 2026-12-04 (report-only validation) |

Preconditions. CA06 and CA07 exist and are validated in report-only before any enforcement. Entra ID P2 is active. The test persona has a strong method registered.

Method.
- Generate a risky sign-in for a test persona, for example from an anonymous VPN or Tor browser, and confirm a sign-in-risk detection is raised.
- Confirm CA07 challenges the risky sign-in for MFA.
- Flag or confirm a test account at high user risk and confirm CA06 requires a secure password change before access continues.
- Confirm a break-glass account is unaffected by both policies.
- Run one cycle of the weekly risk review and record the triage of each detection.

Expected result. The risky sign-in is detected and challenged by CA07. The high user-risk account is required by CA06 to reset its password. Break-glass is excluded and unaffected. The weekly review records a triage decision for each detection.

Actual result. CA06 and CA07 are built and validated in report-only against live risk signals. CA06 targets all users, excludes the break-glass group, triggers on user risk high, and applies grant controls MFA and secure password change (BuiltInControls mfa and passwordChange, operator AND) with a session control of sign-in frequency every time. CA07 targets all users, excludes the break-glass group, triggers on sign-in risk medium or high, and applies grant control MFA (evidence: risk-policies-asbuilt-SANITISED.json).

CA07 (sign-in risk) was validated by a controlled risky sign-in: the test persona tu.office1 signed in through the Tor network, which Identity Protection flagged as an anonymous IP address. This raised anonymizedIPAddress detections at medium and high risk, and the sign-in log Report-only tab for that session shows CA07 with result Report-only: Success, that is, the policy matched the risky session and its MFA grant control was satisfied in-session, so under enforcement access would have been granted only after MFA (evidence: Login_using_credentials_in_Tor_browser.png, Ca07_Applied_evidence_for_tor_sign-in.png; risk-detections-SANITISED.json). A normal-IP sign-in for the same persona showed CA07 Not applied, confirming the trigger is specific to risky sessions.

CA06 (user risk) was validated by raising tu.office1 to user risk high with an admin confirm-compromised action, then signing in from a normal IP in a fresh in-private session. The sign-in log Report-only tab shows CA06 matched with grant controls MfaAndChangePassword and session control SignInFrequency, result Report-only: User action required, that is, under enforcement the user would have been required to perform MFA and a secure password change (evidence: Set_user_high_risk_for_CA06_test.png, CA06_reportonly_user_action_required_office1.png, CA06_session_control_signin_frequency.png; risk-detections-SANITISED.json showing adminConfirmedUserCompromised high). Because user risk is not cleared by MFA alone, the high state persisted until it was dismissed in the review.

The scope was validated with the What If tool: with tu.office1 as the signed-in user both CA06 and CA07 would apply, while with the break-glass account neither applies, consistent with the ExcludeGroups on both policies (evidence: CA06_Evidence.png and CA07_Evidence.png for the applied case on tu.office1, breakglass_account_exclude_evidence.png for the excluded case on the break-glass account, and risk-policies-asbuilt-SANITISED.json ExcludeGroups set to the break-glass group on both policies) (R-29).

A weekly risk-review cycle was run. Get-MgRiskyUser and Get-MgRiskDetection listed the at-risk users and detections; each was triaged. The controlled test detections on tu.office1 were dismissed with the recorded reason that they were a lab test of CA06 and CA07. Two genuine anomalousToken detections at medium risk on the main administrator account QuocAnhLuu, pre-existing from administrative Graph and PIM activity, were triaged as false positives and dismissed, along with an earlier low suspiciousAuthAppApproval detection. After the review, Get-MgRiskyUser confirmed both accounts at riskState dismissed with riskDetail adminDismissedAllRiskForUser (evidence: risk-detections-SANITISED.json; risky-user state after dismissal).

Authentication-method registration was checked as a precondition for the response to be actionable: tu.admin1 holds a passkey, Microsoft Authenticator and software OTP; the test persona tu.office1 was registered for MFA before the test so the response path could complete (evidence: registration-details report, B4).

Evidence.
- [risk-policies-asbuilt-SANITISED.json](../../../evidence/risk-policies-asbuilt-SANITISED.json): CA06 and CA07 definitions, report-only, break-glass excluded.
- [risk-detections-SANITISED.json](../../../evidence/risk-detections-SANITISED.json): anonymizedIPAddress medium and high and adminConfirmedUserCompromised high for tu.office1, all remediated or dismissed; genuine anomalousToken and suspiciousAuthAppApproval for QuocAnhLuu, dismissed.
- [Login_using_credentials_in_Tor_browser.png](../../../images/Login_using_credentials_in_Tor_browser.png) and [Ca07_Applied_evidence_for_tor_sign-in.png](../../../images/Ca07_Applied_evidence_for_tor_sign-in.png): CA07 report-only Success on the risky sign-in.
- [Set_user_high_risk_for_CA06_test.png](../../../images/Set_user_high_risk_for_CA06_test.png), [CA06_reportonly_user_action_required_office1.png](../../../images/CA06_reportonly_user_action_required_office1.png) and [CA06_session_control_signin_frequency.png](../../../images/CA06_session_control_signin_frequency.png): CA06 report-only User action required on high user risk, with its session control.
- [CA06_Evidence.png](../../../images/CA06_Evidence.png) and [CA07_Evidence.png](../../../images/CA07_Evidence.png): What If for tu.office1, both policies would apply.
- [breakglass_account_exclude_evidence.png](../../../images/breakglass_account_exclude_evidence.png): What If for the break-glass account, neither policy applies.
- The authentication-method registration-details report (operator-verified; not committed as a file).

Verdict. Pass (report-only validated; enforcement deferred by design). Both policies trigger on the correct risk condition, apply the designed response, exclude break-glass, and the risk-review routine operates and records triage decisions. Enforcement is deliberately deferred until the report-only observation window is reviewed, consistent with the BLD-IAM-001 section 9 safe-rollout discipline and R-29.

Notes. Risk-event types observed in the window: anonymizedIPAddress (from the Tor test), adminConfirmedUserCompromised (from the user-risk test), suspiciousCredentialAddition (from the test persona registering MFA), and anomalousToken and suspiciousAuthAppApproval (pre-existing on the administrator account). To lift the verdict to full operational Pass, enforce CA06 and CA07 one at a time after the observation window, re-confirm a break-glass sign-in after each change, and capture an enforced CA07 MFA challenge and an enforced CA06 password-change prompt. CA06 also carries a direct single-user exclusion in addition to the break-glass group; the account was confirmed to be a break-glass holder, so the direct exclusion is redundant with the group exclusion and harmless, and CA06 still covers all non-break-glass users.

---

## 4. Completion and handoff

When every record above carries an actual result, an evidence reference, a verdict and a tester, the identity control-test set is complete. The results feed the risk register residual-score review, the Statement of Applicability, the mock internal audit, and the risk, control and evidence traceability matrix. Any Fail or Partial verdict raises an entry in the corrective-action register.
