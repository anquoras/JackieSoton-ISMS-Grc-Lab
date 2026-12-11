# Privileged Identity Management Just-in-Time Admin Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live tenant.

## Document control

| Field | Value |
| --- | --- |
| Document title | Privileged Identity Management Just-in-Time Admin Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-IAM-002 |
| Version | 1.0 |
| Status | Draft |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-01 |
| Next review | 2027-12-01 (annual) or on significant change |
| Related documents | Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), Identity_Protection_Runbook.md (BLD-IAM-003), Identity_Control_Test_Records.md (CTR-IAM-001 to CTR-IAM-008), Risk_Treatment_Plan.md (GOV-RTP-001 §3.1), Risk_Register.md (GOV-RR-001), Asset_Register.md (GOV-AR-001), Company_Profile.md (GOV-CP-001) |

## 1. Purpose and scope

This runbook implements just-in-time privileged access for JackieSoton Logistics Ltd using Microsoft Entra Privileged Identity Management (PIM). It removes standing administrative access from the single internal IT and security function and replaces it with time-bound, approved, audited role activation. It builds directly on the identity foundation created in BLD-IAM-001, using the admin persona (tu.admin1) and the grp-role-Admins group already in the tenant.

The runbook implements the treatments selected in the risk treatment plan (GOV-RTP-001 §3.1). It treats the following risks from the risk register (GOV-RR-001):

- R-02, spoofing or compromise of a privileged administrator account, by removing persistent admin rights so a compromised credential rarely holds live privilege.
- R-20, token theft or illicit consent granting persistent delegated access, by shortening the window in which an administrator token carries privileged scope.
- R-29, Conditional Access or privileged-access misconfiguration causing an unintended lockout, by keeping the break-glass accounts outside PIM with permanent active roles.

Identity Protection risk policies and the formal identity control-test records are covered in BLD-IAM-003 and Identity_Control_Test_Records.md respectively. Device-based controls remain with the Intune build.

The commands are drafted as Microsoft Graph PowerShell. They are to be reviewed and run by the environment owner against the owned tenant only. No eligible assignment is to be made until the break-glass accounts hold a permanent active Global Administrator role and have been sign-in tested, as set out in section 4.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Removal of standing privileged access | R-02, R-20 | A.5.15, A.5.18, A.8.2 | Eligible-only role assignments (section 5) |
| Just-in-time activation with MFA and justification | R-02, R-20 | A.5.15, A.5.17, A.8.2 | Role-management policy rules (section 6) |
| Approval workflow for the highest-tier role | R-02 | A.5.15, A.5.18 | Approval rule on Global Administrator activation (section 6) |
| Least-privilege role model for the admin persona | R-02, R-20 | A.5.15, A.5.16, A.5.18 | Scoped eligible roles (section 5.2) |
| Break-glass availability preserved under PIM | R-29 | A.5.15, A.8.9 | Permanent active role, PIM-excluded (section 4) |
| Privileged access review and audit | R-02 | A.5.15, A.5.18, A.8.15, A.8.16 | Access reviews and the PIM audit log (section 7) |

Annex A references are consistent with GOV-RTP-001 §3.1 and feed the Statement of Applicability.

## 3. Prerequisites

The following must be in place before any command in this runbook is run.

- Microsoft Entra ID P2 is licensed and active, which is already the case for this tenant (GOV-CP-001 §7). PIM for Entra roles requires Entra ID P2.
- BLD-IAM-001 is complete, so tu.admin1, grp-role-Admins, grp-sec-BreakGlass, bg.admin01 and bg.admin02 exist.
- The operator signs in with an account holding Privileged Role Administrator or Global Administrator, because changing role-management policy and creating eligible assignments requires it.
- The Microsoft.Graph.Identity.Governance module is available, which the main Microsoft.Graph meta-module already provides.

Connect to Microsoft Graph with the least-privilege scopes needed for PIM.

