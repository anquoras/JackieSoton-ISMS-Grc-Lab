# Entra ID Identity Hardening Build Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live tenant.

## Document control

| Field | Value |
| --- | --- |
| Document title | Entra ID Identity Hardening Build Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-IAM-001 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-11-28 |
| Next review | 2027-11-28 (annual) or on significant change |
| Related documents | Risk_Treatment_Plan.md (GOV-RTP-001 §3.1), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Asset_Register.md (GOV-AR-001), Company_Profile.md (GOV-CP-001), Identity control-test records (CTR-IAM-xxx) |

## 1. Purpose and scope

This runbook implements the first stage of Entra ID identity hardening for JackieSoton Logistics Ltd. It delivers the identity portion of the Layer B build: a controlled set of test users and groups, multi-factor authentication enforced through Conditional Access, and a baseline Conditional Access policy set covering all users, legacy authentication, privileged roles, device state and sign-in location.

The runbook implements the treatments selected in the risk treatment plan (GOV-RTP-001 §3.1). It treats the following risks from the risk register (GOV-RR-001):

- R-01, credential phishing of hybrid staff or drivers leading to account takeover.
- R-02, spoofing of a privileged administrator account through token theft or weak MFA.
- R-20, token theft or illicit application consent granting persistent delegated access.
- R-21, legacy or basic authentication protocols bypassing MFA and Conditional Access.
- R-29, misconfiguration of Conditional Access leaving an access gap or an unintended lockout.

Privileged Identity Management, Identity Protection sign-in and user risk policies, and the formal identity control-test records are built in subsequent runbooks (BLD-IAM-002 and BLD-IAM-003) and are out of scope here. This runbook prepares for them by creating the admin persona and the role-targeted Conditional Access policy that PIM activation will later refine.

The commands are drafted as Microsoft Graph PowerShell. They are to be reviewed and run by the environment owner against the owned tenant only. No command is to be run until the break-glass accounts in section 5 exist and have been tested, and all Conditional Access policies are created in report-only mode first as described in section 9.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| MFA required for all users | R-01, R-20 | A.5.17, A.8.5 | CA01 plus authentication methods policy |
| Legacy authentication blocked | R-21 | A.5.17, A.8.5, A.8.20 | CA02 |
| Stronger authentication for privileged roles | R-02, R-20 | A.5.15, A.5.17, A.8.2 | CA03 |
| Access restricted by sign-in location | R-01 | A.5.15, A.8.5 | CA04 plus named locations |
| Access restricted by device state | R-01, R-20 | A.5.15, A.8.1, A.8.5 | CA05 (finalised after Intune enrolment) |
| Safe Conditional Access change and rollout | R-29 | A.5.15, A.8.9 | Report-only staging, break-glass exclusion, What If validation |
| Role-based group structure for least privilege | R-01, R-02 | A.5.15, A.5.16, A.5.18 | Security groups in section 4 |

Annex A references are consistent with GOV-RTP-001 §3.1 and feed the Statement of Applicability.

## 3. Prerequisites

The following must be in place before any command in this runbook is run.

- Microsoft 365 E5 with Microsoft Entra ID P2 is licensed and active, which is already the case for this tenant (GOV-CP-001 §7). Conditional Access and authentication strength require Entra ID P1 or P2.
- The Microsoft Graph PowerShell SDK is installed on the operator workstation. Install with `Install-Module Microsoft.Graph -Scope CurrentUser` if not already present.
- The operator signs in with an account holding at least the Conditional Access Administrator and User Administrator roles, or Global Administrator for the full runbook. Role activation through PIM is preferred once PIM is configured.
- A record is kept of every object created, so that the test users and groups can be cleanly removed or retained at the end of the lab.

Connect to Microsoft Graph with the least privilege scopes needed for this runbook.

```powershell
# Draft. Review before running. Owner to run against the owned tenant only.
Connect-MgGraph -Scopes @(
    "User.ReadWrite.All",
    "Group.ReadWrite.All",
    "Policy.ReadWrite.ConditionalAccess",
    "Policy.Read.All",
    "Policy.ReadWrite.AuthenticationMethod",
    "RoleManagement.Read.Directory"
)

# Confirm the connected context and tenant before making changes.
Get-MgContext | Format-List Account, TenantId, Scopes
```

