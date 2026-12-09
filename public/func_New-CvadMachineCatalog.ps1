function New-CvadMachineCatalog
{
<#
    .SYNOPSIS
        Create a machine catalog.

    .DESCRIPTION
        Create a machine catalog.

        Note that if a machine catalog uses
        of , the machine catalog creation will always invoke asynchronous
        job(s) for the provisioning action.  If this API is invoked asynchronously, the asynchronous job
        will include only the machine catalog creation, and the provisioning task(s) will be associated
        with the newly created catalog.  If this API is invoked synchronously, the machine catalog
        creation will complete synchronously but the provisioning task(s) may still be executing, and
        will be associated with the newly created catalog.

        API operation: POST /MachineCatalogs (MachineCatalogs_CreateMachineCatalog).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Name
        Name of the machine catalog. Each machine catalog within a site must have a unique name. Required.

    .PARAMETER ProvisioningType
        Types of machine provisioning. Allowed values: Unknown, Manual, MCS, MCSImport, PVS, PVSStreaming, Imported.

    .PARAMETER SessionSupport
        Quantity of sessions supported per-machine. Allowed values: Unknown, SingleSession, MultiSession.

    .PARAMETER AdminFolder
        The admin folder in which the machine catalog should be created.

    .PARAMETER AllocationType
        Machine allocation type, indicating how machines are allocated to users. Allowed values: Unknown, Static, Random.

    .PARAMETER Description
        Description of the machine catalog. Optional. Default is no description.

    .PARAMETER HypervisorConnection
        Specifies the hypervisor connection to use for power management of machines in this machine catalog.

    .PARAMETER IsRemotePC
        Indicates whether or not the catalog is a RemotePC catalog. Default is 'false'.

    .PARAMETER RemotePCEnrollmentScopes
        List of one or more remote PC enrollment scopes.

    .PARAMETER MachineType
        Types of machine. Allowed values: Unknown, Virtual, Physical.

    .PARAMETER MinimumFunctionalLevel
        Functional level for VDAs. Allowed values: Unknown, L5, LMIN, L7, L7_6, L7_7, L7_8, L7_9, L7_20, L7_25, L7_30, L7_34, LMAX.

    .PARAMETER PersistUserChanges
        Methods by which changes are persisted on a machine. Allowed values: Unknown, Discard, OnLocal.

    .PARAMETER ProvisioningScheme
        Request object for the scheme used for provisioned machines in a machine catalog. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER ProvisioningSchemeImportData
        Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER Machines
        List of machines to add to the catalog. Must not be specified if equals or . Optional otherwise. Default is not to add any machines.

    .PARAMETER PvsAddress
        IP address of the PVS server to be used. This only applies if the ProvisioningType is PVS.

    .PARAMETER PvsDomain
        The domain of the PVS server to be used. This only applies if the ProvisioningType is PVS.

    .PARAMETER PvsCollectionIds
        Collection IDs of PVS collections containing machines that should be added to the catalog. This only applies if the ProvisioningType is PVS, and is required in that case. Each item must be a valid PVS collection ID residing on the PVS server located at the specified .

    .PARAMETER Scopes
        Administrative scopes which the newly created machine catalog will be a part of.

    .PARAMETER Tenants
        Tenant(s) to associate the machine catalog with.

    .PARAMETER VdaUpgradeType
        VDA upgrade types Allowed values: NotSet, LTSR, CR, EAR_LTSR, EAR_CR.

    .PARAMETER Zone
        Zone the machine catalog is associated with. Optional. If not specified, the machine catalog is associated with the primary zone. See PrimaryZone.

    .PARAMETER HypervisorVMTagging
        Indicates that assigned VMs from this catalog will carry a hypervisor-level tag.

    .PARAMETER Metadata
        The metadata of machine catalog.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER SourceNameOrId
        The machine catalog name or Id to recreate from. It is only used for catalog recreation scenario. Here specify name or Id of the failed catalog to recreate.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER AdminCredential
        A credential to use for this operation (X-AdminCredential header) instead of the account the service runs under. It is sent as a Basic authorization value.

    .PARAMETER AccessToken
        An access token to use for this operation (X-AccessToken header). The cmdlet sends it as a Bearer value.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> New-CvadMachineCatalog -Name 'Example' -ProvisioningType 'Unknown' -SessionSupport 'Unknown' -WhatIf

        Create a machine catalog. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> New-CvadMachineCatalog -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> New-CvadMachineCatalog -Name 'Example' -ProvisioningType 'Unknown' -SessionSupport 'Unknown' -Async -WhatIf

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
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'Manual', 'MCS', 'MCSImport', 'PVS', 'PVSStreaming', 'Imported')]
        [string]$ProvisioningType,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'SingleSession', 'MultiSession')]
        [string]$SessionSupport,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AdminFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Static', 'Random')]
        [string]$AllocationType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$HypervisorConnection,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsRemotePC,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$RemotePCEnrollmentScopes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Virtual', 'Physical')]
        [string]$MachineType,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'L5', 'LMIN', 'L7', 'L7_6', 'L7_7', 'L7_8', 'L7_9', 'L7_20', 'L7_25', 'L7_30', 'L7_34', 'LMAX')]
        [string]$MinimumFunctionalLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Discard', 'OnLocal')]
        [string]$PersistUserChanges,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$ProvisioningScheme,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$ProvisioningSchemeImportData,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Machines,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsAddress,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsDomain,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$PvsCollectionIds,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tenants,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('NotSet', 'LTSR', 'CR', 'EAR_LTSR', 'EAR_CR')]
        [string]$VdaUpgradeType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Zone,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$HypervisorVMTagging,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [string]$SourceNameOrId,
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
        [pscredential]$AdminCredential,
        [Parameter()]
        [securestring]$AccessToken,
        [Parameter()]
        [switch]$Async
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "MachineCatalogs_CreateMachineCatalog"; $zMethod = 'POST'; $zPath = '/MachineCatalogs'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('SourceNameOrId')) { $zQuery['sourceNameOrId'] = $SourceNameOrId }
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            if ($PSBoundParameters.ContainsKey('AdminCredential'))
            {
                $zAdminPair = '{0}:{1}' -f $AdminCredential.UserName, $AdminCredential.GetNetworkCredential().Password
                $zExtra['X-AdminCredential'] = 'Basic ' + [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($zAdminPair))
            }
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
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('ProvisioningType')) { $zBodyTable['ProvisioningType'] = $ProvisioningType }
                if ($PSBoundParameters.ContainsKey('SessionSupport')) { $zBodyTable['SessionSupport'] = $SessionSupport }
                if ($PSBoundParameters.ContainsKey('AdminFolder')) { $zBodyTable['AdminFolder'] = $AdminFolder }
                if ($PSBoundParameters.ContainsKey('AllocationType')) { $zBodyTable['AllocationType'] = $AllocationType }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('HypervisorConnection')) { $zBodyTable['HypervisorConnection'] = $HypervisorConnection }
                if ($PSBoundParameters.ContainsKey('IsRemotePC')) { $zBodyTable['IsRemotePC'] = $IsRemotePC }
                if ($PSBoundParameters.ContainsKey('RemotePCEnrollmentScopes')) { $zBodyTable['RemotePCEnrollmentScopes'] = $RemotePCEnrollmentScopes }
                if ($PSBoundParameters.ContainsKey('MachineType')) { $zBodyTable['MachineType'] = $MachineType }
                if ($PSBoundParameters.ContainsKey('MinimumFunctionalLevel')) { $zBodyTable['MinimumFunctionalLevel'] = $MinimumFunctionalLevel }
                if ($PSBoundParameters.ContainsKey('PersistUserChanges')) { $zBodyTable['PersistUserChanges'] = $PersistUserChanges }
                if ($PSBoundParameters.ContainsKey('ProvisioningScheme')) { $zBodyTable['ProvisioningScheme'] = $ProvisioningScheme }
                if ($PSBoundParameters.ContainsKey('ProvisioningSchemeImportData')) { $zBodyTable['ProvisioningSchemeImportData'] = $ProvisioningSchemeImportData }
                if ($PSBoundParameters.ContainsKey('Machines')) { $zBodyTable['Machines'] = $Machines }
                if ($PSBoundParameters.ContainsKey('PvsAddress')) { $zBodyTable['PvsAddress'] = $PvsAddress }
                if ($PSBoundParameters.ContainsKey('PvsDomain')) { $zBodyTable['PvsDomain'] = $PvsDomain }
                if ($PSBoundParameters.ContainsKey('PvsCollectionIds')) { $zBodyTable['PvsCollectionIds'] = $PvsCollectionIds }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('VdaUpgradeType')) { $zBodyTable['VdaUpgradeType'] = $VdaUpgradeType }
                if ($PSBoundParameters.ContainsKey('Zone')) { $zBodyTable['Zone'] = $Zone }
                if ($PSBoundParameters.ContainsKey('HypervisorVMTagging')) { $zBodyTable['HypervisorVMTagging'] = $HypervisorVMTagging }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Create a machine catalog'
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