```powershell
# Draft. Review before running. Owner to run against the owned tenant only.
Connect-MgGraph -Scopes @(
    "RoleManagement.ReadWrite.Directory",
    "RoleManagementPolicy.ReadWrite.Directory",
    "RoleAssignmentSchedule.ReadWrite.Directory",
    "RoleEligibilitySchedule.ReadWrite.Directory",
    "Directory.Read.All"
)

# Confirm the connected context and tenant before making changes.
Get-MgContext | Format-List Account, TenantId, Scopes
```

Re-query the object IDs created in BLD-IAM-001, because the live session variables from that run are not persisted.

```powershell
# Draft. Re-captures the object ids needed in this runbook by filter, since the
# BLD-IAM-001 session variables are gone when that session closed.

$adminUser   = Get-MgUser  -Filter "startsWith(userPrincipalName,'tu.admin1@')"      | Select-Object -First 1
$adminGroup  = Get-MgGroup -Filter "displayName eq 'grp-role-Admins'"                | Select-Object -First 1
$bgGroup     = Get-MgGroup -Filter "displayName eq 'grp-sec-BreakGlass'"             | Select-Object -First 1
$bg01        = Get-MgUser  -Filter "startsWith(userPrincipalName,'bg.admin01@')"     | Select-Object -First 1
$bg02        = Get-MgUser  -Filter "startsWith(userPrincipalName,'bg.admin02@')"     | Select-Object -First 1

$adminUser.Id; $adminGroup.Id; $bgGroup.Id; $bg01.Id; $bg02.Id
```

## 4. Protect the break-glass accounts first

PIM is configured only after the break-glass accounts are safe. The two emergency accounts are the control for R-29, so they must hold privilege that PIM can never time out or block. Microsoft guidance is to assign break-glass accounts a permanent active Global Administrator role and to leave them out of PIM eligibility, so that a PIM outage, an approval backlog or an activation failure cannot lock out every administrator.

Assign a permanent active Global Administrator role to each break-glass account. The role definition ID for Global Administrator is the fixed Microsoft template ID, not a tenant secret.

```powershell
# Draft. Assigns a permanent active Global Administrator role to each break-glass account.
# Permanent active means no start or end time and no activation step, so the account is
# always usable in an emergency. Review before running.

$globalAdminRoleDefId = "62e90394-69f5-4237-9190-012177145e10"

foreach ($bg in @($bg01, $bg02)) {
    $params = @{
        action           = "adminAssign"
        justification    = "Break-glass emergency access, permanent active per R-29 safeguard"
        roleDefinitionId = $globalAdminRoleDefId
        directoryScopeId = "/"
        principalId      = $bg.Id
        scheduleInfo     = @{
            startDateTime = (Get-Date).ToUniversalTime().ToString("o")
            expiration    = @{ type = "noExpiration" }
        }
    }
    New-MgRoleManagementDirectoryRoleAssignmentScheduleRequest -BodyParameter $params
    Write-Host "Assigned permanent active Global Administrator to $($bg.UserPrincipalName)"
}
```

Confirm each break-glass account can sign in and reach the Entra admin centre in an InPrivate window before any eligible assignment or policy change is made. The break-glass accounts are never made eligible in PIM; they keep the permanent active role set above.

## 5. Eligible assignments for the admin persona

### 5.1 Principle

The admin persona and the grp-role-Admins group hold no standing role. Privilege is assigned as eligible only, then activated just-in-time when needed. This removes persistent admin rights from day-to-day identities, so a compromised persona credential rarely carries live privilege (R-02, R-20).

### 5.2 Least-privilege role set

The admin persona is made eligible for a scoped set of administrator roles rather than Global Administrator, modelling least privilege for the single IT and security function. Global Administrator remains held only by the break-glass accounts as a permanent active role and by the owner's own tenant administrator outside this lab. The role template IDs below are fixed Microsoft values, not tenant secrets.