Record the tenant initial domain in a variable so later commands do not hard-code it. The initial domain for this tenant is the onmicrosoft.com domain from GOV-CP-001.

```powershell
# Draft. Captures the verified initial domain for user principal names.
$initialDomain = (Get-MgOrganization).VerifiedDomains |
    Where-Object { $_.IsInitial -eq $true } |
    Select-Object -ExpandProperty Name
$initialDomain
```

### 3.1 Resuming in a later session

PowerShell session variables (for example `$groups`, `$users`, `$breakGlass`, `$breakGlassGroupId`) exist only in the window that created them and are lost when the session closes. The directory objects themselves persist. When this runbook is resumed in a new session, reconnect to Graph and rebuild the id lookups by filter before continuing, rather than recreating anything.

```powershell
# Draft. Rebuilds the id lookups by filter when resuming in a new session.
$groupNames = @(
    "grp-sec-BreakGlass","grp-role-Office","grp-role-Drivers",
    "grp-role-Warehouse","grp-role-Finance","grp-role-Admins"
)
$groups = @{}
foreach ($name in $groupNames) {
    $g = Get-MgGroup -Filter "displayName eq '$name'" | Select-Object -First 1
    if ($g) { $groups[$name] = $g.Id } else { Write-Warning "Group not found: $name" }
}
$breakGlassGroupId = $groups["grp-sec-BreakGlass"]
```

If the session also disables security defaults or assigns the break-glass role, add `Policy.ReadWrite.SecurityDefaults`, `RoleManagement.ReadWrite.Directory` and `RoleAssignmentSchedule.ReadWrite.Directory` to the Connect-MgGraph scopes above.

## 4. Test users and groups design

The lab uses a small set of persona accounts that represent the real workforce in GOV-CP-001 §4 and §8, so that Conditional Access can be targeted and tested realistically without touching production-style identities. Naming is consistent and self-describing so the objects are easy to find and remove.

Personas and their purpose:

- One hybrid office worker, representing the transport planning, customs, finance, HR and sales staff who connect from home and from the Southampton office.
- One mobile driver, representing the HGV drivers who work off-site on mobile devices and handheld scanners.
- One warehouse operative, representing staff who use shared on-site workstations at the warehouse and depots.
- One finance user, representing the finance function that is the target of business email compromise and payment fraud.
- One privileged administrator, representing the single internal IT and security function, which is later brought under Privileged Identity Management.
- Two break-glass emergency access accounts, created separately in section 5 because they are configured and excluded differently.

Security groups, used to target Conditional Access and to express least privilege:

- A group that holds the break-glass accounts and is excluded from every Conditional Access policy.
- Role groups for office, driver, warehouse, finance and administrator personas, so that device and location conditions can be tuned per working pattern.

### 4.1 Create the security groups

```powershell
# Draft. Creates the security groups used to target Conditional Access.
# mailEnabled is false and securityEnabled is true for pure security groups.

$groupDefs = @(
    @{ Name = "grp-sec-BreakGlass";      Desc = "Emergency access accounts, excluded from all Conditional Access"; Nick = "grp-sec-breakglass" },
    @{ Name = "grp-role-Office";          Desc = "Hybrid office staff persona";                                      Nick = "grp-role-office" },
    @{ Name = "grp-role-Drivers";         Desc = "Mobile driver persona";                                            Nick = "grp-role-drivers" },
    @{ Name = "grp-role-Warehouse";       Desc = "Warehouse and depot shared-workstation persona";                   Nick = "grp-role-warehouse" },
    @{ Name = "grp-role-Finance";         Desc = "Finance function persona";                                         Nick = "grp-role-finance" },
    @{ Name = "grp-role-Admins";          Desc = "Privileged administrator persona";                                 Nick = "grp-role-admins" }
)

$groups = @{}
foreach ($g in $groupDefs) {
    $created = New-MgGroup -DisplayName $g.Name `
        -Description $g.Desc `
        -MailEnabled:$false `
        -MailNickname $g.Nick `
        -SecurityEnabled:$true
    $groups[$g.Name] = $created.Id
    Write-Host "Created $($g.Name) with id $($created.Id)"
}
```

