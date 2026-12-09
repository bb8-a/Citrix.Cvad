function New-CvadIdentityServiceAccount
{
<#
    .SYNOPSIS
        Create a service account async.

    .DESCRIPTION
        Create a service account async.

        API operation: POST /Identity/ServiceAccount (Identity_CreateServiceAccount).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

        Password and secret parameters are SecureString values and are never written to the verbose log.

    .PARAMETER IdentityProviderType
        The identity provider type for the service account

    .PARAMETER IdentityProviderIdentifier
        The identity provider id for the service account

    .PARAMETER AccountId
        The identifier for the service account

    .PARAMETER SecretExpiryTime
        The secret expiration time for the service account

    .PARAMETER AccountSecret
        The secret for the service account. E.g. Azure application (client) secret if 'IdentityProviderType' is AzureAD. Pass a SecureString.

    .PARAMETER AccountSecretFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER Capabilities
        The capabilities for the service account

    .PARAMETER Scopes
        The scopes for this object

    .PARAMETER TenantId
        The tenant id

    .PARAMETER DisplayName
        The display name

    .PARAMETER Description
        The description

    .PARAMETER CustomProperties
        The custom properties Format is the following: "CustomProperties":"[{\"Name\":\"ProxyHypervisorTrafficThroughConnector\",\"Value\":\"true\"},{\"Name\":\"ZoneUid\",\"Value\":\"4e1d7040-d830-4d97-8f94-342c03846f19\"}]".

    .PARAMETER UserPrincipalName
        The Microsoft Entra ID user principal name if 'IdentityProviderType' is AzureAD.

    .PARAMETER UserSecret
        The Microsoft Entra ID user secret. Pass a SecureString.

    .PARAMETER UserSecretFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER UserSecretExpiryTime
        The Microsoft Entra ID user secret expiration time for the service account. If it is not specified, will set secret as never expires.

    .PARAMETER AccessTokenForBulk
        Get or set access token for Bulk token Pass a SecureString.

    .PARAMETER BulkTokenExpiryTime
        Bulk token expiry time (in days, range: 2-180)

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
        PS C:\> New-CvadIdentityServiceAccount -IdentityProviderType 'Example' -IdentityProviderIdentifier 'Example' -AccountId 'Example' -SecretExpiryTime 'Example' -AccountSecret (Read-Host -AsSecureString) -WhatIf

        Create a service account async. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> New-CvadIdentityServiceAccount -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> New-CvadIdentityServiceAccount -IdentityProviderType 'Example' -IdentityProviderIdentifier 'Example' -AccountId 'Example' -SecretExpiryTime 'Example' -AccountSecret (Read-Host -AsSecureString) -Async -WhatIf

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
        [string]$IdentityProviderType,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$IdentityProviderIdentifier,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$AccountId,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$SecretExpiryTime,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [securestring]$AccountSecret,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$AccountSecretFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Capabilities,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$TenantId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DisplayName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CustomProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$UserPrincipalName,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$UserSecret,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$UserSecretFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$UserSecretExpiryTime,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$AccessTokenForBulk,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$BulkTokenExpiryTime,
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
        $operationId = "Identity_CreateServiceAccount"; $zMethod = 'POST'; $zPath = '/Identity/ServiceAccount'; $zRequiresSite = $true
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
                if ($PSBoundParameters.ContainsKey('IdentityProviderType')) { $zBodyTable['IdentityProviderType'] = $IdentityProviderType }
                if ($PSBoundParameters.ContainsKey('IdentityProviderIdentifier')) { $zBodyTable['IdentityProviderIdentifier'] = $IdentityProviderIdentifier }
                if ($PSBoundParameters.ContainsKey('AccountId')) { $zBodyTable['AccountId'] = $AccountId }
                if ($PSBoundParameters.ContainsKey('SecretExpiryTime')) { $zBodyTable['SecretExpiryTime'] = $SecretExpiryTime }
                if ($PSBoundParameters.ContainsKey('AccountSecret')) { $zBodyTable['AccountSecret'] = (New-Object System.Net.NetworkCredential('', $AccountSecret)).Password }
                if ($PSBoundParameters.ContainsKey('AccountSecretFormat')) { $zBodyTable['AccountSecretFormat'] = $AccountSecretFormat }
                if ($PSBoundParameters.ContainsKey('Capabilities')) { $zBodyTable['Capabilities'] = $Capabilities }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('TenantId')) { $zBodyTable['TenantId'] = $TenantId }
                if ($PSBoundParameters.ContainsKey('DisplayName')) { $zBodyTable['DisplayName'] = $DisplayName }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('UserPrincipalName')) { $zBodyTable['UserPrincipalName'] = $UserPrincipalName }
                if ($PSBoundParameters.ContainsKey('UserSecret')) { $zBodyTable['UserSecret'] = (New-Object System.Net.NetworkCredential('', $UserSecret)).Password }
                if ($PSBoundParameters.ContainsKey('UserSecretFormat')) { $zBodyTable['UserSecretFormat'] = $UserSecretFormat }
                if ($PSBoundParameters.ContainsKey('UserSecretExpiryTime')) { $zBodyTable['UserSecretExpiryTime'] = $UserSecretExpiryTime }
                if ($PSBoundParameters.ContainsKey('AccessTokenForBulk')) { $zBodyTable['AccessTokenForBulk'] = (New-Object System.Net.NetworkCredential('', $AccessTokenForBulk)).Password }
                if ($PSBoundParameters.ContainsKey('BulkTokenExpiryTime')) { $zBodyTable['BulkTokenExpiryTime'] = $BulkTokenExpiryTime }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Create a service account async'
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
