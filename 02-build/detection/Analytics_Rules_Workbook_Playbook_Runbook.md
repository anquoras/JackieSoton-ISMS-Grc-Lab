# Sentinel Analytics Rules, Workbook and Automation Playbook Runbook: JackieSoton Logistics Ltd

> Simulated learning artefact on fictional data. JackieSoton Logistics Ltd is a fictional company created for an ISO/IEC 27001-aligned ISMS portfolio. All figures, names and sites are invented. The underlying Microsoft environment is real and owned by the author. All commands, KQL and portal steps in this runbook are drafts for the environment owner to review and run; nothing here is executed by the author of the document against the live environment.

## Document control

| Field | Value |
| --- | --- |
| Document title | Sentinel Analytics Rules, Workbook and Automation Playbook Runbook: JackieSoton Logistics Ltd |
| Reference | BLD-DET-002 |
| Version | 1.0 |
| Status | Draft (for owner execution) |
| Classification | Internal |
| Owner | ISMS Project Lead |
| Date issued | 2026-12-10 |
| Next review | 2027-12-10 (annual) or on significant change |
| Related documents | Defender_Sentinel_Onboarding_Runbook.md (BLD-DET-001), Detection control-test records (control-tests/Detection_Control_Test_Records.md, CTR-DET-001 to CTR-DET-002), Risk_Treatment_Plan.md (GOV-RTP-001 §3), Risk_Register.md (GOV-RR-001), Threat_Model.md (GOV-TM-001), Asset_Register.md (GOV-AR-001), Entra_Identity_Hardening_Runbook.md (BLD-IAM-001), Identity_Protection_Runbook.md (BLD-IAM-003), PIM_Just_In_Time_Admin_Runbook.md (BLD-IAM-002), SRV01_Secure_Configuration_Runbook.md (BLD-CFG-001), CLIENT01_Intune_Hardening_Runbook.md (BLD-CFG-002), Statement of Applicability |

## 1. Purpose and scope

This runbook builds the detection engineering layer on top of the onboarding foundation delivered in BLD-DET-001. It creates six scheduled analytics rules in Microsoft Sentinel, a custom detection workbook, and one automation playbook that enriches and notifies on the incidents those rules raise. It is the second part of the Layer B detection build; the attack simulation that validates these rules end to end follows in the next stage and is recorded in CTR-DET-002.

The scope is the Microsoft Sentinel workspace jackie-sentinel (GOV-AR-001, AST-04) operated from the unified Microsoft Defender portal, drawing on the telemetry connected in BLD-DET-001: the Entra ID sign-in tables (SigninLogs, AADNonInteractiveUserSignInLogs), the Entra ID risk tables (AADUserRiskEvents, AADRiskyUsers), and the three Defender for Endpoint tables (DeviceProcessEvents, DeviceLogonEvents, DeviceNetworkEvents) flowing from SRV01 (AST-08) and CLIENT01 (AST-09).

The runbook implements detection treatments selected in the risk treatment plan (GOV-RTP-001 §3). It operationalises monitoring for the following risks from the risk register (GOV-RR-001):

- R-01, credential phishing and account takeover, detected through sign-in brute force and password spray and through impossible travel on successful sign-ins.
- R-02, spoofing of a privileged administrator account, detected through the break-glass sign-in rule and the brute force rule.
- R-07, malware on a shared workstation altering fulfilment data, detected through suspicious PowerShell and Defender tampering on the endpoint.
- R-10, disabled or altered logging, detected through the security hardening and logging tampering rule.
- R-15, ransomware on endpoints and synced files, detected through suspicious PowerShell, Defender tampering, and the recovery-inhibition patterns in the tampering rule.
- R-18 and R-25, privilege escalation and exploitation of unpatched hosts, supported where the attacker reverts hardening or disables protection, detected through the tampering rules.
- R-20, token theft and illicit consent, supported through impossible travel and the Entra risk signals surfaced in the workbook.
- R-29, misconfiguration of Conditional Access and the emergency-access path, monitored through the break-glass sign-in rule.

## 2. Controls in scope and mapping

