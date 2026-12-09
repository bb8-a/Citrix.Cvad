function Add-CvadMachineCatalogMachine
{
<#
    .SYNOPSIS
        Add machine to the machine catalog.

    .DESCRIPTION
        Add a machine to the machine catalog.  This is the first step in making the
        machine available to run users' desktops and applications. The machine may
        be physical or virtual.  The type of machine (physical or virtual) must
        match the machine catalog configuration.


        Note that due to
        the long-running nature of the adding operation, it cannot
        complete synchronously, would always initiate an asynchronous job to
        run to completion.


        The machine must support the expected capabilities of the machine catalog:
        the  and
        . The session
        support of the machine is determined by the type of Citrix VDA software
        installed (server or workstation) and the functional level depends on the
        version of the Citrix VDA software installed.  The API will complete
        successfully if these are not correct but the machine will be unable to register.


        Note: to add multiple machines in a single call, use the
         API.

        API operation: POST /MachineCatalogs/{nameOrId}/Machines (MachineCatalogs_AddMachineCatalogMachine).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER MachineCatalog
        Name or ID of the machine catalog to add machine to. If the catalog is present in a catalog folder, specify the name in this format: {catalog folder path plus catalog name}. For example, FolderName1|FolderName2|CatalogName. Accepts pipeline input by property name.

    .PARAMETER MachineName
        Specify the name of the machine to create (in the form 'domain\machine'). A SID can also be specified.

    .PARAMETER AssignedClientName
        The client name to which this machine will be assigned. Machines can be assigned to multiple users, a single client IP address, or a single client name, but only to one of these categories at a time.

    .PARAMETER AssignedIPAddress
        The client IP address to which this machine will be assigned. Machines can be assigned to multiple users, a single client IP address, or a single client name, but only to one of these categories at a time.

    .PARAMETER AssignedUsers
        The user(s) to whom this machine will be assigned. Machines can be assigned to multiple users, a single client IP address, or a single client name, but only to one of these categories at a time.

    .PARAMETER HostedMachineId
        The unique ID by which the hypervisor recognizes the machine. Omit this for machines that are not power-managed.

    .PARAMETER HypervisorConnection
        Hypervisor connection to use for power management of the machine.

    .PARAMETER InMaintenanceMode
        Specifies whether the machine is initially in maintenance mode. A machine in maintenance mode is not available for new sessions, and for managed machines all automatic power management is disabled. Optional; default is 'false'.

    .PARAMETER Metadata
        The metadata of machine.

    .PARAMETER CloudPCProvisioningType
        Specifies provisioning type for Windows365 Cloud PC. Allowed values: NotApplicable, Dedicated, SharedByUser, SharedByEntraGroup.

    .PARAMETER PvsAddress
        IP address of the PVS server to be used. This only applies if the ProvisioningType is PVS.

    .PARAMETER PvsDomain
        The domain of the PVS server to be used. This only applies if the ProvisioningType is PVS.

    .PARAMETER PvsCollectionIds
        Collection IDs of PVS collections containing machines that should be added to the catalog. This only applies if the ProvisioningType is PVS, and is required in that case. Each item must be a valid PVS collection ID residing on the PVS server located at the specified .

    .PARAMETER MachineAccountCreationRules
        Updates to machine account creation rules. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER AddAvailableMachineAccount
        Active directory machine account which was externally created. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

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
        PS C:\> Add-CvadMachineCatalogMachine -MachineCatalog 'Example' -WhatIf

        Add machine to the machine catalog. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Add-CvadMachineCatalogMachine -MachineCatalog 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Add-CvadMachineCatalogMachine -MachineCatalog 'Example' -Async -WhatIf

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
        [Alias('Name')]
        [ValidateNotNullOrEmpty()]
        [string]$MachineCatalog,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$MachineName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AssignedClientName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AssignedIPAddress,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$AssignedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$HostedMachineId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$HypervisorConnection,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$InMaintenanceMode,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('NotApplicable', 'Dedicated', 'SharedByUser', 'SharedByEntraGroup')]
        [string]$CloudPCProvisioningType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsAddress,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PvsDomain,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$PvsCollectionIds,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$MachineAccountCreationRules,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$AddAvailableMachineAccount,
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
        $operationId = "MachineCatalogs_AddMachineCatalogMachine"; $zMethod = 'POST'; $zPath = '/MachineCatalogs/{nameOrId}/Machines'; $zRequiresSite = $true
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
                if ($PSBoundParameters.ContainsKey('MachineName')) { $zBodyTable['MachineName'] = $MachineName }
                if ($PSBoundParameters.ContainsKey('AssignedClientName')) { $zBodyTable['AssignedClientName'] = $AssignedClientName }
                if ($PSBoundParameters.ContainsKey('AssignedIPAddress')) { $zBodyTable['AssignedIPAddress'] = $AssignedIPAddress }
                if ($PSBoundParameters.ContainsKey('AssignedUsers')) { $zBodyTable['AssignedUsers'] = $AssignedUsers }
                if ($PSBoundParameters.ContainsKey('HostedMachineId')) { $zBodyTable['HostedMachineId'] = $HostedMachineId }
                if ($PSBoundParameters.ContainsKey('HypervisorConnection')) { $zBodyTable['HypervisorConnection'] = $HypervisorConnection }
                if ($PSBoundParameters.ContainsKey('InMaintenanceMode')) { $zBodyTable['InMaintenanceMode'] = $InMaintenanceMode }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('CloudPCProvisioningType')) { $zBodyTable['CloudPCProvisioningType'] = $CloudPCProvisioningType }
                if ($PSBoundParameters.ContainsKey('PvsAddress')) { $zBodyTable['PvsAddress'] = $PvsAddress }
                if ($PSBoundParameters.ContainsKey('PvsDomain')) { $zBodyTable['PvsDomain'] = $PvsDomain }
                if ($PSBoundParameters.ContainsKey('PvsCollectionIds')) { $zBodyTable['PvsCollectionIds'] = $PvsCollectionIds }
                if ($PSBoundParameters.ContainsKey('MachineAccountCreationRules')) { $zBodyTable['MachineAccountCreationRules'] = $MachineAccountCreationRules }
                if ($PSBoundParameters.ContainsKey('AddAvailableMachineAccount')) { $zBodyTable['AddAvailableMachineAccount'] = $AddAvailableMachineAccount }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Add machine to the machine catalog'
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
