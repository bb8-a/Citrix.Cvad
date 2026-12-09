function Set-CvadSiteSetting
{
<#
    .SYNOPSIS
        Update the site settings.

    .DESCRIPTION
        Update the site settings.

        API operation: PATCH /Sites/{nameOrId}/Settings (Sites_PatchSiteSettings).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Site
        Name or ID of the site. Accepts pipeline input by property name.

    .PARAMETER UseVerticalScalingForRdsLaunches
        Determines whether to use vertical scaling when considering RDS machines for launches. Vertical scaling would saturate machines in the current pool rather than send sessions to the least loaded machines. This would be a trade in performance vs. cost, where vertical scaling would be less costly.

    .PARAMETER DnsResolutionEnabled
        Changes whether ICA files returned by a broker service to a user device contain the numeric IP address or the DNS name of the desktop machine to which a session should be established.

    .PARAMETER TrustRequestsSentToTheXmlServicePortEnabled
        Changes whether the XML Service (as used by Storefront) implicitly trusts the originator of requests it receives, or whether it fully authenticates them.

    .PARAMETER WebUiPolicySetEnabled
        Determine whether the policy set in web UI is enabled or not

    .PARAMETER ConsoleInactivityTimeoutMinutes
        The max number of minutes that console can be inactive.

    .PARAMETER SupportedAuthenticators
        Authentication scheme for Orchestration service. Allowed values: None, Basic, IntegratedWindowsAuthentication, BasicAndIntegratedWindowsAuthentication, SmartCard, BasicAndSmartCard, All.

    .PARAMETER ShowSecurityBannerOnLoginPage
        Applicable only for On-Premise. Indicate whether to display security banner on the login page.

    .PARAMETER SecurityBannerOnLoginPage
        Applicable only for On-Premise. The custom security banner on the login page, max length is 5000.

    .PARAMETER ShowConnectedControllerOnLoginPage
        Applicable only for On-Premise. Indicate whether to display the DDC used for the current Studio session on the login page.

    .PARAMETER AllowedCorsOriginsForIwa
        Applicable only for On-Premise. List of origins allowed to make cross-origin requests for Integrated Windows Authentication.

    .PARAMETER MultiSites
        Applicable only for On-Premise. Multiple sites configuration.

    .PARAMETER DefaultDomain
        The default domain to be used in the login page.

    .PARAMETER MultiTenantServicesAccess
        Multi-tenant services access to DaaS. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER AotSetting
        Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER EntraIdSetting
        Represents the model for editing Entra ID settings. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .EXAMPLE
        PS C:\> Set-CvadSiteSetting -Site 'Example' -WhatIf

        Update the site settings. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadSiteSetting -Site 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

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
        [string]$Site,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$UseVerticalScalingForRdsLaunches,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DnsResolutionEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$TrustRequestsSentToTheXmlServicePortEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$WebUiPolicySetEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$ConsoleInactivityTimeoutMinutes,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('None', 'Basic', 'IntegratedWindowsAuthentication', 'BasicAndIntegratedWindowsAuthentication', 'SmartCard', 'BasicAndSmartCard', 'All')]
        [string]$SupportedAuthenticators,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShowSecurityBannerOnLoginPage,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$SecurityBannerOnLoginPage,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShowConnectedControllerOnLoginPage,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$AllowedCorsOriginsForIwa,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$MultiSites,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DefaultDomain,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$MultiTenantServicesAccess,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$AotSetting,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$EntraIdSetting,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$Locale
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = "Sites_PatchSiteSettings"; $zMethod = 'PATCH'; $zPath = '/Sites/{nameOrId}/Settings'; $zRequiresSite = $false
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
            $zPathValues['nameOrId'] = $Site
            $zQuery = [ordered]@{}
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
                if ($PSBoundParameters.ContainsKey('UseVerticalScalingForRdsLaunches')) { $zBodyTable['UseVerticalScalingForRdsLaunches'] = $UseVerticalScalingForRdsLaunches }
                if ($PSBoundParameters.ContainsKey('DnsResolutionEnabled')) { $zBodyTable['DnsResolutionEnabled'] = $DnsResolutionEnabled }
                if ($PSBoundParameters.ContainsKey('TrustRequestsSentToTheXmlServicePortEnabled')) { $zBodyTable['TrustRequestsSentToTheXmlServicePortEnabled'] = $TrustRequestsSentToTheXmlServicePortEnabled }
                if ($PSBoundParameters.ContainsKey('WebUiPolicySetEnabled')) { $zBodyTable['WebUiPolicySetEnabled'] = $WebUiPolicySetEnabled }
                if ($PSBoundParameters.ContainsKey('ConsoleInactivityTimeoutMinutes')) { $zBodyTable['ConsoleInactivityTimeoutMinutes'] = $ConsoleInactivityTimeoutMinutes }
                if ($PSBoundParameters.ContainsKey('SupportedAuthenticators')) { $zBodyTable['SupportedAuthenticators'] = $SupportedAuthenticators }
                if ($PSBoundParameters.ContainsKey('ShowSecurityBannerOnLoginPage')) { $zBodyTable['ShowSecurityBannerOnLoginPage'] = $ShowSecurityBannerOnLoginPage }
                if ($PSBoundParameters.ContainsKey('SecurityBannerOnLoginPage')) { $zBodyTable['SecurityBannerOnLoginPage'] = $SecurityBannerOnLoginPage }
                if ($PSBoundParameters.ContainsKey('ShowConnectedControllerOnLoginPage')) { $zBodyTable['ShowConnectedControllerOnLoginPage'] = $ShowConnectedControllerOnLoginPage }
                if ($PSBoundParameters.ContainsKey('AllowedCorsOriginsForIwa')) { $zBodyTable['AllowedCorsOriginsForIwa'] = $AllowedCorsOriginsForIwa }
                if ($PSBoundParameters.ContainsKey('MultiSites')) { $zBodyTable['MultiSites'] = $MultiSites }
                if ($PSBoundParameters.ContainsKey('DefaultDomain')) { $zBodyTable['DefaultDomain'] = $DefaultDomain }
                if ($PSBoundParameters.ContainsKey('MultiTenantServicesAccess')) { $zBodyTable['MultiTenantServicesAccess'] = $MultiTenantServicesAccess }
                if ($PSBoundParameters.ContainsKey('AotSetting')) { $zBodyTable['AotSetting'] = $AotSetting }
                if ($PSBoundParameters.ContainsKey('EntraIdSetting')) { $zBodyTable['EntraIdSetting'] = $EntraIdSetting }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update the site settings'
            $zTarget = $zPath
            if ($zPathValues.Count -gt 0) { $zTarget = (@($zPathValues.Values | ForEach-Object { [string]$_ }) -join ', ') }
            if (-not $PSCmdlet.ShouldProcess($zTarget, $zAction))
            {
                $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Skipped $zMethod $zPath for $zTarget (ShouldProcess).")
                return
            }
            $zArgs = @{ OperationId = $operationId; Method = $zMethod; Path = $zPath; PathValues = $zPathValues; Query = $zQuery; Body = $zBody; RequiresSite = $zRequiresSite; ExtraHeaders = $zExtra }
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
