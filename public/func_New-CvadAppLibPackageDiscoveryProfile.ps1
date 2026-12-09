function New-CvadAppLibPackageDiscoveryProfile
{
<#
    .SYNOPSIS
        Create an AppLib Package Discovery profile.

    .DESCRIPTION
        Create an AppLib Package Discovery profile.

        API operation: POST /AppLibPackageDiscovery/Profiles (AppLibPackageDiscovery_CreateAppLibPackageDiscoveryProfile).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

        Password and secret parameters are SecureString values and are never written to the verbose log.

    .PARAMETER DiscoveryType
        AppLibPackageDiscoveryType enumeration defines the type of discovery for AppLib packages. Allowed values: Unknown, NetworkShareDiscovery, AppVServerDiscovery, CloudpagerDiscovery.

    .PARAMETER Name
        The name of the package discovery profile

    .PARAMETER DesktopGroupUid
        The UID of the DesktopGroup from which the broker will select a VDA to run the discovery.

    .PARAMETER Path
        The root directory where the discovery will run

    .PARAMETER Recurse
        A value indicating whether to search the child directory tree.

    .PARAMETER ManagementServer
        The url of the App-V Management server that packages will be discovered from.

    .PARAMETER PublishingServer
        The url of the App-V Publishing server that packages will be discovered from.

    .PARAMETER Username
        The username of the App-V Server Administrator.

    .PARAMETER Password
        The password of the App-V Server Administrator. Pass a SecureString.

    .PARAMETER PasswordFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER DiscoverAppV
        A value indicating whether to search should Discover App-V Packages.

    .PARAMETER DiscoverMsix
        A value indicating whether to search should Discover MSIX Packages.

    .PARAMETER DiscoverAppAttach
        A value indicating whether to search should discover AppAttach Packages.

    .PARAMETER DiscoverFlexApp
        A value indicating whether to search should discover FlexApp Packages.

    .PARAMETER DiscoverElasticAppLayers
        A value indicating whether to search should discover ElasticAppLayers Packages.

    .PARAMETER DiscoverCloudpaging
        A value indicating whether to search should discover Cloudpaging Packages.

    .PARAMETER AutomateDiscovery
        A value indicating whether the discovery should run automatically.

    .PARAMETER AutoDiscoveryPeriod
        Allowed values: None, Hour, Day, Week.

    .PARAMETER AutoDiscoveryCadence
        A value indicating how often to trigger the discovery.

    .PARAMETER CleanupAbsentPackages
        A value indicating whether to clean up absent packages.

    .PARAMETER CloudpagerConsoleUrl
        The URL of the Cloudpager Console.

    .PARAMETER CloudpagerSubscriptionKey
        The Cloudpager Subscription Key. Pass a SecureString.

    .PARAMETER CloudpagerMsid
        The Cloudpager msid.

    .PARAMETER IgnoreDowngrade
        If ignore downgrade.

    .PARAMETER InplaceUpgrade
        If inplace upgrade.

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
        PS C:\> New-CvadAppLibPackageDiscoveryProfile -DiscoveryType 'Unknown' -Name 'Example' -DesktopGroupUid 1 -WhatIf

        Create an AppLib Package Discovery profile. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> New-CvadAppLibPackageDiscoveryProfile -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> New-CvadAppLibPackageDiscoveryProfile -DiscoveryType 'Unknown' -Name 'Example' -DesktopGroupUid 1 -Async -WhatIf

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
        [ValidateSet('Unknown', 'NetworkShareDiscovery', 'AppVServerDiscovery', 'CloudpagerDiscovery')]
        [string]$DiscoveryType,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [int]$DesktopGroupUid,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Path,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Recurse,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ManagementServer,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PublishingServer,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Username,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$Password,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$PasswordFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverAppV,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverMsix,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverAppAttach,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverFlexApp,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverElasticAppLayers,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DiscoverCloudpaging,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$AutomateDiscovery,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('None', 'Hour', 'Day', 'Week')]
        [string]$AutoDiscoveryPeriod,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$AutoDiscoveryCadence,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$CleanupAbsentPackages,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CloudpagerConsoleUrl,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$CloudpagerSubscriptionKey,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CloudpagerMsid,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IgnoreDowngrade,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$InplaceUpgrade,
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
        $operationId = "AppLibPackageDiscovery_CreateAppLibPackageDiscoveryProfile"; $zMethod = 'POST'; $zPath = '/AppLibPackageDiscovery/Profiles'; $zRequiresSite = $true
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
                if ($PSBoundParameters.ContainsKey('DiscoveryType')) { $zBodyTable['DiscoveryType'] = $DiscoveryType }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('DesktopGroupUid')) { $zBodyTable['DesktopGroupUid'] = $DesktopGroupUid }
                if ($PSBoundParameters.ContainsKey('Path')) { $zBodyTable['Path'] = $Path }
                if ($PSBoundParameters.ContainsKey('Recurse')) { $zBodyTable['Recurse'] = $Recurse }
                if ($PSBoundParameters.ContainsKey('ManagementServer')) { $zBodyTable['ManagementServer'] = $ManagementServer }
                if ($PSBoundParameters.ContainsKey('PublishingServer')) { $zBodyTable['PublishingServer'] = $PublishingServer }
                if ($PSBoundParameters.ContainsKey('Username')) { $zBodyTable['Username'] = $Username }
                if ($PSBoundParameters.ContainsKey('Password')) { $zBodyTable['Password'] = (New-Object System.Net.NetworkCredential('', $Password)).Password }
                if ($PSBoundParameters.ContainsKey('PasswordFormat')) { $zBodyTable['PasswordFormat'] = $PasswordFormat }
                if ($PSBoundParameters.ContainsKey('DiscoverAppV')) { $zBodyTable['DiscoverAppV'] = $DiscoverAppV }
                if ($PSBoundParameters.ContainsKey('DiscoverMsix')) { $zBodyTable['DiscoverMsix'] = $DiscoverMsix }
                if ($PSBoundParameters.ContainsKey('DiscoverAppAttach')) { $zBodyTable['DiscoverAppAttach'] = $DiscoverAppAttach }
                if ($PSBoundParameters.ContainsKey('DiscoverFlexApp')) { $zBodyTable['DiscoverFlexApp'] = $DiscoverFlexApp }
                if ($PSBoundParameters.ContainsKey('DiscoverElasticAppLayers')) { $zBodyTable['DiscoverElasticAppLayers'] = $DiscoverElasticAppLayers }
                if ($PSBoundParameters.ContainsKey('DiscoverCloudpaging')) { $zBodyTable['DiscoverCloudpaging'] = $DiscoverCloudpaging }
                if ($PSBoundParameters.ContainsKey('AutomateDiscovery')) { $zBodyTable['AutomateDiscovery'] = $AutomateDiscovery }
                if ($PSBoundParameters.ContainsKey('AutoDiscoveryPeriod')) { $zBodyTable['AutoDiscoveryPeriod'] = $AutoDiscoveryPeriod }
                if ($PSBoundParameters.ContainsKey('AutoDiscoveryCadence')) { $zBodyTable['AutoDiscoveryCadence'] = $AutoDiscoveryCadence }
                if ($PSBoundParameters.ContainsKey('CleanupAbsentPackages')) { $zBodyTable['CleanupAbsentPackages'] = $CleanupAbsentPackages }
                if ($PSBoundParameters.ContainsKey('CloudpagerConsoleUrl')) { $zBodyTable['CloudpagerConsoleUrl'] = $CloudpagerConsoleUrl }
                if ($PSBoundParameters.ContainsKey('CloudpagerSubscriptionKey')) { $zBodyTable['CloudpagerSubscriptionKey'] = (New-Object System.Net.NetworkCredential('', $CloudpagerSubscriptionKey)).Password }
                if ($PSBoundParameters.ContainsKey('CloudpagerMsid')) { $zBodyTable['CloudpagerMsid'] = $CloudpagerMsid }
                if ($PSBoundParameters.ContainsKey('IgnoreDowngrade')) { $zBodyTable['IgnoreDowngrade'] = $IgnoreDowngrade }
                if ($PSBoundParameters.ContainsKey('InplaceUpgrade')) { $zBodyTable['InplaceUpgrade'] = $InplaceUpgrade }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Create an AppLib Package Discovery profile'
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
