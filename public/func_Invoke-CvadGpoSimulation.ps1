function Invoke-CvadGpoSimulation
{
<#
    .SYNOPSIS
        Simulate policy application.

    .DESCRIPTION
        Simulate policy application.

        API operation: POST /gpo/simulation (Gpo_RunSimulation).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER ComputerName
        Name of the selected computer.

    .PARAMETER UserSid
        SID of the selected user.

    .PARAMETER GroupSids
        SIDs of the groups to which the user belongs.

    .PARAMETER ClientIpAddress
        Client IP address.

    .PARAMETER ClientName
        Client name.

    .PARAMETER ClientPlatform
        Client platform.

    .PARAMETER DeliveryGroupGuid
        Delivery group GUID.

    .PARAMETER DeliveryGroupType
        Delivery group type, values are members of enum DesktopKind.

    .PARAMETER ComputerOu
        The OU the computer is in.

    .PARAMETER Tags
        Tags.

    .PARAMETER IsUsingAccessGateway
        Using Access Gateway.

    .PARAMETER AccessGatewayFarm
        Access Gateway farm.

    .PARAMETER AccessGatewayTags
        Access Gateway tags.

    .PARAMETER IsUsingWanScaler
        Using WanScaler (NetScaler SD-WAN).

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER PolicySetGuid
        The GUID of the policy set, on which this simulation is run

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .EXAMPLE
        PS C:\> Invoke-CvadGpoSimulation -PolicySetGuid 'Example' -WhatIf

        Simulate policy application. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Invoke-CvadGpoSimulation -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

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
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ComputerName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$UserSid,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$GroupSids,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ClientIpAddress,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ClientName,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ClientPlatform,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DeliveryGroupGuid,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$DeliveryGroupType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ComputerOu,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tags,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsUsingAccessGateway,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AccessGatewayFarm,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$AccessGatewayTags,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IsUsingWanScaler,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [string]$PolicySetGuid,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,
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
        $operationId = "Gpo_RunSimulation"; $zMethod = 'POST'; $zPath = '/gpo/simulation'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('PolicySetGuid')) { $zQuery['policySetGuid'] = $PolicySetGuid }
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
                if ($PSBoundParameters.ContainsKey('ComputerName')) { $zBodyTable['ComputerName'] = $ComputerName }
                if ($PSBoundParameters.ContainsKey('UserSid')) { $zBodyTable['UserSid'] = $UserSid }
                if ($PSBoundParameters.ContainsKey('GroupSids')) { $zBodyTable['GroupSids'] = $GroupSids }
                if ($PSBoundParameters.ContainsKey('ClientIpAddress')) { $zBodyTable['ClientIpAddress'] = $ClientIpAddress }
                if ($PSBoundParameters.ContainsKey('ClientName')) { $zBodyTable['ClientName'] = $ClientName }
                if ($PSBoundParameters.ContainsKey('ClientPlatform')) { $zBodyTable['ClientPlatform'] = $ClientPlatform }
                if ($PSBoundParameters.ContainsKey('DeliveryGroupGuid')) { $zBodyTable['DeliveryGroupGuid'] = $DeliveryGroupGuid }
                if ($PSBoundParameters.ContainsKey('DeliveryGroupType')) { $zBodyTable['DeliveryGroupType'] = $DeliveryGroupType }
                if ($PSBoundParameters.ContainsKey('ComputerOu')) { $zBodyTable['ComputerOu'] = $ComputerOu }
                if ($PSBoundParameters.ContainsKey('Tags')) { $zBodyTable['Tags'] = $Tags }
                if ($PSBoundParameters.ContainsKey('IsUsingAccessGateway')) { $zBodyTable['IsUsingAccessGateway'] = $IsUsingAccessGateway }
                if ($PSBoundParameters.ContainsKey('AccessGatewayFarm')) { $zBodyTable['AccessGatewayFarm'] = $AccessGatewayFarm }
                if ($PSBoundParameters.ContainsKey('AccessGatewayTags')) { $zBodyTable['AccessGatewayTags'] = $AccessGatewayTags }
                if ($PSBoundParameters.ContainsKey('IsUsingWanScaler')) { $zBodyTable['IsUsingWanScaler'] = $IsUsingWanScaler }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Simulate policy application'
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