| Control built | Risks treated | Annex A (ISO/IEC 27001:2022) | Delivered by |
| --- | --- | --- | --- |
| Custom detection analytics for identity attacks | R-01, R-02, R-20 | A.8.16 Monitoring activities, A.8.5 Secure authentication | Scheduled analytics rules AR-01, AR-02, AR-05 |
| Custom detection analytics for endpoint attacks | R-07, R-15, R-18, R-25 | A.8.16 Monitoring activities, A.8.7 Protection against malware | Scheduled analytics rules AR-04, AR-06 |
| Detection of security control and logging tampering | R-10, R-15 | A.8.15 Logging, A.8.16 Monitoring activities | Scheduled analytics rule AR-03 |
| Monitoring and visualisation of the security posture | R-01, R-07, R-10, R-15 | A.8.16 Monitoring activities | Custom Sentinel workbook |
| Timely, consistent response to detected events | R-10, R-16 (availability of response) | A.5.26 Response to information security incidents, A.5.25 Assessment and decision on events | Automation rule and notification playbook |

Annex A references are consistent with GOV-RTP-001 §3 and extend the BLD-DET-001 mapping into the active-detection and response controls A.8.16, A.5.25 and A.5.26. They feed the Statement of Applicability. The MITRE ATT&CK techniques used to tag each rule are recorded in section 4 for defensive coverage mapping only.

## 3. Design decisions

The following decisions were made by the owner before drafting (2026-12-10).

- Six analytics rules are built: the four named in the project plan (sign-in brute force and password spray, impossible travel, reverted or tampered baseline, suspicious PowerShell) plus two high-signal lab rules, a break-glass account sign-in rule and a Microsoft Defender tampering rule. Six was chosen over four to give broader portfolio coverage across identity and endpoint while every rule still rests on a table proven to carry data in CTR-DET-001.
- The automation playbook is scoped to notification and enrichment only. On incident creation it parses the entities, posts a formatted alert to a Microsoft Teams channel (or an email where Teams is not used), and writes an enriched comment back to the incident. It is granted no write permission over Entra ID. An active-response playbook that disables a user or revokes sessions was considered and deliberately deferred, because it carries a higher blast radius, needs directory write permissions, and should be exercised only after the report-only detection window, so it is noted as a future enhancement rather than built here.
- The workbook is a custom lab detection workbook rather than an adopted template, so that it shows the data this environment actually produces: sign-in trends, endpoint process, logon and network activity, analytics-rule and incident overview, and ingestion health against the credit guard.

A table constraint recorded honestly. The project plan lists a "reverted baseline" rule. The classic implementation of that rule reads registry changes from DeviceRegistryEvents, but BLD-DET-001 ingested only DeviceProcessEvents, DeviceLogonEvents and DeviceNetworkEvents, to keep ingestion inside the credit. The reverted-baseline intent is therefore implemented in AR-03 against process command lines (the tools that revert hardening, clear logs or inhibit recovery leave a process and command line), not against registry writes. This is a genuine detection-coverage limitation, not an invented capability, and it is carried into CTR-DET-002 and the Statement of Applicability. If DeviceRegistryEvents is added later, AR-03 should be supplemented with a registry-based variant.

Sentinel is operated from the unified Microsoft Defender portal (security.microsoft.com). Analytics rules, automation rules and playbooks are created under Microsoft Sentinel, Configuration, in that portal. The rules are created enabled but their first-run behaviour is observed before they are relied upon; the attack simulation provides the positive test cases.

Cost model. Analytics rules, workbooks, automation rules and the Sentinel playbook trigger add no ingestion cost; the only new resource is the playbook, a Logic App on the consumption plan billed per action execution, which is negligible at lab volume. The workspace remains under the 1 GB daily cap set in BLD-DET-001, and the Sentinel free trial runs to 2027-01-09. The "Upgrade to Pay-As-You-Go" prompt is never accepted.

## 4. Analytics rule catalogue

Each rule is a Scheduled query rule. The configuration below is created under Microsoft Sentinel, Configuration, Analytics, Create, Scheduled query rule in the Defender portal. Every rule has a stable rule name and the tactics and techniques shown, maps entities so that incidents are actionable, and uses alert grouping to limit noise. Thresholds are starting values for a lab; they are tuned against the report-only observation and the simulation.

| Rule | Name | Primary table | Run frequency | Lookback | Severity | MITRE tactics | MITRE techniques |
| --- | --- | --- | --- | --- | --- | --- | --- |
| AR-01 | JSL Entra password spray and brute force | SigninLogs, AADNonInteractiveUserSignInLogs | 1 hour | 1 hour | Medium (High if success follows) | Credential Access | T1110, T1110.001, T1110.003 |
| AR-02 | JSL impossible travel on successful sign-in | SigninLogs | 3 hours | 24 hours | Medium | Initial Access, Defense Evasion | T1078, T1078.004 |
| AR-03 | JSL security hardening or logging tampering | DeviceProcessEvents | 1 hour | 1 hour | High | Defense Evasion, Impact | T1562.001, T1070, T1070.001, T1490 |
| AR-04 | JSL suspicious PowerShell execution | DeviceProcessEvents | 1 hour | 1 hour | Medium | Execution, Defense Evasion | T1059.001, T1027, T1105 |
| AR-05 | JSL break-glass account sign-in | SigninLogs, AADNonInteractiveUserSignInLogs | 15 minutes | 15 minutes | High | Persistence, Privilege Escalation | T1078.004 |
| AR-06 | JSL Microsoft Defender tampering | DeviceProcessEvents | 1 hour | 1 hour | High | Defense Evasion | T1562.001 |

