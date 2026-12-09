function Set-CvadMachineCatalog
{
<#
    .SYNOPSIS
        Update a machine catalog.

    .DESCRIPTION
        Update a machine catalog

        API operation: PATCH /MachineCatalogs/{nameOrId} (MachineCatalogs_UpdateMachineCatalog).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER MachineCatalog
        Name or ID of the machine catalog to update. If the catalog is present in a catalog folder, specify the name in this format: {catalog folder path plus catalog name}. For example, FolderName1|FolderName2|CatalogName. Accepts pipeline input by property name.

    .PARAMETER AdminFolder
        The folder in which the machine catalog resides. If not specified, the value will not be changed. May be specified as either the folder Id or Path. If specified as a path, and the path does not exist, it will be automatically created.

    .PARAMETER Name
        Name of the machine catalog. Each machine catalog within a site must have a unique name. If not specified, will not be changed.

    .PARAMETER Description
        Description of the machine catalog. If not specified, will not be changed.

    .PARAMETER HypervisorConnection
        Specifies the hypervisor connection to use for power management of machines in this machine catalog. If not specified, will not be changed.

    .PARAMETER RemotePCEnrollmentScopes
        List of one or more remote PC enrollment scopes. If not specified, will not be changed. If specified, *all* enrollment scopes must be listed. Existing enrollment scopes that are not listed will be removed. Removing an enrollment scope will *not* remove existing remote PCs that were enrolled via that scope.

    .PARAMETER MinimumFunctionalLevel
        Functional level for VDAs. Allowed values: Unknown, L5, LMIN, L7, L7_6, L7_7, L7_8, L7_9, L7_20, L7_25, L7_30, L7_34, LMAX.

    .PARAMETER PvsAddress
        IP address of the PVS server to be used. Can only be specified if is . If not specified, will not be changed.

    .PARAMETER PvsDomain
        The domain of the PVS server to be used. Can only be specified if is . If not specified, will not be changed.

    .PARAMETER Scopes
        Administrative scopes which the machine catalog should be a part of. The "All" scope, and any tenant scopes, are implicit and cannot be removed. To remove from all non-implicit scopes, specify an empty array ([]). Specifying tenant scopes is equivalent to specifying the property and is subject to the same constraints.

    .PARAMETER Tenants
        Tenants to associate with the machine catalog.

    .PARAMETER ShowRdsLicenseWarning
        Indicate whether the RDS license warning should appear for the machine catalog.

    .PARAMETER Zone
        Zone the machine catalog is associated with. If not specified, will not be changed.

    .PARAMETER CpuCount
        The number of processors that virtual machines created from the provisioning scheme should use.

    .PARAMETER MemoryMB
        The maximum amount of memory that virtual machines created from the provisioning scheme should use.

    .PARAMETER ServiceOfferingPath
        The hypervisor resource path of the Cloud service offering to use when creating machines.

    .PARAMETER SecurityGroups
        The hypervisor resource path(s) of the Cloud security group(s) to use when creating machines.

    .PARAMETER NetworkMapping
        Specifies how the attached NICs are mapped to networks. If this parameter is omitted, the current NICs setting is not updated. If an empty array is specified, new VMs will be created with a single NIC, which is mapped to the default network in the hosting unit. If an non-empty array is supplied, the NICs setting is updated, and new machines will be created with the number of NICs specified in the array, with each NIC attached to the specified network.

    .PARAMETER VdaUpgradeType
        VDA upgrade types Allowed values: NotSet, LTSR, CR, EAR_LTSR, EAR_CR.

    .PARAMETER MachineProfilePath
        The path in the resource pool to the virtual machine template that will be used. This identifies the VM template to be used and the default values for the tags, virtual machine size, boot diagnostics, host cache property of OS disk, accelerated networking and availability zone. This must be a path to a Virtual machine or Template item in the resource pool to which the Machine Catalog is associated.

    .PARAMETER CustomProperties
        The properties of the provisioning scheme that are specific to the target hosting infrastructure.

    .PARAMETER Metadata
        The metadata of machine catalog. Set the value of the NameValueStringPairModel is null or empty will be remove this metadata. Not existing Name and Value NameValueStringPairModel object will be added. The same Name but different value object will be updated.

    .PARAMETER WriteBackCacheDiskSizeGB
        The size in GB of any temporary storage disk used by the write back cache. Should be used in conjunction with WriteBackCacheMemorySizeMB.

    .PARAMETER WriteBackCacheMemorySizeMB
        The size in MB of any write back cache if required. Should be used in conjunction with WriteBackCacheDiskSizeGB.

    .PARAMETER AzureADSecurityGroupName
        Name of Microsoft Entra ID security group to be created.

    .PARAMETER AzureADTenantId
        TenantId of Azure Directory.

    .PARAMETER ServiceAccountUid
        Indicates whether to associate service accounts to the IdentityPool.

    .PARAMETER HypervisorVMTagging
        Indicates that assigned VMs from this catalog will carry a hypervisor-level tag.

    .PARAMETER EntraIDExtensionAttributes
        The value to set extension attributes of Microsoft Entra ID device of Microsoft Entra joined machines. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER AccessToken
        An access token to use for this operation (X-AccessToken header). The cmdlet sends it as a Bearer value.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> Set-CvadMachineCatalog -MachineCatalog 'Example' -WhatIf

        Update a machine catalog. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadMachineCatalog -MachineCatalog 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadMachineCatalog -MachineCatalog 'Example' -Async -WhatIf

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
        [string]$MachineCatalog,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AdminFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$HypervisorConnection,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$RemotePCEnrollmentScopes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'L5', 'LMIN', 'L7', 'L7_6', 'L7_7', 'L7_8', 'L7_9', 'L7_20', 'L7_25', 'L7_30', 'L7_34', 'LMAX')]
        [string]$MinimumFunctionalLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsAddress,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsDomain,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tenants,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShowRdsLicenseWarning,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Zone,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$CpuCount,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MemoryMB,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ServiceOfferingPath,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$SecurityGroups,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$NetworkMapping,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('NotSet', 'LTSR', 'CR', 'EAR_LTSR', 'EAR_CR')]
        [string]$VdaUpgradeType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$MachineProfilePath,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$CustomProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$WriteBackCacheDiskSizeGB,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$WriteBackCacheMemorySizeMB,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AzureADSecurityGroupName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AzureADTenantId,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$ServiceAccountUid,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$HypervisorVMTagging,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$EntraIDExtensionAttributes,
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
        [securestring]$AccessToken,
        [Parameter()]
        [switch]$Async
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "MachineCatalogs_UpdateMachineCatalog"; $zMethod = 'PATCH'; $zPath = '/MachineCatalogs/{nameOrId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $MachineCatalog
            $zQuery = [ordered]@{}
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            if ($PSBoundParameters.ContainsKey('AccessToken'))
            {
                $zExtra['X-AccessToken'] = 'Bearer ' + [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes((New-Object System.Net.NetworkCredential('', $AccessToken)).Password))
            }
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
                if ($PSBoundParameters.ContainsKey('HypervisorConnection')) { $zBodyTable['HypervisorConnection'] = $HypervisorConnection }
                if ($PSBoundParameters.ContainsKey('RemotePCEnrollmentScopes')) { $zBodyTable['RemotePCEnrollmentScopes'] = $RemotePCEnrollmentScopes }
                if ($PSBoundParameters.ContainsKey('MinimumFunctionalLevel')) { $zBodyTable['MinimumFunctionalLevel'] = $MinimumFunctionalLevel }
                if ($PSBoundParameters.ContainsKey('PvsAddress')) { $zBodyTable['PvsAddress'] = $PvsAddress }
                if ($PSBoundParameters.ContainsKey('PvsDomain')) { $zBodyTable['PvsDomain'] = $PvsDomain }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('ShowRdsLicenseWarning')) { $zBodyTable['ShowRdsLicenseWarning'] = $ShowRdsLicenseWarning }
                if ($PSBoundParameters.ContainsKey('Zone')) { $zBodyTable['Zone'] = $Zone }
                if ($PSBoundParameters.ContainsKey('CpuCount')) { $zBodyTable['CpuCount'] = $CpuCount }
                if ($PSBoundParameters.ContainsKey('MemoryMB')) { $zBodyTable['MemoryMB'] = $MemoryMB }
                if ($PSBoundParameters.ContainsKey('ServiceOfferingPath')) { $zBodyTable['ServiceOfferingPath'] = $ServiceOfferingPath }
                if ($PSBoundParameters.ContainsKey('SecurityGroups')) { $zBodyTable['SecurityGroups'] = $SecurityGroups }
                if ($PSBoundParameters.ContainsKey('NetworkMapping')) { $zBodyTable['NetworkMapping'] = $NetworkMapping }
                if ($PSBoundParameters.ContainsKey('VdaUpgradeType')) { $zBodyTable['VdaUpgradeType'] = $VdaUpgradeType }
                if ($PSBoundParameters.ContainsKey('MachineProfilePath')) { $zBodyTable['MachineProfilePath'] = $MachineProfilePath }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('WriteBackCacheDiskSizeGB')) { $zBodyTable['WriteBackCacheDiskSizeGB'] = $WriteBackCacheDiskSizeGB }
                if ($PSBoundParameters.ContainsKey('WriteBackCacheMemorySizeMB')) { $zBodyTable['WriteBackCacheMemorySizeMB'] = $WriteBackCacheMemorySizeMB }
                if ($PSBoundParameters.ContainsKey('AzureADSecurityGroupName')) { $zBodyTable['AzureADSecurityGroupName'] = $AzureADSecurityGroupName }
                if ($PSBoundParameters.ContainsKey('AzureADTenantId')) { $zBodyTable['AzureADTenantId'] = $AzureADTenantId }
                if ($PSBoundParameters.ContainsKey('ServiceAccountUid')) { $zBodyTable['ServiceAccountUid'] = $ServiceAccountUid }
                if ($PSBoundParameters.ContainsKey('HypervisorVMTagging')) { $zBodyTable['HypervisorVMTagging'] = $HypervisorVMTagging }
                if ($PSBoundParameters.ContainsKey('EntraIDExtensionAttributes')) { $zBodyTable['EntraIDExtensionAttributes'] = $EntraIDExtensionAttributes }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update a machine catalog'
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
