function Set-CvadHypervisorResourcePool
{
<#
    .SYNOPSIS
        Update a hypervisor resource pool.

    .DESCRIPTION
        Update a hypervisor resource pool.

        API operation: PATCH /hypervisors/{nameOrId}/resourcePools/{poolId} (Hypervisors_PatchHypervisorResourcePool).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Hypervisor
        Name or ID of the hypervisor. Accepts pipeline input by property name.

    .PARAMETER PoolId
        Name or ID of the resource pool.

    .PARAMETER ConnectionType
        Types of hypervisor connections. Allowed values: Unknown, XenServer, SCVMM, VCenter, Custom, AWS, WakeOnLAN, AzureRM, GoogleCloudPlatform, CloudPlatform, OracleCloudInfrastructure, AzureArc, OpenShift, AmazonWorkSpacesCore, NutanixAhvPC, OracleC3.

    .PARAMETER Name
        Name of the resource pool. Optional. If not specified, will not be changed.

    .PARAMETER VmTagging
        Indicates whether VMs created by Virtual Apps & Desktops provisioning operations should be tagged. Tagged VMs are filtered out of queries by default.

    .PARAMETER Metadata
        Metadata for hypervisor resource pool. When set the property value equal to null/empty means to remove this property.

    .PARAMETER Storage
        Path to the storage resource(s) that are available for provisioning operations in this resource pool. Optional; if not specified, will not be changed. If any storage is specified, all desired storage must be listed. Any storage that was previously used for the resource pool, but not listed during an edit operation, will be removed. Note that removing storage from the resource pool will permanently disable the ability to update or rollback machines that are provisioned using that storage. Therefore, removal of storage should _only_ be done when the storage is terminally broken or is being replaced.

    .PARAMETER TemporaryStorage
        Path to the storage resource(s) that are used for temporary operations in this resource pool. Optional; if not specified, will not be changed. If any storage is specified, all desired storage must be listed. Any storage that was previously used for the resource pool, but not listed during an edit operation, will be removed. Note that removing storage from the resource pool will permanently disable the ability to update or rollback machines that are provisioned using that storage. Therefore, removal of storage should _only_ be done when the storage is terminally broken or is being replaced.

    .PARAMETER PersonalvDiskStorage
        Path to the personal virtual disk storage resource(s). Optional; if not specified, will not be changed. If any storage is specified, all desired storage must be listed. Any storage that was previously used for the resource pool, but not listed during an edit operation, will be removed. Note that removing storage from the resource pool will permanently disable the ability to update or rollback machines that are provisioned using that storage. Therefore, removal of storage should _only_ be done when the storage is terminally broken or is being replaced.

    .PARAMETER CustomProperties
        Custom properties. Optional. If not specified, will not be changed. Only used for hypervisors of type Custom.

    .PARAMETER UseLocalStorageCaching
        Indicates whether local storage on the hypervisor will be used for caching purposes. Not all hypervisor types support this. Defaults to 'false'.

    .PARAMETER Networks
        Path to the network resource(s) that are available for provisioning operations in this resource pool. At least one is required.

    .PARAMETER StorageBalanceType
        Known types for storage balance type Allowed values: Unknown, None, VMCountBasedLeastLoad.

    .PARAMETER Subnets
        Path to the subnet(s) that are available for provisioning operations in this resource pool. At least one is required.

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
        PS C:\> Set-CvadHypervisorResourcePool -Hypervisor 'Example' -PoolId 'Example' -ConnectionType 'Unknown' -WhatIf

        Update a hypervisor resource pool. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadHypervisorResourcePool -Hypervisor 'Example' -PoolId 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadHypervisorResourcePool -Hypervisor 'Example' -PoolId 'Example' -ConnectionType 'Unknown' -Async -WhatIf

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
        [string]$Hypervisor,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$PoolId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'XenServer', 'SCVMM', 'VCenter', 'Custom', 'AWS', 'WakeOnLAN', 'AzureRM', 'GoogleCloudPlatform', 'CloudPlatform', 'OracleCloudInfrastructure', 'AzureArc', 'OpenShift', 'AmazonWorkSpacesCore', 'NutanixAhvPC', 'OracleC3')]
        [string]$ConnectionType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$VmTagging,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Storage,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$TemporaryStorage,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$PersonalvDiskStorage,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CustomProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$UseLocalStorageCaching,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Networks,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'None', 'VMCountBasedLeastLoad')]
        [string]$StorageBalanceType,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Subnets,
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
        $operationId = "Hypervisors_PatchHypervisorResourcePool"; $zMethod = 'PATCH'; $zPath = '/hypervisors/{nameOrId}/resourcePools/{poolId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $Hypervisor
            $zPathValues['poolId'] = $PoolId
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
                if ($PSBoundParameters.ContainsKey('ConnectionType')) { $zBodyTable['ConnectionType'] = $ConnectionType }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('VmTagging')) { $zBodyTable['VmTagging'] = $VmTagging }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('Storage')) { $zBodyTable['Storage'] = $Storage }
                if ($PSBoundParameters.ContainsKey('TemporaryStorage')) { $zBodyTable['TemporaryStorage'] = $TemporaryStorage }
                if ($PSBoundParameters.ContainsKey('PersonalvDiskStorage')) { $zBodyTable['PersonalvDiskStorage'] = $PersonalvDiskStorage }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('UseLocalStorageCaching')) { $zBodyTable['UseLocalStorageCaching'] = $UseLocalStorageCaching }
                if ($PSBoundParameters.ContainsKey('Networks')) { $zBodyTable['Networks'] = $Networks }
                if ($PSBoundParameters.ContainsKey('StorageBalanceType')) { $zBodyTable['StorageBalanceType'] = $StorageBalanceType }
                if ($PSBoundParameters.ContainsKey('Subnets')) { $zBodyTable['Subnets'] = $Subnets }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update a hypervisor resource pool'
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