| Role | Role definition ID | Purpose for JackieSoton |
| --- | --- | --- |
| User Administrator | fe930be7-5e62-47db-91af-98c3a49a38b1 | Day-to-day account and password administration |
| Conditional Access Administrator | b1be1c3e-b65d-4f19-8427-f6fa0d97feb9 | Maintain the Conditional Access policy set from BLD-IAM-001 |
| Security Administrator | 194ae4cb-b126-40b2-bd5b-6091b380977d | Manage Defender and Identity Protection settings |

```powershell
# Draft. Makes the admin persona eligible for a least-privilege role set.
# Eligible means the role must be activated through PIM before it can be used.
# Review before running.

$eligibleRoleDefIds = @(
    "fe930be7-5e62-47db-91af-98c3a49a38b1",  # User Administrator
    "b1be1c3e-b65d-4f19-8427-f6fa0d97feb9",  # Conditional Access Administrator
    "194ae4cb-b126-40b2-bd5b-6091b380977d"   # Security Administrator
)

foreach ($roleDefId in $eligibleRoleDefIds) {
    $params = @{
        action           = "adminAssign"
        justification    = "Least-privilege eligible admin role for the IT and security function"
        roleDefinitionId = $roleDefId
        directoryScopeId = "/"
        principalId      = $adminUser.Id
        scheduleInfo     = @{
            startDateTime = (Get-Date).ToUniversalTime().ToString("o")
            expiration    = @{
                type     = "afterDuration"
                duration = "P180D"
            }
        }
    }
    New-MgRoleManagementDirectoryRoleEligibilityScheduleRequest -BodyParameter $params
    Write-Host "Made tu.admin1 eligible for role $roleDefId"
}
```

The eligibility is time-boxed to 180 days so that it is reviewed and renewed rather than left indefinitely, which supports the access-review requirement in section 7. The persona is assigned the roles directly rather than through the group in this lab, because role-assignable group management adds a layer that is not needed for a single persona; group-based PIM is noted as the production pattern.

## 6. Role-activation settings

The role-management policy for each role controls how activation behaves: how long an activation lasts, whether MFA and justification are required, whether approval is needed, and who is notified. These settings are tightened from the Entra defaults to meet the ISMS requirements for privileged access. The settings below are applied to each role brought into scope.

First, find the policy that governs a role at the directory scope.

```powershell
# Draft. Finds the role-management policy assigned to a given role at tenant scope,
# then lists its rules so the operator can confirm the rule ids before changing them.

$roleDefId = "194ae4cb-b126-40b2-bd5b-6091b380977d"  # example: Security Administrator

$policyAssignment = Get-MgPolicyRoleManagementPolicyAssignment `
    -Filter "scopeId eq '/' and scopeType eq 'Directory' and roleDefinitionId eq '$roleDefId'"

$policyId = $policyAssignment.PolicyId

Get-MgPolicyRoleManagementPolicyRule -UnifiedRoleManagementPolicyId $policyId |
    Select-Object Id |
    Format-Table
```

### 6.1 Target settings

| Setting | Rule | Target value | Reason |
| --- | --- | --- | --- |
| Maximum activation duration | Expiration_EndUser_Assignment | 4 hours (PT4H) | Limits the live-privilege window (R-20) |
| MFA on activation | Enablement_EndUser_Assignment | MultiFactorAuthentication required | Binds activation to a second factor (R-02) |
| Justification on activation | Enablement_EndUser_Assignment | Justification required | Creates an audit reason for each activation |
| Approval on activation | Approval_EndUser_Assignment | Required for Security Administrator and any Global Administrator eligibility | Separation of duties for the highest-tier roles |
| Eligibility expiry | Expiration_Admin_Eligibility | 180 days maximum | Forces periodic review (section 7) |
| Activation notifications | Notification rules | Alert to the ISMS Project Lead on activation | Timely review of privileged use (A.8.16) |

### 6.2 Apply the activation duration and the MFA and justification requirements

```powershell
# Draft. Sets the maximum activation duration to four hours.
# Review before running. Run per role policy.