### 4.2 Create the persona test users

Passwords are set to a placeholder at creation and forced to change at first sign-on. The operator supplies a strong password at run time and does not commit it to the repository. No real password appears in this document.

```powershell
# Draft. Creates the five persona test users (break-glass accounts are created in section 5).
# Replace the placeholder password at run time with a strong value. Do not commit real passwords.

$initialPassword = "<SET-A-STRONG-PASSWORD-AT-RUNTIME>"

$userDefs = @(
    @{ Display = "Test Office User";    Upn = "tu.office1";    Group = "grp-role-Office" },
    @{ Display = "Test Driver User";    Upn = "tu.driver1";    Group = "grp-role-Drivers" },
    @{ Display = "Test Warehouse User"; Upn = "tu.warehouse1"; Group = "grp-role-Warehouse" },
    @{ Display = "Test Finance User";   Upn = "tu.finance1";   Group = "grp-role-Finance" },
    @{ Display = "Test Admin User";     Upn = "tu.admin1";     Group = "grp-role-Admins" }
)

$users = @{}
foreach ($u in $userDefs) {
    $passwordProfile = @{
        Password                             = $initialPassword
        ForceChangePasswordNextSignIn        = $true
    }
    $created = New-MgUser -DisplayName $u.Display `
        -UserPrincipalName "$($u.Upn)@$initialDomain" `
        -MailNickname $u.Upn `
        -AccountEnabled:$true `
        -PasswordProfile $passwordProfile `
        -UsageLocation "GB"
    $users[$u.Upn] = $created.Id

    New-MgGroupMember -GroupId $groups[$u.Group] -DirectoryObjectId $created.Id
    Write-Host "Created $($u.Upn) in $($u.Group)"
}
```

UsageLocation is set to GB because the company operates in the United Kingdom (GOV-CP-001 §2), and a usage location is required before licences or certain policies apply.

## 5. Break-glass emergency access accounts

Two break-glass accounts are created before any Conditional Access policy is enabled. They exist to prevent a lockout caused by a Conditional Access misconfiguration or a federated sign-in outage, which is risk R-29. They are cloud-only, highly privileged, excluded from all Conditional Access policies, and monitored. Microsoft guidance is to hold at least two such accounts and to exclude them from all policies so that a single policy or MFA provider failure cannot lock every administrator out.

The accounts are given long, unique, randomly generated passwords that are stored offline in the organisation's secret store, split so that no single person holds a full credential, and are never committed to the repository.

```powershell
# Draft. Creates two break-glass accounts and adds them to grp-sec-BreakGlass.
# Each password must be long, unique and stored offline. Do not commit real passwords.

$breakGlassDefs = @(
    @{ Display = "Emergency Access 01"; Upn = "bg.admin01" },
    @{ Display = "Emergency Access 02"; Upn = "bg.admin02" }
)

