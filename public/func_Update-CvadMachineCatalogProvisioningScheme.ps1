function Update-CvadMachineCatalogProvisioningScheme
{
<#
    .SYNOPSIS
        Update the machine catalog's provisioning scheme.

    .DESCRIPTION
        Update the machine catalog's provisioning scheme.


        Only valid when the machine catalog's ProvisioningType is MCS.


        Provides the ability to update the hard disk image used to provision
        virtual machines. If the provisioning scheme has CleanOnBoot equal to
        'true', then the next time that virtual machines are started, their
        hard disks are updated to this new image. Regardless of CleanOnBoot,
        all new virtual machines created after this call succeeds will use this
        new hard disk image.


        A snapshot or VM template is used rather than a VM, so that the
        content of the hard disk for the provisioning scheme can be easily
        determined.


        The previous hard disk image path is stored into the history (see
        ).  The
        data stored in the history allows for a rollback to be undertaken,
        to revert to the previous hard disk image if required.


        *Note:* The provisioning scheme for a machine catalog cannot be
        changed while any provisioning tasks are already executing for the
        machine catalog.  Cancel existing provisioning tasks or wait for
        their completion before updating the provisioning scheme.

        API operation: POST /MachineCatalogs/{nameOrId}/$UpdateProvisioningScheme (MachineCatalogs_UpdateMachineCatalogProvisioningScheme).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER MachineCatalog
        Name or ID of the machine catalog. If the catalog is present in a catalog folder, specify the name in this format: {catalog folder path plus catalog name}. For example, FolderName1|FolderName2|CatalogName. Accepts pipeline input by property name.

    .PARAMETER MasterImagePath
        The path in the resource pool to the virtual machine snapshot or VM template that will be used. This identifies the hard disk to be used and the default values for the memory and processors. This must be a path to a Snapshot or Template item in the resource pool to which the Machine Catalog is associated.

    .PARAMETER MachineProfilePath
        The path in the resource pool to the virtual machine template that will be used. This identifies the VM template to be used and the default values for the tags, virtual machine size, boot diagnostics, host cache property of OS disk, accelerated networking and availability zone. This must be a path to a Virtual machine or Template item in the resource pool to which the Machine Catalog is associated.

    .PARAMETER StoreOldImage
        Whether the old image is stored in the catalog history.

    .PARAMETER MinimumFunctionalLevel
        Functional level for VDAs. Allowed values: Unknown, L5, LMIN, L7, L7_6, L7_7, L7_8, L7_9, L7_20, L7_25, L7_30, L7_34, LMAX.

    .PARAMETER MasterImageNote
        The note of the new image.

    .PARAMETER CpuCount
        'DEPRECATED.' The number of processors that virtual machines created from the provisioning scheme should use.

    .PARAMETER MemoryMB
        'DEPRECATED.' The maximum amount of memory that virtual machines created from the provisioning scheme should use.

    .PARAMETER ServiceOfferingPath
        'DEPRECATED.' The hypervisor resource path of the Cloud service offering to use when creating machines.

    .PARAMETER CustomProperties
        The properties of the provisioning scheme that are specific to the target hosting infrastructure.

    .PARAMETER CustomPropertiesInString
        The properties of the provisioning scheme in a single string, that are specific to the target hosting infrastructure. This is an optional method to set the custom properties which are not in the form of an array.

    .PARAMETER RebootOptions
        Options for triggering a reboot of all machines in a machine catalog. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER NumTotalMachines
        'DEPRECATED.' Total number of machines desired within the catalog. Optional; default is to leave the number of machines in the catalog unchanged.

    .PARAMETER MachineAccountCreationRules
        Updates to machine account creation rules. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER AddAvailableMachineAccounts
        'DEPRECATED.' List of Active Directory machine accounts to add to the pool of available accounts that are to be used when machines are provisioned.

    .PARAMETER RemoveAvailableMachineAccounts
        'DEPRECATED.' List of Active Directory machine accounts to remove from the pool of available accounts that are used when machines are provisioned.

    .PARAMETER MachineAccountDeleteOption
        Option for how to treat deleted machine accounts. Allowed values: Unknown, Leave, None, Disable, Delete.

    .PARAMETER AssignImageVersionToProvisioningScheme
        Base request object representing the assignment of image version to a provisioning scheme. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER Metadata
        The metadata of provisioning scheme. Set the value of the NameValueStringPairModel is null or empty will be remove this metadata. Not existing Name and Value NameValueStringPairModel object will be added. The same Name but different value object will be updated. If Metadata is specified, note that other properties in request will be ignored. So MasterImagePath and AssignImageVersionToProvisioningScheme only can be null or empty, to avoid unintented update.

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
        PS C:\> Update-CvadMachineCatalogProvisioningScheme -MachineCatalog 'Example' -WhatIf

        Update the machine catalog's provisioning scheme. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Update-CvadMachineCatalogProvisioningScheme -MachineCatalog 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Update-CvadMachineCatalogProvisioningScheme -MachineCatalog 'Example' -Async -WhatIf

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
        [string]$MasterImagePath,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$MachineProfilePath,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$StoreOldImage,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'L5', 'LMIN', 'L7', 'L7_6', 'L7_7', 'L7_8', 'L7_9', 'L7_20', 'L7_25', 'L7_30', 'L7_34', 'LMAX')]
        [string]$MinimumFunctionalLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$MasterImageNote,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$CpuCount,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MemoryMB,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ServiceOfferingPath,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$CustomProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CustomPropertiesInString,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$RebootOptions,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$NumTotalMachines,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$MachineAccountCreationRules,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$AddAvailableMachineAccounts,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$RemoveAvailableMachineAccounts,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Leave', 'None', 'Disable', 'Delete')]
        [string]$MachineAccountDeleteOption,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$AssignImageVersionToProvisioningScheme,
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
        $operationId = "MachineCatalogs_UpdateMachineCatalogProvisioningScheme"; $zMethod = 'POST'; $zPath = '/MachineCatalogs/{nameOrId}/$UpdateProvisioningScheme'; $zRequiresSite = $true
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
            $zBody = $null
            if ($PSBoundParameters.ContainsKey('Body'))
            {
                if ($Body -is [string]) { $zBody = $Body }
                else { $zBody = ConvertTo-Json -InputObject $Body -Depth 20 -Compress }
            }
            if (-not $PSBoundParameters.ContainsKey('Body'))
            {
                $zBodyTable = [ordered]@{}
                if ($PSBoundParameters.ContainsKey('MasterImagePath')) { $zBodyTable['MasterImagePath'] = $MasterImagePath }
                if ($PSBoundParameters.ContainsKey('MachineProfilePath')) { $zBodyTable['MachineProfilePath'] = $MachineProfilePath }
                if ($PSBoundParameters.ContainsKey('StoreOldImage')) { $zBodyTable['StoreOldImage'] = $StoreOldImage }
                if ($PSBoundParameters.ContainsKey('MinimumFunctionalLevel')) { $zBodyTable['MinimumFunctionalLevel'] = $MinimumFunctionalLevel }
                if ($PSBoundParameters.ContainsKey('MasterImageNote')) { $zBodyTable['MasterImageNote'] = $MasterImageNote }
                if ($PSBoundParameters.ContainsKey('CpuCount')) { $zBodyTable['CpuCount'] = $CpuCount }
                if ($PSBoundParameters.ContainsKey('MemoryMB')) { $zBodyTable['MemoryMB'] = $MemoryMB }
                if ($PSBoundParameters.ContainsKey('ServiceOfferingPath')) { $zBodyTable['ServiceOfferingPath'] = $ServiceOfferingPath }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('CustomPropertiesInString')) { $zBodyTable['CustomPropertiesInString'] = $CustomPropertiesInString }
                if ($PSBoundParameters.ContainsKey('RebootOptions')) { $zBodyTable['RebootOptions'] = $RebootOptions }
                if ($PSBoundParameters.ContainsKey('NumTotalMachines')) { $zBodyTable['NumTotalMachines'] = $NumTotalMachines }
                if ($PSBoundParameters.ContainsKey('MachineAccountCreationRules')) { $zBodyTable['MachineAccountCreationRules'] = $MachineAccountCreationRules }
                if ($PSBoundParameters.ContainsKey('AddAvailableMachineAccounts')) { $zBodyTable['AddAvailableMachineAccounts'] = $AddAvailableMachineAccounts }
                if ($PSBoundParameters.ContainsKey('RemoveAvailableMachineAccounts')) { $zBodyTable['RemoveAvailableMachineAccounts'] = $RemoveAvailableMachineAccounts }
                if ($PSBoundParameters.ContainsKey('MachineAccountDeleteOption')) { $zBodyTable['MachineAccountDeleteOption'] = $MachineAccountDeleteOption }
                if ($PSBoundParameters.ContainsKey('AssignImageVersionToProvisioningScheme')) { $zBodyTable['AssignImageVersionToProvisioningScheme'] = $AssignImageVersionToProvisioningScheme }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update the machine catalog''s provisioning scheme'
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
