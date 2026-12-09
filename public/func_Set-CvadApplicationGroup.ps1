function Set-CvadApplicationGroup
{
<#
    .SYNOPSIS
        Update an application group.

    .DESCRIPTION
        Update an application group's properties.

        API operation: PATCH /ApplicationGroups/{nameOrId} (ApplicationGroups_UpdateApplicationGroup).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ApplicationGroup
        Name or ID of the application group to update. If the application group is present in an application group folder, specify the name in this format: {application group folder path plus application group name}. For example, FolderName1|FolderName2|ApplicationGroupName. Accepts pipeline input by property name.

    .PARAMETER AdminFolder
        The folder in which the application group resides. If not specified, the value will not be changed. May be specified as either the folder Id or Path. If specified as a path, and the path does not exist, it will be automatically created.

    .PARAMETER Name
        Name of the application group. If not specified, will not be changed.

    .PARAMETER Description
        Description of the application group. If not specified, will not be changed. To remove a previously set description, use the empty string ("").

    .PARAMETER Enabled
        Whether the application group's applications can be launched by end users. If not specified, will not be changed.

    .PARAMETER RestrictToTag
        Optional tag that may be used further to restrict which machines may be used for launching the application group's applications. A machine may be used by an application group if either the application group has no tag restriction or the application group does have a tag restriction and the machine is tagged with the same tag. If not specified, will not be changed. To remove a previously set tag restriction, use the empty string ("").

    .PARAMETER Scopes
        Administrative scopes which the application group should be a part of. If not specified, will not be changed. The "All" scope, and any tenant scopes, are implicit. To remove from all non-implicit scopes, specify an empty array ([]). Specifying tenant scopes is equivalent to specifying the property and is subject to the same constraints.

    .PARAMETER Tenants
        Tenants to associate with the application group.

    .PARAMETER SessionSharingEnabled
        Whether the application group's applications can share sessions with applications that are not a member of this application group. If not specified, will not be changed.

    .PARAMETER IncludedUserFilterEnabled
        Specifies whether the filter is enabled. If the filter is disabled then any user who satisfies the requirements of the delivery groups' access polic(ies) is implicitly granted access to the applications within the application group. If not specified, will not be changed.

    .PARAMETER IncludedUsers
        Specifies the included users filter of the application group; that is, the users and groups who are explicitly granted access to the applications in the application group. If not specified, will not be changed. If specified, all desired users must be listed. To remove all users, specify an empty array ([]).

    .PARAMETER DeliveryGroups
        List of delivery groups to associate with the application group. If not specified, will not be changed. If specified, all desired delivery groups must be listed. The application group must be associated with at least one delivery group.

    .PARAMETER Metadata
        The metadata of the application group. When set the property value equal to null/empty means to remove this property.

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
        PS C:\> Set-CvadApplicationGroup -ApplicationGroup 'Example' -WhatIf

        Update an application group. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadApplicationGroup -ApplicationGroup 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadApplicationGroup -ApplicationGroup 'Example' -Async -WhatIf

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
        [string]$ApplicationGroup,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AdminFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$RestrictToTag,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tenants,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SessionSharingEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedUserFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$IncludedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$DeliveryGroups,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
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
        $operationId = "ApplicationGroups_UpdateApplicationGroup"; $zMethod = 'PATCH'; $zPath = '/ApplicationGroups/{nameOrId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $ApplicationGroup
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
                if ($PSBoundParameters.ContainsKey('AdminFolder')) { $zBodyTable['AdminFolder'] = $AdminFolder }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('RestrictToTag')) { $zBodyTable['RestrictToTag'] = $RestrictToTag }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('SessionSharingEnabled')) { $zBodyTable['SessionSharingEnabled'] = $SessionSharingEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedUserFilterEnabled')) { $zBodyTable['IncludedUserFilterEnabled'] = $IncludedUserFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedUsers')) { $zBodyTable['IncludedUsers'] = $IncludedUsers }
                if ($PSBoundParameters.ContainsKey('DeliveryGroups')) { $zBodyTable['DeliveryGroups'] = $DeliveryGroups }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update an application group'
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