foreach ($b in $breakGlassDefs) {
    $pwd = "<SET-A-UNIQUE-LONG-PASSWORD-AT-RUNTIME>"
    $passwordProfile = @{
        Password                      = $pwd
        ForceChangePasswordNextSignIn = $false
    }
    $bg = New-MgUser -DisplayName $b.Display `
        -UserPrincipalName "$($b.Upn)@$initialDomain" `
        -MailNickname $b.Upn `
        -AccountEnabled:$true `
        -PasswordProfile $passwordProfile `
        -UsageLocation "GB"
    New-MgGroupMember -GroupId $groups["grp-sec-BreakGlass"] -DirectoryObjectId $bg.Id
    Write-Host "Created break-glass $($b.Upn)"
}
```

The break-glass accounts are assigned the Global Administrator role for emergency use. The assignment is permanent and active (no activation step, no expiry) so the account is always usable, and the accounts are left out of PIM so a PIM outage cannot block them. Assign the role in the Entra admin centre (Roles and administrators, Global Administrator, Add assignments, Active and Permanently assigned) or with the command below once the object IDs are known. The account usage is covered by a dedicated Sentinel alert in the detection build.

```powershell
# Draft. Assigns a permanent active Global Administrator role to each break-glass account.
# noExpiration plus an active assignment means the account needs no activation and never expires.

$globalAdminRoleDefId = "62e90394-69f5-4237-9190-012177145e10"

foreach ($bgId in $breakGlass.Values) {
    $params = @{
        action           = "adminAssign"
        justification    = "Break-glass emergency access, permanent active per R-29 safeguard"
        roleDefinitionId = $globalAdminRoleDefId
        directoryScopeId = "/"
        principalId      = $bgId
        scheduleInfo     = @{
            startDateTime = (Get-Date).ToUniversalTime().ToString("o")
            expiration    = @{ type = "noExpiration" }
        }
    }
    New-MgRoleManagementDirectoryRoleAssignmentScheduleRequest -BodyParameter $params
}
```

After assignment, confirm each break-glass account can sign in and reach the Entra admin centre in an InPrivate window before any Conditional Access policy is created.

Controls applied to these accounts:

- They are excluded from every Conditional Access policy through membership of grp-sec-BreakGlass.
- Their sign-in generates a high-priority alert, configured in the detection layer, so that any use is reviewed.
- Their credentials are stored offline and tested on a schedule so that they are known to work before they are needed.

## 6. Multi-factor authentication enforcement approach

MFA is enforced through Conditional Access (policy CA01 in section 7), not through per-user legacy MFA and not through security defaults. Conditional Access is the supported and auditable method on Entra ID P2, it produces exportable policy evidence, and it allows the break-glass exclusion that per-user MFA and security defaults do not. If security defaults are currently enabled on the tenant, they are disabled before the Conditional Access policies are enforced, because security defaults and an enabled Conditional Access policy cannot both be active. Report-only policies do evaluate alongside security defaults, so the preferred sequence is to keep security defaults enabled while the policies are observed in report-only, then disable it immediately before enabling the first policy, which avoids any window with no MFA. Disable it in the Entra admin centre (Entra ID, Properties, Manage security defaults) or with Update-MgPolicyIdentitySecurityDefaultEnforcementPolicy; if the Graph update does not take effect, use the portal.

The authentication methods policy is configured so that strong methods are available and weak methods are retired. Microsoft Authenticator push and passkey or Windows Hello are enabled as the primary methods. SMS and voice are treated as fallback only and are planned for removal once registration is complete, because they are phishable and do not meet the phishing-resistant standard sought for privileged access (R-02, R-20).

```powershell
# Draft. Reads the current authentication methods policy so the operator can confirm
# which methods are enabled before changing them. Changes to individual method
# configurations are made per method with Update-MgPolicyAuthenticationMethodPolicyAuthenticationMethodConfiguration.

Get-MgPolicyAuthenticationMethodPolicy |
    Select-Object -ExpandProperty AuthenticationMethodConfigurations |
    Select-Object Id, State
```

A registration campaign and a staged communication to the test users prompts them to register Microsoft Authenticator. In production this would be paired with an authentication method registration Conditional Access policy that requires registration from a trusted location or during onboarding, which is noted here for the awareness and onboarding work in Layer C and is not built in this runbook.

For privileged accounts the target is phishing-resistant MFA. Entra provides a built-in authentication strength named Phishing-resistant MFA, which CA03 references so that administrators must use a passkey, Windows Hello for Business or certificate-based authentication rather than a push notification.

```powershell
# Draft. Lists the built-in authentication strengths and captures the id of the
# phishing-resistant strength for use in CA03.

Get-MgPolicyAuthenticationStrengthPolicy |
    Select-Object Id, DisplayName, PolicyType |
    Format-Table

$phishResistantId = (Get-MgPolicyAuthenticationStrengthPolicy |
    Where-Object { $_.DisplayName -eq "Phishing-resistant MFA" }).Id
$phishResistantId
```

## 7. Conditional Access policy set

Five Conditional Access policies are built. Every policy excludes the break-glass group. Every policy is created in report-only mode first (section 9). The policy bodies below use the Microsoft Graph JSON shape expected by `New-MgIdentityConditionalAccessPolicy`.

The policy set and its intent:

- CA01 requires MFA for all users on all cloud apps. It is the core control for R-01 and R-20.
- CA02 blocks legacy and basic authentication for all users, closing the path that bypasses MFA (R-21).
- CA03 requires phishing-resistant authentication for privileged directory roles (R-02, R-20).
- CA04 restricts sign-in to permitted locations and blocks sign-in from locations outside the allowed set (R-01).
- CA05 requires a compliant or hybrid-joined device for access to Microsoft 365, and is finalised once Intune enrolment exists (R-01, R-20).

The common break-glass exclusion is captured once and reused.

```powershell
# Draft. Captures the break-glass group id for reuse as the Conditional Access exclusion.
$breakGlassGroupId = $groups["grp-sec-BreakGlass"]
```

### 7.1 CA01, require MFA for all users

```powershell
# Draft. CA01 requires MFA for all users on all cloud apps, excluding break-glass.
# Created in report-only state first (see section 9).

$ca01 = @{
    displayName = "CA01 - Require MFA for all users"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($breakGlassGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        clientAppTypes = @("all")
    }
    grantControls = @{
        operator        = "OR"
        builtInControls = @("mfa")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca01
```

### 7.2 CA02, block legacy authentication

```powershell
# Draft. CA02 blocks legacy authentication clients for all users, excluding break-glass.

$ca02 = @{
    displayName = "CA02 - Block legacy authentication"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($breakGlassGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        clientAppTypes = @("exchangeActiveSync", "other")
    }
    grantControls = @{
        operator        = "OR"
        builtInControls = @("block")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca02
```

### 7.3 CA03, phishing-resistant MFA for privileged roles

The directory role template IDs for the privileged roles are well-known fixed GUIDs defined by Microsoft and are not tenant secrets. The example below targets Global Administrator; the operator adds the other privileged role template IDs (for example Privileged Role Administrator, Security Administrator, User Administrator, Conditional Access Administrator, Exchange Administrator) to the include list.

```powershell
# Draft. CA03 requires phishing-resistant MFA for privileged directory roles.
# $phishResistantId is captured in section 6.
# Role template ids are fixed Microsoft values, not tenant secrets.

$globalAdminRoleTemplateId = "62e90394-69f5-4237-9190-012177145e10"

$ca03 = @{
    displayName = "CA03 - Phishing-resistant MFA for admin roles"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeRoles  = @($globalAdminRoleTemplateId)
            excludeGroups = @($breakGlassGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        clientAppTypes = @("all")
    }
    grantControls = @{
        operator               = "OR"
        authenticationStrength = @{ id = $phishResistantId }
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca03
```

### 7.4 CA04, restrict sign-in by location

A named location is created first to describe the allowed countries, then CA04 blocks sign-in from anywhere outside that set. Because a blanket location block can lock out legitimate travel, this policy is held in report-only for longer than the others and is reviewed against the sign-in logs before it is enforced.

```powershell
# Draft. Creates an allowed-countries named location, then a policy that blocks
# sign-in from outside it. Review sign-in logs before enforcing (risk R-29).

$allowedCountries = @{
    "@odata.type"                      = "#microsoft.graph.countryNamedLocation"
    displayName                        = "Allowed countries - UK and EEA transit"
    countriesAndRegions                = @("GB", "IE", "FR", "BE", "NL", "DE")
    includeUnknownCountriesAndRegions  = $false
}
$namedLocation = New-MgIdentityConditionalAccessNamedLocation -BodyParameter $allowedCountries
$namedLocationId = $namedLocation.Id

$ca04 = @{
    displayName = "CA04 - Block sign-in from outside allowed locations"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($breakGlassGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        locations = @{
            includeLocations = @("All")
            excludeLocations = @($namedLocationId)
        }
        clientAppTypes = @("all")
    }
    grantControls = @{
        operator        = "OR"
        builtInControls = @("block")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca04
```

The allowed-country list reflects the United Kingdom base plus common European transit origins for a road freight operator (GOV-CP-001 §2 and §3). The operator adjusts the list to the organisation's actual sign-in geography before enforcing.

### 7.5 CA05, require a compliant or hybrid-joined device

This policy requires that access to Microsoft 365 comes from a device that is marked compliant in Intune or hybrid Entra joined. It depends on device enrolment, which is built separately, so it is created in report-only now and enforced only after enrolment and after the sign-in logs confirm that the lab devices satisfy the condition. For mobile drivers who may not be enrolled, an app protection policy requirement is the planned alternative and is noted for the mobile device management work in GOV-RTP-001 §3.4 (R-13).

> As-built note (2026-12-10). When CA05 was enforced, its target was narrowed from All cloud apps (the draft body below) to Office 365, and the State was set to enabled. The narrowing keeps the Azure Resource Manager management plane (the Azure portal, a separate Azure Management cloud app) out of scope. Note that the Office 365 cloud app group is broad: it also covers Microsoft Graph and the Microsoft 365 admin surfaces (the Entra admin center and the Defender portal), so enforcing CA05 initially blocked those admin portals and Graph tooling from a non-compliant management host with AADSTS53000. To keep the single operator able to administer from a non-compliant host, the administrator account was added to the CA05 user exclusions alongside grp-sec-BreakGlass; regular users remain in scope, so a non-compliant end-user device is still blocked from Microsoft 365. The enforcement test (a compliant CLIENT01 granted and a non-compliant SRV01 blocked for the standard persona tu.office1) is recorded in CTR-IAM-005. To reproduce the as-built policy, set includeApplications to the Office 365 application group ("Office365") instead of "All", add the administrator to excludeUsers, and set state to "enabled". An alternative that keeps the administrator in scope is to target the specific apps Office 365 Exchange Online and Office 365 SharePoint Online rather than the whole Office 365 group, which excludes Microsoft Graph and the admin portals.

```powershell
# Draft. CA05 requires a compliant or hybrid-joined device for M365 access.
# Finalise after Intune enrolment. Keep report-only until devices comply.

$ca05 = @{
    displayName = "CA05 - Require compliant or hybrid-joined device"
    state       = "enabledForReportingButNotEnforced"
    conditions  = @{
        users = @{
            includeUsers  = @("All")
            excludeGroups = @($breakGlassGroupId)
        }
        applications = @{
            includeApplications = @("All")
        }
        clientAppTypes = @("all")
    }
    grantControls = @{
        operator        = "OR"
        builtInControls = @("compliantDevice", "domainJoinedDevice")
    }
}

New-MgIdentityConditionalAccessPolicy -BodyParameter $ca05
```

## 8. Policy summary

| Policy | Target | Condition | Control | Initial state | Treats |
| --- | --- | --- | --- | --- | --- |
| CA01 | All users, break-glass excluded | All cloud apps, all clients | Require MFA | Report-only | R-01, R-20 |
| CA02 | All users, break-glass excluded | Legacy client app types | Block | Report-only | R-21 |
| CA03 | Privileged roles, break-glass excluded | All cloud apps | Require phishing-resistant MFA | Report-only | R-02, R-20 |
| CA04 | All users, break-glass excluded | Sign-in outside allowed countries | Block | Report-only, extended review | R-01 |
| CA05 | All users, break-glass excluded | Office 365 (as-built; draft was All cloud apps) | Require compliant or hybrid-joined device | Enabled 2026-12-10 (was report-only until Intune enrolment) | R-01, R-20 |

## 9. Deployment sequence and safe rollout

The sequence is designed so that a misconfiguration cannot lock out administrators, which directly treats R-29.

- Create and test the two break-glass accounts first, and confirm each can sign in and reach the Entra admin centre.
- Create all five Conditional Access policies in the report-only state shown above. Report-only evaluates the policy against real sign-ins and records the result without enforcing it.
- Leave the policies in report-only for a defined observation window, and review the report-only results in the sign-in logs to confirm the expected outcomes and to find any user or app that would be unexpectedly blocked.
- Validate each policy with the What If tool in the Entra admin centre, using each persona account and representative conditions, before enforcing.
- Enforce the policies one at a time by switching the state to enabled, starting with CA01 and CA02, then CA03, then CA05 once devices are enrolled, and finally CA04 after the location review.
- After each enforcement, confirm that a break-glass account still signs in and that the persona accounts behave as designed.

```powershell
# Draft. Switches a single policy from report-only to enabled once validated.
# Run per policy, not in bulk, and re-test break-glass access after each change.

$policyId = "<CONDITIONAL-ACCESS-POLICY-ID>"
Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId `
    -State "enabled"
```

## 10. Validation and evidence

Evidence gathered here is the input to the identity control-test records (CTR-IAM-xxx). Evidence is sanitised before it is committed, with real tenant IDs, object IDs, user principal names beyond the test personas, and IP addresses removed, consistent with the publishing hygiene rule.

Test cases to run and record:

- A standard persona user signing in is prompted for MFA, which evidences CA01.
- A legacy authentication client, for example an IMAP or basic-auth test, is blocked, which evidences CA02.
- The admin persona is required to use a phishing-resistant method and cannot complete sign-in with a push only, which evidences CA03.
- A sign-in simulated from outside the allowed countries is blocked while a UK sign-in succeeds, which evidences CA04.
- A non-compliant device is blocked from Microsoft 365 after enrolment exists, which evidences CA05.
- A break-glass account signs in successfully while every policy is enforced, which evidences the R-29 safeguard.

Evidence to export and store under evidence or in the control-test records:

- The Conditional Access policy definitions, exported as JSON with `Get-MgIdentityConditionalAccessPolicy` for a durable record of the configuration as built.
- Screenshots of the report-only results and of the What If evaluations for each persona.
- Sign-in log entries showing the policy applied and the result, sanitised.

As built, this evidence is committed as [ca-policies-asbuilt-SANITISED.json](../../evidence/ca-policies-asbuilt-SANITISED.json) and [security-defaults-state.json](../../evidence/security-defaults-state.json), with the per-control screenshots ([CA02_imap_logindisabled.png](../../images/CA02_imap_logindisabled.png), [CA05_enforce_pass_CLIENT01.png](../../images/CA05_enforce_pass_CLIENT01.png), [CA05_enforce_block_noncompliant.png](../../images/CA05_enforce_block_noncompliant.png), [breakglass_account_exclude_evidence.png](../../images/breakglass_account_exclude_evidence.png)) under images/. Each control-test record in [Identity_Control_Test_Records.md](control-tests/Identity_Control_Test_Records.md) (CTR-IAM-001 to 006) links its own specific evidence files.

```powershell
# Draft. Exports the Conditional Access policies as JSON for the control-test evidence.
# Sanitise object ids and any personal data before committing.

Get-MgIdentityConditionalAccessPolicy -All |
    ConvertTo-Json -Depth 10 |
    Out-File ".\ca-policies-asbuilt.json"
```

## 11. Rollback and cleanup

If a policy causes an unintended block, the operator sets its state back to report-only or disabled with `Update-MgIdentityConditionalAccessPolicy`, and uses a break-glass account if locked out. At the end of the lab the test users and groups are removed, or retained deliberately for later layers, using the recorded object IDs.

```powershell
# Draft. Disables a policy that is causing an unintended block.
Update-MgIdentityConditionalAccessPolicy -ConditionalAccessPolicyId $policyId -State "disabled"

# Draft. Removes a test user or group by captured id when cleaning up the lab.
# Remove-MgUser  -UserId  $users["tu.office1"]
# Remove-MgGroup -GroupId $groups["grp-role-Office"]
```

## 12. Cost and environment safety

This runbook changes identity configuration only and does not create chargeable Azure resources, so it does not affect the Azure credit window. The virtual machines SRV01 and CLIENT01 are not required for this runbook and should remain deallocated while it is run, consistent with the cost rule in the project context.

## 13. Handoff to the privileged access build

The privileged access build (BLD-IAM-002 and BLD-IAM-003) builds Privileged Identity Management for just-in-time administration on the admin persona and the grp-role-Admins group, turns on Identity Protection sign-in and user risk policies, and writes the formal identity control-test records (CTR-IAM-xxx) that consume the evidence listed in section 10. CA03 and the admin persona created here are the starting point for the PIM configuration.