Entity mapping used across the rules: Account is mapped from UserPrincipalName (identity rules) or AccountName with AccountDomain (endpoint rules); Host is mapped from DeviceName; IP is mapped from IPAddress; Process is mapped from FileName with CommandLine where available. Alert grouping is set to group alerts into a single incident per matching entity over the rule's lookback, so repeated hits from one source stay in one incident.

### 4.1 AR-01, Entra password spray and brute force

Objective. Detect a single source address producing many failed Entra sign-ins across multiple accounts (password spray) or against one account (brute force), using both interactive and non-interactive sign-in logs. Treats R-01 and R-02; maps A.8.16 and A.8.5.

```kusto
// Draft scheduled analytics rule. Run frequency 1h, lookback 1h.
// Failed sign-ins grouped by source IP; flags spray (many accounts) and brute force (high volume on few accounts).
let lookback = 1h;
let failureThreshold = 10;        // total failed attempts from one IP
let sprayAccountThreshold = 3;    // distinct accounts targeted implies spray
let guessCodes = dynamic(["50126", "50053", "50055", "50056", "50072", "50074", "50076", "50079"]);  // bad password, lockout, expired, MFA-required family. ResultType is a string column.
let signins =
    union
        (SigninLogs
            | project TimeGenerated, UserPrincipalName, IPAddress, ResultType, AppDisplayName,
                      Location = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"]), SignInType = "Interactive"),
        (AADNonInteractiveUserSignInLogs
            | project TimeGenerated, UserPrincipalName, IPAddress, ResultType, AppDisplayName,
                      Location = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"]), SignInType = "NonInteractive");
let failures =
    signins
    | where TimeGenerated > ago(lookback)
    | where ResultType in (guessCodes)
    | summarize FailedCount = count(), DistinctAccounts = dcount(UserPrincipalName),
                Accounts = make_set(UserPrincipalName, 50), Apps = make_set(AppDisplayName, 10),
                FirstSeen = min(TimeGenerated), LastSeen = max(TimeGenerated)
        by IPAddress, Location
    | where FailedCount >= failureThreshold and DistinctAccounts >= 1;
let successAfter =
    signins
    | where TimeGenerated > ago(lookback)
    | where ResultType == "0"
    | distinct IPAddress, SuccessUser = UserPrincipalName;
failures
| join kind=leftouter (successAfter) on IPAddress
| extend Pattern = iff(DistinctAccounts >= sprayAccountThreshold, "Password spray", "Brute force"),
         SuccessFollowed = isnotempty(SuccessUser)
| project TimeGenerated = LastSeen, IPAddress, Location, Pattern, FailedCount, DistinctAccounts, Accounts, Apps,
          SuccessFollowed, CompromisedAccount = SuccessUser, FirstSeen, LastSeen
| order by FailedCount desc
```

Tuning notes. Raise failureThreshold if the lab's own test sign-ins trip the rule. SuccessFollowed set to true should promote the incident to High in triage, because it indicates the spray or guessing succeeded. Entity mapping: Account from CompromisedAccount (and the Accounts set in custom details), IP from IPAddress.

### 4.2 AR-02, impossible travel on successful sign-in

Objective. Detect two successful sign-ins for the same account from locations too far apart to be reached in the elapsed time. This complements the built-in Entra ID Protection impossible-travel risk detection (surfaced through AADUserRiskEvents) and demonstrates the technique without relying solely on the P2 signal. Treats R-01 and R-20; maps A.8.16.

