function Get-CvadIdentityAzureADTenantAzureADSecurityGroup
{
<#
    .SYNOPSIS
        Query Microsoft Entra ID security group by user's input.

    .DESCRIPTION
        Gets one item or a list, depending on the parameters you use.

        GET /Identity/AzureADTenants/{azureAdTenantId}/AzureADSecurityGroups: When user's input all are empty, then all those assigned security group in a specific tenant it will be retrieved.

        GET /Identity/AzureADTenants/{azureAdTenantId}/AzureADSecurityGroups/{groupId}: Retrieves Microsoft Entra ID's security groups by user's input.

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER AzureAdTenantId
        The specific azure tenant id. Accepts pipeline input by property name.

    .PARAMETER GroupId
        Microsoft Entra ID security group's objectId

    .PARAMETER Name
        Specific the group display name.

    .PARAMETER Assigned
        When name is empty, assigned only support the value of true.

    .PARAMETER MaxCount
        The max return count,default is 300.

    .PARAMETER ServiceAccountUid
        The service account uid.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER AccessToken
        An access token to use for this operation (X-AccessToken header). The cmdlet sends it as a Bearer value.

    .EXAMPLE
        PS C:\> Get-CvadIdentityAzureADTenantAzureADSecurityGroup -AzureAdTenantId 'Example'

        Query Microsoft Entra ID security group by user's input. Uses the ByAzureAdTenantId parameter set.

    .EXAMPLE
        PS C:\> Get-CvadIdentityAzureADTenantAzureADSecurityGroup -AzureAdTenantId 'Example' -GroupId 'Example'

        Get Microsoft Entra ID security group by group id. Uses the ByAzureAdTenantIdGroupId parameter set.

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
    [CmdletBinding(DefaultParameterSetName = 'ByAzureAdTenantId', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'ByAzureAdTenantId', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'ByAzureAdTenantIdGroupId', Mandatory, ValueFromPipelineByPropertyName)]
        [ValidateNotNullOrEmpty()]
        [string]$AzureAdTenantId,
        [Parameter(ParameterSetName = 'ByAzureAdTenantIdGroupId', Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$GroupId,
        [Parameter(ParameterSetName = 'ByAzureAdTenantId')]
        [string]$Name,
        [Parameter(ParameterSetName = 'ByAzureAdTenantId')]
        [bool]$Assigned,
        [Parameter(ParameterSetName = 'ByAzureAdTenantId')]
        [int]$MaxCount,
        [Parameter(ParameterSetName = 'ByAzureAdTenantId')]
        [Parameter(ParameterSetName = 'ByAzureAdTenantIdGroupId')]
        [string]$ServiceAccountUid,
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
        [securestring]$AccessToken
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        switch ($PSCmdlet.ParameterSetName)
        {
            'ByAzureAdTenantId' { $operationId = "Identity_QueryAzureAdSecurityGroups"; $zMethod = 'GET'; $zPath = '/Identity/AzureADTenants/{azureAdTenantId}/AzureADSecurityGroups'; $zRequiresSite = $true }
            'ByAzureAdTenantIdGroupId' { $operationId = "Identity_GetAzureADSecurityGroups"; $zMethod = 'GET'; $zPath = '/Identity/AzureADTenants/{azureAdTenantId}/AzureADSecurityGroups/{groupId}'; $zRequiresSite = $true }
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
                'ByAzureAdTenantId' { $zPathValues['azureAdTenantId'] = $AzureAdTenantId; }
                'ByAzureAdTenantIdGroupId' { $zPathValues['azureAdTenantId'] = $AzureAdTenantId; $zPathValues['groupId'] = $GroupId; }
            }
            $zQuery = [ordered]@{}
            if ($PSBoundParameters.ContainsKey('Name')) { $zQuery['name'] = $Name }
            if ($PSBoundParameters.ContainsKey('Assigned')) { $zQuery['assigned'] = [bool]$Assigned }
            if ($PSBoundParameters.ContainsKey('MaxCount')) { $zQuery['maxCount'] = [string]$MaxCount }
            if ($PSBoundParameters.ContainsKey('ServiceAccountUid')) { $zQuery['serviceAccountUid'] = $ServiceAccountUid }
            $zExtra = @{}
            if ($PSBoundParameters.ContainsKey('Locale')) { $zExtra['Citrix-Locale'] = $Locale }
            if ($PSBoundParameters.ContainsKey('AccessToken'))
            {
                $zExtra['X-AccessToken'] = 'Bearer ' + [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes((New-Object System.Net.NetworkCredential('', $AccessToken)).Password))
            }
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
