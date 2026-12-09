function New-CvadMachineCatalogUpgradeSchedule
{
<#
    .SYNOPSIS
        Setup a new VDA upgrade schedule for a machine catalog.

    .DESCRIPTION
        A new VDA upgrade schedule can only be created for a machine catalog
        when the upgrade status for the catalog is UpgradeSuccessful, UpgradeFailed or UpgradeCancelled.
        If the status is ongoing or waiting to start, the operation fails.

        API operation: POST /MachineCatalogs/{nameOrId}/UpgradeSchedule (MachineCatalogs_CreateMachineCatalogUpgradeSchedule).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER MachineCatalog
        Name or ID of the machine catalog. If the catalog is present in a catalog folder, specify the name in this format: {catalog folder path plus catalog name}. For example, FolderName1|FolderName2|CatalogName. Accepts pipeline input by property name.

    .PARAMETER DurationInHours
        Timeout duration in hours. Valid range is 1 to 24.

    .PARAMETER StartDateTimeUtc
        UTC time to start the Vda upgrade. Must be a future time. If set to null, the upgrade should be started at once.

    .PARAMETER VDAComponentsAndFeaturesRequestModel
        Selection of VDA upgrade components and features related to the Machine Catalog. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER VdaWorkstationPackageUri
        Custom location to download the VDA Workstation package from. Currently, only network shares (specified using a UNC path) are supported.

    .PARAMETER VdaServerPackageUri
        Custom location to download the VDA Server package from. Currently, only network shares (specified using a UNC path) are supported.

    .PARAMETER ConcurrencyLevel
        Limits the Concurrent upgrades that can happen at any time in Upgrade Window.

    .PARAMETER FailureThreshold
        Limits the number of failures that can take place during a scheduled upgrade.

    .PARAMETER LogoffOption
        Logoff options for VDA upgrade. Allowed values: DoNotLogoff, ActiveSessionsOnly, DisconnectedSessionsOnly, ActiveAndDisconnectedSessions.

    .PARAMETER Reboot
        Specify VDA needs to be rebooted before upgrade.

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
        PS C:\> New-CvadMachineCatalogUpgradeSchedule -MachineCatalog 'Example' -DurationInHours 1 -WhatIf

        Setup a new VDA upgrade schedule for a machine catalog. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> New-CvadMachineCatalogUpgradeSchedule -MachineCatalog 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> New-CvadMachineCatalogUpgradeSchedule -MachineCatalog 'Example' -DurationInHours 1 -Async -WhatIf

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
    [CmdletBinding(DefaultParameterSetName = 'Properties', SupportsShouldProcess, ConfirmImpact = 'Medium', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties', Mandatory, ValueFromPipelineByPropertyName)]
        [Parameter(ParameterSetName = 'Body', Mandatory, ValueFromPipelineByPropertyName)]
        [Alias('Name')]
        [ValidateNotNullOrEmpty()]
        [string]$MachineCatalog,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [int]$DurationInHours,
        [Parameter(ParameterSetName = 'Properties')]
        [datetime]$StartDateTimeUtc,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$VDAComponentsAndFeaturesRequestModel,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$VdaWorkstationPackageUri,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$VdaServerPackageUri,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$ConcurrencyLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$FailureThreshold,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('DoNotLogoff', 'ActiveSessionsOnly', 'DisconnectedSessionsOnly', 'ActiveAndDisconnectedSessions')]
        [string]$LogoffOption,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Reboot,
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
        $operationId = "MachineCatalogs_CreateMachineCatalogUpgradeSchedule"; $zMethod = 'POST'; $zPath = '/MachineCatalogs/{nameOrId}/UpgradeSchedule'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $MachineCatalog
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
                if ($PSBoundParameters.ContainsKey('DurationInHours')) { $zBodyTable['DurationInHours'] = $DurationInHours }
                if ($PSBoundParameters.ContainsKey('StartDateTimeUtc')) { $zBodyTable['StartDateTimeUtc'] = $StartDateTimeUtc.ToUniversalTime().ToString('yyyy-MM-ddTHH:mm:ss.fffZ') }
                if ($PSBoundParameters.ContainsKey('VDAComponentsAndFeaturesRequestModel')) { $zBodyTable['VDAComponentsAndFeaturesRequestModel'] = $VDAComponentsAndFeaturesRequestModel }
                if ($PSBoundParameters.ContainsKey('VdaWorkstationPackageUri')) { $zBodyTable['VdaWorkstationPackageUri'] = $VdaWorkstationPackageUri }
                if ($PSBoundParameters.ContainsKey('VdaServerPackageUri')) { $zBodyTable['VdaServerPackageUri'] = $VdaServerPackageUri }
                if ($PSBoundParameters.ContainsKey('ConcurrencyLevel')) { $zBodyTable['ConcurrencyLevel'] = $ConcurrencyLevel }
                if ($PSBoundParameters.ContainsKey('FailureThreshold')) { $zBodyTable['FailureThreshold'] = $FailureThreshold }
                if ($PSBoundParameters.ContainsKey('LogoffOption')) { $zBodyTable['LogoffOption'] = $LogoffOption }
                if ($PSBoundParameters.ContainsKey('Reboot')) { $zBodyTable['Reboot'] = $Reboot }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Setup a new VDA upgrade schedule for a machine catalog'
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