```kusto
// Draft scheduled analytics rule. Run frequency 3h, lookback 24h.
// Same account, two successful sign-ins, implied travel speed above a commercial flight.
let speedThresholdKmh = 800.0;    // faster than a commercial aircraft implies impossible travel
let minDistanceKm = 500.0;        // ignore nearby geo noise
SigninLogs
| where TimeGenerated > ago(24h)
| where ResultType == "0"
| extend loc = parse_json(tostring(LocationDetails))
| where isnotempty(tostring(loc["geoCoordinates"]["latitude"]))
| extend lat = todouble(loc["geoCoordinates"]["latitude"]),
         lon = todouble(loc["geoCoordinates"]["longitude"]),
         City = tostring(loc["city"]),
         Country = tostring(loc["countryOrRegion"])
| sort by UserPrincipalName asc, TimeGenerated asc
| extend prevUser = prev(UserPrincipalName), prevTime = prev(TimeGenerated),
         prevLat = prev(lat), prevLon = prev(lon),
         prevCity = prev(City), prevCountry = prev(Country), prevIP = prev(IPAddress)
| where UserPrincipalName == prevUser
| extend DistanceKm = geo_distance_2points(lon, lat, prevLon, prevLat) / 1000.0
| extend HoursApart = datetime_diff('second', TimeGenerated, prevTime) / 3600.0
| where HoursApart > 0 and HoursApart < 24 and DistanceKm > minDistanceKm
| extend SpeedKmh = round(DistanceKm / HoursApart, 0)
| where SpeedKmh > speedThresholdKmh
| project TimeGenerated, UserPrincipalName,
          FromCity = prevCity, FromCountry = prevCountry, FromIP = prevIP,
          ToCity = City, ToCountry = Country, ToIP = IPAddress,
          DistanceKm = round(DistanceKm, 0), HoursApart = round(HoursApart, 2), SpeedKmh
| order by SpeedKmh desc
```

Tuning notes. VPN or corporate egress through another country is the common false positive; the lab has a single owner IP, so most hits in the lab will come from the deliberate test. Entity mapping: Account from UserPrincipalName, IP from both FromIP and ToIP.

### 4.3 AR-03, security hardening or logging tampering

Objective. Detect processes that clear or shrink the event log, re-apply or revert local security policy, delete shadow copies, or disable recovery. This is the reverted-baseline detection, implemented against process command lines because DeviceRegistryEvents is not ingested (section 3). Treats R-10 and R-15; maps A.8.15 and A.8.16.

```kusto
// Draft scheduled analytics rule. Run frequency 1h, lookback 1h.
// Log clearing, local-policy reversion, shadow-copy deletion and recovery inhibition on either lab host.
DeviceProcessEvents
| where TimeGenerated > ago(1h)
| extend cmd = tolower(ProcessCommandLine), fn = tolower(FileName)
| where (fn == "auditpol.exe" and cmd has_any ("/clear", "/remove"))
     or (fn == "wevtutil.exe" and cmd has_any (" cl ", " clear-log", " sl ", "/e:false"))
     or (fn == "powershell.exe" and cmd has_any ("clear-eventlog", "limit-eventlog"))
     or (fn == "secedit.exe" and cmd has_any ("/configure", "/import"))
     or (fn == "vssadmin.exe" and cmd has "delete shadows")
     or (fn == "wmic.exe" and cmd has "shadowcopy delete")
     or (fn == "wbadmin.exe" and cmd has "delete")
     or (fn == "bcdedit.exe" and cmd has_any ("recoveryenabled no", "bootstatuspolicy ignoreallfailures"))
     or (fn == "fsutil.exe" and cmd has "usn deletejournal")
| project TimeGenerated, DeviceName, AccountName, AccountDomain, FileName, ProcessCommandLine,
          InitiatingProcessFileName, InitiatingProcessAccountName, InitiatingProcessCommandLine, ReportId
| order by TimeGenerated desc
```

Tuning notes. Legitimate administration (a genuine secedit re-apply, a planned backup rotation) can trip this rule; in the lab, baseline application is an owner action and any hit should be correlated with a change record. Entity mapping: Host from DeviceName, Account from AccountName and AccountDomain, Process from FileName.

### 4.4 AR-04, suspicious PowerShell execution

Objective. Detect PowerShell launched with encoding, download cradles, in-memory execution or hidden windows, the common pattern for malware delivery and hands-on-keyboard activity. Treats R-07, R-15 and R-18; maps A.8.16 and A.8.7.

