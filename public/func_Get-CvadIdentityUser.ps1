function Get-CvadIdentityUser
{
<#
    .SYNOPSIS
        Get users from identity provider.

    .DESCRIPTION
        Gets one item or a list, depending on the parameters you use.

        GET /Identity/Users: Get users from identity provider.

        GET /Identity/Users/{userOrGroup}: Get a single user or group.

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER UserOrGroup
        Identity of the user or group to get. Accepts pipeline input by property name.

    .PARAMETER Provider
        Provider to get users from. Allowed values: Unknown, AD, AzureAD, Okta, Google, All.

    .PARAMETER Forest
        Forest to get users from. If not specified, all forests are queried, which may take a long time.

    .PARAMETER Domain
        Domain to get users from. If not specified, all domains in the forest(s) are queried, which may take a long time.

    .PARAMETER Tenant
        Tenant to get users from.

    .PARAMETER User
        Specific user(s) to filter the results to. If not specified, all matching users are returned. If set, 'recursive' parameter is ignored and is implied 'true'.

    .PARAMETER StartsWith
        Search for users that start with a string. This parameter is exclusive with 'contains', and 'matches'.

    .PARAMETER Contains
        Search for users that contain a string. This parameter is exclusive with 'startsWith', and 'matches'.

    .PARAMETER MatchesFilter
        Search for users that match a string. This parameter is exclusive with 'startsWith', and 'contains'.

    .PARAMETER ParentOU
        The parent OU to search. If not specified, will search from the root OU.

    .PARAMETER Recursive
        Indicates whether the search should be recursive.

    .PARAMETER UserType
        Indicates user type(s) that should be retrieved. If not specified, all user types will be searched. Allowed values: Unknown, User, Group, All.

    .PARAMETER DirectoryServerHint
        Hint to inform the system of a directory server which is most likely to successfully perform the operation.

    .PARAMETER PropertiesToRetrieve
        Properties to retrieve. This should be specified as an integer representing the OR-ed together values of the properties. If not specified, all properties will be retrieved.

    .PARAMETER Limit
        Maximum number of items to return. If more items are available, a continuation token will be returned. If not specified, all items will be returned.

    .PARAMETER ContinuationToken
        If specified, a previous query will be continued. The caller must specify the same query parameters and admin credentials as the initial query or else the behavior is undefined.

    .PARAMETER IdpInstanceId
        Instance id of the identity provider.

    .PARAMETER IncludeIdentityClaims
        Include the identity claims in the results.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER AdminCredential
        A credential to use for this operation (X-AdminCredential header) instead of the account the service runs under. It is sent as a Basic authorization value.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .PARAMETER All
        Follow the continuation tokens and return every item, not just the first page.

    .EXAMPLE
        PS C:\> Get-CvadIdentityUser

        Lists all items.

    .EXAMPLE
        PS C:\> Get-CvadIdentityUser -UserOrGroup 'Example'

        Get a single user or group Uses the ByUserOrGroup parameter set.

    .EXAMPLE
        PS C:\> Get-CvadIdentityUser -All | Select-Object -First 10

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
        [Parameter(ParameterSetName = 'ByUserOrGroup', Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$UserOrGroup,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('Unknown', 'AD', 'AzureAD', 'Okta', 'Google', 'All')]
        [string]$Provider,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'ByUserOrGroup')]
        [string]$Forest,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'ByUserOrGroup')]
        [string]$Domain,
        [Parameter(ParameterSetName = 'List')]
        [string]$Tenant,
        [Parameter(ParameterSetName = 'List')]
        [string[]]$User,
        [Parameter(ParameterSetName = 'List')]
        [string]$StartsWith,
        [Parameter(ParameterSetName = 'List')]
        [string]$Contains,
        [Parameter(ParameterSetName = 'List')]
        [string]$MatchesFilter,
        [Parameter(ParameterSetName = 'List')]
        [string]$ParentOU,
        [Parameter(ParameterSetName = 'List')]
        [switch]$Recursive,
        [Parameter(ParameterSetName = 'List')]
        [ValidateSet('Unknown', 'User', 'Group', 'All')]
        [string]$UserType,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'ByUserOrGroup')]
        [string]$DirectoryServerHint,
        [Parameter(ParameterSetName = 'List')]
        [Parameter(ParameterSetName = 'ByUserOrGroup')]
        [int]$PropertiesToRetrieve,
        [Parameter(ParameterSetName = 'List')]
        [int]$Limit,
        [Parameter(ParameterSetName = 'List')]
        [string]$ContinuationToken,
        [Parameter(ParameterSetName = 'List')]
        [string]$IdpInstanceId,
        [Parameter(ParameterSetName = 'List')]
        [switch]$IncludeIdentityClaims,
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
            'List' { $operationId = "Identity_GetUsers"; $zMethod = 'GET'; $zPath = '/Identity/Users'; $zRequiresSite = $true }
            'ByUserOrGroup' { $operationId = "Identity_GetUser"; $zMethod = 'GET'; $zPath = '/Identity/Users/{userOrGroup}'; $zRequiresSite = $true }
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
                'ByUserOrGroup' { $zPathValues['userOrGroup'] = $UserOrGroup; }
            }
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('Provider')) { $zQuery['provider'] = $Provider }
            if ($PSBoundParameters.ContainsKey('Forest')) { $zQuery['forest'] = $Forest }
            if ($PSBoundParameters.ContainsKey('Domain')) { $zQuery['domain'] = $Domain }
            if ($PSBoundParameters.ContainsKey('Tenant')) { $zQuery['tenant'] = $Tenant }
            if ($PSBoundParameters.ContainsKey('User')) { $zQuery['user'] = @($User | ForEach-Object { [string]$_ }) }
            if ($PSBoundParameters.ContainsKey('StartsWith')) { $zQuery['startsWith'] = $StartsWith }
            if ($PSBoundParameters.ContainsKey('Contains')) { $zQuery['contains'] = $Contains }
            if ($PSBoundParameters.ContainsKey('MatchesFilter')) { $zQuery['matches'] = $MatchesFilter }
            if ($PSBoundParameters.ContainsKey('ParentOU')) { $zQuery['parentOU'] = $ParentOU }
            if ($Recursive.IsPresent) { $zQuery['recursive'] = $true }
            if ($PSBoundParameters.ContainsKey('UserType')) { $zQuery['userType'] = $UserType }
            if ($PSBoundParameters.ContainsKey('DirectoryServerHint')) { $zQuery['directoryServerHint'] = $DirectoryServerHint }
            if ($PSBoundParameters.ContainsKey('PropertiesToRetrieve')) { $zQuery['propertiesToRetrieve'] = [string]$PropertiesToRetrieve }
            if ($PSBoundParameters.ContainsKey('Limit')) { $zQuery['limit'] = [string]$Limit }
            if ($PSBoundParameters.ContainsKey('ContinuationToken')) { $zQuery['continuationToken'] = $ContinuationToken }
            if ($PSBoundParameters.ContainsKey('IdpInstanceId')) { $zQuery['idpInstanceId'] = $IdpInstanceId }
            if ($IncludeIdentityClaims.IsPresent) { $zQuery['includeIdentityClaims'] = $true }
            if ($Async.IsPresent) { $zQuery['async'] = $true }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            if ($PSBoundParameters.ContainsKey('AdminCredential'))
            {
                $zAdminPair = '{0}:{1}' -f $AdminCredential.UserName, $AdminCredential.GetNetworkCredential().Password
                $zExtra['X-AdminCredential'] = 'Basic ' + [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($zAdminPair))
            }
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
