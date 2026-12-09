# Citrix.Cvad

A cross-platform PowerShell module with cmdlets for the Citrix Virtual Apps and Desktops (CVAD) REST APIs on an on-premises Delivery Controller (the `cvad/manage` service). It covers machine catalogs, delivery groups, machines, sessions, applications, hypervisors, provisioning, policies (GPO), tags, zones, jobs, backup and restore, administrators and more.

You connect once with `Connect-Cvad` (domain credentials, or your current Windows sign-in) and every other cmdlet reuses that connection. The module keeps only a token, never your password.

> Not affiliated with or endorsed by Cloud Software Group or Citrix.

## Features

- 520 cmdlets generated from the published CVAD (on-premises) REST API specification (578 operations), in one consistent format
- `Connect-Cvad` signs in with a domain credential or with Windows integrated authentication, and renews the token before it expires
- `New-`, `Set-`, `Add-`, `Remove-` and other cmdlets that change the site support `-WhatIf` and `-Confirm`; removals and disruptive actions ask for confirmation by default
- `Get-` cmdlets return one item or a list; `-All` follows the continuation tokens
- `-Async` starts long operations as background jobs; follow them with `Get-CvadJob`
- Passwords, secrets and keys are `SecureString` parameters and are never logged
- Detailed verbose logging with a timestamp, the API operation ID, a level and a message
- Clear errors with the HTTP status code and the start of the API error message
- Runs on Windows PowerShell 5.1 and on PowerShell 7 (Windows, macOS and Linux)

## Cloud or on-premises?

