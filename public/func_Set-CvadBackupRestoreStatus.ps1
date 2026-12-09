function Set-CvadBackupRestoreStatus
{
<#
    .SYNOPSIS
        Set backup / restore status

    .DESCRIPTION
        Get backup / restore status

        API operation: POST /BackupRestore/Status (BackupRestore_SetCurrentActionStatus).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Action
        Allowed values: Backup, Restore, PinBackup, UnpinBackup, DownloadBackup, UploadBackup, DeleteBackup, DeleteSchedule, CreateSchedule, EditSchedule, EnableSchedule, DisableSchedule, GetMembersInFile, Undefined.

    .PARAMETER ExecutionId
        Execution Id

    .PARAMETER Duration
        Current/Total duration in seconds

    .PARAMETER Status
        Backup / Restore Status Allowed values: Unknown, Pending, InProgress, PreComplete, Complete, CompleteWithWarning, Failed, Canceled, NonTerminatingError, Stalled, RetryBackup, RetryRestore, AuditComplete.

    .PARAMETER StartTime
        Action Start UTC Time

    .PARAMETER CurrentTime
        Action Current UTC Time

    .PARAMETER RestApiDuration
        Current/Total Rest API duration in seconds

    .PARAMETER BackupName
        Backup Name

    .PARAMETER BackupSize
        Backup Size

    .PARAMETER ScheduleName
        Schedule Name

    .PARAMETER MemberCount
        Member Count

    .PARAMETER RestoreProgress
        Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER ActivityCount
        Activity count for stall testing

    .PARAMETER CurrentComponent
        Current component being restored

    .PARAMETER CurrentMemberName
        Current component member being restored

    .PARAMETER ComponentProgress
        Backup / Restore Restore Progress Allowed values: Unknown, Reading, ReadingCloud, Evaluating, PrereqEvaluating, AddingUpdatingDeleting, Adding, Updating, Deleting, ReReading, Verifying, Verified, VerifyFailed, Complete, Writing, Failed, Skipping, SkipDueToMissingInfo, AddStarted, UpdateStarted, DeleteStarted.

    .PARAMETER CheckMode
        Check Mode

    .PARAMETER PreImportCheckMode
        Pre-Import Check Mode

    .PARAMETER AdministratrName
        AdministratorName

    .PARAMETER IsBackupRetry
        Is this backup a retry after a failed backup

    .PARAMETER BackupDetails
        Backup Status Details Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER RestoreDetails
        Restore Status Details

    .PARAMETER SimpleResults
        Simple Results (such as Get backed up member names)

    .PARAMETER Fixups
        Fixups from backups or restores

    .PARAMETER RestoreType
        Restore Types Allowed values: Undefined, MissingOnly, MissingUpdateExisting, MissingUpdateExistingRemoveNew.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .EXAMPLE
        PS C:\> Set-CvadBackupRestoreStatus -Action 'Backup' -ExecutionId 'Example' -Duration 1 -Status 'Unknown' -StartTime (Get-Date) -CurrentTime (Get-Date) -WhatIf

        Set backup / restore status -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadBackupRestoreStatus -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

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
        [ValidateSet('Backup', 'Restore', 'PinBackup', 'UnpinBackup', 'DownloadBackup', 'UploadBackup', 'DeleteBackup', 'DeleteSchedule', 'CreateSchedule', 'EditSchedule', 'EnableSchedule', 'DisableSchedule', 'GetMembersInFile', 'Undefined')]
        [string]$Action,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$ExecutionId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [int]$Duration,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'Pending', 'InProgress', 'PreComplete', 'Complete', 'CompleteWithWarning', 'Failed', 'Canceled', 'NonTerminatingError', 'Stalled', 'RetryBackup', 'RetryRestore', 'AuditComplete')]
        [string]$Status,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [datetime]$StartTime,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [datetime]$CurrentTime,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$RestApiDuration,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$BackupName,
        [Parameter(ParameterSetName = 'Properties')]
        [long]$BackupSize,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ScheduleName,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MemberCount,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$RestoreProgress,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$ActivityCount,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CurrentComponent,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CurrentMemberName,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Reading', 'ReadingCloud', 'Evaluating', 'PrereqEvaluating', 'AddingUpdatingDeleting', 'Adding', 'Updating', 'Deleting', 'ReReading', 'Verifying', 'Verified', 'VerifyFailed', 'Complete', 'Writing', 'Failed', 'Skipping', 'SkipDueToMissingInfo', 'AddStarted', 'UpdateStarted', 'DeleteStarted')]
        [string]$ComponentProgress,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$CheckMode,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$PreImportCheckMode,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AdministratrName,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsBackupRetry,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$BackupDetails,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$RestoreDetails,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$SimpleResults,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Fixups,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Undefined', 'MissingOnly', 'MissingUpdateExisting', 'MissingUpdateExistingRemoveNew')]
        [string]$RestoreType,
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
        $operationId = "BackupRestore_SetCurrentActionStatus"; $zMethod = 'POST'; $zPath = '/BackupRestore/Status'; $zRequiresSite = $true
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
                if ($PSBoundParameters.ContainsKey('Action')) { $zBodyTable['Action'] = $Action }
                if ($PSBoundParameters.ContainsKey('ExecutionId')) { $zBodyTable['ExecutionId'] = $ExecutionId }
                if ($PSBoundParameters.ContainsKey('Duration')) { $zBodyTable['Duration'] = $Duration }
                if ($PSBoundParameters.ContainsKey('Status')) { $zBodyTable['Status'] = $Status }
                if ($PSBoundParameters.ContainsKey('StartTime')) { $zBodyTable['StartTime'] = $StartTime.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ss.fffZ') }
                if ($PSBoundParameters.ContainsKey('CurrentTime')) { $zBodyTable['CurrentTime'] = $CurrentTime.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ss.fffZ') }
                if ($PSBoundParameters.ContainsKey('RestApiDuration')) { $zBodyTable['RestApiDuration'] = $RestApiDuration }
                if ($PSBoundParameters.ContainsKey('BackupName')) { $zBodyTable['BackupName'] = $BackupName }
                if ($PSBoundParameters.ContainsKey('BackupSize')) { $zBodyTable['BackupSize'] = $BackupSize }
                if ($PSBoundParameters.ContainsKey('ScheduleName')) { $zBodyTable['ScheduleName'] = $ScheduleName }
                if ($PSBoundParameters.ContainsKey('MemberCount')) { $zBodyTable['MemberCount'] = $MemberCount }
                if ($PSBoundParameters.ContainsKey('RestoreProgress')) { $zBodyTable['RestoreProgress'] = $RestoreProgress }
                if ($PSBoundParameters.ContainsKey('ActivityCount')) { $zBodyTable['ActivityCount'] = $ActivityCount }
                if ($PSBoundParameters.ContainsKey('CurrentComponent')) { $zBodyTable['CurrentComponent'] = $CurrentComponent }
                if ($PSBoundParameters.ContainsKey('CurrentMemberName')) { $zBodyTable['CurrentMemberName'] = $CurrentMemberName }
                if ($PSBoundParameters.ContainsKey('ComponentProgress')) { $zBodyTable['ComponentProgress'] = $ComponentProgress }
                if ($PSBoundParameters.ContainsKey('CheckMode')) { $zBodyTable['CheckMode'] = $CheckMode }
                if ($PSBoundParameters.ContainsKey('PreImportCheckMode')) { $zBodyTable['PreImportCheckMode'] = $PreImportCheckMode }
                if ($PSBoundParameters.ContainsKey('AdministratrName')) { $zBodyTable['AdministratrName'] = $AdministratrName }
                if ($PSBoundParameters.ContainsKey('IsBackupRetry')) { $zBodyTable['IsBackupRetry'] = $IsBackupRetry }
                if ($PSBoundParameters.ContainsKey('BackupDetails')) { $zBodyTable['BackupDetails'] = $BackupDetails }
                if ($PSBoundParameters.ContainsKey('RestoreDetails')) { $zBodyTable['RestoreDetails'] = $RestoreDetails }
                if ($PSBoundParameters.ContainsKey('SimpleResults')) { $zBodyTable['SimpleResults'] = $SimpleResults }
                if ($PSBoundParameters.ContainsKey('Fixups')) { $zBodyTable['Fixups'] = $Fixups }
                if ($PSBoundParameters.ContainsKey('RestoreType')) { $zBodyTable['RestoreType'] = $RestoreType }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Set backup / restore status'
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
