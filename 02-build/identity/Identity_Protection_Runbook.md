# Microsoft Entra Identity Protection Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live tenant.

## Document control

| Field | Value |
| --- | --- |
| Document title | Microsoft Entra Identity Protection Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-IAM-003 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-01 |
| Next review | 2027-12-01 (annual) or on significant change |
| Related documents | Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), PIM_Just_In_Time_Admin_Runbook.md (BLD-IAM-002), Identity_Control_Test_Records.md (CTR-IAM-001 to CTR-IAM-008), Risk_Treatment_Plan.md (GOV-RTP-001 §3.1), Risk_Register.md (GOV-RR-001), Company_Profile.md (GOV-CP-001) |

## 1. Purpose and scope

This runbook turns on Microsoft Entra Identity Protection for JackieSoton Logistics Ltd and operationalises the response to detected identity risk. Identity Protection scores sign-in and user risk from Microsoft threat intelligence and signals such as impossible travel, anonymous IP, leaked credentials and unfamiliar sign-in properties. The runbook couples that detection to automatic response through risk-based Conditional Access and establishes a weekly risk-review routine.

The runbook implements the treatments selected in the risk treatment plan (GOV-RTP-001 §3.1). It treats the following risks from the risk register (GOV-RR-001):

- R-01, credential phishing of hybrid staff or drivers leading to account takeover, by forcing a secure response when a user is flagged as compromised.
- R-02, spoofing or compromise of a privileged administrator account, by raising the response on risky privileged sign-ins.
- R-20, token theft or illicit consent granting persistent delegated access, by challenging or blocking high-risk sessions.

Privileged Identity Management is built in BLD-IAM-002. The device-based response for risky sign-ins depends on Intune enrolment and is noted where relevant. The formal identity control-test records are completed in Identity_Control_Test_Records.md.

The commands are drafted as Microsoft Graph PowerShell. They are to be reviewed and run by the environment owner against the owned tenant only. The risk-based policies are created in report-only mode first and exclude the break-glass group, consistent with the safe-rollout discipline in BLD-IAM-001 section 9.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| User-risk response (compromised account) | R-01, R-20 | A.5.17, A.8.16 | CA06 user-risk policy (section 4) |
| Sign-in-risk response (risky session) | R-01, R-02, R-20 | A.5.17, A.8.16 | CA07 sign-in-risk policy (section 4) |
| Enforced secure registration of authentication methods | R-01 | A.5.17, A.5.16 | MFA registration policy (section 5) |
| Threat-intelligence-driven detection of identity risk | R-01, R-02 | A.5.7, A.8.16 | Identity Protection signals (section 3) |
| Weekly risk review and remediation | R-01, R-02, R-20 | A.5.17, A.8.16, A.5.25 | Risk-review routine and reports (section 6) |

Annex A references are consistent with GOV-RTP-001 §3.1 and feed the Statement of Applicability.

## 3. Approach and prerequisites

Microsoft has moved the response action for identity risk out of the two legacy standalone Identity Protection policies and into Conditional Access, where sign-in risk and user risk are available as conditions. This runbook uses the Conditional Access route as the primary method, because it is the supported direction, it keeps every access policy in one place with one break-glass exclusion, and it produces the same exportable policy evidence as BLD-IAM-001. The legacy Identity Protection user-risk and sign-in-risk policy toggles in the Identity Protection blade are recorded as the fallback only, and are not enabled at the same time as the Conditional Access risk policies to avoid double enforcement.

The following must be in place before any command is run.

- Microsoft Entra ID P2 is licensed and active (GOV-CP-001 §7). Identity Protection risk-based Conditional Access and the risk reports require Entra ID P2.
- BLD-IAM-001 is complete, so grp-sec-BreakGlass exists and the baseline Conditional Access set is in place.
- The operator signs in with Conditional Access Administrator and Security Administrator, or Global Administrator, activated through PIM where configured.

```powershell
# Draft. Review before running. Owner to run against the owned tenant only.
Connect-MgGraph -Scopes @(
    "Policy.ReadWrite.ConditionalAccess",
    "Policy.Read.All",
    "IdentityRiskyUser.ReadWrite.All",
    "IdentityRiskEvent.Read.All",
    "Group.Read.All"
)

Get-MgContext | Format-List Account, TenantId, Scopes

# Re-capture the break-glass group id for the policy exclusion.
$bgGroupId = (Get-MgGroup -Filter "displayName eq 'grp-sec-BreakGlass'" | Select-Object -First 1).Id
$bgGroupId
```