```kusto
// Draft scheduled analytics rule. Run frequency 1h, lookback 1h.
// PowerShell with encoded commands, download cradles, in-memory execution or hidden windows.
DeviceProcessEvents
| where TimeGenerated > ago(1h)
| where FileName in~ ("powershell.exe", "pwsh.exe", "powershell_ise.exe")
| extend cmd = tolower(ProcessCommandLine)
| where cmd has_any ("-enc", "-encodedcommand", "frombase64string",
                     "downloadstring", "downloadfile", "net.webclient", "invoke-webrequest", "iwr ",
                     "start-bitstransfer", "iex", "invoke-expression",
                     "-nop", "-noprofile", "-w hidden", "-windowstyle hidden", "-exec bypass", "executionpolicy bypass")
| project TimeGenerated, DeviceName, AccountName, AccountDomain,
          FileName, ProcessCommandLine,
          InitiatingProcessFileName, InitiatingProcessCommandLine, InitiatingProcessAccountName, ReportId
| order by TimeGenerated desc
```

Tuning notes. Management tooling and the lab's own hardening scripts use PowerShell; exclude known-good signed scripts by their initiating process or script path once the baseline of normal activity is understood. Entity mapping: Host from DeviceName, Account from AccountName and AccountDomain, Process from FileName with ProcessCommandLine.

### 4.5 AR-05, break-glass account sign-in

Objective. Raise a high-severity alert on any sign-in by a break-glass account, successful or failed. These accounts (bg.admin01, bg.admin02 from BLD-IAM-001) are emergency-only and excluded from Conditional Access, so any use is by definition noteworthy. Treats R-02 and R-29; maps A.8.16, A.8.2 and A.5.16.

The rule reads a Sentinel watchlist named BreakGlassAccounts so that the real account identifiers are never written into the rule or into committed evidence. Create the watchlist first under Microsoft Sentinel, Configuration, Watchlists, with alias BreakGlassAccounts and a single column UserPrincipalName holding the two break-glass UPNs; the watchlist content is tenant data and is not committed to the repository.

```kusto
// Draft scheduled analytics rule. Run frequency 15m, lookback 15m.
// Any sign-in by a break-glass account, matched against the BreakGlassAccounts watchlist.
let BreakGlass = _GetWatchlist('BreakGlassAccounts') | project bgUser = tolower(tostring(UserPrincipalName));
union
    (SigninLogs
        | project TimeGenerated, UserPrincipalName, IPAddress, ResultType, ResultDescription,
                  AppDisplayName, Location = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"]), SignInType = "Interactive"),
    (AADNonInteractiveUserSignInLogs
        | project TimeGenerated, UserPrincipalName, IPAddress, ResultType, ResultDescription,
                  AppDisplayName, Location = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"]), SignInType = "NonInteractive")
| where TimeGenerated > ago(15m)
| where tolower(UserPrincipalName) in (BreakGlass)
| project TimeGenerated, UserPrincipalName, SignInType, ResultType, ResultDescription,
          IPAddress, Location, AppDisplayName
| order by TimeGenerated desc
```

Tuning notes. No threshold is applied; a single event is the trigger. If the owner signs in to a break-glass account for a scheduled test, the resulting incident is resolved as expected activity with the reason recorded, which is itself good evidence of the control. Entity mapping: Account from UserPrincipalName, IP from IPAddress.

### 4.6 AR-06, Microsoft Defender tampering

Objective. Detect attempts to disable Microsoft Defender Antivirus, add exclusions, stop its services, or remove its definitions. Treats R-07 and R-15; maps A.8.7 and A.8.16.

```kusto
// Draft scheduled analytics rule. Run frequency 1h, lookback 1h.
// Disabling Defender, adding exclusions, stopping its services or removing definitions.
DeviceProcessEvents
| where TimeGenerated > ago(1h)
| extend cmd = tolower(ProcessCommandLine), fn = tolower(FileName)
| where (fn in ("powershell.exe", "pwsh.exe")
            and cmd has_any ("set-mppreference", "add-mppreference")
            and cmd has_any ("disablerealtimemonitoring", "disableioavprotection", "disablebehaviormonitoring",
                             "disablescriptscanning", "disablearchivescanning", "exclusionpath",
                             "exclusionextension", "exclusionprocess", "drtm $true"))
     or (fn == "sc.exe" and cmd has_any ("stop windefend", "stop sense", "config windefend start= disabled",
                                         "config sense start= disabled"))
     or (fn == "mpcmdrun.exe" and cmd has "removedefinitions")
     or (cmd has "disableantispyware" or cmd has "tamperprotection")
| project TimeGenerated, DeviceName, AccountName, AccountDomain, FileName, ProcessCommandLine,
          InitiatingProcessFileName, InitiatingProcessCommandLine, InitiatingProcessAccountName, ReportId
| order by TimeGenerated desc
```

Tuning notes. Adding a legitimate exclusion is a lab-rare but valid administrative action; correlate with a change record. Tamper protection, where enabled, blocks most of these outright, so a detection here is often both an attempt and a confirmation that tamper protection held. Entity mapping: Host from DeviceName, Account from AccountName and AccountDomain, Process from FileName.

