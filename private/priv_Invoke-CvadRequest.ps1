function Invoke-CvadRequest
{
    <#
    .SYNOPSIS
        Sends one request to the Citrix Virtual Apps and Desktops REST API on a Delivery Controller (private helper for the Citrix.Cvad cmdlets).

    .DESCRIPTION
        Builds the URL, headers and query string, resolves the site ID when the operation needs one, sends the request with
        Invoke-WebRequest, follows continuation tokens when -All is used, and returns the parsed JSON. For an accepted
        asynchronous request (HTTP 202) it returns an object with the job ID taken from the Location header.

        This helper is not exported. Authentication comes from the connection made by Connect-Cvad; the token is renewed shortly before it expires.

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.
    #>
    [CmdletBinding()]
    param
    (
        [Parameter(Mandatory)]
        [string]$OperationId,
        [Parameter(Mandatory)]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method,
        [Parameter(Mandatory)]
        [string]$Path,
        [hashtable]$PathValues,
        [System.Collections.IDictionary]$Query,
        [AllowNull()]
        [string]$Body,
        [string]$SiteId,
        [string]$BaseUri,
        [bool]$RequiresSite = $true,
        [hashtable]$ExtraHeaders,
        [switch]$All
    )
    $now = { [DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz') }
    $connection = $script:CvadConnection
    if (-not $connection -or -not $connection.Token)
    {
        throw 'Not connected to a Delivery Controller. Run Connect-Cvad first.'
    }
    $root = [string]$connection.BaseUri
    if (-not [string]::IsNullOrWhiteSpace($BaseUri))
    {
        $root = $BaseUri
    }
    $root = $root.TrimEnd('/')
    if ($root -notmatch '^https://')
    {
        throw "The base URI must start with https:// (got '$root'). The token is never sent over plain HTTP."
    }
    $effectiveCustomerId = 'CitrixOnPremises'
    if (-not [string]::IsNullOrWhiteSpace([string]$connection.CustomerId))
    {
        $effectiveCustomerId = [string]$connection.CustomerId
    }
    $transactionId = [guid]::NewGuid().ToString()
    # Renew the token shortly before it expires. The old token is the only thing sent; no password is kept.
    if ($connection.ExpiresAt -and $connection.ExpiresAt -le [DateTime]::UtcNow.AddMinutes(2))
    {
        $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,The token expires at $($connection.ExpiresAt.ToString('u')). Refreshing it.")
        $refreshBstr = [IntPtr]::Zero
        try
        {
            $refreshBstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($connection.Token)
            $refreshHeaders = @{
                'Authorization'     = 'CWSAuth Bearer=' + [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($refreshBstr)
                'Citrix-CustomerId' = $effectiveCustomerId
                'Accept'            = 'application/json'
            }
            $refreshParams = @{ Uri = ('{0}/tokens/$refresh' -f ([string]$connection.BaseUri).TrimEnd('/')); Method = 'Post'; Headers = $refreshHeaders; ErrorAction = 'Stop' }
            if ($connection.SkipCertificateCheck -and $PSVersionTable.PSVersion.Major -ge 6)
            {
                $refreshParams['SkipCertificateCheck'] = $true
            }
            $refreshed = Invoke-RestMethod @refreshParams
        }
        catch
        {
            throw "The Citrix token has expired and could not be refreshed ($($_.Exception.Message)). Run Connect-Cvad again."
        }
        finally
        {
            if ($refreshBstr -ne [IntPtr]::Zero)
            {
                [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($refreshBstr)
            }
        }
        if (-not $refreshed -or [string]::IsNullOrEmpty([string]$refreshed.Token))
        {
            throw 'The token refresh returned no token. Run Connect-Cvad again.'
        }
        $connection.Token = ConvertTo-SecureString -String ([string]$refreshed.Token) -AsPlainText -Force
        if ($refreshed.ExpiresAt)
        {
            $connection.ExpiresAt = ([DateTime]$refreshed.ExpiresAt).ToUniversalTime()
        }
        $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Success,The token was refreshed.")
    }
    $headers = @{}
    $headers['Citrix-CustomerId'] = $effectiveCustomerId
    $headers['Citrix-TransactionId'] = $transactionId
    $headers['Accept'] = 'application/json'
    $skipCertificate = [bool]$connection.SkipCertificateCheck -and $PSVersionTable.PSVersion.Major -ge 6
    $tokenBstr = [IntPtr]::Zero
    try
    {
        # The token is plain text only while the header is built
        $tokenBstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($connection.Token)
        $headers['Authorization'] = 'CWSAuth Bearer=' + [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($tokenBstr)
    }
    finally
    {
        if ($tokenBstr -ne [IntPtr]::Zero)
        {
            [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($tokenBstr)
        }
    }
    if ($RequiresSite)
    {
        $effectiveSiteId = $SiteId
        if ([string]::IsNullOrWhiteSpace($effectiveSiteId) -and -not [string]::IsNullOrWhiteSpace([string]$connection.SiteId))
        {
            $effectiveSiteId = [string]$connection.SiteId
        }
        if ([string]::IsNullOrWhiteSpace($effectiveSiteId))
        {
            if ($null -eq $script:CvadSiteCache)
            {
                $script:CvadSiteCache = @{}
            }
            $cacheKey = '{0}|{1}' -f $root, $effectiveCustomerId
            if (-not $script:CvadSiteCache.ContainsKey($cacheKey))
            {
                $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,No -SiteId given. Looking up the site with GET /me.")
                $meParams = @{ Uri = ('{0}/me' -f $root); Method = 'Get'; Headers = $headers; ErrorAction = 'Stop' }
                if ($skipCertificate)
                {
                    $meParams['SkipCertificateCheck'] = $true
                }
                $me = Invoke-RestMethod @meParams
                $customer = @($me.Customers) | Where-Object { $_.Id -eq [string]$effectiveCustomerId } | Select-Object -First 1
                if (-not $customer)
                {
                    $customer = @($me.Customers) | Select-Object -First 1
                }
                $sites = @()
                if ($customer)
                {
                    $sites = @($customer.Sites)
                }
                if ($sites.Count -eq 1)
                {
                    $script:CvadSiteCache[$cacheKey] = [string]$sites[0].Id
                }
                elseif ($sites.Count -eq 0)
                {
                    throw 'The signed-in administrator has no site on this Delivery Controller. Use -SiteId to name one.'
                }
                else
                {
                    $list = ($sites | ForEach-Object { '{0} ({1})' -f $_.Name, $_.Id }) -join ', '
                    throw "More than one site is available: $list. Use -SiteId to choose one."
                }
            }
            $effectiveSiteId = $script:CvadSiteCache[$cacheKey]
        }
        $headers['Citrix-InstanceId'] = [string]$effectiveSiteId
    }
    if ($ExtraHeaders)
    {
        foreach ($name in $ExtraHeaders.Keys)
        {
            $headers[$name] = [string]$ExtraHeaders[$name]
        }
    }
    # Backslashes are not allowed in a path segment; the API expects '|' (for example DOMAIN|NAME)
    $resolvedPath = $Path
    if ($PathValues)
    {
        foreach ($key in $PathValues.Keys)
        {
            $text = ([string]$PathValues[$key]).Replace('\', '|')
            $resolvedPath = $resolvedPath.Replace('{' + $key + '}', [System.Uri]::EscapeDataString($text))
        }
    }
    $queryTable = [ordered]@{}
    if ($Query)
    {
        foreach ($key in $Query.Keys)
        {
            $queryTable[$key] = $Query[$key]
        }
    }
    $requestParams = @{ Method = $Method; Headers = $headers; ErrorAction = 'Stop' }
    if ($skipCertificate)
    {
        $requestParams['SkipCertificateCheck'] = $true
    }
    if ($PSVersionTable.PSVersion.Major -lt 6)
    {
        $requestParams['UseBasicParsing'] = $true
    }
    if (-not [string]::IsNullOrEmpty($Body))
    {
        $requestParams['Body'] = [System.Text.Encoding]::UTF8.GetBytes($Body)
        $requestParams['ContentType'] = 'application/json; charset=utf-8'
    }
    $collected = New-Object System.Collections.Generic.List[object]
    $parsed = $null
    do
    {
        $pairs = New-Object System.Collections.Generic.List[string]
        foreach ($key in $queryTable.Keys)
        {
            $value = $queryTable[$key]
            foreach ($entry in @($value))
            {
                if ($entry -is [bool])
                {
                    $entry = $entry.ToString().ToLowerInvariant()
                }
                $pairs.Add(('{0}={1}' -f [System.Uri]::EscapeDataString($key), [System.Uri]::EscapeDataString([string]$entry)))
            }
        }
        $uri = '{0}{1}' -f $root, $resolvedPath
        if ($pairs.Count -gt 0)
        {
            $uri = '{0}?{1}' -f $uri, ($pairs -join '&')
        }
        $requestParams['Uri'] = $uri
        $PSCmdlet.WriteVerbose("$(& $now),$OperationId,Information,Request $Method $uri (CustomerId: $effectiveCustomerId, TransactionId: $transactionId).")
        $response = Invoke-WebRequest @requestParams
        $parsed = $null
        if ($response.Content)
        {
            $raw = $response.Content
            if ($raw -is [byte[]])
            {
                $raw = [System.Text.Encoding]::UTF8.GetString($raw)
            }
            try
            {
                $parsed = $raw | ConvertFrom-Json
            }
            catch
            {
                $parsed = $raw
            }
        }
        if ([int]$response.StatusCode -eq 202)
        {
            $location = $response.Headers['Location']
            if ($location -is [array])
            {
                $location = $location[0]
            }
            $jobId = $null
            if ($location)
            {
                $jobId = ([string]$location).TrimEnd('/').Split('/')[-1]
            }
            return [pscustomobject]@{
                Status = 'Accepted'
                JobId = $jobId
                Location = [string]$location
                TransactionId = $transactionId
            }
        }
        $token = $null
        if ($All -and $null -ne $parsed -and $parsed -isnot [string])
        {
            $itemsProperty = $parsed.PSObject.Properties['Items']
            $tokenProperty = $parsed.PSObject.Properties['ContinuationToken']
            if ($itemsProperty)
            {
                foreach ($entry in @($itemsProperty.Value))
                {
                    $collected.Add($entry)
                }
                if ($tokenProperty -and -not [string]::IsNullOrEmpty([string]$tokenProperty.Value))
                {
                    $token = [string]$tokenProperty.Value
                    $queryTable['continuationToken'] = $token
                }
            }
        }
    }
    while ($token)
    if ($All -and $null -ne $parsed -and $parsed -isnot [string] -and $parsed.PSObject.Properties['Items'])
    {
        $parsed.Items = $collected.ToArray()
        if ($parsed.PSObject.Properties['ContinuationToken'])
        {
            $parsed.ContinuationToken = $null
        }
    }
    return $parsed
}
