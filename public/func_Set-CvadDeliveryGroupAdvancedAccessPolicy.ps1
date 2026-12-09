function Set-CvadDeliveryGroupAdvancedAccessPolicy
{
<#
    .SYNOPSIS
        Update an advanced access policy associated with a delivery group.

    .DESCRIPTION
        Update an advanced access policy associated with a delivery group.

        API operation: PATCH /DeliveryGroups/{nameOrId}/AdvancedAccessPolicies/{policyId} (DeliveryGroups_PatchDeliveryGroupAdvancedAccessPolicy).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER DeliveryGroup
        Name or ID of the delivery group. If the delivery group is present in a delivery group folder, specify the name in this format: {delivery group folder path plus delivery group name}. For example, FolderName1|FolderName2|DeliveryGroupName. Accepts pipeline input by property name.

    .PARAMETER PolicyId
        ID of the advanced access policy.

    .PARAMETER Id
        Id of the broker access policy.

    .PARAMETER Name
        Name of the advanced access policy.

    .PARAMETER AllowHdxAccess
        Whether to allow connections using HDX. Was: AllowsHdxAccess

    .PARAMETER AllowMachineRestart
        Whether to allow users to self-service restart machines.

    .PARAMETER AllowRdpAccess
        Whether to allow connections using RDP. Was: AllowsRdpAccess

    .PARAMETER AllowedConnection
        Allowed values: Unknown, Filtered, NotViaAG, ViaAG, AnyViaAG.

    .PARAMETER AllowedUsers
        Allowed values: Unknown, Filtered, AnyAuthenticated, Any, AnonymousOnly, FilteredOrAnonymous.

    .PARAMETER Description
        Description.

    .PARAMETER Enabled
        Whether the advanced access policy is enabled. If a policy is disabled it is not considered when evaluating whether a user may access the delivery group.

    .PARAMETER ExcludedClientIPFilterEnabled
        Specifies whether the ExcludedClientIPs filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER ExcludedClientIPs
        Specifies the client IPs which will be denied access to the delivery group.

    .PARAMETER ExcludedClientNameFilterEnabled
        Specifies whether the ExcludedClientNames filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER ExcludedClientNames
        Specifies the client names which will be denied access to the delivery group. Validation: each specified item must have a maximum length and regex match

    .PARAMETER ExcludedSmartAccessFilterEnabled
        Specifies whether the ExcludedSmartAccessTags filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER ExcludedSmartAccessTags
        Specifies the SmartAccess tags which will be denied access to the delivery group, if any occur in those provided by NetScaler Gateway with the user's connection.

    .PARAMETER ExcludedUserFilterEnabled
        Specifies whether the ExcludedUsers filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER ExcludedUsers
        Specifies the users and groups who are denied access to the delivery group.

    .PARAMETER IncludedClientIPFilterEnabled
        Specifies whether the IncludedClientIPs filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER IncludedClientIPs
        Specifies the client IPs which will be allowed access to the delivery group.

    .PARAMETER IncludedClientNameFilterEnabled
        Specifies whether the IncludedClientNames filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER IncludedClientNames
        Specifies the client names which will be granted access to the delivery group. Validation: each specified item must have a maximum length and regex match

    .PARAMETER IncludedSmartAccessFilterEnabled
        Specifies whether the IncludedSmartAccessTags filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER IncludedSmartAccessTags
        Specifies the SmartAccess tags which grant access to the delivery group, if any occur in those provided by NetScaler Gateway with the user's connection.

    .PARAMETER IncludedSmartAccessFilterType
        Allowed values: Unknown, MatchAny, MatchAll.

    .PARAMETER IncludedUserFilterEnabled
        Specifies whether the IncludedUsers filter is enabled. If the filter is disabled, it is ignored when the access policy is evaluated.

    .PARAMETER IncludedUsers
        Specifies the users and groups who are granted access to the delivery group.

    .PARAMETER AppProtectionKeyLoggingRequired
        The AppProtectionKeyLoggingRequired value.

    .PARAMETER AppProtectionScreenCaptureRequired
        Specifies whether screen capture app protection is required.

    .PARAMETER IsContextualAppProtectionPolicy
        The IsContextualAppProtectionPolicy value.

    .PARAMETER HdxSslEnabled
        Specifies whether TLS encryption is enabled for sessions delivered from the rule's delivery group.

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
        PS C:\> Set-CvadDeliveryGroupAdvancedAccessPolicy -DeliveryGroup 'Example' -PolicyId 'Example' -WhatIf

        Update an advanced access policy associated with a delivery group. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupAdvancedAccessPolicy -DeliveryGroup 'Example' -PolicyId 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadDeliveryGroupAdvancedAccessPolicy -DeliveryGroup 'Example' -PolicyId 'Example' -Async -WhatIf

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
        [ValidateNotNullOrEmpty()]
        [string]$PolicyId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Id,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AllowHdxAccess,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AllowMachineRestart,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AllowRdpAccess,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Filtered', 'NotViaAG', 'ViaAG', 'AnyViaAG')]
        [string]$AllowedConnection,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Filtered', 'AnyAuthenticated', 'Any', 'AnonymousOnly', 'FilteredOrAnonymous')]
        [string]$AllowedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ExcludedClientIPFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$ExcludedClientIPs,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ExcludedClientNameFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$ExcludedClientNames,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ExcludedSmartAccessFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$ExcludedSmartAccessTags,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ExcludedUserFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$ExcludedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedClientIPFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$IncludedClientIPs,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedClientNameFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$IncludedClientNames,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedSmartAccessFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$IncludedSmartAccessTags,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'MatchAny', 'MatchAll')]
        [string]$IncludedSmartAccessFilterType,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedUserFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$IncludedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AppProtectionKeyLoggingRequired,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AppProtectionScreenCaptureRequired,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsContextualAppProtectionPolicy,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$HdxSslEnabled,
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
        $operationId = "DeliveryGroups_PatchDeliveryGroupAdvancedAccessPolicy"; $zMethod = 'PATCH'; $zPath = '/DeliveryGroups/{nameOrId}/AdvancedAccessPolicies/{policyId}'; $zRequiresSite = $true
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
            $zPathValues['policyId'] = $PolicyId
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
                if ($PSBoundParameters.ContainsKey('Id')) { $zBodyTable['Id'] = $Id }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('AllowHdxAccess')) { $zBodyTable['AllowHdxAccess'] = $AllowHdxAccess }
                if ($PSBoundParameters.ContainsKey('AllowMachineRestart')) { $zBodyTable['AllowMachineRestart'] = $AllowMachineRestart }
                if ($PSBoundParameters.ContainsKey('AllowRdpAccess')) { $zBodyTable['AllowRdpAccess'] = $AllowRdpAccess }
                if ($PSBoundParameters.ContainsKey('AllowedConnection')) { $zBodyTable['AllowedConnection'] = $AllowedConnection }
                if ($PSBoundParameters.ContainsKey('AllowedUsers')) { $zBodyTable['AllowedUsers'] = $AllowedUsers }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('ExcludedClientIPFilterEnabled')) { $zBodyTable['ExcludedClientIPFilterEnabled'] = $ExcludedClientIPFilterEnabled }
                if ($PSBoundParameters.ContainsKey('ExcludedClientIPs')) { $zBodyTable['ExcludedClientIPs'] = $ExcludedClientIPs }
                if ($PSBoundParameters.ContainsKey('ExcludedClientNameFilterEnabled')) { $zBodyTable['ExcludedClientNameFilterEnabled'] = $ExcludedClientNameFilterEnabled }
                if ($PSBoundParameters.ContainsKey('ExcludedClientNames')) { $zBodyTable['ExcludedClientNames'] = $ExcludedClientNames }
                if ($PSBoundParameters.ContainsKey('ExcludedSmartAccessFilterEnabled')) { $zBodyTable['ExcludedSmartAccessFilterEnabled'] = $ExcludedSmartAccessFilterEnabled }
                if ($PSBoundParameters.ContainsKey('ExcludedSmartAccessTags')) { $zBodyTable['ExcludedSmartAccessTags'] = $ExcludedSmartAccessTags }
                if ($PSBoundParameters.ContainsKey('ExcludedUserFilterEnabled')) { $zBodyTable['ExcludedUserFilterEnabled'] = $ExcludedUserFilterEnabled }
                if ($PSBoundParameters.ContainsKey('ExcludedUsers')) { $zBodyTable['ExcludedUsers'] = $ExcludedUsers }
                if ($PSBoundParameters.ContainsKey('IncludedClientIPFilterEnabled')) { $zBodyTable['IncludedClientIPFilterEnabled'] = $IncludedClientIPFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedClientIPs')) { $zBodyTable['IncludedClientIPs'] = $IncludedClientIPs }
                if ($PSBoundParameters.ContainsKey('IncludedClientNameFilterEnabled')) { $zBodyTable['IncludedClientNameFilterEnabled'] = $IncludedClientNameFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedClientNames')) { $zBodyTable['IncludedClientNames'] = $IncludedClientNames }
                if ($PSBoundParameters.ContainsKey('IncludedSmartAccessFilterEnabled')) { $zBodyTable['IncludedSmartAccessFilterEnabled'] = $IncludedSmartAccessFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedSmartAccessTags')) { $zBodyTable['IncludedSmartAccessTags'] = $IncludedSmartAccessTags }
                if ($PSBoundParameters.ContainsKey('IncludedSmartAccessFilterType')) { $zBodyTable['IncludedSmartAccessFilterType'] = $IncludedSmartAccessFilterType }
                if ($PSBoundParameters.ContainsKey('IncludedUserFilterEnabled')) { $zBodyTable['IncludedUserFilterEnabled'] = $IncludedUserFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedUsers')) { $zBodyTable['IncludedUsers'] = $IncludedUsers }
                if ($PSBoundParameters.ContainsKey('AppProtectionKeyLoggingRequired')) { $zBodyTable['AppProtectionKeyLoggingRequired'] = $AppProtectionKeyLoggingRequired }
                if ($PSBoundParameters.ContainsKey('AppProtectionScreenCaptureRequired')) { $zBodyTable['AppProtectionScreenCaptureRequired'] = $AppProtectionScreenCaptureRequired }
                if ($PSBoundParameters.ContainsKey('IsContextualAppProtectionPolicy')) { $zBodyTable['IsContextualAppProtectionPolicy'] = $IsContextualAppProtectionPolicy }
                if ($PSBoundParameters.ContainsKey('HdxSslEnabled')) { $zBodyTable['HdxSslEnabled'] = $HdxSslEnabled }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update an advanced access policy associated with a delivery group'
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
