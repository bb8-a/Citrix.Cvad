function Set-CvadApplication
{
<#
    .SYNOPSIS
        Modify an application.

    .DESCRIPTION
        Patch an application.

        API operation: PATCH /Applications/{nameOrId} (Applications_PatchApplication).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

    .PARAMETER Application
        Name or ID of the application. If the application is present in an application folder, specify the name in this format: {application folder path plus application name}. For example, FolderName1|FolderName2|ApplicationName. Accepts pipeline input by property name.

    .PARAMETER ApplicationFolder
        The folder in which the application resides. If not specified, the value will not be changed. May be specified as either the folder Id or Path. If specified as a path, and the path does not exist, it will be automatically created.

    .PARAMETER ApplicationGroups
        Specifies one or more application groups which the application will be published to. If not specified, will not be changed. If specified, the entire list of application groups must be specified. To disassociate the application from all application groups, specify an empty array ([]).

    .PARAMETER DeliveryGroups
        Specifies one or more delivery groups which the application will be published to. If not specified, will not be changed. If specified, the entire list of delivery groups must be specified. To disassociate the application from all delivery groups, specify an empty array ([]).

    .PARAMETER BrowserName
        Internal name of the application. If not specified, will not be changed. If specified, must be unique within the site. For legacy reasons the maximum length of the browser name cannot exceed 38 bytes when encoded using MBCS encoding.

    .PARAMETER Categories
        Categories in which the application resides. If not specified, the values will not be changed. If specified, the entire list is required.

    .PARAMETER ClientFolder
        The folder that the application belongs to as the user sees it. If not specified, the value will not be changed. To remove the client folder, specify the empty string ("").

    .PARAMETER CpuPriorityLevel
        Starting process priority level for an application. Allowed values: Unknown, Low, BelowNormal, Normal, AboveNormal, High.

    .PARAMETER Description
        The description of the application. If not specified, will not be changed.

    .PARAMETER Enabled
        Indicates whether this application can be launched. If not specified, will not be changed.

    .PARAMETER DoNotEnumerate
        Indicates whether this application is enumerable

    .PARAMETER HomeZone
        Home zone preference used when launching this application. If not specified, will not be changed. To disassociate the application from a home zone, set this to the empty string (""). Cannot be set for applications where ApplicationType is equal to InstalledOnClient or PublishedContent. Cannot be set if HomeZoneMode is equal to "HomeZoneMode.Ignore". If HomeZoneMode is equal to "HomeZoneMode.Only" or "HomeZoneMode.Prefer", the value must either have been previously set, or is required. May be specified as either the Id or Name of the zone.

    .PARAMETER HomeZoneMode
        Modes by which the system may choose to use a user's or application's home zone. Allowed values: Unknown, Prefer, Ignore, Only, User.

    .PARAMETER Icon
        Icon used for the application. If not specified, will not be changed.

    .PARAMETER IconFromClient
        Specifies whether the icon is gotten from user's computer at run time. If not specified, will not be changed.

    .PARAMETER IncludedUserFilterEnabled
        Specifies whether the IncludedUsers filter is enabled. If the filter is disabled then any user who satisfies the requirements of the delivery group's access polic(ies) is implicitly granted access to the application. If not specified, will not be changed.

    .PARAMETER IncludedUsers
        Specifies the included users filter of the application; that is, the users and groups who are explicitly granted access to the published application. If not specified, will not be changed. If specified, all users to be included must be specified.

    .PARAMETER PackagedApplicationVisibility
        Packaged Application visibility. Allowed values: None, Workspace, Desktop, WorkspaceAndDesktop.

    .PARAMETER InstalledAppProperties
        Response object for installed application properties. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER PackagedAppProperties
        Request object for App-V application properties. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER AppVAppProperties
        Request object for App-V application properties. Pass a hashtable or object; see the API reference for its shape.

    .PARAMETER ContentLocation
        Location of published content. If not specified, will not be changed.

    .PARAMETER Metadata
        The metadata of the application. When set the property value equal to null/empty means to remove this property.

    .PARAMETER MaxPerUserInstances
        Specifies the maximum allowed concurrently running instances of the application that an individual user can have. If not specified, will not be changed.

    .PARAMETER MaxTotalInstances
        Specifies the maximum allowed total of concurrently running instances of the application within the site. If not specified, will not be changed.

    .PARAMETER Name
        Name of the application. Only seen by administrators. If not specified, will not be changed. If specified, must be unique within the site.

    .PARAMETER PublishedName
        The name seen by end users who have access to the application. If not specified, will not be changed.

    .PARAMETER ShortcutAddedToDesktop
        Specifies whether a shortcut to the application should be placed on the user device. If not specified, will not be changed.

    .PARAMETER ShortcutAddedToStartMenu
        Specifies whether a shortcut to the application should be placed in the user's start menu on their user device. If not specified, will not be changed.

    .PARAMETER StartMenuFolder
        Specifies the name of the start menu folder that holds the application shortcut (if any). If not specified, will not be changed. To clear a previously-set value, use the empty string ("").

    .PARAMETER Visible
        Indicates whether this application is visible to users. If not specified, will not be changed.

    .PARAMETER WaitForPrinterCreation
        Specifies whether the session waits for the printers to be created before allowing the user to interact with the session. If not specified, will not be changed.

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
        PS C:\> Set-CvadApplication -Application 'Example' -WhatIf

        Modify an application. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadApplication -Application 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadApplication -Application 'Example' -Async -WhatIf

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
        [ValidateNotNullOrEmpty()]
        [string]$Application,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApplicationFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$ApplicationGroups,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$DeliveryGroups,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$BrowserName,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Categories,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ClientFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Low', 'BelowNormal', 'Normal', 'AboveNormal', 'High')]
        [string]$CpuPriorityLevel,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Description,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Enabled,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$DoNotEnumerate,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$HomeZone,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'Prefer', 'Ignore', 'Only', 'User')]
        [string]$HomeZoneMode,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Icon,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IconFromClient,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$IncludedUserFilterEnabled,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$IncludedUsers,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('None', 'Workspace', 'Desktop', 'WorkspaceAndDesktop')]
        [string]$PackagedApplicationVisibility,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$InstalledAppProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$PackagedAppProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [object]$AppVAppProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ContentLocation,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaxPerUserInstances,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaxTotalInstances,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$PublishedName,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShortcutAddedToDesktop,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$ShortcutAddedToStartMenu,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$StartMenuFolder,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$Visible,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$WaitForPrinterCreation,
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
        $operationId = "Applications_PatchApplication"; $zMethod = 'PATCH'; $zPath = '/Applications/{nameOrId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $Application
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
                if ($PSBoundParameters.ContainsKey('ApplicationFolder')) { $zBodyTable['ApplicationFolder'] = $ApplicationFolder }
                if ($PSBoundParameters.ContainsKey('ApplicationGroups')) { $zBodyTable['ApplicationGroups'] = $ApplicationGroups }
                if ($PSBoundParameters.ContainsKey('DeliveryGroups')) { $zBodyTable['DeliveryGroups'] = $DeliveryGroups }
                if ($PSBoundParameters.ContainsKey('BrowserName')) { $zBodyTable['BrowserName'] = $BrowserName }
                if ($PSBoundParameters.ContainsKey('Categories')) { $zBodyTable['Categories'] = $Categories }
                if ($PSBoundParameters.ContainsKey('ClientFolder')) { $zBodyTable['ClientFolder'] = $ClientFolder }
                if ($PSBoundParameters.ContainsKey('CpuPriorityLevel')) { $zBodyTable['CpuPriorityLevel'] = $CpuPriorityLevel }
                if ($PSBoundParameters.ContainsKey('Description')) { $zBodyTable['Description'] = $Description }
                if ($PSBoundParameters.ContainsKey('Enabled')) { $zBodyTable['Enabled'] = $Enabled }
                if ($PSBoundParameters.ContainsKey('DoNotEnumerate')) { $zBodyTable['DoNotEnumerate'] = $DoNotEnumerate }
                if ($PSBoundParameters.ContainsKey('HomeZone')) { $zBodyTable['HomeZone'] = $HomeZone }
                if ($PSBoundParameters.ContainsKey('HomeZoneMode')) { $zBodyTable['HomeZoneMode'] = $HomeZoneMode }
                if ($PSBoundParameters.ContainsKey('Icon')) { $zBodyTable['Icon'] = $Icon }
                if ($PSBoundParameters.ContainsKey('IconFromClient')) { $zBodyTable['IconFromClient'] = $IconFromClient }
                if ($PSBoundParameters.ContainsKey('IncludedUserFilterEnabled')) { $zBodyTable['IncludedUserFilterEnabled'] = $IncludedUserFilterEnabled }
                if ($PSBoundParameters.ContainsKey('IncludedUsers')) { $zBodyTable['IncludedUsers'] = $IncludedUsers }
                if ($PSBoundParameters.ContainsKey('PackagedApplicationVisibility')) { $zBodyTable['PackagedApplicationVisibility'] = $PackagedApplicationVisibility }
                if ($PSBoundParameters.ContainsKey('InstalledAppProperties')) { $zBodyTable['InstalledAppProperties'] = $InstalledAppProperties }
                if ($PSBoundParameters.ContainsKey('PackagedAppProperties')) { $zBodyTable['PackagedAppProperties'] = $PackagedAppProperties }
                if ($PSBoundParameters.ContainsKey('AppVAppProperties')) { $zBodyTable['AppVAppProperties'] = $AppVAppProperties }
                if ($PSBoundParameters.ContainsKey('ContentLocation')) { $zBodyTable['ContentLocation'] = $ContentLocation }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('MaxPerUserInstances')) { $zBodyTable['MaxPerUserInstances'] = $MaxPerUserInstances }
                if ($PSBoundParameters.ContainsKey('MaxTotalInstances')) { $zBodyTable['MaxTotalInstances'] = $MaxTotalInstances }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('PublishedName')) { $zBodyTable['PublishedName'] = $PublishedName }
                if ($PSBoundParameters.ContainsKey('ShortcutAddedToDesktop')) { $zBodyTable['ShortcutAddedToDesktop'] = $ShortcutAddedToDesktop }
                if ($PSBoundParameters.ContainsKey('ShortcutAddedToStartMenu')) { $zBodyTable['ShortcutAddedToStartMenu'] = $ShortcutAddedToStartMenu }
                if ($PSBoundParameters.ContainsKey('StartMenuFolder')) { $zBodyTable['StartMenuFolder'] = $StartMenuFolder }
                if ($PSBoundParameters.ContainsKey('Visible')) { $zBodyTable['Visible'] = $Visible }
                if ($PSBoundParameters.ContainsKey('WaitForPrinterCreation')) { $zBodyTable['WaitForPrinterCreation'] = $WaitForPrinterCreation }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Modify an application'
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
