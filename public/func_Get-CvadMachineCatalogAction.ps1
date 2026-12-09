function Get-CvadMachineCatalogAction
{
<#
    .SYNOPSIS
        Get all machine catalog actions.

    .DESCRIPTION
        Gets one item or a list, depending on the parameters you use.

        GET /machineCatalogActions: Get all machine catalog actions.

        GET /machineCatalogs/{catalogNameOrId}/actions: Get machine catalog actions by specified catalog name or id and action Id.

        GET /machineCatalogs/{catalogNameOrId}/actions/{actionId}: Get specified machine catalog specified action.

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Catalog
        The machine catalog name or id. Accepts pipeline input by property name.

    .PARAMETER ActionIdPath
        The action Id, the guid string value.

    .PARAMETER Limit
        The max number of actions returned by this query. If not specified, the server might use a default limit of 250 items. If the specified value is larger than 1000, the server might reject the call. The default and maximum values depend on server settings.

    .PARAMETER ContinuationToken
        If a query cannot be completed, the response will have a ContinuationToken set. To obtain more results from the query, pass the continuation token back into the query to get the next batch of results.

    .PARAMETER ActionId
        The action Id, the guid string value.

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
        PS C:\> Get-CvadMachineCatalogAction

        Lists all items.

    .EXAMPLE
        PS C:\> Get-CvadMachineCatalogAction -Catalog 'Example'

        Get machine catalog actions by specified catalog name or id and action Id. Uses the ByCatalog parameter set.

    .EXAMPLE
        PS C:\> Get-CvadMachineCatalogAction -Catalog 'Example' -ActionIdPath 'Example'

        Get specified machine catalog specified action. Uses the ByCatalogActionId parameter set.

    .EXAMPLE
        PS C:\> Get-CvadMachineCatalogAction -All | Select-Object -First 10

        Follows the continuation tokens so every item is returned, then shows the first ten.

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
    [CmdletBinding(DefaultParameterSetName = 'List', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'ByCatalog', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'ByCatalogActionId', Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('CatalogNameOrId')]
        [ValidateNotNullOrEmpty()]
        [string]$Catalog,
        [Parameter(ParameterSetName = 'ByCatalogActionId', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$ActionIdPath,
        [Parameter(ParameterSetName = 'List')]
        [int]$Limit,
        [Parameter(ParameterSetName = 'List')]
        [string]$ContinuationToken,
        [Parameter(ParameterSetName = 'ByCatalog')]
        [string]$ActionId,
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
        switch ($PSCmdlet.ParameterSetName)
        {
            'List' { $operationId = "Actions_GetActions"; $zMethod = 'GET'; $zPath = '/machineCatalogActions'; $zRequiresSite = $true }
            'ByCatalog' { $operationId = "Actions_GetAction"; $zMethod = 'GET'; $zPath = '/machineCatalogs/{catalogNameOrId}/actions'; $zRequiresSite = $true }
            'ByCatalogActionId' { $operationId = "Actions_GetActionById"; $zMethod = 'GET'; $zPath = '/machineCatalogs/{catalogNameOrId}/actions/{actionId}'; $zRequiresSite = $true }
        }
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
            switch ($PSCmdlet.ParameterSetName)
            {
                'List' { $null = $null }
                'ByCatalog' { $zPathValues['catalogNameOrId'] = $Catalog; }
                'ByCatalogActionId' { $zPathValues['catalogNameOrId'] = $Catalog; $zPathValues['actionId'] = $ActionIdPath; }
            }
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('Limit')) { $zQuery['limit'] = [string]$Limit }
            if ($PSBoundParameters.ContainsKey('ContinuationToken')) { $zQuery['continuationToken'] = $ContinuationToken }
            if ($PSBoundParameters.ContainsKey('ActionId')) { $zQuery['actionId'] = $ActionId }
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            $zBody = $null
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