This module is for on-premises sites. For Citrix DaaS on Citrix Cloud use [Citrix.Daas](https://github.com/bb8-a/Citrix.Daas). The two modules come from the same specification family and have different prefixes (`-Cvad` and `-Daas`), so you can load both in one session.

## Requirements

- Windows PowerShell 5.1, or PowerShell 7.0 or later
- A Delivery Controller that serves the CVAD REST API (`https://<controller>/cvad/manage`)
- An account that is a Citrix administrator on the site
- HTTPS access to the Delivery Controller. Its certificate must be trusted by the computer you run the module on (see "Certificates" below)

## Installation

```powershell
git clone https://github.com/bb8-a/Citrix.Cvad.git
Import-Module .\Citrix.Cvad\Citrix.Cvad.psd1
```

If you downloaded a zip file, run `Get-ChildItem .\Citrix.Cvad -Recurse -File | Unblock-File` first. The module loads 521 files, so the first import takes a few seconds.

## Quick start

```powershell
Import-Module Citrix.Cvad

# Domain credential
Connect-Cvad -BrokerController 'ddc01.corp.example.com' -Credential (Get-Credential -Message 'Citrix administrator (DOMAIN\user)')

# Or, on Windows, your current sign-in (Kerberos or NTLM)
Connect-Cvad -BrokerController 'ddc01.corp.example.com' -UseDefaultCredentials

# Who am I, and which site?
Get-CvadMe

# Machine catalogs and delivery groups
Get-CvadMachineCatalog | Select-Object Name, AllocationType, TotalCount
Get-CvadDeliveryGroup -DeliveryGroup 'Finance'

# Machines, and the sessions on one of them
Get-CvadMachine -Limit 100 -All | Where-Object InMaintenanceMode
Get-CvadMachineSession -Machine 'DOMAIN\VDI01'

# Preview, then run, a reboot of one machine
Restart-CvadMachine -Machine 'DOMAIN\VDI01' -WhatIf
Restart-CvadMachine -Machine 'DOMAIN\VDI01' -Async

# Follow the job it started
Get-CvadJob -Job '00000000-0000-0000-0000-000000000000'

Disconnect-Cvad
```

## How the cmdlets work

- **Names.** `Verb-Cvad<Resource>`. The resource comes from the URL, so `/MachineCatalogs/{id}/Machines` becomes `...MachineCatalogMachine`. A list and its single-item call are one `Get-` cmdlet with two parameter sets.
- **Sign-in.** `Connect-Cvad` exchanges your credential for a token at `POST /tokens` (or `GET /tokens` for Windows integrated authentication). The token is kept as a `SecureString` and renewed through `POST /tokens/$refresh` shortly before it expires. If it cannot be renewed, run `Connect-Cvad` again.
- **Site ID.** Most operations need your site ID (the `Citrix-InstanceId` header). When you do not pass `-SiteId` to `Connect-Cvad` or to the cmdlet, the cmdlet calls `GET /me` once, caches the result and uses it. If your account has more than one site, pass `-SiteId`.
- **Names with a backslash.** Machine names such as `DOMAIN\VDI01` are sent as `DOMAIN|VDI01`, which is the form the API expects.
- **Paging.** Collections return a first page. Add `-All` to get every item, or use `-Limit` and `-ContinuationToken`. Without `-All`, a warning tells you when more results exist.
- **Async operations.** Many operations accept `-Async`. The cmdlet then returns an object with the `JobId`, and you follow it with `Get-CvadJob` and `Get-CvadJobResult`.
- **Request bodies.** `New-` and `Set-` cmdlets take the top-level properties of the body as parameters. For anything the parameters cannot express (nested objects), pass a hashtable or JSON with `-Body`.
- **Credentials.** `-AdminCredential` (a `PSCredential`) sends the `X-AdminCredential` header where the API supports it.

## Certificates

Delivery Controllers often use a certificate from an internal CA. The best fix is to make the computer trust that CA. In PowerShell 7 only, `Connect-Cvad -SkipCertificateCheck` skips the certificate check for this connection; it is not available in Windows PowerShell 5.1, and you should use it only on a network you trust.

## Cmdlets

Use `Get-Help <cmdlet> -Full` for the parameters and examples of each cmdlet.

### Connection

| Cmdlet | Description |
| --- | --- |
| `Connect-Cvad` | Signs in to a Delivery Controller and stores the token. |
| `Disconnect-Cvad` | Forgets the connection. |
| `Get-CvadConnection` | Shows the current connection (never the token). |

### About

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAbout` | Get About info of this Orchestration instance. |

### Actions

| Cmdlet | Description |
| --- | --- |
| `Get-CvadMachineCatalogAction` | Lists items, or returns one by name or ID.  |
| `Remove-CvadMachineCatalogAction` | Delete all completed machine catalog actions. |
| `Stop-CvadMachineCatalogAction` | Cancel the specified machine catalog and specified action. |

### Admin

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAdminEffectiveRight` | Get the effective rights of the current user. This is the union of all rights of the enabled administrators that the current user matches, taking into account group membership. |
| `Get-CvadAdminPermission` | Get all predefined permissions. |
| `Get-CvadAdminPermissionGroup` | Get all permission groups. |
| `Get-CvadAdminPermissionGroupPermission` | Get all permissions for a permission group. |
| `Get-CvadAdminRole` | Lists items, or returns one by name or ID.  |
| `New-CvadAdminRole` | Create a new admin role. |
| `Remove-CvadAdminRole` | Delete an admin role. |
| `Set-CvadAdminRole` | Update an admin role. |
| `Get-CvadAdminScope` | Lists items, or returns one by name or ID.  |
| `New-CvadAdminScope` | Create a new admin scope. |
| `Remove-CvadAdminScope` | Delete an admin scope. |
| `Get-CvadAdminScopeScopedObject` | Get the objects in an admin scope. |
| `Set-CvadAdminScope` | Update an admin scope. |
| `Get-CvadAdministrator` | Lists items, or returns one by name or ID.  |
| `Get-CvadAdministratorNamePreview` | Get preview report of the administrator user name. |
| `New-CvadAdministrator` | Create a new administrator. |
| `Get-CvadAdministratorPreviewDeleteConsequence` | Preview the consequence of deleting an administrator. |
| `Invoke-CvadAdministratorPreviewReport` | Get preview report of the administrator. |
| `Remove-CvadAdministrator` | Delete an administrator. |
| `Get-CvadAdministratorReport` | Get report of the administrator. |
| `Set-CvadAdministrator` | Update an administrator. |

### AdminFolders

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAdminFolderApplication` | Get the applications in an admin folder. |
| `Get-CvadAdminFolder` | Lists items, or returns one by name or ID.  |
| `Get-CvadAdminFolderMachineCatalog` | Get the machineCatalogs in an admin folder. |
| `New-CvadAdminFolder` | Create an admin folder |
| `Remove-CvadAdminFolder` | Delete an admin folder. |
| `Set-CvadAdminFolder` | Update an admin folder. |

### Advisor

| Cmdlet | Description |
| --- | --- |
| `Clear-CvadAdvisorRecommendation` | Dismiss advisor recommendations. |
| `Get-CvadAdvisorRecommendation` | Lists items, or returns one by name or ID.  |
| `New-CvadAdvisorRecommendation` | Generate advisor recommendations. |
| `Remove-CvadAdvisorRecommendation` | Delete advisor recommendations. |
| `Set-CvadAdvisorRecommendation` | Patch advisor recommendation. |
| `Get-CvadAdvisorRecommendationSetting` | Get advisor settings. |
| `Reset-CvadAdvisorRecommendationSetting` | Reset a setting to its default value. |
| `Set-CvadAdvisorRecommendationSetting` | Set a customized value for a specific setting. |
| `Stop-CvadAdvisorRecommendation` | Cancel the advisor recommendations generation. |

### AppLibPackageDiscovery

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAppLibPackageDiscoveryProfile` | Lists items, or returns one by name or ID.  |
| `Get-CvadAppLibPackageDiscoveryProfileLatestSession` | Get the latest AppLib Package Discovery session for the specified profile id. |
| `New-CvadAppLibPackageDiscoveryProfile` | Create an AppLib Package Discovery profile. |
| `Remove-CvadAppLibPackageDiscoveryProfile` | Remove an AppLib Package Discovery profile. |
| `Set-CvadAppLibPackageDiscoveryProfile` | Update the specified AppLib Package Discovery profile. |
| `Get-CvadAppLibPackageDiscoverySession` | Lists items, or returns one by name or ID.  |
| `New-CvadAppLibPackageDiscoverySession` | Create AppLib Package Discovery session |

### ApplicationFolders

| Cmdlet | Description |
| --- | --- |
| `Get-CvadApplicationFolderApplication` | Get the applications in an application folder. |
| `Get-CvadApplicationFolder` | Lists items, or returns one by name or ID.  |
| `New-CvadApplicationFolder` | Create an application folder |
| `Remove-CvadApplicationFolder` | Delete an application folder. |
| `Set-CvadApplicationFolder` | Update an application folder. |

### ApplicationGroups

| Cmdlet | Description |
| --- | --- |
| `Add-CvadApplicationGroupApplication` | Add applications to the application group. |
| `Get-CvadApplicationGroupApplication` | Get applications in an application group. |
| `Remove-CvadApplicationGroupApplication` | Remove an application from the application group. |
| `Get-CvadApplicationGroupDeliveryGroup` | Get delivery groups for an application group. |
| `Get-CvadApplicationGroup` | Lists items, or returns one by name or ID.  |
| `Test-CvadApplicationGroupNameExists` | Test the existence of an application group by name. |
| `New-CvadApplicationGroup` | Create an application group. |
| `Remove-CvadApplicationGroup` | Delete an application group. |
| `Search-CvadApplicationGroup` | Perform an advanced search for application groups. |
| `Set-CvadApplicationGroup` | Update an application group. |
| `Add-CvadApplicationGroupTag` | Add a tag to an application group. |
| `Get-CvadApplicationGroupTag` | Get the tags for an application group. |
| `Remove-CvadApplicationGroupTag` | Remove a tag from an application group. |
| `Set-CvadApplicationGroupTag` | Set the tags for an application group. |
| `Get-CvadApplicationGroupV2` | The V2 version of get application groups. |

### Applications

| Cmdlet | Description |
| --- | --- |
| `Add-CvadApplication` | Add applications to the site. |
| `Get-CvadApplicationAdministrator` | Get administrators authorized to administer an application. |
| `Update-CvadApplicationAppVApplication` | Refresh the AppV Applications. |
| `Get-CvadApplicationApplicationGroup` | Get application groups associated with an application. |
| `Copy-CvadApplication` | Duplicate an application. |
| `Get-CvadApplicationDeliveryGroup` | Get delivery groups associated with an application. |
| `Disable-CvadApplicationFileType` | Disable a file-type association for an application. |
| `Enable-CvadApplicationFileType` | Enable a file-type association for an application. |
| `Get-CvadApplicationFileType` | Lists items, or returns one by name or ID.  |
| `Import-CvadApplicationFileType` | Import file types for the application. |
| `Get-CvadApplication` | Lists items, or returns one by name or ID.  |
| `Get-CvadApplicationRecommendName` | Get an application's recommend name. |
| `Remove-CvadApplication` | Delete an application! |
| `Search-CvadApplication` | Perform an advanced search for applications. |
| `Get-CvadApplicationSession` | Get sessions in which the application is currently running. |
| `Set-CvadApplication` | Modify an application. |
| `Search-CvadApplicationStartMenuApplication` | Search Start Menu Applications. |
| `Add-CvadApplicationTag` | Add a tag to an application. |
| `Get-CvadApplicationTag` | Get tags associated with an application. |
| `Remove-CvadApplicationTag` | Remove a tag from an application. |
| `Set-CvadApplicationTag` | Set tags associated with an application. |
| `Get-CvadApplicationV2` | The V2 of get all applications. |

### AppVIsolationGroups

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAppVIsolationGroup` | Lists items, or returns one by name or ID.  |
| `New-CvadAppVIsolationGroup` | Create an App-V IsolationGroup in the site |
| `Remove-CvadAppVIsolationGroup` | Delete an App-V IsolationGroup configured in the site. |
| `Set-CvadAppVIsolationGroup` | Update the App-V IsolationGroup configured in the site. |

### AppVPackages

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAppVPackageApplicationFileType` | Get the fileTypes for an application within a package within the site. |
| `Get-CvadAppVPackageApplication` | Lists items, or returns one by name or ID.  |
| `Get-CvadAppVPackageApplicationIcon` | Get the icon for a single App-V application within an App-V package within the site. |
| `Get-CvadAppVPackageBrokerApplication` | Get Broker applications delivered from the App-V package |
| `Get-CvadAppVPackageDeliveryGroup` | Get delivery groups which contain applications in the App-V package |
| `Get-CvadAppVPackage` | Lists items, or returns one by name or ID.  |
| `Get-CvadAppVPackageIcon` | Get the icon for a single App-V package within the site |
| `Import-CvadAppVPackage` | Import App-V packages to the site |
| `Remove-CvadAppVPackage` | Remove a single App-V package within the site |

### AppVServers

| Cmdlet | Description |
| --- | --- |
| `Get-CvadAppVServer` | Get all App-V servers configured in the site |
| `Get-CvadAppVServerPackageApplication` | Lists items, or returns one by name or ID.  |
| `Get-CvadAppVServerPackageApplicationIcon` | Get the icon for a App-V application |
| `Get-CvadAppVServerPackage` | Lists items, or returns one by name or ID.  |
| `Get-CvadAppVServerPackageIcon` | Get the icon for a single App-V package on a server. |

### BackupRestore

| Cmdlet | Description |
| --- | --- |
| `Backup-CvadBackupRestore` | Do backup |
| `Lock-CvadBackupRestoreBackup` | Pin a backup |
| `Unlock-CvadBackupRestoreBackup` | Unpin a backup |
| `Get-CvadBackupRestore` | Get backups |
| `Get-CvadBackupRestoreHistoryAll` | Get all backup history for specific backup |
| `Get-CvadBackupRestoreHistory` | Lists items, or returns one by name or ID.  |
| `Update-CvadBackupRestoreHistory` | Update notes in history entry |
| `Get-CvadBackupRestoreInformation` | Get backup / restore information |
| `Get-CvadBackupRestoreMember` | Get backup Members |
| `Get-CvadBackupRestoreOption` | Get backup / restore options |
| `Set-CvadBackupRestoreOption` | Set backup / restore options |
| `Remove-CvadBackupRestore` | Delete a backup |
| `Restore-CvadBackupRestore` | Restore a backup |
| `Get-CvadBackupRestoreResultLog` | Get result log |
| `Save-CvadBackupRestore` | Download single backup |
| `Disable-CvadBackupRestoreSchedule` | Disable single backup schedule |
| `Enable-CvadBackupRestoreSchedule` | Enable single backup schedule |
| `Get-CvadBackupRestoreSchedule` | Lists items, or returns one by name or ID.  |
| `New-CvadBackupRestoreSchedule` | Create backup schedule |
| `Remove-CvadBackupRestoreSchedule` | Delete backup schedule |
| `Set-CvadBackupRestoreSchedule` | Modify backup schedules |
| `Get-CvadBackupRestoreStatus` | Get backup / restore status |
| `Set-CvadBackupRestoreStatus` | Set backup / restore status |
| `Get-CvadBackupRestoreStorage` | Get Blob Storage Information |
| `Set-CvadBackupRestoreStorage` | Set Blob Storage Information |
| `Test-CvadBackupRestoreStorage` | Validate Storage |

### Batch

| Cmdlet | Description |
| --- | --- |
| `Invoke-CvadBatch` | Perform a batch request. |
| `Invoke-CvadSelectAll` | Handles a select-all request, retrieving all relevant data based on the input parameters. |

### ConfigLog

| Cmdlet | Description |
| --- | --- |
| `Get-CvadConfigLogFirstLogDate` | Get first log date |
| `Remove-CvadConfigLogLog` | Delete logging event logs. |
| `Get-CvadConfigLogLoggingSite` | Get logging site details. |
| `Set-CvadConfigLogLoggingSite` | Update logging site info. |
| `Get-CvadConfigLogOperationExistingLabel` | Fetch existing high level log operation labels. |
| `Get-CvadConfigLogOperation` | Lists items, or returns one by name or ID.  |
| `Get-CvadConfigLogOperationLowLevelOperation` | Get the detailed low level operations of a high level operation. |
| `Search-CvadConfigLogOperation` | Perform an advanced search for configuration log entries. |
| `Set-CvadConfigLogOperation` | Update a high level log operation. |
| `Export-CvadConfigLogReport` | Export logging report data in the format of csv/html/both. |

### DeliveryGroups

| Cmdlet | Description |
| --- | --- |
| `Get-CvadDeliveryGroupAdministrator` | Get administrators who can administer a delivery group. |
| `Get-CvadDeliveryGroupAdvancedAccessPolicy` | Lists items, or returns one by name or ID.  |
| `New-CvadDeliveryGroupAdvancedAccessPolicy` | Create an advanced access policy associated with a delivery group. |
| `Remove-CvadDeliveryGroupAdvancedAccessPolicy` | Delete an advanced access policy associated with a delivery group. |
| `Set-CvadDeliveryGroupAdvancedAccessPolicy` | Update an advanced access policy associated with a delivery group. |
| `Add-CvadDeliveryGroupApplication` | Add applications and/or application groups to a delivery group. |
| `Get-CvadDeliveryGroupApplication` | Get the applications associated with a delivery group. |
| `Get-CvadDeliveryGroupApplicationGroup` | Get the application groups associated with a delivery group. |
| `Remove-CvadDeliveryGroupApplicationGroup` | Remove an application group from a delivery group. |
| `Remove-CvadDeliveryGroupApplication` | Remove an application from a delivery group. |
| `Get-CvadDeliveryGroupAutoscaleGroupPlugin` | Get the autoscale group plugins for the specified delivery group. |
| `New-CvadDeliveryGroupAutoscaleGroupPlugin` | Create an autoscale group plugin for the speicified delivery group. |
| `Remove-CvadDeliveryGroupAutoscaleGroupPlugin` | Delete the autoscale group plugin by uid. |
| `Set-CvadDeliveryGroupAutoscaleGroupPlugin` | Update the autoscale group plugin by uid. |
| `Get-CvadDeliveryGroupAutoscalePluginTemplate` | Lists items, or returns one by name or ID.  |
| `New-CvadDeliveryGroupAutoscalePluginTemplate` | Create a new autoscale plugin configuration template for the specified plugin type. |
| `Remove-CvadDeliveryGroupAutoscalePluginTemplate` | Delete the autoscale plugin configuration template for the specified plugin type and name. |
| `Set-CvadDeliveryGroupAutoscalePluginTemplate` | Update the autoscale plugin configuration template for the specified plugin type. |
| `Get-CvadDeliveryGroupDesktop` | Get the published desktops associated with a delivery group. |
| `Add-CvadDeliveryGroupDesktopTag` | Add a tag to a desktop( entitlement policy rule). |
| `Get-CvadDeliveryGroupDesktopTag` |  |
| `Remove-CvadDeliveryGroupDesktopTag` | Remove a tag from a desktop( entitlement policy rule). |
| `Set-CvadDeliveryGroupDesktopTag` | Set tags associated with a desktop( entitlement policy rule). |
| `Get-CvadDeliveryGroupFileType` | Returns the file type associations the system imports from worker machines in the specified delivery group. |
| `Get-CvadDeliveryGroup` | Lists items, or returns one by name or ID.  |
| `Add-CvadDeliveryGroupMachine` | Add machines to a delivery group. |
| `Add-CvadDeliveryGroupMachineCatalog` | Associate a machine catalog with a RemotePC delivery group. |
| `Get-CvadDeliveryGroupMachineCatalog` | Lists items, or returns one by name or ID.  |
| `Remove-CvadDeliveryGroupMachineCatalog` | Disassociate a machine catalog from a RemotePC delivery group. |
| `Get-CvadDeliveryGroupMachine` | Get the machines associated with a delivery group. |
| `Remove-CvadDeliveryGroupMachine` | Remove a machine from a delivery group. |
| `Test-CvadDeliveryGroupName` | Test the existence of a delivery group by name. |
| `New-CvadDeliveryGroup` | Create a delivery group. |
| `Get-CvadDeliveryGroupPowerTimeScheme` | Lists items, or returns one by name or ID.  |
| `New-CvadDeliveryGroupPowerTimeScheme` | Create a power time scheme for a delivery group. |
| `Remove-CvadDeliveryGroupPowerTimeScheme` | Delete a power time scheme from a delivery group. |
| `Set-CvadDeliveryGroupPowerTimeScheme` | Update a power time scheme for a delivery group. |
| `Get-CvadDeliveryGroupProjectedAutoscaleMachine` | Gets the projected number of machines that Autoscale will keep powered on over the specified period |
| `Start-CvadDeliveryGroupRebootCycle` | Start a reboot cycle for machines in a delivery group. |
| `Get-CvadDeliveryGroupRebootSchedule` | Lists items, or returns one by name or ID.  |
| `New-CvadDeliveryGroupRebootSchedule` | Create a reboot schedule for a delivery group. |
| `Remove-CvadDeliveryGroupRebootSchedule` | Delete a reboot schedule from a delivery group. |
| `Set-CvadDeliveryGroupRebootSchedule` | Update a reboot schedule for a delivery group. |
| `Remove-CvadDeliveryGroup` | Delete a delivery group. |
| `Get-CvadDeliveryGroupResourceAccessPolicy` | Lists items, or returns one by name or ID.  |
| `New-CvadDeliveryGroupResourceAccessPolicy` | Create a resource access policy in the site. |
| `Remove-CvadDeliveryGroupResourceAccessPolicy` | Delete a resource access policy in the site. |
| `Set-CvadDeliveryGroupResourceAccessPolicy` | Update a resource access policy in the site. |
| `Search-CvadDeliveryGroup` | Perform an advanced search for deliveryGroups. |
| `Set-CvadDeliveryGroup` | Modify a delivery group. |
| `Get-CvadDeliveryGroupStartMenuApplication` | Get the start menu applications from a machine in the delivery group. |
| `Add-CvadDeliveryGroupTag` | Add a tag to a delivery group. |
| `Get-CvadDeliveryGroupTag` | Get tags associated with a delivery group. |
| `Remove-CvadDeliveryGroupTag` | Remove a tag from a delivery group. |
| `Set-CvadDeliveryGroupTag` | Set tags associated with a delivery group. |
| `Test-CvadDeliveryGroup` | Run tests on a delivery group and create a test report. |
| `Get-CvadDeliveryGroupTestReport` | Get the most recent test report of a delivery group. |
| `Get-CvadDeliveryGroupUsage` | Get usage data about a delivery group. |
| `Get-CvadDeliveryGroupV1` | Get all delivery groups. |
| `Get-CvadDeliveryGroupV2` | The V2 version of get all delivery groups. |

### Gpo

| Cmdlet | Description |
| --- | --- |
| `Get-CvadGpoFilterDefinition` | Get all filter definitions. |
| `Get-CvadGpoFilter` | Lists items, or returns one by name or ID.  |
| `New-CvadGpoFilter` | Create a filter in a policy. Filters cannot be created in a policy in a policy set of type SiteTemplates or CustomTemplates. |
| `Remove-CvadGpoFilter` | Delete an existing filter. |
| `Search-CvadGpoFilter` | Perform an advanced search for GPO filters. |
| `Set-CvadGpoFilter` | Update an existing filter. |
| `Remove-CvadGpoPolicies` | Remove some policies of a policy set. |
| `Compare-CvadGpoPolicy` | Compare policies. The policies can be from different policy sets. |
| `Copy-CvadGpoPolicy` | Copy some policies of a policy set to other policy sets. |
| `Disable-CvadGpoPolicy` | Disable some policies of a policy set. |
| `Enable-CvadGpoPolicy` | Enable some policies of a policy set. |
| `Get-CvadGpoPolicy` | Lists items, or returns one by name or ID.  |
| `Move-CvadGpoPolicy` | Move some policies of a policy set to another policy set. |
| `New-CvadGpoPolicy` | Create a new policy. Policies cannot be created in the policy set of type SiteTemplates. |
| `New-CvadGpoPolicyPriority` | Specify new priority order for all existing policies in a policy set. All the policies in the policy set must be specified, even if the priorities of only some of the policies are changed. |
| `Remove-CvadGpoPolicy` | Delete an existing GPO policy. A policy in the policy set of type SiteTemplates cannot be deleted. The Unfiltered policy in the policy set of type SitePolicies cannot be deleted. |
| `Search-CvadGpoPolicy` | Perform an advanced search for GPO policies. |
| `Set-CvadGpoPolicy` | Update a policy. Only the policy body is updated. |
| `Update-CvadGpoPolicySetBlob` | Force serialization of policy set. The data of a policy set is serialized into a byte stream before it is sent to VDAs. The serialization is done automatically in the background at 5 minute intervals. A change made to the data in a policy set may not be in the serialized data for up to 5 minutes. This call tells the background thread to serialize the data immediately. No serialization is done if there have been no changes to the policy set data since the last time the data was serialized. |
| `Copy-CvadGpoPolicySet` | Create a new GPO policy set by copying an existing policy set. The policies and settings in each policy are copied to the new policy set. Optionally, the filters in the policies may be copied. Regardless of the type of the source policy set, the resulting policy set is always of type DeliveryGroupPolicies. |
| `Get-CvadGpoPolicySet` | Lists items, or returns one by name or ID.  |
| `New-CvadGpoPolicySet` | Create a new GPO policy set. Only a policy set of type DeliveryGroupPolicies can be created. |
| `Remove-CvadGpoPolicySet` | Delete an existing GPO policy set. Only policy sets of type DeliveryGroupPolicies can be deleted. Policies in the policy set are deleted if a policy set is deleted. |
| `Search-CvadGpoPolicySet` | Perform an advanced search for GPO policy sets. |
| `Set-CvadGpoPolicySet` | Update an existing GPO policy set. |
| `Get-CvadGpoSettingDefinition` | Get setting definitions. If isLean is set to true, only basic session information is returned. EnumType, VdaVersions, VersionDetails, and Explanation are not retrieved. If limit is set to -1 or a number larger than the number of settings available, all entries are retrieved. If limit is set to a positive integer smaller than the number of settings available, the specified number of settings are retrieved. |
| `Get-CvadGpoSettingFullDetail` | Get full detail of a setting definition. |
| `Get-CvadGpoSetting` | Lists items, or returns one by name or ID.  |
| `New-CvadGpoSetting` | Create a setting in a policy. Settings cannot be created in the policy set of type SiteTemplates. |
| `Remove-CvadGpoSetting` | Delete a setting. Settings in the policy set of type SiteTemplates cannot be deleted. |
| `Search-CvadGpoSetting` | Perform an advanced search for GPO settings. |
| `Set-CvadGpoSetting` | Update a setting. Settings in the policy set of type SiteTemplates cannot be updated. |
| `Invoke-CvadGpoSimulation` | Simulate policy application. |
| `Invoke-CvadGpoValidation` | Check the site policies to ensure that they can be successfully converted to the new GPO objects. If an error exists in the value of a setting or filter, the error must be fixed before the policy data can be converted to new GPO setting, filter, and policy objects. The validation is done only on the site policies. |

### HealthCheck

| Cmdlet | Description |
| --- | --- |
| `Get-CvadCheck` | The health check endpoint. |

### Hypervisors

| Cmdlet | Description |
| --- | --- |
| `Get-CvadHypervisorAdministrator` | Get administrators who can administer a hypervisor. |
| `Get-CvadHypervisorAllResource` | Get all resources within a hypervisor. |
| `Get-CvadHypervisorAllResourcePool` | Get the list of hypervisor resource pools from all hypervisors. |
| `Search-CvadHypervisorAllResource` | Search the resources within a hypervisor. |
| `Search-CvadHypervisorAllResourceWithoutConnection` | Search all resources within a hypervisor, _without_ creating a persistent connection to the hypervisor. |
| `Reset-CvadHypervisorConnection` | Requests the broker hypervisor connection to be reset. The connection is dropped, details including credentials refreshed and the connection reestablished. The reset request is asynchronous and may take a moment to occur. |
| `Set-CvadHypervisorConnection` | Set the properties on a broker hypervisor connection. |
| `Get-CvadHypervisorDeletePreview` | Get the hypervisor delete preview. |
| `Get-CvadHypervisor` | Lists items, or returns one by name or ID.  |
| `Get-CvadHypervisorJob` | Get the currently active jobs that are using a hypervisor. |
| `Get-CvadHypervisorMachineCatalog` | Get the machine catalogs that are using a hypervisor. |
| `New-CvadHypervisor` | Create a hypervisor, and optionally a resource pool on the hypervisor. |
| `Get-CvadHypervisorOrphanedResource` | Run detect on a hypervisor and retrieve orphaned resources. |
| `Remove-CvadHypervisor` | Delete a hypervisor and related resource pools. |
| `Get-CvadHypervisorResource` | Get all resources within a hypervisor, _without_ creating a persistent connection to the hypervisor. |
| `Get-CvadHypervisorResourcePoolAdministrator` | Get administrators who can administer a resource pool. |
| `Get-CvadHypervisorResourcePoolAllAvailableNetwork` | Get all available networks among hypervisors and resource pools. |
| `Get-CvadHypervisorResourcePoolDeletePreview` | Get the hypervisor resource pool delete preview. |
| `Get-CvadHypervisorResourcePool` | Lists items, or returns one by name or ID.  |
| `Get-CvadHypervisorResourcePoolJob` | Get the currently active jobs that are using a resource pool. |
| `Get-CvadHypervisorResourcePoolMachineCatalog` | Get the machine catalogs that are using a resource pool. |
| `New-CvadHypervisorResourcePool` | Create a new resource pool on an existing hypervisor. |
| `Get-CvadHypervisorResourcePoolPatchPreview` | Get the hypervisor resource pool patch preview. |
| `Remove-CvadHypervisorResourcePool` | Delete a hypervisor resource pool. |
| `Get-CvadHypervisorResourcePoolResource` | Get the resources within a hypervisor resource pool. |
| `Search-CvadHypervisorResourcePoolResource` | Search the resources within a hypervisor resource pool. |
| `Test-CvadHypervisorResourcePoolResource` | Validate a resource for certain usages, currently default and only usage is for Machine Profile. |
| `Set-CvadHypervisorResourcePool` | Update a hypervisor resource pool. |
| `Test-CvadHypervisorResourcePool` | Run tests on a resource pool and create a test report. |
| `Get-CvadHypervisorResourcePoolTestReport` | Get the most recent test report for a resource pool. |
| `Get-CvadHypervisorResourcePrice` | Get the hypervisor resource prices from settings. |
| `Get-CvadHypervisorServerHAAddress` | Get hypervisor server HA addresses. Currently, it is only valid for Citrix hypervisors. |
| `Set-CvadHypervisor` | Update a hypervisor. |
| `Get-CvadHypervisorSupportedPlugin` | Get current server support hypervisors. |
| `Test-CvadHypervisor` | Run tests on a hypervisor and create a test report. |
| `Get-CvadHypervisorTestReport` | Get the most recent test report for a hypervisor. |
| `Test-CvadHypervisorVm` | Validate a list of hypervisor Vm Path. |
| `Get-CvadHypervisorWithoutConnection` | Get a hypervisor details without creating persistent connection. |
| `Get-CvadHypervisorsAndResourcePool` | Get hypervisors and resource pools. This API is used for the hosting main view. |

### Icons

| Cmdlet | Description |
| --- | --- |
| `Add-CvadIcon` | add a customized icon. |
| `Get-CvadIconAppVServerPackageApplication` | Get the icon for a single App-V application within an App-V package on a server. |
| `Invoke-CvadIconDiscover` | Search path for icon files to discover icons. |
| `Get-CvadIcon` | Lists items, or returns one by name or ID.  |
| `Remove-CvadIcon` | Remove a customized icon. |

### Identity

| Cmdlet | Description |
| --- | --- |
| `Get-CvadIdentityAzureADTenantAzureADSecurityGroup` | Lists items, or returns one by name or ID.  |
| `Add-CvadIdentityAzureADTenantAzureADSecurityGroupMember` | Add a security group to an assigned security as it's member |
| `Get-CvadIdentityAzureADTenantAzureADSecurityGroupMember` | Retrieves all the group type of members of a specific group |
| `Get-CvadIdentityContainer` | Lists items, or returns one by name or ID.  |
| `Get-CvadIdentityDirectory` | Get list of directories from all identity providers |
| `Get-CvadIdentityDomainAzureADCustomDomain` | Gets the Microsoft Entra ID custom domain with the specified domain name. |
| `Get-CvadIdentityDomain` | Lists items, or returns one by name or ID.  |
| `Get-CvadIdentityForest` | Lists items, or returns one by name or ID.  |
| `Get-CvadIdentityMachine` | Lists items, or returns one by name or ID.  |
| `New-CvadIdentityMachine` | Create machine identity |
| `Remove-CvadIdentityMachine` | Delete a machine identity |
| `Set-CvadIdentityMachine` | Update a machine identity |
| `Get-CvadIdentityPrinter` | Get network printers from identity provider |
| `Get-CvadIdentityServiceAccount` | Lists items, or returns one by name or ID.  |
| `New-CvadIdentityServiceAccount` | Create a service account async. |
| `Get-CvadIdentityServiceAccountPatchPreview` | Get the service account capability patch preview. |
| `Remove-CvadIdentityServiceAccount` | Delete an existing service account. |
| `Set-CvadIdentityServiceAccount` | Set properties of an existing service account. |
| `Test-CvadIdentityServiceAccount` | Run tests on a service account and create a test report. |
| `Get-CvadIdentityServiceAccountTestReport` | Get the most recent test report for a service account. |
| `Get-CvadIdentitySite` | Lists items, or returns one by name or ID.  |
| `Get-CvadIdentityTrust` | Get trust info from current forest and domains in current forest |
| `Get-CvadIdentityUser` | Lists items, or returns one by name or ID.  |
| `Set-CvadIdentityUser` | Update a user identity |
| `Test-CvadIdentityUser` | Validate a user's credentials |

### ImageDefinitions

| Cmdlet | Description |
| --- | --- |
| `Get-CvadImageDefinition` | Lists items, or returns one by name or ID.  |
| `Get-CvadImageDefinitionImageVersion` | Lists items, or returns one by name or ID.  |
| `New-CvadImageDefinitionImageVersion` | Create an image version. |
| `Get-CvadImageDefinitionImageVersionProvisioningScheme` | Get provisioning schemes associated with an image version. |
| `Remove-CvadImageDefinitionImageVersion` | Delete an image version. |
| `Update-CvadImageDefinitionImageVersionResourcePool` | Update resource pools associated with an image version. |
| `Set-CvadImageDefinitionImageVersion` | Update an image version. |
| `Update-CvadImageDefinitionImageVersion` | Set properties associated with an image version. |
| `New-CvadImageDefinition` | Create an image definition. |
| `Remove-CvadImageDefinition` | Delete an image definition. |
| `Set-CvadImageDefinition` | Update an image definition. |
| `Search-CvadImageDefinitionsAndImageVersion` | Perform an advanced search for image definitions and image versions. |

### ImageVersions

| Cmdlet | Description |
| --- | --- |
| `Get-CvadImageVersion` | Get details about a single image version. |
| `Get-CvadImageVersionProvisioningScheme` | Get provisioning schemes associated with an image version. |
| `Remove-CvadImageVersion` | Delete an image version. |
| `Update-CvadImageVersionResourcePool` | Update resource pools associated with an image version. |
| `Set-CvadImageVersion` | Update an image version. |
| `Update-CvadImageVersion` | Set properties associated with an image version. |

### Jobs

| Cmdlet | Description |
| --- | --- |
| `Get-CvadJob` | Lists items, or returns one by name or ID.  |
| `Remove-CvadJob` | Removes the job record. |
| `Get-CvadJobResult` | Get the results of a job which has completed execution. |
| `Invoke-CvadJobSkipRemaining` | Skips any remaining / unstarted subtasks of the job. |
| `Stop-CvadJob` | Cancel a job. |
| `Clear-CvadNotification` | Dismiss all the notifications for one caller. |
| `Get-CvadNotification` | Get notifications. |

### MachineCatalogs

| Cmdlet | Description |
| --- | --- |
| `Get-CvadMachineCatalogAdministrator` | Get administrators who can administer a machine catalog. |
| `Get-CvadMachineCatalogCostSummary` | Get the machine catalog's cost summary. |
| `Get-CvadMachineCatalogDailyCost` | Get the machine catalog's daily cost. |
| `Get-CvadMachineCatalogDeliveryGroupAssociation` | Get delivery group associations of a machine catalog. |
| `Get-CvadMachineCatalogEnrollment` | Get the list of enrollments in the machine catalog. |
| `Export-CvadMachineCatalog` | Exports a MCS machine catalog. |
| `Get-CvadMachineCatalog` | Lists items, or returns one by name or ID.  |
| `Get-CvadMachineCatalogLastMasterImage` | Get the last master VM images used by the machine catalog. |
| `Add-CvadMachineCatalogMachineAccount` | Add a machine account to the machine catalog. |
| `Get-CvadMachineCatalogMachineAccount` | Get all machine accounts associated with a machine catalog. |
| `Remove-CvadMachineCatalogMachineAccount` | Remove a machine account from the machine catalog. |
| `Repair-CvadMachineCatalogMachineAccount` | Repair all machine accounts in a machine catalog. |
| `Set-CvadMachineCatalogMachineAccount` | Update a machine account within the machine catalog. |
| `Add-CvadMachineCatalogMachine` | Add machine to the machine catalog. |
| `Get-CvadMachineCatalogMachine` | GET the machines of a catalog |
| `Export-CvadMachineCatalogMachineProfile` | Exports a MCS machine catalog's machine profile. |
| `Remove-CvadMachineCatalogMachine` | Remove a machine from the machine catalog. |
| `Restart-CvadMachineCatalogMachine` | Reboot all machines in a machine catalog. |
| `Get-CvadMachineCatalogMasterImageHistory` | Get the history of master VM images used by the machine catalog. |
| `Test-CvadMachineCatalogName` | Test the existence of a machine catalog by name. |
| `New-CvadMachineCatalog` | Create a machine catalog. |
| `Import-CvadMachineCatalogProvisionedVirtualMachine` | Import existing provisioned virtual machines. |
| `Undo-CvadMachineCatalogProvisioningScheme` | Rollback the machine catalog's provisioning scheme. |
| `Update-CvadMachineCatalogProvisioningScheme` | Update the machine catalog's provisioning scheme. |
| `Update-CvadMachineCatalogPvsScheme` | Update the machine catalog's PVS scheme. |
| `Test-CvadMachineCatalogRemotePCEnrollmentScopeName` | Check for the existence of a RemotePC enrollment scope by name in the request body. Use HttpPost and take name in body as this name may be very long, and cause url too long exception. |
| `Remove-CvadMachineCatalog` | Delete a machine catalog. |
| `Search-CvadMachineCatalog` | Perform an advanced search for machineCatalogs. |
| `Set-CvadMachineCatalog` | Update a machine catalog. |
| `Get-CvadMachineCatalogStartMenuApplication` | Get the start menu applications from a machine in the machine catalog. |
| `Add-CvadMachineCatalogTag` | Add a tag to a machine catalog. |
| `Get-CvadMachineCatalogTag` | Get tags associated with a machine catalog. |
| `Remove-CvadMachineCatalogTag` | Remove a tag from a machine catalog. |
| `Set-CvadMachineCatalogTag` | Set tags associated with a machine catalog. |
| `Test-CvadMachineCatalog` | Run tests on a machine catalog and create a test report. |
| `Get-CvadMachineCatalogTestReport` | Get the most recent test report of a machine catalog. |
| `New-CvadMachineCatalogUpgradeSchedule` | Setup a new VDA upgrade schedule for a machine catalog. |
| `Remove-CvadMachineCatalogUpgradeSchedule` | Remove a pending VDA upgrade schedule for a machine catalog. |
| `Set-CvadMachineCatalogUpgradeSchedule` | Reschedule a pending VDA upgrade schedule for a machine catalog. |
| `Get-CvadMachineCatalogV2` | The V2 version of get all machine catalogs. |
| `Get-CvadMachineCatalogVDAComponentsAndFeature` | Get the components and features of VDAs associated with a machine catalog. |
| `Test-CvadMachineCatalogVDAComponentsAndFeature` | Validate the VDA component selection at catalog level that can be Included/Excluded and features that need enable during an VDA upgrade using VDA Upgrade Service. |
| `Get-CvadMachineCatalogVDAUpgradeVersion` | Get the available VDA upgrade versions associated with a machine catalog. |

### Machines

| Cmdlet | Description |
| --- | --- |
| `Get-CvadMachineAdministrator` | Get administrators who can administer a machine |
| `Get-CvadMachineApplication` | Get the list of applications on a machine. |
| `Get-CvadMachineDeliveryGroup` | Get the delivery group for a machine. |
| `Get-CvadMachineDesktop` | Get the desktop associated with the machine, if any. |
| `Disconnect-CvadMachine` | Disconnect all sessions on a machine. |
| `Import-CvadMachineFileType` | Import file type associations from the machine. |
| `Get-CvadMachine` | Lists items, or returns one by name or ID.  |
| `Group-CvadMachine` | Groups and counts machines based advanced search filter. |
| `Invoke-CvadMachineLogoff` | Logoff all sessions on a machine. |
| `Get-CvadMachineMachineCatalog` | Get the machine catalog for a machine. |
| `Get-CvadMachinePowerActionSchedule` | Get the power action schedules associated with a machine. |
| `Remove-CvadMachinePowerActionSchedule` | Remove pending power action schedules for a machine. |
| `Remove-CvadMachine` | Delete a machine from the site. |
| `Restart-CvadMachine` | Reboot a machine. |
| `Resume-CvadMachine` | Resume a machine. |
| `Search-CvadMachine` | Perform an advanced search for machines. |
| `Get-CvadMachineSession` | Get the list of sessions running on a machine. |
| `Set-CvadMachine` | Update a machine. |
| `Start-CvadMachine` | Start a machine. |
| `Get-CvadMachineStartMenuShortcut` | Get start menu shortcuts from the machine. |
| `Get-CvadMachineStartMenuShortcutIcon` | Get a start menu shortcut icon from the machine. |
| `Stop-CvadMachine` | Shut down a machine. |
| `Suspend-CvadMachine` | Suspend a machine. |
| `Add-CvadMachineTag` | Add a tag to a machine. |
| `Get-CvadMachineTag` | Get tags associated with a machine. |
| `Remove-CvadMachineTag` | Remove a tag from a machine. |
| `Set-CvadMachineTag` | Set tags associated with a machine. |
| `Test-CvadMachine` | Test a machine. |
| `Get-CvadMachineTestReport` | Get Cloud Health Check Report on a VDA machine. |
| `New-CvadMachineUpgradeSchedule` | Setup a new VDA upgrade schedule for a machine. |
| `Remove-CvadMachineUpgradeSchedule` | Remove a pending VDA upgrade schedule for a machine. |
| `Set-CvadMachineUpgradeSchedule` | Reschedule a pending VDA upgrade schedule for a machine. |
| `Get-CvadMachineUpgradeVersion` | Get available upgrade versions for a machine. |
| `Get-CvadMachineV2` | The V2 version of get all machines in the site. |
| `Get-CvadMachineVDAComponentsAndFeature` | Get the components and features of VDAs associated with a machine. |
| `Test-CvadMachineVDAComponentsAndFeature` | Validate the VDA component selection at machine level that can be Included/Excluded and features that need enable during an VDA upgrade using VDA Upgrade Service. |

### Me

| Cmdlet | Description |
| --- | --- |
| `Get-CvadMe` | Get my details. |
| `Get-CvadMePreference` | Lists items, or returns one by name or ID.  |
| `Remove-CvadMePreference` | Delete one of admin preferences by name. |
| `Set-CvadMePreference` | Set a preference value. |

### ProvisionedVirtualMachine

| Cmdlet | Description |
| --- | --- |
| `Invoke-CvadProvisionedVirtualMachineApplyUpdate` | Performs an immediate update of the configuration for a specific provisioned virtual machine. |
| `New-CvadProvisionedVirtualMachineConfigurationAndScheduleHardwareUpdate` | Create a configuration for a provisioned virtual machine and schedule a VM hardware update. |
| `Get-CvadProvisionedVirtualMachineConfigurationDeletePreview` | Get the provisioned virtual machine configuration delete preview. |
| `Get-CvadProvisionedVirtualMachineConfiguration` | Lists items, or returns one by name or ID.  |
| `New-CvadProvisionedVirtualMachineConfiguration` | Create a configuration version for a provisioned virtual machine. |
| `Remove-CvadProvisionedVirtualMachineConfiguration` | Delete a provisioned vm configuration. |
| `Get-CvadProvisionedVirtualMachine` | Lists items, or returns one by name or ID.  |
| `Reset-CvadProvisionedVirtualMachineProvVmOSDisk` | Performs an immediate reset of the OS disk for a specific provisioned virtual machine. |
| `Get-CvadProvisionedVirtualMachineProvisionedBackup` | Get all provisioned backups associated with the provisioned virtual machine. |
| `Confirm-CvadProvisionedVirtualMachineProvisioningOperationEvent` | Confirm provisioning operation events for a virtual machine. |
| `Invoke-CvadProvisionedVirtualMachineScheduleHardwareUpdate` | Schedule a hardware update for a provisioned VM. |
| `Invoke-CvadProvisionedVirtualMachineScheduleResetOSDisk` |  |
| `Invoke-CvadProvisionedVirtualMachineScheduleRestoreToBackup` |  |
| `Invoke-CvadProvisionedVirtualMachineScheduleTakeBackup` |  |
| `Search-CvadProvisionedVirtualMachine` | Perform an advanced search for Provisioned virtual machines. |
| `Set-CvadProvisionedVirtualMachine` | Changes the configuration for a specific provisioned virtual machine. |
| `Confirm-CvadProvisioningOperationEvent` | Confirm a MCS Operation Event. |
| `Remove-CvadProvisioningOperationEvent` | Remove a MCS Operation Event. |
| `Search-CvadProvisioningOperationEvent` | Perform an advanced search for MCS Operation Event. |

### ProvisioningSchemes

| Cmdlet | Description |
| --- | --- |
| `Get-CvadProvisioningSchemeConfigurationDeletePreview` | Get the provisioning scheme configuration delete preview. |
| `Get-CvadProvisioningSchemeConfiguration` | Lists items, or returns one by name or ID.  |
| `New-CvadProvisioningSchemeConfiguration` | Create a configuration version for a provisioning scheme. |
| `Remove-CvadProvisioningSchemeConfiguration` | Delete a provisioning scheme configuration. |
| `Get-CvadProvisioningSchemeDetail` | Get the details of a provisioning scheme. |
| `Get-CvadProvisioningScheme` | Get the details of a provisioning scheme. |
| `Get-CvadProvisioningSchemeProvisionedVirtualMachineConfigurationResultantSet` | Provides the ability get the resultant configuration properties for virtual machine created using Machine Creation Services. This merges properties at the provisioning scheme level with those set on a machine with Set-ProvVM specifically. |
| `Get-CvadProvisioningSchemeProvisionedVirtualMachineProvisionedBackup` | Get all provisioned backups associated with the provisioned virtual machine. |
| `Invoke-CvadProvisioningSchemeProvisionedVirtualMachineScheduleRestoreToBackup` |  |
| `Confirm-CvadProvisioningSchemeProvisioningOperationEvent` | Confirm provisioning operation events for a provisioning scheme. |
| `Invoke-CvadProvisioningSchemeScheduleHardwareUpdate` | Schedule a hardware update for a machine catalog. |
| `Invoke-CvadProvisioningSchemeScheduleTakeBackup` | Schedule a maintenance cycle to take backup for all virtual machines in the provisioning scheme. |
| `Search-CvadProvisioningScheme` | Perform an advanced search for Provisioning Scheme. |
| `Get-CvadProvisioningSchemeTask` | Get tasks associated with a provisioning scheme. |
| `Confirm-CvadProvisioningSchemeVirtualMachineProvisioningOperationEvent` | Confirm specific provisioning operation events for virtual machines in a provisioning scheme. |

### PvsStreaming

| Cmdlet | Description |
| --- | --- |
| `Test-CvadPvsStreamingDeviceCollectionName` | Test the existence of a device collection by name. |
| `Get-CvadPvsStreamingSite` | Get the list of PVS sites. |
| `Get-CvadPvsStreamingStore` | Get the list of PVS stores. |
| `Get-CvadPvsStreamingVDisk` | Get the list of PVS vDisks. |

### RebootSchedules

| Cmdlet | Description |
| --- | --- |
| `Get-CvadRebootSchedule` | Get all reboot schedules in the site. |

### Recommendations

| Cmdlet | Description |
| --- | --- |
| `Get-CvadRecommendation` | Get all the recommendations. |
| `Set-CvadRecommendation` | Set the state of a list of recommendations. |

### Sessions

| Cmdlet | Description |
| --- | --- |
| `Get-CvadSessionApplication` | Get the list of applications running within a session. |
| `Disconnect-CvadSession` | Disconnect a session. |
| `Get-CvadSession` | Lists items, or returns one by name or ID.  |
| `Hide-CvadSession` | Hide a session |
| `Invoke-CvadSessionLogoff` | Logoff a session. |
| `Get-CvadSessionMachine` | Get the details of the machine on which a session is running. |
| `Send-CvadSessionMessage` | Send a message to a session. |
| `Start-CvadSessionRecording` | start recording for a session. |
| `Get-CvadSessionRecordingStatus` | get session recording status of a session. |
| `Stop-CvadSessionRecording` | stop recording for a session. |
| `Search-CvadSession` | Perform an advanced search for sessions. |
| `Invoke-CvadSessionUnhide` | Unhide a session |
| `Get-CvadSessionV2` | The V2 of get all sessions in the site. |

### Sites

| Cmdlet | Description |
| --- | --- |
| `Test-CvadObjectNameExists` | Check for the existence of an object. |
| `Get-CvadSiteErrorWarning` | Get number of errors and warnings for the specified objects in the site. |
| `Get-CvadSite` | Lists items, or returns one by name or ID.  |
| `Get-CvadSiteMultipleRemotePCAssignment` | Get multi-user auto-assignment for Remote PC Access. |
| `Set-CvadSiteMultipleRemotePCAssignment` | Update multi-user auto-assignment for Remote PC Access. |
| `Get-CvadSiteSessionsTrend` | Get the sessions trend |
| `Get-CvadSiteSetting` | Get the settings for the site. |
| `Set-CvadSiteSetting` | Update the site settings. |
| `Get-CvadSiteStatus` | Get the status of a site. |
| `Test-CvadSite` | Run tests on a site and create a test report. |
| `Get-CvadSiteTestReport` | Get the most recent test report. |
| `Get-CvadSiteUpgradePackageVersion` | Get the latest released VDA upgrade package versions in the site. |

### StoreFrontServers

| Cmdlet | Description |
| --- | --- |
| `Get-CvadStoreFrontServerDeliveryGroup` | GET delivery groups details for a Storefront |
| `Get-CvadStoreFrontServer` | Lists items, or returns one by name or ID.  |
| `New-CvadStoreFrontServer` | Create a StoreFront server. |
| `Remove-CvadStoreFrontServer` | Delete a StoreFront server from the site. |
| `Set-CvadStoreFrontServer` | Update a StoreFront server. |

### Tags

| Cmdlet | Description |
| --- | --- |
| `Get-CvadTagApplication` | Get the applications associated with a tag. |
| `Get-CvadTagApplicationGroup` | Get the application groups associated with a tag. |
| `Set-CvadTagApplication` | Associate a tag with applications. |
| `Get-CvadTagDeliveryGroup` | Get the delivery groups associated with a tag. |
| `Set-CvadTagDeliveryGroup` | Associate a tag with delivery groups. |
| `Get-CvadTagDesktop` | Get the desktops( entitlement policy rules) associated with a tag. |
| `Get-CvadTag` | Lists items, or returns one by name or ID.  |
| `Get-CvadTagMachineCatalog` | Get the machine catalogs associated with a tag. |
| `Get-CvadTagMachine` | Get the machines associated with a tag. |
| `New-CvadTag` | Create a tag. |
| `Remove-CvadTag` | Delete a tag. |
| `Set-CvadTag` | Update a tag. |

### Tasks

| Cmdlet | Description |
| --- | --- |
| `Get-CvadTask` | Lists items, or returns one by name or ID.  |
| `Remove-CvadTask` | Delete a task. |
| `Restart-CvadTask` | Restart a task. |
| `Search-CvadTask` | Perform an advanced search for tasks. |
| `Set-CvadTask` | Update a task. |
| `Stop-CvadTask` | Cancel a task. |
| `Get-CvadTaskSubJob` | List sub jobs of a task. |
| `Search-CvadTaskSubJob` | Perform an advanced search for task sub jobs. |

### TimeZones

| Cmdlet | Description |
| --- | --- |
| `Get-CvadTimeZoneAll` | Get a list of time zones supported by the site. |

### Zones

| Cmdlet | Description |
| --- | --- |
| `Get-CvadZone` | Lists items, or returns one by name or ID.  |
| `Add-CvadZoneItem` | Add items into a zone. |
| `Move-CvadZoneItem` | Move items into a zone. |
| `Remove-CvadZoneItem` | Remove items from a zone. |
| `New-CvadZone` | Create a zone. |
| `Remove-CvadZone` | Delete a zone. |
| `Search-CvadZone` | Perform a basic search for zoned items. |
| `Set-CvadZone` | Edit a zone. |

## Repository layout

```
Citrix.Cvad/
  Citrix.Cvad.psd1      Module manifest
  Citrix.Cvad.psm1      Loads the files below and exports the public cmdlets
  LICENSE
  README.md
  private/              Private helper (priv_Invoke-CvadRequest.ps1)
  public/               One file per cmdlet (func_<Verb-Noun>.ps1)
```

The module loads every `priv_*.ps1` file, then every `func_*.ps1` file, and exports a function for each public file. Keep `FunctionsToExport` in the manifest in step with the files in `public/`.

## Verbose logging

Add `-Verbose` to any cmdlet to see what it is doing. Each line has this form:

```
timestamp,OperationId,Level,Message
```

`Level` is `Information`, `Success` or `Error`. The log never contains passwords or tokens.

## Security notes

- The module never stores your password. Only the token is kept, as a `SecureString`, and it is converted to plain text only while a request header is built. On macOS and Linux .NET does not encrypt `SecureString` in memory.
- The token and every request go over HTTPS only; a base address that does not start with `https://` is refused.
- The connection lives in the memory of the PowerShell process, so every script in that process that imports this module shares it. Run `Disconnect-Cvad` when you are finished.

## License

MIT. See [LICENSE](LICENSE).
