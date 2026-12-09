function Set-CvadHypervisor
{
<#
    .SYNOPSIS
        Update a hypervisor.

    .DESCRIPTION
        Update a hypervisor.

        API operation: PATCH /hypervisors/{nameOrId} (Hypervisors_PatchHypervisor).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

        Password and secret parameters are SecureString values and are never written to the verbose log.

    .PARAMETER Hypervisor
        Name or ID of the hypervisor. Accepts pipeline input by property name.

    .PARAMETER ConnectionType
        Types of hypervisor connections. Allowed values: Unknown, XenServer, SCVMM, VCenter, Custom, AWS, WakeOnLAN, AzureRM, GoogleCloudPlatform, CloudPlatform, OracleCloudInfrastructure, AzureArc, OpenShift, AmazonWorkSpacesCore, NutanixAhvPC, OracleC3.

    .PARAMETER Name
        Name of the hypervisor to create. Optional; if not specified, will not be changed.

    .PARAMETER InMaintenanceMode
        Specifies whether the hypervisor is in maintenance mode, which disables all communication between XenApp & XenDesktop and the Hypervisor. Optional; if not specified, will not be changed.

    .PARAMETER Scopes
        Administrative scopes which the newly created hypervisor will be a part of. If not specified, will not be changed. The "All" scope, and any tenant scopes, are implicit and cannot be removed. To remove from all non-implicit scopes, specify an empty array ([]). Specifying tenant scopes is equivalent to specifying the Tenants property and is subject to the same constraints.

    .PARAMETER Tenants
        Tenants to associate with the hypervisor.

    .PARAMETER MaxAbsoluteActiveActions
        Maximum number of actions that can execute in parallel on the hypervisor. Optional; if not specified, will not be changed.

    .PARAMETER MaxAbsoluteNewActionsPerMinute
        Maximum number of actions that can be started on the hypervisor per-minute. Optional; if not specified, will not be changed.

    .PARAMETER MaxPowerActionsPercentageOfMachines
        Maximum percentage of machines on the hypervisor which can have their power state changed simultaneously. Optional; if not specified, will not be changed.

    .PARAMETER ConnectionOptions
        Connection options to use for the hypervisor. Optional; if not specified, will not be changed. May be removed by specifying an empty string ('""').

    .PARAMETER Metadata
        Metadata for hypervisor connection. When set the property value equal to null/empty means to remove this property.

    .PARAMETER ApiKey
        The API key used to authenticate with the AWS APIs. Optional. If not specified, will not be changed. If specified, the SecretKey must also be specified. Pass a SecureString.

    .PARAMETER SecretKey
        The secret key used to authenticate with the AWS APIs. Optional. Must be specified in the format indicated by SecretKeyFormat. Pass a SecureString.

    .PARAMETER SecretKeyFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER MaximumConcurrentProvisioningOperations
        Maximum number of concurrent AWS provisioning operations. Optional. If not specified, will not be changed.

    .PARAMETER Address
        Custom AWS Address. Only when the connection without the resourcePool can be updated.

    .PARAMETER CustomProperties
        The properties of host connection that are specific to the target hosting infrastructure.

    .PARAMETER ApplicationId
        Application ID of the service principal used to access the Azure APIs. Optional. If not specified, will not be changed. If specified, then ApplicationSecret must also be specified.

    .PARAMETER ApplicationSecret
        The Application Secret of the service principal used to access the Azure APIs. Optional. If not specified, will not be changed. If specified, must in the format indicated by ApplicationSecretFormat. Pass a SecureString.

    .PARAMETER ApplicationSecretFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER ServiceAccountId
        The service account ID used to access the Google Cloud APIs. Optional. If not specified, will not be changed. If specified, ServiceAccountCredentials must also be specified.

    .PARAMETER ServiceAccountCredentials
        the JSON-encoded service account credentials used to access the Google Cloud APIs. Optional. If not specified, will not be changed. If specified, must be in the format indicated by ServiceAccountCredentialsFormat. Pass a SecureString.

    .PARAMETER ServiceAccountCredentialsFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER UserName
        Hypervisor username. Optional. If not specified, will not be changed. If specified, Password must also be specified.

    .PARAMETER Password
        Hypervisor password. Optional. If specified, must be in the format indicated by PasswordFormat. Pass a SecureString.

    .PARAMETER PasswordFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER Addresses
        Hypervisor address(es). Optional. If not specified, will not be changed.

    .PARAMETER SslThumbprints
        SSL certificate thumbprints to consider acceptable for this connection. Optional. If not specified, will not be changed. To remove previously specified values, specify an empty array ('[]').

    .PARAMETER SccmWakeUpProxy
        Specifies whether to use Microsoft System Center Configuration Manager 2012 SP1 Wake-up Proxy for power management. Optional. If not specified, will not be changed.

    .PARAMETER WakeOnLanPackets
        Method of packet transmission to use for Wake-on-LAN functionality. Allowed values: Unknown, None, SubnetDirectedBroadcast, Unicast.

    .PARAMETER ServiceAccountCredential
        The private key string to access the Oracle Cloud Infrastructure APIs. Required. Must be specified in the format indicated by ServiceAccountCredentialFormat. Pass a SecureString.

    .PARAMETER ServiceAccountCredentialFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER ServiceAccountFingerprint
        The fingerprint of the public key associate with the ServiceAccountCredential.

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
        PS C:\> Set-CvadHypervisor -Hypervisor 'Example' -ConnectionType 'Unknown' -WhatIf

        Update a hypervisor. -WhatIf shows what would happen without sending the request.

    .EXAMPLE
        PS C:\> Set-CvadHypervisor -Hypervisor 'Example' -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Set-CvadHypervisor -Hypervisor 'Example' -ConnectionType 'Unknown' -Async -WhatIf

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
        [string]$Hypervisor,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'XenServer', 'SCVMM', 'VCenter', 'Custom', 'AWS', 'WakeOnLAN', 'AzureRM', 'GoogleCloudPlatform', 'CloudPlatform', 'OracleCloudInfrastructure', 'AzureArc', 'OpenShift', 'AmazonWorkSpacesCore', 'NutanixAhvPC', 'OracleC3')]
        [string]$ConnectionType,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$InMaintenanceMode,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Scopes,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Tenants,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaxAbsoluteActiveActions,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaxAbsoluteNewActionsPerMinute,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaxPowerActionsPercentageOfMachines,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ConnectionOptions,
        [Parameter(ParameterSetName = 'Properties')]
        [object[]]$Metadata,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$ApiKey,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$SecretKey,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$SecretKeyFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [int]$MaximumConcurrentProvisioningOperations,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$Address,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$CustomProperties,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ApplicationId,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$ApplicationSecret,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$ApplicationSecretFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ServiceAccountId,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$ServiceAccountCredentials,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$ServiceAccountCredentialsFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$UserName,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$Password,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$PasswordFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$Addresses,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$SslThumbprints,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SccmWakeUpProxy,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'None', 'SubnetDirectedBroadcast', 'Unicast')]
        [string]$WakeOnLanPackets,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$ServiceAccountCredential,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$ServiceAccountCredentialFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ServiceAccountFingerprint,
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
        $operationId = "Hypervisors_PatchHypervisor"; $zMethod = 'PATCH'; $zPath = '/hypervisors/{nameOrId}'; $zRequiresSite = $true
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
            $zPathValues['nameOrId'] = $Hypervisor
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
                if ($PSBoundParameters.ContainsKey('ConnectionType')) { $zBodyTable['ConnectionType'] = $ConnectionType }
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('InMaintenanceMode')) { $zBodyTable['InMaintenanceMode'] = $InMaintenanceMode }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('MaxAbsoluteActiveActions')) { $zBodyTable['MaxAbsoluteActiveActions'] = $MaxAbsoluteActiveActions }
                if ($PSBoundParameters.ContainsKey('MaxAbsoluteNewActionsPerMinute')) { $zBodyTable['MaxAbsoluteNewActionsPerMinute'] = $MaxAbsoluteNewActionsPerMinute }
                if ($PSBoundParameters.ContainsKey('MaxPowerActionsPercentageOfMachines')) { $zBodyTable['MaxPowerActionsPercentageOfMachines'] = $MaxPowerActionsPercentageOfMachines }
                if ($PSBoundParameters.ContainsKey('ConnectionOptions')) { $zBodyTable['ConnectionOptions'] = $ConnectionOptions }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('ApiKey')) { $zBodyTable['ApiKey'] = (New-Object System.Net.NetworkCredential('', $ApiKey)).Password }
                if ($PSBoundParameters.ContainsKey('SecretKey')) { $zBodyTable['SecretKey'] = (New-Object System.Net.NetworkCredential('', $SecretKey)).Password }
                if ($PSBoundParameters.ContainsKey('SecretKeyFormat')) { $zBodyTable['SecretKeyFormat'] = $SecretKeyFormat }
                if ($PSBoundParameters.ContainsKey('MaximumConcurrentProvisioningOperations')) { $zBodyTable['MaximumConcurrentProvisioningOperations'] = $MaximumConcurrentProvisioningOperations }
                if ($PSBoundParameters.ContainsKey('Address')) { $zBodyTable['Address'] = $Address }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('ApplicationId')) { $zBodyTable['ApplicationId'] = $ApplicationId }
                if ($PSBoundParameters.ContainsKey('ApplicationSecret')) { $zBodyTable['ApplicationSecret'] = (New-Object System.Net.NetworkCredential('', $ApplicationSecret)).Password }
                if ($PSBoundParameters.ContainsKey('ApplicationSecretFormat')) { $zBodyTable['ApplicationSecretFormat'] = $ApplicationSecretFormat }
                if ($PSBoundParameters.ContainsKey('ServiceAccountId')) { $zBodyTable['ServiceAccountId'] = $ServiceAccountId }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentials')) { $zBodyTable['ServiceAccountCredentials'] = (New-Object System.Net.NetworkCredential('', $ServiceAccountCredentials)).Password }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentialsFormat')) { $zBodyTable['ServiceAccountCredentialsFormat'] = $ServiceAccountCredentialsFormat }
                if ($PSBoundParameters.ContainsKey('UserName')) { $zBodyTable['UserName'] = $UserName }
                if ($PSBoundParameters.ContainsKey('Password')) { $zBodyTable['Password'] = (New-Object System.Net.NetworkCredential('', $Password)).Password }
                if ($PSBoundParameters.ContainsKey('PasswordFormat')) { $zBodyTable['PasswordFormat'] = $PasswordFormat }
                if ($PSBoundParameters.ContainsKey('Addresses')) { $zBodyTable['Addresses'] = $Addresses }
                if ($PSBoundParameters.ContainsKey('SslThumbprints')) { $zBodyTable['SslThumbprints'] = $SslThumbprints }
                if ($PSBoundParameters.ContainsKey('SccmWakeUpProxy')) { $zBodyTable['SccmWakeUpProxy'] = $SccmWakeUpProxy }
                if ($PSBoundParameters.ContainsKey('WakeOnLanPackets')) { $zBodyTable['WakeOnLanPackets'] = $WakeOnLanPackets }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredential')) { $zBodyTable['ServiceAccountCredential'] = (New-Object System.Net.NetworkCredential('', $ServiceAccountCredential)).Password }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentialFormat')) { $zBodyTable['ServiceAccountCredentialFormat'] = $ServiceAccountCredentialFormat }
                if ($PSBoundParameters.ContainsKey('ServiceAccountFingerprint')) { $zBodyTable['ServiceAccountFingerprint'] = $ServiceAccountFingerprint }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
            }
            $zAction = 'Update a hypervisor'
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