## 5. Creating the rules in the Defender portal

For each rule in section 4, in the Microsoft Defender portal under Microsoft Sentinel, Configuration, Analytics:

- Create, Scheduled query rule. Set the name to the AR-xx name in the catalogue table and the severity shown. Add the description and the MITRE tactics and techniques from the table.
- Paste the KQL. Set Run query every and Lookup data from the last to the frequency and lookback in the table.
- Under Alert enhancement, Entity mapping, map Account, Host, IP and Process as described for the rule. Add the key custom details (for example FailedCount and Pattern on AR-01) so they show on the incident without opening the logs.
- Under Incident settings, enable Create incidents, and set Alert grouping to group alerts into a single incident within the selected time frame when they share the same entities.
- Leave automated response empty for now; the automation rule in section 7 attaches the playbook to all of these rules at once.
- Review and create. Note the created rule and confirm it shows Enabled.

Record each rule as created (name, severity, frequency, status) for the evidence export. Do not paste tenant identifiers into the rules; AR-05 uses the watchlist precisely to keep identifiers out.

## 6. Custom detection workbook

Create the workbook under Microsoft Sentinel, Threat management, Workbooks, Add workbook, Edit, then Advanced editor to paste the tile queries. Name it JSL Lab Detection Overview. Save it to the jackie-sentinel workspace. The workbook has four sections.

Section A, sign-in overview (identity).

```kusto
// Tile A1: sign-in success vs failure over time (interactive and non-interactive).
union
    (SigninLogs | extend SignInType = "Interactive"),
    (AADNonInteractiveUserSignInLogs | extend SignInType = "NonInteractive")
| where TimeGenerated > ago(7d)
| summarize Count = count() by bin(TimeGenerated, 1h),
            Outcome = iff(ResultType == "0", "Success", "Failure")
| render timechart
```

```kusto
// Tile A2: top accounts by failed sign-ins.
union (SigninLogs), (AADNonInteractiveUserSignInLogs)
| where TimeGenerated > ago(7d) and ResultType != "0"
| summarize Failures = count() by UserPrincipalName
| top 10 by Failures desc
```

```kusto
// Tile A3: sign-in failures by source country.
// Parse country inside each table before the union: LocationDetails has a
// different type across the two tables, so a reference after union will not resolve.
union
    (SigninLogs | where ResultType != "0"
        | extend Country = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"])),
    (AADNonInteractiveUserSignInLogs | where ResultType != "0"
        | extend Country = tostring(parse_json(tostring(LocationDetails))["countryOrRegion"]))
| where TimeGenerated > ago(7d)
| summarize Failures = count() by Country
| where isnotempty(Country)
| top 15 by Failures desc
```

Section B, endpoint activity.

```kusto
// Tile B1: process creations per device over time.
DeviceProcessEvents
| where TimeGenerated > ago(7d)
| summarize Processes = count() by bin(TimeGenerated, 1h), DeviceName
| render timechart
```

```kusto
// Tile B2: interactive and remote logons by type.
DeviceLogonEvents
| where TimeGenerated > ago(7d)
| summarize Logons = count() by LogonType, DeviceName
| order by Logons desc
```

```kusto
// Tile B3: top outbound remote ports observed on the endpoints.
DeviceNetworkEvents
| where TimeGenerated > ago(7d) and ActionType == "ConnectionSuccess"
| summarize Connections = count() by RemotePort, DeviceName
| top 20 by Connections desc
```

Section C, detection and incident overview.

```kusto
// Tile C1: custom analytics-rule alerts over time (the JSL rules in this runbook).
SecurityAlert
| where TimeGenerated > ago(30d)
| where AlertName startswith "JSL "
| summarize Alerts = count() by bin(TimeGenerated, 1d), AlertName
| render columnchart
```

```kusto
// Tile C2: incidents by severity and status.
SecurityIncident
| where TimeGenerated > ago(30d)
| summarize arg_max(TimeGenerated, Status, Severity) by IncidentNumber
| summarize Count = count() by Severity, Status
| order by Severity asc
```

Section D, coverage and ingestion health.

```kusto
// Tile D1: rows per connected table over the last 24 hours (coverage).
union withsource=SourceTable
    DeviceProcessEvents, DeviceLogonEvents, DeviceNetworkEvents,
    SigninLogs, AADNonInteractiveUserSignInLogs, AuditLogs,
    AADUserRiskEvents, AADRiskyUsers, OfficeActivity, SecurityAlert, SecurityIncident
| where TimeGenerated > ago(24h)
| summarize Rows = count(), Latest = max(TimeGenerated) by SourceTable
| order by Rows desc
```

