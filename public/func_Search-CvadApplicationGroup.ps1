function Search-CvadApplicationGroup
{
<#
    .SYNOPSIS
        Perform an advanced search for application groups.

    .DESCRIPTION
        Perform an advanced search for application groups.  Note that some combinations
        of search parameters may result in slow performance.

        API operation: POST /ApplicationGroups/$search (ApplicationGroups_DoApplicationGroupSearch).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ApplicationFolder
        Application folder in which to search for the application.

    .PARAMETER IncludeSubFolders
        Whether to include subfolders of the ApplicationFolder in the search for the application.

    .PARAMETER ApplicationGroup
        Application group in which to search for the application.

    .PARAMETER BasicSearchString
        Basic search string. Specify a string which will match if contained within the application name.

    .PARAMETER SearchFilters
        List of advanced search filters.

    .PARAMETER SortCriteria
        Application sort criteria. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER SearchFilterGroups
        List of advanced search filter groups.

    .PARAMETER SearchFilterGroupsType
        The search filter groups type Allowed values: Or, And.

    .PARAMETER ApplicationGroupFolder
        Application group folder in which to search for the application group.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER Limit
        The max number of application groups returned by this query. If not specified, the server might use a default limit of 250 items. If the specified value is larger than 1000, the server might reject the call. The default and maximum values depend on server settings.

    .PARAMETER ContinuationToken
        If a query cannot be completed, the response will have a ContinuationToken set. To obtain more results from the query, pass the continuation token back into the query to get the next batch of results.

    .PARAMETER Fields
        Optional filter, removing unspecified properties that otherwise would have been sent by the server.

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
        PS C:\> Search-CvadApplicationGroup

        Perform an advanced search for application groups.

    .EXAMPLE
        PS C:\> Search-CvadApplicationGroup -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Search-CvadApplicationGroup -All

        Follows the continuation tokens so every item is returned.

    .EXAMPLE
        PS C:\> Search-CvadApplicationGroup -Async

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
    [CmdletBinding(DefaultParameterSetName = 'Properties', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApplicationFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludeSubFolders,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApplicationGroup,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$BasicSearchString,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$SearchFilters,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$SortCriteria,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$SearchFilterGroups,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Or', 'And')]
        [string]$SearchFilterGroupsType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApplicationGroupFolder,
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
        [string]$Fields,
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
        $operationId = "ApplicationGroups_DoApplicationGroupSearch"; $zMethod = 'POST'; $zPath = '/ApplicationGroups/$search'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('Limit')) { $zQuery['limit'] = [string]$Limit }
            if ($PSBoundParameters.ContainsKey('ContinuationToken')) { $zQuery['continuationToken'] = $ContinuationToken }
            if ($PSBoundParameters.ContainsKey('Fields')) { $zQuery['fields'] = $Fields }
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
                if ($PSBoundParameters.ContainsKey('ApplicationFolder')) { $zBodyTable['ApplicationFolder'] = $ApplicationFolder }
                if ($PSBoundParameters.ContainsKey('IncludeSubFolders')) { $zBodyTable['IncludeSubFolders'] = $IncludeSubFolders }
                if ($PSBoundParameters.ContainsKey('ApplicationGroup')) { $zBodyTable['ApplicationGroup'] = $ApplicationGroup }
                if ($PSBoundParameters.ContainsKey('BasicSearchString')) { $zBodyTable['BasicSearchString'] = $BasicSearchString }
                if ($PSBoundParameters.ContainsKey('SearchFilters')) { $zBodyTable['SearchFilters'] = $SearchFilters }
                if ($PSBoundParameters.ContainsKey('SortCriteria')) { $zBodyTable['SortCriteria'] = $SortCriteria }
                if ($PSBoundParameters.ContainsKey('SearchFilterGroups')) { $zBodyTable['SearchFilterGroups'] = $SearchFilterGroups }
                if ($PSBoundParameters.ContainsKey('SearchFilterGroupsType')) { $zBodyTable['SearchFilterGroupsType'] = $SearchFilterGroupsType }
                if ($PSBoundParameters.ContainsKey('ApplicationGroupFolder')) { $zBodyTable['ApplicationGroupFolder'] = $ApplicationGroupFolder }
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