## 4. Risk-based Conditional Access policies

Two risk-based policies extend the CA01 to CA05 set from BLD-IAM-001. They continue the same numbering and the same report-only-first rollout. Both exclude the break-glass group.

### 4.1 CA06, user-risk policy

A high user-risk level means Identity Protection assesses the account itself as likely compromised, for example because its credentials appear in a leaked-credential feed. The response is to require a secure password change, which also forces MFA, so the user re-establishes control of the account. The policy targets all users and excludes break-glass.

```powershell
# Draft. CA06 requires a secure password change when user risk is high.
# builtInControls passwordChange forces mfa first, so the reset is trusted.
# Created in report-only state first.

$ca06 = @{
    displayName = "CA06 - High user risk requires secure password change"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($bgGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        userRiskLevels = @("high")
        clientAppTypes = @("all")
    }
    grantControls = @{
        operator        = "AND"
        builtInControls = @("mfa", "passwordChange")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca06
```

A session control is added so that the password change must happen in the current session before access continues. This is set in the Entra admin centre on the policy session tab (sign-in frequency, every time) and is noted here because it is simpler to confirm in the portal than to express inline.

### 4.2 CA07, sign-in-risk policy

A medium or high sign-in risk means the particular sign-in looks suspicious, for example anonymous IP or impossible travel, even if the account is not yet judged compromised. The response is to require MFA so a risky session must prove a second factor. The policy targets all users and excludes break-glass.

```powershell
# Draft. CA07 requires MFA when sign-in risk is medium or high.
# Created in report-only state first.

$ca07 = @{
    displayName = "CA07 - Risky sign-in requires MFA"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($bgGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        signInRiskLevels = @("high", "medium")
        clientAppTypes   = @("all")
    }
    grantControls = @{
        operator        = "OR"
        builtInControls = @("mfa")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca07
```

### 4.3 Policy summary

| Policy | Trigger | Response | Initial state | Treats |
| --- | --- | --- | --- | --- |
| CA06 | User risk high | Require MFA and secure password change | Report-only | R-01, R-20 |
| CA07 | Sign-in risk medium or high | Require MFA | Report-only | R-01, R-02, R-20 |

Both policies follow the same rollout as BLD-IAM-001 section 9: observe in report-only, validate with the What If tool, confirm the break-glass exclusion, then enforce one at a time and re-test a break-glass sign-in after each change (R-29).

## 5. Authentication-method registration

A risky response is only useful if users have a strong method registered. The MFA registration policy requires users to register authentication methods, so that a password reset or MFA challenge can succeed. In the current tenant this is configured through the combined registration experience and the registration policy in the Identity Protection blade of the Entra admin centre. A registration campaign nudges users who are still on a weak method toward Microsoft Authenticator. This complements the authentication methods policy change in BLD-IAM-001 section 6.

The registration state is read through the registration-details report for evidence.

```powershell
# Draft. Reads the authentication-method registration state for the test personas
# as evidence that strong methods are registered before risk policies are enforced.

Get-MgReportAuthenticationMethodUserRegistrationDetail -All |
    Where-Object { $_.UserPrincipalName -like "tu.*" -or $_.UserPrincipalName -like "bg.*" } |
    Select-Object UserPrincipalName, IsMfaRegistered, IsPasswordlessCapable, MethodsRegistered |
    Format-Table
```

## 6. Risk review and remediation routine

Detection without review is not a control. A weekly review of risky users and risk detections is established, with outcomes recorded for the mock internal audit. The review confirms that automatic remediation worked, dismisses false positives, and manually confirms or remediates any risk the policies did not clear.

Weekly steps:

- List users currently flagged as at risk and triage each one.
- List the risk detections in the period and confirm the policy response fired.
- Confirm compromised accounts were remediated, either automatically by CA06 or manually, and dismiss false positives with a recorded reason.
- Record the review outcome and retain the exported reports as evidence.

```powershell
# Draft. Lists currently risky users and recent risk detections for the weekly review.
# Sanitise user principal names and ip addresses before committing any export.

Get-MgRiskyUser -Filter "riskState eq 'atRisk'" |
    Select-Object UserPrincipalName, RiskLevel, RiskState, RiskLastUpdatedDateTime |
    Format-Table

Get-MgRiskDetection -Top 50 |
    Select-Object DetectedDateTime, RiskEventType, RiskLevel, RiskState, UserPrincipalName |
    Sort-Object DetectedDateTime -Descending |
    Format-Table
```