$expirationRule = @{
    "@odata.type"              = "#microsoft.graph.unifiedRoleManagementPolicyExpirationRule"
    id                         = "Expiration_EndUser_Assignment"
    isExpirationRequired       = $true
    maximumDuration            = "PT4H"
    target                     = @{
        "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyRuleTarget"
        caller        = "EndUser"
        operations    = @("all")
        level         = "Assignment"
    }
}
Update-MgPolicyRoleManagementPolicyRule `
    -UnifiedRoleManagementPolicyId $policyId `
    -UnifiedRoleManagementPolicyRuleId "Expiration_EndUser_Assignment" `
    -BodyParameter $expirationRule
```

```powershell
# Draft. Requires MFA and justification at activation.
# enabledRules lists the controls enforced on the end user at activation time.

$enablementRule = @{
    "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyEnablementRule"
    id            = "Enablement_EndUser_Assignment"
    enabledRules  = @("MultiFactorAuthentication", "Justification")
    target        = @{
        "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyRuleTarget"
        caller        = "EndUser"
        operations    = @("all")
        level         = "Assignment"
    }
}
Update-MgPolicyRoleManagementPolicyRule `
    -UnifiedRoleManagementPolicyId $policyId `
    -UnifiedRoleManagementPolicyRuleId "Enablement_EndUser_Assignment" `
    -BodyParameter $enablementRule
```

### 6.3 Require approval on the highest-tier role

Approval is enabled on activation of the Security Administrator role in this lab, with the ISMS Project Lead as approver, to demonstrate separation of duties. In a multi-person team the approver would be a different individual from the requester, which is the control intent. For a single operator the approval step is documented as a compensating control limitation in the control-test record (CTR-IAM-007).

```powershell
# Draft. Requires approval at activation and sets the approver.
# Replace the approver id with a real object id at run time; do not commit it.

$approverId = "<APPROVER-OBJECT-ID-AT-RUNTIME>"

$approvalRule = @{
    "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyApprovalRule"
    id            = "Approval_EndUser_Assignment"
    setting       = @{
        isApprovalRequired               = $true
        isApprovalRequiredForExtension   = $false
        isRequestorJustificationRequired = $true
        approvalMode                     = "SingleStage"
        approvalStages                   = @(
            @{
                approvalStageTimeOutInDays      = 1
                isApproverJustificationRequired = $true
                escalationTimeInMinutes         = 0
                primaryApprovers                = @(
                    @{
                        "@odata.type" = "#microsoft.graph.singleUser"
                        userId        = $approverId
                    }
                )
            }
        )
    }
    target = @{
        "@odata.type" = "#microsoft.graph.unifiedRoleManagementPolicyRuleTarget"
        caller        = "EndUser"
        operations    = @("all")
        level         = "Assignment"
    }
}
Update-MgPolicyRoleManagementPolicyRule `
    -UnifiedRoleManagementPolicyId $policyId `
    -UnifiedRoleManagementPolicyRuleId "Approval_EndUser_Assignment" `
    -BodyParameter $approvalRule
```

The Entra admin centre at Identity Governance, Privileged Identity Management, Microsoft Entra roles, role settings, provides the same controls in a form and is the recommended place to confirm the result visually after the commands run.

## 7. Activation test, access reviews and audit

### 7.1 Activation test

After the settings are applied, the operator signs in as tu.admin1 and activates one role through the PIM portal or with an activation request, to confirm the end-to-end control works.

