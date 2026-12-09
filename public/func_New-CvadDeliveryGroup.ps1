function New-CvadDeliveryGroup
{
<#
    .SYNOPSIS
        Create a delivery group.

    .DESCRIPTION
        Create a delivery group.

        API operation: POST /DeliveryGroups (DeliveryGroups_CreateDeliveryGroup).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Name
        The name of the new delivery group.

    .PARAMETER AdminFolder
        The admin folder in which the delivery group should be created.

    .PARAMETER Applications
        Request object for adding applications to a delivery group. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER UserManagement
        User management model to use for a delivery group. Allowed values: Unknown, CloudLibrary, Studio.

    .PARAMETER DeliveryType
        Types of resources delivered from a delivery group. Allowed values: Unknown, DesktopsOnly, DesktopsAndApps, AppsOnly.

    .PARAMETER Description
        A description for this delivery group useful for administrators of the site.

    .PARAMETER Desktops
        List of desktop resources to publish on the delivery group.

    .PARAMETER Enabled
        Whether the delivery group should be in the enabled state; all resources published on disabled delivery groups do not appear to users.

    .PARAMETER InMaintenanceMode
        Whether the delivery group should be created in maintenance mode; a delivery group in maintenance mode will not allow users to connect or reconnect to machines in the delivery group.

    .PARAMETER MachineCatalogs
        List of machine catalogs from which to assign machines to the newly created delivery group.

    .PARAMETER SessionSupport
        Quantity of sessions supported per-machine. Allowed values: Unknown, SingleSession, MultiSession.

    .PARAMETER SharingKind
        How machines are shared. Allowed values: Unknown, Private, Shared.

    .PARAMETER IsRemotePC
        Optional, specifies whether this is to be a Remote PC delivery group. Default comes from the machine catalog, only needs to be specified when creating a delivery group without machine catalog.

    .PARAMETER MinimumFunctionalLevel
        Functional level for VDAs. Allowed values: Unknown, L5, LMIN, L7, L7_6, L7_7, L7_8, L7_9, L7_20, L7_25, L7_30, L7_34, LMAX.

    .PARAMETER RequireUserHomeZone
        Whether to require the resources from this delivery group to launch within the user's home zone.

    .PARAMETER Scopes
        Administrative scopes which the newly created delivery group will be a part of.

    .PARAMETER Tenants
        Tenant(s) to associate the delivery group with.

    .PARAMETER AppProtectionKeyLoggingRequired
        Specifies whether key logging app protection is required.

    .PARAMETER AppProtectionScreenCaptureRequired
        Specifies whether screen capture app protection is required.

    .PARAMETER AppAccessPolicy
        Request object for the app access rules attached to a delivery group. When the delivery group type=AppsOnly and SharingKind=Private, this turns into New-BrokerAppAssignmentPolicyRule. When type=(AppsOnly or DesktopsAndApps) and SharingKind=Shared, this turns into New-BrokerAppEntitlementPolicyRule. When type=DesktopsOnly and SharingKind=Private, it is not allowed to specify this policy. The combination of type=AppsAndDesktops and SharingKind=Private is also not allowed. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER AutomaticPowerOnForAssigned
        Whether assigned (Private) machines in the delivery group should be automatically powered-on at the start of peak time periods.

    .PARAMETER AutomaticPowerOnForAssignedDuringPeak
        Whether assigned (Private) machines in the delivery group should be automatically powered-on throughout peak time periods.

    .PARAMETER AutoScaleEnabled
        Whether auto-scale is enabled for the delivery group.

    .PARAMETER RestrictAutoscaleTag
        Specifies the tag used to restrict autoscale.

    .PARAMETER ColorDepth
        Color depth of HDX session. Allowed values: Unknown, FourBit, EightBit, SixteenBit, TwentyFourBit.

    .PARAMETER DefaultDesktopIcon
        Default icon to use for desktops published from the delivery group.

    .PARAMETER DefaultDesktopPublishedName
        Default published name to use for desktops published from the delivery group.

    .PARAMETER HdxSslEnabled
        Whether connections to machines in the delivery group will use SSL.

    .PARAMETER LingerSettings
        Request object for session prelaunch and lingering settings. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER OffPeakBufferSizePercent
        The percentage of machines in the delivery group that should be kept available in an idle state outside peak hours.

    .PARAMETER OffPeakDisconnectAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER OffPeakDisconnectTimeoutMinutes
        The number of minutes before the configured action should be performed after a user session disconnects outside peak hours.

    .PARAMETER OffPeakExtendedDisconnectAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER OffPeakExtendedDisconnectTimeoutMinutes
        The number of minutes before the second configured action should be performed after a user session disconnects outside peak hours.

    .PARAMETER OffPeakLogOffAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER OffPeakLogOffTimeoutMinutes
        The number of minutes before the configured action should be performed after a user session ends outside peak hours.

    .PARAMETER LimitSecondsToForceLogOffUserDuringPeak
        Represents the number of seconds that must elapsed before the active sessions on the draining machines belonging to the delivery group are logged off, during peak time.

    .PARAMETER LimitSecondsToForceLogOffUserDuringOffPeak
        represents the number of seconds that must elapsed before the active sessions on the draining machines belonging to the delivery group are logged off, during off-peak.

    .PARAMETER LogOffWarningMessage
        The warning message to display to users in active sessions prior to logging off users, whether in peak time or off-peak.

    .PARAMETER LogOffWarningTitle
        The title of the warning message dialog.

    .PARAMETER LoadBalanceType
        Load Balance Type Allowed values: Unknown, Vertical, Horizontal, None.

    .PARAMETER RestrictAutoscaleMinIdleUntaggedPercentDuringPeak
        The percentage that the number of untagged single-session machines in an idle state, or for multi-session machines, the untagged available load capacity must fall below before Autoscale powers on and manages 'tagged' machines, as per policy, in peak time. If the number of untagged machines in an idle state, or the untagged available load capacity goes above this threshold value, Autoscale will attempt to shut down 'tagged' machines.

    .PARAMETER RestrictAutoscaleMinIdleUntaggedPercentDuringOffPeak
        The percentage that the number of untagged single-session machines in an idle state, or for multi-session machines, the untagged available load capacity must fall below before Autoscale powers on and manages 'tagged' machines, as per policy, in off-peak. If the number of untagged machines in an idle state, or the untagged available load capacity goes above this threshold value, Autoscale will attempt to shut down 'tagged' machines.

    .PARAMETER AutoscaleLogOffReminderEnabled
        Boolean value indicating whether the warning messages should be sent on an interval to nudge a logoff should be sent on an interval when autoscale is enabled.

    .PARAMETER AutoscaleLogOffReminderIntervalSecondsOffPeak
        Represents the time interval at which messages are sent to the user during off peak time when autoscale is enabled. This message will nudge users to log off instead of forcibly logging them off.

    .PARAMETER AutoscaleLogOffReminderIntervalSecondsPeak
        Represents the time interval at which messages are sent to the user during peak time when autoscale is enabled. This message will nudge users to log off instead of forcibly logging them off.

    .PARAMETER PeakAutoscaleAssignedPowerOnIdleTimeoutMinutes
        The number of minutes before the configured action is performed on an assigned machine previously started by autoscale that subsequently remains unused.

    .PARAMETER PeakAutoscaleAssignedPowerOnIdleAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER AutoscaleLogOffReminderMessage
        Notification message to display to users in active sessions belonging to machines needed by Autoscale for shutdown.

    .PARAMETER AutoscaleLogOffReminderTitle
        Notification message dialog title displayed when Autoscale issues a logoff reminder request.

    .PARAMETER PeakBufferSizePercent
        The percentage of machines in the delivery group that should be kept available in an idle state in peak hours.

    .PARAMETER PeakDisconnectAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER PeakDisconnectTimeoutMinutes
        The number of minutes before the configured action should be performed after a user session disconnects in peak hours.

    .PARAMETER PeakExtendedDisconnectAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER PeakExtendedDisconnectTimeoutMinutes
        The number of minutes before the second configured action should be performed after a user session disconnects in peak hours.

    .PARAMETER PeakLogOffAction
        Hosting actions which may be taken when a session change occurs on a machine. Allowed values: Unknown, Nothing, Suspend, Shutdown.

    .PARAMETER PeakLogOffTimeoutMinutes
        The number of minutes before the configured action should be performed after a user session ends in peak hours.

    .PARAMETER DisconnectPeakIdleSessionAfterSeconds
        Specifies the time in seconds after which an idle session belonging to the delivery group is disconnected during peak time.

    .PARAMETER DisconnectOffPeakIdleSessionAfterSeconds
        Specifies the time in seconds after which an idle session belonging to the delivery group is disconnected during off-peak time.

    .PARAMETER LogoffPeakDisconnectedSessionAfterSeconds
        Specifies the time in seconds after which a disconnected session belonging to the delivery group is terminated during peak time.

    .PARAMETER LogoffOffPeakDisconnectedSessionAfterSeconds
        Specifies the time in seconds after which a disconnected session belonging to the delivery group is terminated during off-peak time.

    .PARAMETER AutoscaleScaleDownActionDuringPeak
        Allowed values: Shutdown, Suspend.

    .PARAMETER AutoscaleScaleDownActionDuringOffPeak
        Allowed values: Shutdown, Suspend.

    .PARAMETER PrelaunchSettings
        Request object for session prelaunch and lingering settings. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER PowerTimeSchemes
        Power management time schemes. No two schemes for the same delivery group may cover the same day of the week.

    .PARAMETER PowerOffDelayMinutes
        Delay before machines are powered off, when scaling down. Specified in minutes. Applies only to multi-session machines.

    .PARAMETER MachineCost
        Indicates the estimated per-hour cost for machines in the delivery group, as set by the administrator.

    .PARAMETER MachineLogOnType
        Data contract for MachineLogOnType. Allowed values: ActiveDirectory, LocalMappedAccount, AzureAD, HybridAzureAD, Unknown.

    .PARAMETER ProductCode
        The product code of the delivery group.

    .PARAMETER ReuseMachinesWithoutShutdownInOutage
        Whether machines will be reused without a shutdown in case of an outage.

    .PARAMETER LicenseModel
        Types of license. Allowed values: Unknown, None, Concurrent, UserDevice.

    .PARAMETER ProtocolPriority
        A list of protocols in the order in which they should be attempted for use during connection.

    .PARAMETER RebootSchedules
        Reboot schedules. No two schedules for the same delivery group may cover the same day of the week.

    .PARAMETER SecureIcaRequired
        Whether HDX connections to machines in the delivery group require the use of the SecureICA protocol.

    .PARAMETER SettlementPeriodBeforeAutoShutdownSeconds
        Time after a session ends during which automatic shutdown requests (for example, shutdown after use, idle pool management) are deferred. Any outstanding shutdown request takes effect after the settlement period expires. This is typically used to configure time to allow logoff scripts to complete.

    .PARAMETER SettlementPeriodBeforeUseSeconds
        Idle period before a machine can be selected to host a new session after registration or the end of a previous session. This is typically used to allow a machine to become idle following processing associated with start-up or logoff actions. A machine may still be selected during the idle period if no other machine is available for immediate use.

    .PARAMETER ShutdownDesktopsAfterUse
        Whether machines in this delivery group should be automatically shut down when each user session completes.

    .PARAMETER SimpleAccessPolicy
        Request object for a simplified access policy for delivery groups. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER StoreFrontServersForHostedReceiver
        List of StoreFront server addresses to configure within hosted receivers that are delivered from the delivery group.

    .PARAMETER TimeZoneProperty
        The time zone in which this delivery group's machines reside.

    .PARAMETER TurnOnAddedMachines
        Whether to attempt to power on machines when they are added to the delivery group.

    .PARAMETER ZonePreferences
        Ordered list of zone preferences to be applied when launching resources from this delivery group.

    .PARAMETER Metadata
        The metadata of the new delivery group.

    .PARAMETER PolicySetGuid
        The GUID of the policy set assigned to this desktop group.

    .PARAMETER RequiredSleepCapability
        The sleep capability of this desktop group. Allowed values: Unknown, None, Suspend.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER DetailResponseRequired
        Identify if the API need to return detail info in response model. Set to false will improve performance with return basic delivery group info.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> New-CvadDeliveryGroup -Name 'Example' -WhatIf

        Create a delivery group. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> New-CvadDeliveryGroup -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> New-CvadDeliveryGroup -Name 'Example' -Async -WhatIf

        Starts the operation as a background job and returns the job ID. Follow it with Get-CvadJob.

    .INPUTS
        None

    .OUTPUTS
        System.Management.Automation.PSCustomObject

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.

    .LINK
        Connect-Cvad

    .LINK
        https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis
#>
    [CmdletBinding(DefaultParameterSetName = 'Properties', SupportsShouldProcess, ConfirmImpact = 'Medium', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AdminFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$Applications,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'CloudLibrary', 'Studio')]
        [string]$UserManagement,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'DesktopsOnly', 'DesktopsAndApps', 'AppsOnly')]
        [string]$DeliveryType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Desktops,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$InMaintenanceMode,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$MachineCatalogs,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'SingleSession', 'MultiSession')]
        [string]$SessionSupport,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Private', 'Shared')]
        [string]$SharingKind,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsRemotePC,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'L5', 'LMIN', 'L7', 'L7_6', 'L7_7', 'L7_8', 'L7_9', 'L7_20', 'L7_25', 'L7_30', 'L7_34', 'LMAX')]
        [string]$MinimumFunctionalLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$RequireUserHomeZone,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tenants,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AppProtectionKeyLoggingRequired,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AppProtectionScreenCaptureRequired,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$AppAccessPolicy,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutomaticPowerOnForAssigned,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutomaticPowerOnForAssignedDuringPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutoScaleEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$RestrictAutoscaleTag,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'FourBit', 'EightBit', 'SixteenBit', 'TwentyFourBit')]
        [string]$ColorDepth,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DefaultDesktopIcon,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DefaultDesktopPublishedName,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$HdxSslEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$LingerSettings,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$OffPeakBufferSizePercent,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$OffPeakDisconnectAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$OffPeakDisconnectTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$OffPeakExtendedDisconnectAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$OffPeakExtendedDisconnectTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$OffPeakLogOffAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$OffPeakLogOffTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$LimitSecondsToForceLogOffUserDuringPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$LimitSecondsToForceLogOffUserDuringOffPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$LogOffWarningMessage,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$LogOffWarningTitle,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Vertical', 'Horizontal', 'None')]
        [string]$LoadBalanceType,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$RestrictAutoscaleMinIdleUntaggedPercentDuringPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$RestrictAutoscaleMinIdleUntaggedPercentDuringOffPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutoscaleLogOffReminderEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$AutoscaleLogOffReminderIntervalSecondsOffPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$AutoscaleLogOffReminderIntervalSecondsPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PeakAutoscaleAssignedPowerOnIdleTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$PeakAutoscaleAssignedPowerOnIdleAction,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AutoscaleLogOffReminderMessage,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AutoscaleLogOffReminderTitle,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PeakBufferSizePercent,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$PeakDisconnectAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PeakDisconnectTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$PeakExtendedDisconnectAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PeakExtendedDisconnectTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Nothing', 'Suspend', 'Shutdown')]
        [string]$PeakLogOffAction,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PeakLogOffTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$DisconnectPeakIdleSessionAfterSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$DisconnectOffPeakIdleSessionAfterSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$LogoffPeakDisconnectedSessionAfterSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$LogoffOffPeakDisconnectedSessionAfterSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Shutdown', 'Suspend')]
        [string]$AutoscaleScaleDownActionDuringPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Shutdown', 'Suspend')]
        [string]$AutoscaleScaleDownActionDuringOffPeak,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$PrelaunchSettings,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$PowerTimeSchemes,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PowerOffDelayMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [double]$MachineCost,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('ActiveDirectory', 'LocalMappedAccount', 'AzureAD', 'HybridAzureAD', 'Unknown')]
        [string]$MachineLogOnType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ProductCode,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ReuseMachinesWithoutShutdownInOutage,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'None', 'Concurrent', 'UserDevice')]
        [string]$LicenseModel,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$ProtocolPriority,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$RebootSchedules,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SecureIcaRequired,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$SettlementPeriodBeforeAutoShutdownSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$SettlementPeriodBeforeUseSeconds,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShutdownDesktopsAfterUse,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$SimpleAccessPolicy,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$StoreFrontServersForHostedReceiver,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$TimeZoneProperty,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$TurnOnAddedMachines,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$ZonePreferences,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PolicySetGuid,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'None', 'Suspend')]
        [string]$RequiredSleepCapability,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [bool]$DetailResponseRequired,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$Locale,
        [Parameter()]
        [switch]$Async
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "DeliveryGroups_CreateDeliveryGroup"; $zMethod = 'POST'; $zPath = '/DeliveryGroups'; $zRequiresSite = $true
        $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start $cmdName (ParameterSet: $($PSCmdlet.ParameterSetName)).")
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Begin block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Begin block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
    process
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start process block.")
            $zPathValues = @{}
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('DetailResponseRequired')) { $zQuery['detailResponseRequired'] = [bool]$DetailResponseRequired }
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            $zBody = $null
            if ($PSBoundParameters.ContainsKey('Body'))
            {
                if ($Body -is [string]) { $zBody = $Body }
                else { $zBody = ConvertTo-Json -InputObject $Body -Depth 20 -Compress }
            }
            if (-not $PSBoundParameters.ContainsKey('Body'))
            {
                $zBodyTable = [ordered]@{}
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('AdminFolder')) { $zBodyTable['AdminFolder'] = $AdminFolder }
                if ($PSBoundParameters.ContainsKey('Applications')) { $zBodyTable['Applications'] = $Applications }
                if ($PSBoundParameters.ContainsKey('UserManagement')) { $zBodyTable['UserManagement'] = $UserManagement }
                if ($PSBoundParameters.ContainsKey('DeliveryType')) { $zBodyTable['DeliveryType'] = $DeliveryType }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('Desktops')) { $zBodyTable['Desktops'] = $Desktops }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('InMaintenanceMode')) { $zBodyTable['InMaintenanceMode'] = $InMaintenanceMode }
                if ($PSBoundParameters.ContainsKey('MachineCatalogs')) { $zBodyTable['MachineCatalogs'] = $MachineCatalogs }
                if ($PSBoundParameters.ContainsKey('SessionSupport')) { $zBodyTable['SessionSupport'] = $SessionSupport }
                if ($PSBoundParameters.ContainsKey('SharingKind')) { $zBodyTable['SharingKind'] = $SharingKind }
                if ($PSBoundParameters.ContainsKey('IsRemotePC')) { $zBodyTable['IsRemotePC'] = $IsRemotePC }
                if ($PSBoundParameters.ContainsKey('MinimumFunctionalLevel')) { $zBodyTable['MinimumFunctionalLevel'] = $MinimumFunctionalLevel }
                if ($PSBoundParameters.ContainsKey('RequireUserHomeZone')) { $zBodyTable['RequireUserHomeZone'] = $RequireUserHomeZone }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('AppProtectionKeyLoggingRequired')) { $zBodyTable['AppProtectionKeyLoggingRequired'] = $AppProtectionKeyLoggingRequired }
                if ($PSBoundParameters.ContainsKey('AppProtectionScreenCaptureRequired')) { $zBodyTable['AppProtectionScreenCaptureRequired'] = $AppProtectionScreenCaptureRequired }
                if ($PSBoundParameters.ContainsKey('AppAccessPolicy')) { $zBodyTable['AppAccessPolicy'] = $AppAccessPolicy }
                if ($PSBoundParameters.ContainsKey('AutomaticPowerOnForAssigned')) { $zBodyTable['AutomaticPowerOnForAssigned'] = $AutomaticPowerOnForAssigned }
                if ($PSBoundParameters.ContainsKey('AutomaticPowerOnForAssignedDuringPeak')) { $zBodyTable['AutomaticPowerOnForAssignedDuringPeak'] = $AutomaticPowerOnForAssignedDuringPeak }
                if ($PSBoundParameters.ContainsKey('AutoScaleEnabled')) { $zBodyTable['AutoScaleEnabled'] = $AutoScaleEnabled }
                if ($PSBoundParameters.ContainsKey('RestrictAutoscaleTag')) { $zBodyTable['RestrictAutoscaleTag'] = $RestrictAutoscaleTag }
                if ($PSBoundParameters.ContainsKey('ColorDepth')) { $zBodyTable['ColorDepth'] = $ColorDepth }
                if ($PSBoundParameters.ContainsKey('DefaultDesktopIcon')) { $zBodyTable['DefaultDesktopIcon'] = $DefaultDesktopIcon }
                if ($PSBoundParameters.ContainsKey('DefaultDesktopPublishedName')) { $zBodyTable['DefaultDesktopPublishedName'] = $DefaultDesktopPublishedName }
                if ($PSBoundParameters.ContainsKey('HdxSslEnabled')) { $zBodyTable['HdxSslEnabled'] = $HdxSslEnabled }
                if ($PSBoundParameters.ContainsKey('LingerSettings')) { $zBodyTable['LingerSettings'] = $LingerSettings }
                if ($PSBoundParameters.ContainsKey('OffPeakBufferSizePercent')) { $zBodyTable['OffPeakBufferSizePercent'] = $OffPeakBufferSizePercent }
                if ($PSBoundParameters.ContainsKey('OffPeakDisconnectAction')) { $zBodyTable['OffPeakDisconnectAction'] = $OffPeakDisconnectAction }
                if ($PSBoundParameters.ContainsKey('OffPeakDisconnectTimeoutMinutes')) { $zBodyTable['OffPeakDisconnectTimeoutMinutes'] = $OffPeakDisconnectTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('OffPeakExtendedDisconnectAction')) { $zBodyTable['OffPeakExtendedDisconnectAction'] = $OffPeakExtendedDisconnectAction }
                if ($PSBoundParameters.ContainsKey('OffPeakExtendedDisconnectTimeoutMinutes')) { $zBodyTable['OffPeakExtendedDisconnectTimeoutMinutes'] = $OffPeakExtendedDisconnectTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('OffPeakLogOffAction')) { $zBodyTable['OffPeakLogOffAction'] = $OffPeakLogOffAction }
                if ($PSBoundParameters.ContainsKey('OffPeakLogOffTimeoutMinutes')) { $zBodyTable['OffPeakLogOffTimeoutMinutes'] = $OffPeakLogOffTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('LimitSecondsToForceLogOffUserDuringPeak')) { $zBodyTable['LimitSecondsToForceLogOffUserDuringPeak'] = $LimitSecondsToForceLogOffUserDuringPeak }
                if ($PSBoundParameters.ContainsKey('LimitSecondsToForceLogOffUserDuringOffPeak')) { $zBodyTable['LimitSecondsToForceLogOffUserDuringOffPeak'] = $LimitSecondsToForceLogOffUserDuringOffPeak }
                if ($PSBoundParameters.ContainsKey('LogOffWarningMessage')) { $zBodyTable['LogOffWarningMessage'] = $LogOffWarningMessage }
                if ($PSBoundParameters.ContainsKey('LogOffWarningTitle')) { $zBodyTable['LogOffWarningTitle'] = $LogOffWarningTitle }
                if ($PSBoundParameters.ContainsKey('LoadBalanceType')) { $zBodyTable['LoadBalanceType'] = $LoadBalanceType }
                if ($PSBoundParameters.ContainsKey('RestrictAutoscaleMinIdleUntaggedPercentDuringPeak')) { $zBodyTable['RestrictAutoscaleMinIdleUntaggedPercentDuringPeak'] = $RestrictAutoscaleMinIdleUntaggedPercentDuringPeak }
                if ($PSBoundParameters.ContainsKey('RestrictAutoscaleMinIdleUntaggedPercentDuringOffPeak')) { $zBodyTable['RestrictAutoscaleMinIdleUntaggedPercentDuringOffPeak'] = $RestrictAutoscaleMinIdleUntaggedPercentDuringOffPeak }
                if ($PSBoundParameters.ContainsKey('AutoscaleLogOffReminderEnabled')) { $zBodyTable['AutoscaleLogOffReminderEnabled'] = $AutoscaleLogOffReminderEnabled }
                if ($PSBoundParameters.ContainsKey('AutoscaleLogOffReminderIntervalSecondsOffPeak')) { $zBodyTable['AutoscaleLogOffReminderIntervalSecondsOffPeak'] = $AutoscaleLogOffReminderIntervalSecondsOffPeak }
                if ($PSBoundParameters.ContainsKey('AutoscaleLogOffReminderIntervalSecondsPeak')) { $zBodyTable['AutoscaleLogOffReminderIntervalSecondsPeak'] = $AutoscaleLogOffReminderIntervalSecondsPeak }
                if ($PSBoundParameters.ContainsKey('PeakAutoscaleAssignedPowerOnIdleTimeoutMinutes')) { $zBodyTable['PeakAutoscaleAssignedPowerOnIdleTimeoutMinutes'] = $PeakAutoscaleAssignedPowerOnIdleTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('PeakAutoscaleAssignedPowerOnIdleAction')) { $zBodyTable['PeakAutoscaleAssignedPowerOnIdleAction'] = $PeakAutoscaleAssignedPowerOnIdleAction }
                if ($PSBoundParameters.ContainsKey('AutoscaleLogOffReminderMessage')) { $zBodyTable['AutoscaleLogOffReminderMessage'] = $AutoscaleLogOffReminderMessage }
                if ($PSBoundParameters.ContainsKey('AutoscaleLogOffReminderTitle')) { $zBodyTable['AutoscaleLogOffReminderTitle'] = $AutoscaleLogOffReminderTitle }
                if ($PSBoundParameters.ContainsKey('PeakBufferSizePercent')) { $zBodyTable['PeakBufferSizePercent'] = $PeakBufferSizePercent }
                if ($PSBoundParameters.ContainsKey('PeakDisconnectAction')) { $zBodyTable['PeakDisconnectAction'] = $PeakDisconnectAction }
                if ($PSBoundParameters.ContainsKey('PeakDisconnectTimeoutMinutes')) { $zBodyTable['PeakDisconnectTimeoutMinutes'] = $PeakDisconnectTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('PeakExtendedDisconnectAction')) { $zBodyTable['PeakExtendedDisconnectAction'] = $PeakExtendedDisconnectAction }
                if ($PSBoundParameters.ContainsKey('PeakExtendedDisconnectTimeoutMinutes')) { $zBodyTable['PeakExtendedDisconnectTimeoutMinutes'] = $PeakExtendedDisconnectTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('PeakLogOffAction')) { $zBodyTable['PeakLogOffAction'] = $PeakLogOffAction }
                if ($PSBoundParameters.ContainsKey('PeakLogOffTimeoutMinutes')) { $zBodyTable['PeakLogOffTimeoutMinutes'] = $PeakLogOffTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('DisconnectPeakIdleSessionAfterSeconds')) { $zBodyTable['DisconnectPeakIdleSessionAfterSeconds'] = $DisconnectPeakIdleSessionAfterSeconds }
                if ($PSBoundParameters.ContainsKey('DisconnectOffPeakIdleSessionAfterSeconds')) { $zBodyTable['DisconnectOffPeakIdleSessionAfterSeconds'] = $DisconnectOffPeakIdleSessionAfterSeconds }
                if ($PSBoundParameters.ContainsKey('LogoffPeakDisconnectedSessionAfterSeconds')) { $zBodyTable['LogoffPeakDisconnectedSessionAfterSeconds'] = $LogoffPeakDisconnectedSessionAfterSeconds }
                if ($PSBoundParameters.ContainsKey('LogoffOffPeakDisconnectedSessionAfterSeconds')) { $zBodyTable['LogoffOffPeakDisconnectedSessionAfterSeconds'] = $LogoffOffPeakDisconnectedSessionAfterSeconds }
                if ($PSBoundParameters.ContainsKey('AutoscaleScaleDownActionDuringPeak')) { $zBodyTable['AutoscaleScaleDownActionDuringPeak'] = $AutoscaleScaleDownActionDuringPeak }
                if ($PSBoundParameters.ContainsKey('AutoscaleScaleDownActionDuringOffPeak')) { $zBodyTable['AutoscaleScaleDownActionDuringOffPeak'] = $AutoscaleScaleDownActionDuringOffPeak }
                if ($PSBoundParameters.ContainsKey('PrelaunchSettings')) { $zBodyTable['PrelaunchSettings'] = $PrelaunchSettings }
                if ($PSBoundParameters.ContainsKey('PowerTimeSchemes')) { $zBodyTable['PowerTimeSchemes'] = $PowerTimeSchemes }
                if ($PSBoundParameters.ContainsKey('PowerOffDelayMinutes')) { $zBodyTable['PowerOffDelayMinutes'] = $PowerOffDelayMinutes }
                if ($PSBoundParameters.ContainsKey('MachineCost')) { $zBodyTable['MachineCost'] = $MachineCost }
                if ($PSBoundParameters.ContainsKey('MachineLogOnType')) { $zBodyTable['MachineLogOnType'] = $MachineLogOnType }
                if ($PSBoundParameters.ContainsKey('ProductCode')) { $zBodyTable['ProductCode'] = $ProductCode }
                if ($PSBoundParameters.ContainsKey('ReuseMachinesWithoutShutdownInOutage')) { $zBodyTable['ReuseMachinesWithoutShutdownInOutage'] = $ReuseMachinesWithoutShutdownInOutage }
                if ($PSBoundParameters.ContainsKey('LicenseModel')) { $zBodyTable['LicenseModel'] = $LicenseModel }
                if ($PSBoundParameters.ContainsKey('ProtocolPriority')) { $zBodyTable['ProtocolPriority'] = $ProtocolPriority }
                if ($PSBoundParameters.ContainsKey('RebootSchedules')) { $zBodyTable['RebootSchedules'] = $RebootSchedules }
                if ($PSBoundParameters.ContainsKey('SecureIcaRequired')) { $zBodyTable['SecureIcaRequired'] = $SecureIcaRequired }
                if ($PSBoundParameters.ContainsKey('SettlementPeriodBeforeAutoShutdownSeconds')) { $zBodyTable['SettlementPeriodBeforeAutoShutdownSeconds'] = $SettlementPeriodBeforeAutoShutdownSeconds }
                if ($PSBoundParameters.ContainsKey('SettlementPeriodBeforeUseSeconds')) { $zBodyTable['SettlementPeriodBeforeUseSeconds'] = $SettlementPeriodBeforeUseSeconds }
                if ($PSBoundParameters.ContainsKey('ShutdownDesktopsAfterUse')) { $zBodyTable['ShutdownDesktopsAfterUse'] = $ShutdownDesktopsAfterUse }
                if ($PSBoundParameters.ContainsKey('SimpleAccessPolicy')) { $zBodyTable['SimpleAccessPolicy'] = $SimpleAccessPolicy }
                if ($PSBoundParameters.ContainsKey('StoreFrontServersForHostedReceiver')) { $zBodyTable['StoreFrontServersForHostedReceiver'] = $StoreFrontServersForHostedReceiver }
                if ($PSBoundParameters.ContainsKey('TimeZoneProperty')) { $zBodyTable['TimeZone'] = $TimeZoneProperty }
                if ($PSBoundParameters.ContainsKey('TurnOnAddedMachines')) { $zBodyTable['TurnOnAddedMachines'] = $TurnOnAddedMachines }
                if ($PSBoundParameters.ContainsKey('ZonePreferences')) { $zBodyTable['ZonePreferences'] = $ZonePreferences }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('PolicySetGuid')) { $zBodyTable['PolicySetGuid'] = $PolicySetGuid }
                if ($PSBoundParameters.ContainsKey('RequiredSleepCapability')) { $zBodyTable['RequiredSleepCapability'] = $RequiredSleepCapability }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Create a delivery group'
            $zTarget = $zPath
            if ($zPathValues.Count -gt 0) { $zTarget = (@($zPathValues.Values | ForEach-Object { [string]$_ }) -join ', ') }
            if (-not $PSCmdlet.ShouldProcess($zTarget, $zAction))
            {
                $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Skipped $zMethod $zPath for $zTarget (ShouldProcess).")
                return
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; RequiresSite = $zRequiresSite; ExtraHeaders = $zExtra }
            if ($PSBoundParameters.ContainsKey('SiteId')) { $zArgs['SiteId'] = $SiteId }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            $zResult = Invoke-CvadRequest @zArgs
            $zCount = 0
            if ($null -ne $zResult)
            {
                $zItems = $null
                if ($zResult -isnot [string] -and $zResult.PSObject.Properties['Items']) { $zItems = $zResult.PSObject.Properties['Items'] }
                if ($zItems)
                {
                    foreach ($zItem in @($zItems.Value))
                    {
                        $zCount++
                        $PSCmdlet.WriteObject($zItem)
                    }
                    $zToken = $zResult.PSObject.Properties['ContinuationToken']
                    if ($zToken -and -not [string]::IsNullOrEmpty([string]$zToken.Value))
                    {
                        $PSCmdlet.WriteWarning("More results are available (continuation token: $($zToken.Value)).")
                    }
                }
                else
                {
                    $zCount = 1
                    $PSCmdlet.WriteObject($zResult)
                }
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Returned $zCount object(s).")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,Process block completed in $($sw.ElapsedMilliseconds) ms.")
        }
        catch
        {
            $err = $_
            $statusCode = $null
            $retryAfter = $null
            $resp = $err.Exception.Response
            if ($resp)
            {
                $statusCode = [int]$resp.StatusCode
                if ($statusCode -eq 429)
                {
                    if ($resp.Headers -is [System.Net.WebHeaderCollection])
                    {
                        $retryAfter = $resp.Headers['Retry-After']
                    }
                    elseif ($resp.Headers.RetryAfter -and $resp.Headers.RetryAfter.Delta)
                    {
                        $retryAfter = $resp.Headers.RetryAfter.Delta.TotalSeconds
                    }
                }
            }
            $detail = $err.Exception.Message
            $errorBody = $null
            if ($err.ErrorDetails -and $err.ErrorDetails.Message)
            {
                $errorBody = [string]$err.ErrorDetails.Message
            }
            elseif ($resp -and ($resp | Get-Member -Name GetResponseStream -ErrorAction SilentlyContinue))
            {
                try
                {
                    $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
                    $errorBody = $reader.ReadToEnd()
                    $reader.Dispose()
                }
                catch
                {
                    $errorBody = $null
                }
            }
            if ($statusCode) { $detail = 'HTTP {0}: {1}' -f $statusCode, $detail }
            if ($errorBody)
            {
                $errorBody = ($errorBody -replace '\s+', ' ').Trim()
                if ($errorBody.Length -gt 500) { $errorBody = $errorBody.Substring(0, 500) }
                $detail = '{0} - {1}' -f $detail, $errorBody
            }
            if ($retryAfter) { $detail = '{0} (rate limited, retry after {1} s)' -f $detail, $retryAfter }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,Process block failed: $detail")
            $PSCmdlet.ThrowTerminatingError($err)
        }
        finally
        {
            $sw.Stop()
        }
    }
    end
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Start end block.")
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Success,End block completed in $($sw.ElapsedMilliseconds) ms. Finished $cmdName.")
        }
        catch
        {
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Error,End block failed: $($_.Exception.Message)")
            $PSCmdlet.ThrowTerminatingError($_)
        }
        finally
        {
            $sw.Stop()
        }
    }
}