A confirmed-compromised user can be remediated by confirming compromise, which forces the user-risk response, or dismissed where investigation shows a false positive.

```powershell
# Draft. Confirms compromise on a user to force remediation, or dismisses a false positive.
# Use the object id gathered from the review. Record the decision and reason.

# Confirm compromise (forces secure password change under CA06):
# Confirm-MgRiskyUserCompromised -UserIds @("<USER-OBJECT-ID>")

# Dismiss a false positive with a recorded justification in the review log:
# Invoke-MgDismissRiskyUser -UserIds @("<USER-OBJECT-ID>")
```

## 7. Validation and evidence

Evidence gathered here feeds control-test record CTR-IAM-008 in Identity_Control_Test_Records.md. Evidence is sanitised before it is committed, with real tenant IDs, object IDs, user principal names beyond the test personas, and IP addresses removed.

Test cases to run and record:

- A simulated risky sign-in, for example from a Tor browser or an anonymous VPN, raises a sign-in-risk detection and triggers the CA07 MFA requirement in report-only, then when enforced.
- A test account flagged at high user risk is required by CA06 to reset its password before access continues.
- A break-glass account is unaffected by CA06 and CA07, evidencing the R-29 exclusion.
- The registration-details report shows the test personas have a strong method registered.

Evidence to export and store under the evidence folder or in the control-test record:

- The CA06 and CA07 policy definitions exported as JSON with Get-MgIdentityConditionalAccessPolicy.
- The risky-users and risk-detections reports for the observation window, sanitised.
- A screenshot of the report-only impact for CA06 and CA07 in the sign-in logs.

As built, this evidence is committed as [risk-policies-asbuilt-SANITISED.json](../../evidence/risk-policies-asbuilt-SANITISED.json) and [risk-detections-SANITISED.json](../../evidence/risk-detections-SANITISED.json), with the screenshots under images/: [Login_using_credentials_in_Tor_browser.png](../../images/Login_using_credentials_in_Tor_browser.png), [Ca07_Applied_evidence_for_tor_sign-in.png](../../images/Ca07_Applied_evidence_for_tor_sign-in.png), [Set_user_high_risk_for_CA06_test.png](../../images/Set_user_high_risk_for_CA06_test.png), [CA06_reportonly_user_action_required_office1.png](../../images/CA06_reportonly_user_action_required_office1.png), [CA06_session_control_signin_frequency.png](../../images/CA06_session_control_signin_frequency.png), [CA06_Evidence.png](../../images/CA06_Evidence.png), [CA07_Evidence.png](../../images/CA07_Evidence.png) and [breakglass_account_exclude_evidence.png](../../images/breakglass_account_exclude_evidence.png). [CTR-IAM-008](control-tests/Identity_Control_Test_Records.md) links each of these against its test step.

```powershell
# Draft. Exports the risk-based policies as JSON for the control-test evidence.
# Sanitise object ids and personal data before committing.

Get-MgIdentityConditionalAccessPolicy -All |
    Where-Object { $_.DisplayName -like "CA06*" -or $_.DisplayName -like "CA07*" } |
    ConvertTo-Json -Depth 10 |
    Out-File ".\risk-policies-asbuilt.json"
```

## 8. Rollback

If a risk policy causes an unintended block, the operator sets its state back to report-only or disabled with Update-MgIdentityConditionalAccessPolicy, and uses a break-glass account if locked out. Because both policies are created in report-only, no enforcement happens until the operator deliberately switches a policy to enabled after the observation window.

## 9. Cost and environment safety

This runbook changes identity configuration only and does not create chargeable Azure resources, so it does not affect the Azure credit window. SRV01 and CLIENT01 are not required and should remain deallocated while it is run, consistent with the cost rule in the project context.

## 10. Handoff

The policy exports and the risk-report evidence from section 7 complete the input to CTR-IAM-008. With BLD-IAM-001, BLD-IAM-002 and this runbook in place, the identity hardening build is complete and the identity control-test records can be executed and recorded. The detection build consumes the Identity Protection and sign-in signals as a Sentinel data source.