```powershell
# Draft. Self-activates an eligible role as the signed-in admin persona.
# principalId is the persona's own object id. Run while signed in as tu.admin1.

$activation = @{
    action           = "selfActivate"
    justification    = "Scheduled administration task, change reference CHG-TEST-001"
    roleDefinitionId = "194ae4cb-b126-40b2-bd5b-6091b380977d"
    directoryScopeId = "/"
    principalId      = $adminUser.Id
    scheduleInfo     = @{
        startDateTime = (Get-Date).ToUniversalTime().ToString("o")
        expiration    = @{ type = "afterDuration"; duration = "PT4H" }
    }
}
New-MgRoleManagementDirectoryRoleAssignmentScheduleRequest -BodyParameter $activation
```

The expected result is that activation requires MFA and a justification, lasts no longer than four hours, and raises a notification. This is the evidence for CTR-IAM-007.

### 7.2 Access review

A quarterly access review over the eligible assignments confirms that each eligible administrator still needs the role. Access reviews are configured in the Entra admin centre under Identity Governance, and the review outcome is retained as evidence for the mock internal audit. The 180-day eligibility expiry set in section 5.2 provides a hard backstop if a review is missed.

### 7.3 Audit evidence

PIM records every eligible assignment, activation, approval and setting change. Export the privileged-access evidence for the control-test records, sanitising object IDs and personal data before committing.

As built, this evidence is committed as [pim-eligible-assignments-SANITISED.json](../../evidence/pim-eligible-assignments-SANITISED.json) and [pim-active-assignments-SANITISED.json](../../evidence/pim-active-assignments-SANITISED.json), with the activation screenshots under images/: [Allocate_admin_account_with_3_roles.png](../../images/Allocate_admin_account_with_3_roles.png), [Set-activiation-rules-for-admin-account.png](../../images/Set-activiation-rules-for-admin-account.png), [MFA_require.png](../../images/MFA_require.png), [dashboard_activate_role_for_user_admin.png](../../images/dashboard_activate_role_for_user_admin.png) and [Activated_role_after_completion_requirement.png](../../images/Activated_role_after_completion_requirement.png). [CTR-IAM-007](control-tests/Identity_Control_Test_Records.md) links each of these against its test step.

```powershell
# Draft. Exports the current eligible and active role assignments as JSON evidence.
# Sanitise object ids and any personal data before committing.

Get-MgRoleManagementDirectoryRoleEligibilityScheduleInstance -All |
    ConvertTo-Json -Depth 6 |
    Out-File ".\pim-eligible-assignments.json"

Get-MgRoleManagementDirectoryRoleAssignmentScheduleInstance -All |
    ConvertTo-Json -Depth 6 |
    Out-File ".\pim-active-assignments.json"
```

## 8. Rollback and cleanup

If PIM configuration causes an access problem, the operator uses a break-glass account, which holds a permanent active Global Administrator role outside PIM and is unaffected by any PIM setting. An eligible assignment is removed by submitting an adminRemove request for the same principal and role, and a role-management policy rule is reverted by applying the previous value. At the end of the lab, eligible assignments on the test persona are removed, or retained deliberately for later layers, using the recorded IDs.

```powershell
# Draft. Removes an eligible assignment on cleanup.
$removal = @{
    action           = "adminRemove"
    roleDefinitionId = "194ae4cb-b126-40b2-bd5b-6091b380977d"
    directoryScopeId = "/"
    principalId      = $adminUser.Id
}
New-MgRoleManagementDirectoryRoleEligibilityScheduleRequest -BodyParameter $removal
```

## 9. Cost and environment safety

This runbook changes identity and role configuration only and does not create chargeable Azure resources, so it does not affect the Azure credit window. SRV01 and CLIENT01 are not required for this runbook and should remain deallocated while it is run, consistent with the cost rule in the project context.

## 10. Handoff

The evidence exported in section 7.3 and the activation test in section 7.1 feed control-test record CTR-IAM-007 in Identity_Control_Test_Records.md. Identity Protection risk policies are built next in BLD-IAM-003, after which the identity control-test records are completed from the live evidence.