```kusto
// Tile D2: billable ingestion by table against the 1 GB daily cap.
Usage
| where TimeGenerated > ago(7d) and IsBillable == true
| summarize IngestedMB = sum(Quantity) by bin(TimeGenerated, 1d), DataType
| render columnchart
```

Save the workbook. Export its definition (Edit, the workbook's Advanced editor, Copy the JSON) to the evidence folder as workbook-lab-detection-SANITISED.json after confirming it carries no subscription, workspace or tenant identifiers; the gallery template JSON does not embed those, but the saved-instance JSON can, so check the resourceIds and fallbackResourceIds fields and blank them before committing.

## 7. Automation rule and notification playbook

The playbook is a Logic App that runs on incident creation, enriches the incident and notifies the operator. It is granted no directory write permission.

Create the playbook from a template. In the Defender portal, Microsoft Sentinel, Configuration, Automation, Create, Playbook with incident trigger. Choose the Microsoft Sentinel incident trigger (When a Microsoft Sentinel incident creation rule is triggered). Name it JSL-Notify-Enrich. Place it in the lab resource group. The playbook region is UK South: the playbook-with-incident-trigger wizard locks the location, and UK South is retained as it suits a UK operator's data residency; the other lab resources remain in Sweden Central.

Build the Logic App with these actions in order.

- Send an email (Office 365 Outlook, Send an email (V2)) to the operator, with the incident title in the subject and the severity, title, incident URL and description in the body. As built, the recipient is an external university mailbox used for lab convenience; the incident summaries carry only simulated data, so routing a notification outside the tenant is acceptable for the lab and is recorded here for transparency.
- Add a comment to the incident (Microsoft Sentinel, Add comment to incident) with the same summary, so the enrichment is recorded on the incident itself.
- Entity enrichment is an optional enhancement (Microsoft Sentinel, Entities, Get accounts; Get hosts; Get IPs, composing the UPNs, host names and IP addresses into the summary). It is deferred: the core notify-and-comment path is built first and the entity arrays can be added once the simulation produces incidents with populated entities.

Connections and permissions. The Microsoft Sentinel connector uses the playbook's system-assigned managed identity, which is granted the Microsoft Sentinel Responder role on the workspace resource group (read incidents and add comments only). The Teams or Outlook connector authenticates as the operator. No Microsoft Graph or directory role is assigned, consistent with the notify-and-enrich scope.

```powershell
# Draft. Read-only reference. After the playbook is created, grant its managed identity the Responder role at the workspace resource group scope.
# Replace <playbook-managed-identity-object-id> with the value shown on the Logic App Identity blade; it is a tenant object id and is kept only in the local untracked note.
$rgId = az group show --name "rg-lab" --query id --output tsv
az role assignment create `
    --assignee-object-id "<playbook-managed-identity-object-id>" `
    --assignee-principal-type ServicePrincipal `
    --role "Microsoft Sentinel Responder" `
    --scope $rgId
```

Attach the playbook with an automation rule. In Microsoft Sentinel, Configuration, Automation, Create, Automation rule. Name it JSL-Run-Notify-on-Detection. Trigger When incident is created. Condition Analytics rule name Contains JSL (so it runs for the six custom rules and not for every Defender XDR incident). Action Run playbook, JSL-Notify-Enrich. Order 1. Save. If the Run playbook action reports that Sentinel lacks permission to run the playbook, grant it from the prompt (this assigns the Microsoft Sentinel Automation Contributor role on the playbook resource group).

Test the automation path without an attack by rerunning the playbook against an existing incident (the incident's Activity log, Run playbook), or by lowering AR-05 to also match a routine test sign-in; confirm the Teams message or email arrives and the incident gains the enrichment comment. The full positive test is part of the simulation and is recorded in CTR-DET-002.

## 8. Evidence to export and sanitise

Evidence gathered here feeds CTR-DET-002. It is sanitised before it is committed: tenant, subscription and workspace identifiers, the Defender OrgId, device identifiers, public and private IP addresses, break-glass and other real account identifiers, and the playbook managed-identity object id are removed; lab labels (SRV01, CLIENT01, Client01, RGServer, jackie-sentinel) may remain.

- [det_analytics_6rules_enabled.png](../../images/det_analytics_6rules_enabled.png): the Analytics page showing the six JSL rules Enabled, with their severities and frequencies (identifiers masked).
- [det_rule_AR01.png](../../images/det_rule_AR01.png), [det_rule_AR05.png](../../images/det_rule_AR05.png) and [det_rule_AR06.png](../../images/det_rule_AR06.png): the edit view of three representative rules showing the KQL and entity mapping.
- [det_watchlist_breakglass_masked.png](../../images/det_watchlist_breakglass_masked.png): the BreakGlassAccounts watchlist page with the account column masked, evidencing that AR-05 reads a watchlist rather than a hardcoded identifier.
- [workbook-lab-detection-SANITISED.json](../../evidence/workbook-lab-detection-SANITISED.json): the workbook definition with crossComponentResources, context.ownerId and fallbackResourceIds blanked. Section screenshots: [det_workbook_sectionA.png](../../images/det_workbook_sectionA.png), [det_workbook_sectionB.png](../../images/det_workbook_sectionB.png), [det_workbook_sectionC.png](../../images/det_workbook_sectionC.png), [det_workbook_sectionD.png](../../images/det_workbook_sectionD.png).
- [det_playbook_designer.png](../../images/det_playbook_designer.png): the playbook designer view (the ordered actions). [det_playbook_identity_responder.png](../../images/det_playbook_identity_responder.png): the Identity blade and the role assignment confirming Microsoft Sentinel Responder only.
- [det_automation_rule.png](../../images/det_automation_rule.png): the automation rule JSL-Run-Notify-on-Detection showing the analytic-rule-name condition (the six JSL rules).
- One sample notification (email) and the matching incident enrichment comment, with account, host and IP values masked: produced by the Day 12 simulation and recorded in CTR-DET-002 (not yet captured).

## 9. Validation checklist

- All six analytics rules exist, are Enabled, and completed at least one run without a query error.
- Each rule's entity mapping resolves on a sample result (Account, Host, IP and Process as applicable).
- The BreakGlassAccounts watchlist exists and AR-05 returns the expected result when a break-glass account signs in (the controlled test), and no result otherwise.
- The workbook renders all four sections against live data, and the coverage tile matches the CTR-DET-001 baseline.
- The automation rule runs the playbook on incidents from the JSL rules only, and the playbook posts the notification and writes the enrichment comment.
- The playbook managed identity holds only the Microsoft Sentinel Responder role, with no directory write permission.
- Ingestion remains within the 1 GB daily cap and the Sentinel free trial, and the "Upgrade to Pay-As-You-Go" prompt was never accepted.

## 10. Rollback and cleanup

- To stop a rule firing, disable it in Analytics; to remove it, delete the rule. Rules add no ingestion cost, so they may be left enabled through the simulation.
- To stop automation, disable or delete the automation rule; the playbook can be left in place as it costs nothing when not triggered.
- At the end of the project, the playbook Logic App, the workbook, the analytics rules and the watchlist are removed with the workspace (BLD-DET-001 §13). The workspace is the item that keeps charging; it is switched off before the Sentinel free trial ends on 2027-01-09.

```powershell
# Draft. End-of-project cleanup only, after evidence export. Deletes the notification playbook Logic App.
az logic workflow delete --resource-group "rg-lab" --name "JSL-Notify-Enrich" --yes
```

## 11. Cost and environment safety

The analytics rules, the workbook and the automation rule add no ingestion and no standing compute. The only new billable resource is the JSL-Notify-Enrich Logic App, billed per action execution on the consumption plan, which is negligible at lab volume. The VMs do not need to be running for the rules to be created, but they must be running to generate endpoint telemetry during the simulation; they are started for that session and deallocated afterwards, with the auto-shutdown at 23:00 Europe/London as a backstop. Check Cost Management at the end of the session and keep the budget alert active.

## 12. Handoff to the attack simulation and control-test record

With the six rules enabled, the workbook rendering and the notification playbook attached, the next stage runs a controlled attack simulation (for example Atomic Red Team or the Microsoft Defender evaluation lab) to produce positive test cases: failed-then-successful sign-ins for AR-01, a sign-in from a second geography for AR-02, a log-clear or secedit action for AR-03, an encoded PowerShell download cradle for AR-04, a deliberate break-glass sign-in for AR-05, and a Set-MpPreference exclusion for AR-06. Each firing is triaged, the notification and enrichment are confirmed, and the results are recorded in CTR-DET-002, which also covers the end-to-end test alert deferred from CTR-DET-001. The simulation stays within the owned environment, uses only harmless test artefacts, and raises the daily cap temporarily if needed so that day's evidence is complete.
