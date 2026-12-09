function Search-CvadHypervisorResourcePoolResource
{
<#
    .SYNOPSIS
        Search the resources within a hypervisor resource pool.

    .DESCRIPTION
        Currently, support AWS, Azure, VCenter and Nutanix.

        API operation: POST /hypervisors/{nameOrId}/resourcePools/{poolId}/resources/$search (Hypervisors_DoHypervisorResourceSearch).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Hypervisor
        Name or ID of the hypervisor. Accepts pipeline input by property name.

    .PARAMETER PoolId
        Name or ID of the resource pool.

    .PARAMETER Path
        The path to retrieve contents from.

    .PARAMETER ResourceType
        Supported resource type for HypervisorResourceSearchRequestModel.ResourceType. Allowed values: Template, Vm, LaunchTemplateVersion, Folder, Snapshot, ManagedDisk, Gallery, ImageDefinition, TemplateSpec, Tag, ResourceGroup, SecurityGroup, AvailabilityZone, Network, ServiceOffering, VirtualPrivateCloud, Info, LaunchTemplate.

    .PARAMETER ResourceTypes
        The type list of resources to get. Mutually exclusive with ResourceType. All supported types are the same as ResourceType

    .PARAMETER Template
        Used for the Machine Profile ResourceTypes only. It specifies a Template identifier or name to use in validation of the Machine Profile with the given Template. The validation will pass if the given Machine Profile resource is compatible with the given Template. Only Machine Profiles which pass this validation are included.

    .PARAMETER ForwardDirection
        True if returning items which begin at the ContinuationToken, false if ending at the ContinuationToken.

    .PARAMETER NameContains
        Only return items which contain this string in their Name.

    .PARAMETER Tags
        A list of key-value pairs, searching by a tag lets you filter the resources by a tag key or a tag value(value is optional). For example: [{"Name": "Priority", "Value": "high"}, {"Name": "Name", "Value": "test"}, {"Name": "TestMachine", "Value": ""}, {"Name": "ADBackup", "Value": "Not tagged"}]

    .PARAMETER AdditionalData
        A list of key-value pairs, filtering resources based on the AdditionalData properties. All values given must match for an item to be included. For example: [{"Name": "HibernationSupported", "Value": "True"}]

    .PARAMETER Id
        Only return the item with the matching Id.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER Limit
        The max number of resources returned by this query. If not specified, the server might use a default limit of 1 item. If the specified value is larger than 1000, the server might reject the call. The default and maximum values depend on server settings.

    .PARAMETER ContinuationToken
        If a query cannot be completed, the response will have a ContinuationToken set. To obtain more results from the query, pass the continuation token back into the query to get the next batch of results.

    .PARAMETER DetailFilter
        If 'true', full details of templates will be retrieved. This can be very time-consuming and will reduce the performance of the call.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .PARAMETER All
        Follow the continuation tokens and return every item, not just the first page.

    .EXAMPLE
        PS C:\> Search-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example'

        Search the resources within a hypervisor resource pool.

    .EXAMPLE
        PS C:\> Search-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Search-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example' -All

        Follows the continuation tokens so every item is returned.

    .EXAMPLE
        PS C:\> Search-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example' -Async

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
    [CmdletBinding(DefaultParameterSetName = 'Properties', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'Body', Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Name')]
        [ValidateNotNullOrEmpty()]
        [string]$Hypervisor,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$PoolId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Path,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Template', 'Vm', 'LaunchTemplateVersion', 'Folder', 'Snapshot', 'ManagedDisk', 'Gallery', 'ImageDefinition', 'TemplateSpec', 'Tag', 'ResourceGroup', 'SecurityGroup', 'AvailabilityZone', 'Network', 'ServiceOffering', 'VirtualPrivateCloud', 'Info', 'LaunchTemplate')]
        [string]$ResourceType,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$ResourceTypes,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Template,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ForwardDirection,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$NameContains,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Tags,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$AdditionalData,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Id,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [int]$Limit,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [string]$ContinuationToken,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$DetailFilter,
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
        [switch]$Async,
        [Parameter()]
        [switch]$All
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "Hypervisors_DoHypervisorResourceSearch"; $zMethod = 'POST'; $zPath = '/hypervisors/{nameOrId}/resourcePools/{poolId}/resources/$search'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('Limit')) { $zQuery['limit'] = [string]$Limit }
            if ($PSBoundParameters.ContainsKey('ContinuationToken')) { $zQuery['continuationToken'] = $ContinuationToken }
            if ($DetailFilter.IsPresent) { $zQuery['detail'] = $true }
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
                if ($PSBoundParameters.ContainsKey('Path')) { $zBodyTable['Path'] = $Path }
                if ($PSBoundParameters.ContainsKey('ResourceType')) { $zBodyTable['ResourceType'] = $ResourceType }
                if ($PSBoundParameters.ContainsKey('ResourceTypes')) { $zBodyTable['ResourceTypes'] = $ResourceTypes }
                if ($PSBoundParameters.ContainsKey('Template')) { $zBodyTable['Template'] = $Template }
                if ($PSBoundParameters.ContainsKey('ForwardDirection')) { $zBodyTable['ForwardDirection'] = $ForwardDirection }
                if ($PSBoundParameters.ContainsKey('NameContains')) { $zBodyTable['NameContains'] = $NameContains }
                if ($PSBoundParameters.ContainsKey('Tags')) { $zBodyTable['Tags'] = $Tags }
                if ($PSBoundParameters.ContainsKey('AdditionalData')) { $zBodyTable['AdditionalData'] = $AdditionalData }
                if ($PSBoundParameters.ContainsKey('Id')) { $zBodyTable['Id'] = $Id }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; RequiresSite = $zRequiresSite; ExtraHeaders = $zExtra }
            if ($PSBoundParameters.ContainsKey('SiteId')) { $zArgs['SiteId'] = $SiteId }
            if ($PSBoundParameters.ContainsKey('BaseUri')) { $zArgs['BaseUri'] = $BaseUri }
            if ($All.IsPresent) { $zArgs['All'] = $true }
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
                        $PSCmdlet.WriteWarning("More results are available. Use -All to return everything, or -ContinuationToken '$($zToken.Value)' to get the next page.")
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
