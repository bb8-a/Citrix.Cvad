function Set-CvadDeliveryGroupRebootSchedule
{
<#
    .SYNOPSIS
        Update a reboot schedule for a delivery group.

    .DESCRIPTION
        Update a reboot schedule for a delivery group.

        API operation: PATCH /DeliveryGroups/{nameOrId}/RebootSchedules/{scheduleNameOrId} (DeliveryGroups_PatchDeliveryGroupRebootSchedule).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER DeliveryGroup
        Name or ID of the delivery group. If the delivery group is present in a delivery group folder, specify the name in this format: {delivery group folder path plus delivery group name}. For example, FolderName1|FolderName2|DeliveryGroupName. Accepts pipeline input by property name.

    .PARAMETER Schedule
        Name or ID of the reboot schedule to update.

    .PARAMETER Id
        Id of the reboot schedule. needs to be globally unique

    .PARAMETER Name
        A friendly name for the reboot schedule.

    .PARAMETER RebootDurationMinutes
        Approximate maximum number of minutes over which the scheduled reboot cycle runs.

    .PARAMETER Day
        Days to use for a reboot schedule. Allowed values: Unknown, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday.

    .PARAMETER DaysInWeek
        For weekly cycles, days of the week on which the scheduled reboot cycle starts.

    .PARAMETER WeekInMonth
        Weeks to use for a reboot schedule. Allowed values: Unknown, First, Second, Third, Fourth, Last.

    .PARAMETER DayInMonth
        Days to use for a reboot schedule. Allowed values: Unknown, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday.

    .PARAMETER Description
        An optional description for the reboot schedule.

    .PARAMETER Enabled
        Indicates whether the reboot schedule is enabled.

    .PARAMETER IgnoreMaintenanceMode
        Indicates whether the reboot schedule is active for maintained machines.

    .PARAMETER UseNaturalReboot
        Indicates whether the reboot will be a natural reboot, where the machines will be rebooted when they have no sessions. Once UseNaturalReboot is set to true, RebootDurationMinutes won't have any effect.

    .PARAMETER Frequency
        Reboot schedule frequency Allowed values: Unknown, Daily, Weekly, Monthly, Once.

    .PARAMETER FrequencyFactor
        The frequency factor for the schedule.

    .PARAMETER RestrictToTag
        If set, the reboot schedule only applies to machines in the delivery group with the specified tag.

    .PARAMETER StartDate
        The date on which the schedule is expected to firstly run. RFC 3339 compatible format.

    .PARAMETER StartTime
        Time of day at which the scheduled reboot cycle starts. RFC 3339 compatible format.

    .PARAMETER WarningDurationMinutes
        Time prior to the start of a machine reboot at which a warning message is displayed to all the users on the machine.

    .PARAMETER WarningMessage
        Warning message displayed in user sessions on a machine scheduled for reboot.

    .PARAMETER WarningRepeatIntervalMinutes
        Time to wait after the previous reboot warning before displaying the warning message in all user sessions on that machine again.

    .PARAMETER WarningTitle
        The window title used when showing the warning message in user sessions on a machine scheduled for reboot.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupRebootSchedule -DeliveryGroup 'Example' -Schedule 'Example' -WhatIf

        Update a reboot schedule for a delivery group. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupRebootSchedule -DeliveryGroup 'Example' -Schedule 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .INPUTS
        System.String. Path-style parameters accept pipeline input by property name.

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
        [Parameter(ParameterSetName = 'Properties', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'Body', Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$DeliveryGroup,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [Alias('ScheduleNameOrId')]
        [ValidateNotNullOrEmpty()]
        [string]$Schedule,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Id,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$RebootDurationMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')]
        [string]$Day,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$DaysInWeek,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'First', 'Second', 'Third', 'Fourth', 'Last')]
        [string]$WeekInMonth,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday')]
        [string]$DayInMonth,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IgnoreMaintenanceMode,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$UseNaturalReboot,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Daily', 'Weekly', 'Monthly', 'Once')]
        [string]$Frequency,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$FrequencyFactor,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$RestrictToTag,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$StartDate,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$StartTime,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$WarningDurationMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$WarningMessage,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$WarningRepeatIntervalMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$WarningTitle,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$Locale
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "DeliveryGroups_PatchDeliveryGroupRebootSchedule"; $zMethod = 'PATCH'; $zPath = '/DeliveryGroups/{nameOrId}/RebootSchedules/{scheduleNameOrId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $DeliveryGroup
            $zPathValues['scheduleNameOrId'] = $Schedule
            $zQuery = [ordered]@{}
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
                if ($PSBoundParameters.ContainsKey('Id')) { $zBodyTable['Id'] = $Id }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('RebootDurationMinutes')) { $zBodyTable['RebootDurationMinutes'] = $RebootDurationMinutes }
                if ($PSBoundParameters.ContainsKey('Day')) { $zBodyTable['Day'] = $Day }
                if ($PSBoundParameters.ContainsKey('DaysInWeek')) { $zBodyTable['DaysInWeek'] = $DaysInWeek }
                if ($PSBoundParameters.ContainsKey('WeekInMonth')) { $zBodyTable['WeekInMonth'] = $WeekInMonth }
                if ($PSBoundParameters.ContainsKey('DayInMonth')) { $zBodyTable['DayInMonth'] = $DayInMonth }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('IgnoreMaintenanceMode')) { $zBodyTable['IgnoreMaintenanceMode'] = $IgnoreMaintenanceMode }
                if ($PSBoundParameters.ContainsKey('UseNaturalReboot')) { $zBodyTable['UseNaturalReboot'] = $UseNaturalReboot }
                if ($PSBoundParameters.ContainsKey('Frequency')) { $zBodyTable['Frequency'] = $Frequency }
                if ($PSBoundParameters.ContainsKey('FrequencyFactor')) { $zBodyTable['FrequencyFactor'] = $FrequencyFactor }
                if ($PSBoundParameters.ContainsKey('RestrictToTag')) { $zBodyTable['RestrictToTag'] = $RestrictToTag }
                if ($PSBoundParameters.ContainsKey('StartDate')) { $zBodyTable['StartDate'] = $StartDate }
                if ($PSBoundParameters.ContainsKey('StartTime')) { $zBodyTable['StartTime'] = $StartTime }
                if ($PSBoundParameters.ContainsKey('WarningDurationMinutes')) { $zBodyTable['WarningDurationMinutes'] = $WarningDurationMinutes }
                if ($PSBoundParameters.ContainsKey('WarningMessage')) { $zBodyTable['WarningMessage'] = $WarningMessage }
                if ($PSBoundParameters.ContainsKey('WarningRepeatIntervalMinutes')) { $zBodyTable['WarningRepeatIntervalMinutes'] = $WarningRepeatIntervalMinutes }
                if ($PSBoundParameters.ContainsKey('WarningTitle')) { $zBodyTable['WarningTitle'] = $WarningTitle }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update a reboot schedule for a delivery group'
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
