function Get-CvadHypervisorResourcePoolResource
{
<#
    .SYNOPSIS
        Get the resources within a hypervisor resource pool.

    .DESCRIPTION
        Get the resources within a hypervisor resource pool.  Note: in previous
        versions of the API, resource pools were referred to as "HostingUnits".
        A caller can recursively enumerate by:
        * Call with no 'path', and 'children' equal to '1'.
        * For each of the result's
          Children where
          IsContainer is 'true', call
          with 'path' equal to that item's
          RelativePath and 'children'
          equal to '1'.
        * Repeat recursively.
        URI with ?noCache=true can ignore the cache and fetch the data directly.
        URI with ?force=true can get the VMs which provisioned by MCS.
        URI with ?recurse=true can recurse fetch all resources under this folder.

        API operation: GET /hypervisors/{nameOrId}/resourcePools/{poolId}/resources (Hypervisors_GetHypervisorResourcePoolResources).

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
        Path to the resource container within the resource pool. The path may either be a relative path as specified by RelativePath, or may be a URL-encoded XenApp & XenDesktop resource path starting with 'XDHyp:'; for example, as specified by XDPath.

    .PARAMETER Children
        Specifies the number of levels of children to enumerate. Default is '0', meaning that only the object referred to by 'path' is returned and its Children array will be left null. A special value of '-1' indicates that the entire resource hierarchy should be enumerated. Use with care! It may take a very long time to enumerate a large number of resources from a hypervisor, and the call may time out before completing.

    .PARAMETER Type
        If specified, limits the results to the specified resource type(s).

    .PARAMETER ShowTagged
        By default, items which are tagged by XenDesktop are not shown. Set this to 'true' to override that behavior.

    .PARAMETER DetailFilter
        If 'true', full details of VMs, snapshots, and templates will be retrieved. This can be very time-consuming and will reduce the performance of the call. May only be used if 'path' refers to a VM, snapshot, or template resource. <!-- Internally this calls Get-HypConfigurationObjectForItem -->

    .PARAMETER NoCache
        Disable the cache.

    .PARAMETER Force
        Get the VMs provisioned by MCS.

    .PARAMETER Recurse
        Fetch all resources under this folder.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> Get-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example'

        Get the resources within a hypervisor resource pool.

    .EXAMPLE
        PS C:\> Get-CvadHypervisorResourcePoolResource -Hypervisor 'Example' -PoolId 'Example' -Async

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
    [CmdletBinding(PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Name')]
        [ValidateNotNullOrEmpty()]
        [string]$Hypervisor,
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$PoolId,
        [Parameter()]
        [string]$Path,
        [Parameter()]
        [int]$Children,
        [Parameter()]
        [string[]]$Type,
        [Parameter()]
        [switch]$ShowTagged,
        [Parameter()]
        [switch]$DetailFilter,
        [Parameter()]
        [switch]$NoCache,
        [Parameter()]
        [switch]$Force,
        [Parameter()]
        [switch]$Recurse,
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
        $operationId = "Hypervisors_GetHypervisorResourcePoolResources"; $zMethod = 'GET'; $zPath = '/hypervisors/{nameOrId}/resourcePools/{poolId}/resources'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('Path')) { $zQuery['path'] = $Path }
            if ($PSBoundParameters.ContainsKey('Children')) { $zQuery['children'] = [string]$Children }
            if ($PSBoundParameters.ContainsKey('Type')) { $zQuery['type'] = @($Type | ForEach-Object { [string]$_ }) }
            if ($ShowTagged.IsPresent) { $zQuery['showTagged'] = $true }
            if ($DetailFilter.IsPresent) { $zQuery['detail'] = $true }
            if ($NoCache.IsPresent) { $zQuery['noCache'] = $true }
            if ($Force.IsPresent) { $zQuery['force'] = $true }
            if ($Recurse.IsPresent) { $zQuery['recurse'] = $true }
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            $zBody = $null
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
