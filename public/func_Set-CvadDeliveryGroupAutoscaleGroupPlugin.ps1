function Set-CvadDeliveryGroupAutoscaleGroupPlugin
{
<#
    .SYNOPSIS
        Update the autoscale group plugin by uid.

    .DESCRIPTION
        Update the autoscale group plugin by uid.

        API operation: PATCH /DeliveryGroups/{nameOrId}/AutoscaleGroupPlugins/{uid} (DeliveryGroups_UpdateDeliveryGroupAutoscaleGroupPlugin).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER DeliveryGroup
        Name or ID of the delivery group. If the delivery group is present in an admin folder, specify the name in this format: {admin folder path plus delivery group name}. For example, FolderName1|FolderName2|DeliveryGroupName. Accepts pipeline input by property name.

    .PARAMETER AutoscaleGroupPlugin
        The group plugin uid

    .PARAMETER Type
        Allowed values: Unknown, Holiday, Intelligent.

    .PARAMETER Name
        The name of the group plugin. Optional.

    .PARAMETER Priority
        The priority of this group plugin with respect to other group plugins associated with the same desktop group. Priority 1 is the highest priority. Optional.

    .PARAMETER Enabled
        Specifies whether the group plugin is enabled. Optional.

    .PARAMETER Description
        Optional description of the group plugin.

    .PARAMETER AutoApprove
        If True, indicates that any schedule override produced by the plugin is automatically accepted as the schedule for the target date. Otherwise the schedule is only accepted if the target date is on or before the date specified in ApprovedUtil. If AutoApprove is False and the ApprovedUtil date is not set, or is in the past, then any schedule override produced is discarded without being used. Optional.

    .PARAMETER ApprovedUntil
        If AutoApprove is False, specifies the date until which any schedule override produced by the plugin is automatically accepted as the schedule for the target date. Optional.

    .PARAMETER Dates
        Date range for the autoscale holiday plugin (yyyy-MM-dd format). If not provided (null), the existing value is preserved. If provided, must not be empty array.

    .PARAMETER OverrideTimeSchemeUid
        A power time scheme UID to use for holiday days. - Not provided (null): Keep existing value - -1: Clear this field (remove from configuration) - Positive value: Update to new value

    .PARAMETER PerformanceTarget
        The performance target percentage for the Intelligent plugin. If not provided (null), the existing value is preserved. Valid range: 1-100.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupAutoscaleGroupPlugin -DeliveryGroup 'Example' -AutoscaleGroupPlugin 1 -WhatIf

        Update the autoscale group plugin by uid. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupAutoscaleGroupPlugin -DeliveryGroup 'Example' -AutoscaleGroupPlugin 1 -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupAutoscaleGroupPlugin -DeliveryGroup 'Example' -AutoscaleGroupPlugin 1 -Async -WhatIf

        Starts the operation as a background job and returns the job ID. Follow it with Get-CvadJob.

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
        [Alias('Uid')]
        [int]$AutoscaleGroupPlugin,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Holiday', 'Intelligent')]
        [string]$Type,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$Priority,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutoApprove,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApprovedUntil,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Dates,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$OverrideTimeSchemeUid,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$PerformanceTarget,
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
        [string]$Locale,
        [Parameter()]
        [switch]$Async
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "DeliveryGroups_UpdateDeliveryGroupAutoscaleGroupPlugin"; $zMethod = 'PATCH'; $zPath = '/DeliveryGroups/{nameOrId}/AutoscaleGroupPlugins/{uid}'; $zRequiresSite = $true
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
            $zPathValues['uid'] = $AutoscaleGroupPlugin
            $zQuery = [ordered]@{}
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
                if ($PSBoundParameters.ContainsKey('Type')) { $zBodyTable['Type'] = $Type }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('Priority')) { $zBodyTable['Priority'] = $Priority }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('AutoApprove')) { $zBodyTable['AutoApprove'] = $AutoApprove }
                if ($PSBoundParameters.ContainsKey('ApprovedUntil')) { $zBodyTable['ApprovedUntil'] = $ApprovedUntil }
                if ($PSBoundParameters.ContainsKey('Dates')) { $zBodyTable['Dates'] = $Dates }
                if ($PSBoundParameters.ContainsKey('OverrideTimeSchemeUid')) { $zBodyTable['OverrideTimeSchemeUid'] = $OverrideTimeSchemeUid }
                if ($PSBoundParameters.ContainsKey('PerformanceTarget')) { $zBodyTable['PerformanceTarget'] = $PerformanceTarget }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update the autoscale group plugin by uid'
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
