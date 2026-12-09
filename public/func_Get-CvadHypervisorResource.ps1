function Get-CvadHypervisorResource
{
<#
    .SYNOPSIS
        Get all resources within a hypervisor, _without_ creating a persistent connection to the hypervisor.

    .DESCRIPTION
        Get the resources within a hypervisor, _without_ creating a
        persistent connection to the hypervisor.  Note: in previous versions
        of the API, a "Hypervisor" was referred to as a "Connection".
        This method is useful while determining the details required to
        create both a hypervisor and a resource pool, but without finalizing
        the creation of either.  The caller is free to browse resources that
        are available before deciding whether and how to proceed.
        A caller can recursively enumerate by:
        * Call with no 'path', and 'children' equal to '1'.
        * For each of the result's
          Children where
          IsContainer is
          'true', call with 'path' equal to that item's
          RelativePath and
          'children' equal to '1'.
         * Repeat recursively.
        URI with ?force=true can get the VMs which provisioned by MCS.
        URI with ?recurse=true can recurse fetch all resources under this folder.

        API operation: POST /hypervisors/$GetResources (Hypervisors_GetHypervisorAllResourcesWithoutConnection).

        The Citrix Virtual Apps and Desktops API is served from the "cvad/manage" path of your Delivery Controller (https://<controller>/cvad/manage). The cmdlet uses the controller of the
        Connect-Cvad connection; use -BaseUri to override it. Most operations also need the site ID (Citrix-InstanceId header). When -SiteId is not given, the cmdlet looks the
        site up once with GET /me and caches it; if your account has more than one site, pass -SiteId.

        Authentication uses the connection created by Connect-Cvad. Run Connect-Cvad first.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux).

        Password and secret parameters are SecureString values and are never written to the verbose log.

    .PARAMETER Name
        Name of the hypervisor to create. Required.

    .PARAMETER ConnectionType
        Types of hypervisor connections. Allowed values: Unknown, XenServer, SCVMM, VCenter, Custom, AWS, WakeOnLAN, AzureRM, GoogleCloudPlatform, CloudPlatform, OracleCloudInfrastructure, AzureArc, OpenShift, AmazonWorkSpacesCore, NutanixAhvPC, OracleC3.

    .PARAMETER Scopes
        Administrative scopes which the newly created hypervisor will be a part of.

    .PARAMETER Tenants
        Tenant(s) to associate the hypervisor with.

    .PARAMETER MaxAbsoluteActiveActions
        Maximum number of actions that can execute in parallel on the hypervisor. Optional; if not specified, an appropriate default is selected based on the ConnectionType.

    .PARAMETER MaxAbsoluteNewActionsPerMinute
        Maximum number of actions that can be started on the hypervisor per-minute. Optional; if not specified, an appropriate default is selected based on the ConnectionType.

    .PARAMETER MaxPowerActionsPercentageOfMachines
        Maximum percentage of machines on the hypervisor which can have their power state changed simultaneously. Optional; if not specified, an appropriate default is selected based on the ConnectionType.

    .PARAMETER ConnectionOptions
        Connection options to use for the hypervisor. Optional.

    .PARAMETER Zone
        Zone the hypervisor is associated with. Optional. If not specified, the hypervisor is associated with the primary zone. See PrimaryZone.

    .PARAMETER Metadata
        Metadata to use for the hypervisor. Optional.

    .PARAMETER ApiKey
        The API key used to authenticate with the AWS APIs. Required. Pass a SecureString.

    .PARAMETER SecretKey
        The secret key used to authenticate with the AWS APIs. Required. Must be specified in the format indicated by SecretKeyFormat. Pass a SecureString.

    .PARAMETER SecretKeyFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER Region
        AWS region to connect to. Optional. If not specified, will connect to the global AWS APIs. This can be used to discover the regions available within AWS. Access to all other AWS resources requires the region to be set explicitly.

    .PARAMETER Address
        Custom AWS Address.

    .PARAMETER CustomProperties
        The properties of host connection that are specific to the target hosting infrastructure.

    .PARAMETER ApplicationId
        Application ID of the service principal used to access the Azure APIs. Required for AuthenticationMode in CustomProperties is AppClientSecret or UserAssignedManagedIdentity.

    .PARAMETER ApplicationSecret
        The Application Secret of the service principal used to access the Azure APIs. Required for AuthenticationMode in CustomProperties is AppClientSecret. Must be specified in the format indicated by ApplicationSecretFormat. Pass a SecureString.

    .PARAMETER ApplicationSecretFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER SubscriptionId
        Azure subscription ID. Required.

    .PARAMETER ActiveDirectoryId
        Microsoft Entra tenant ID. Required.

    .PARAMETER Environment
        Azure environments Allowed values: Custom, AzureCloud, AzureChinaCloud, AzureUSGovernment, AzureGermanCloud.

    .PARAMETER ManagementEndpoint
        Azure management endpoint. Required if Environment is Custom. Optional otherwise.

    .PARAMETER AuthenticationAuthority
        Azure authentication authority. Required if Environment is Custom. Optional otherwise.

    .PARAMETER StorageSuffix
        Azure storage suffix. Required if Environment is Custom. Optional otherwise.

    .PARAMETER ServiceAccountId
        The service account ID used to access the Google Cloud APIs. Required.

    .PARAMETER ServiceAccountCredentials
        the JSON-encoded service account credentials used to access the Google Cloud APIs. Required. Must be specified in the format indicated by ServiceAccountCredentialsFormat. Pass a SecureString.

    .PARAMETER ServiceAccountCredentialsFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER UserName
        Hypervisor username. Required.

    .PARAMETER Password
        Hypervisor password. Required. Must be specified in the format indicated by PasswordFormat. Pass a SecureString.

    .PARAMETER PasswordFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER Addresses
        Hypervisor address(es). At least one is required.

    .PARAMETER PluginId
        Custom hypervisor plugin ID. Required if the ConnectionType is Custom. Otherwise must not be specified.

    .PARAMETER SslThumbprints
        SSL certificate thumbprints to consider acceptable for this connection. Optional. If not specified, and the hypervisor uses SSL for its connection, the SSL certificate's root certification authority and any intermediate certificates must be trusted.

    .PARAMETER SccmWakeUpProxy
        Indicates whether Microsoft System Center Configuration Manager 2012 SP1 Wake-up Proxy is used for power management. Optional; default is 'false'.

    .PARAMETER WakeOnLanPackets
        Method of packet transmission to use for Wake-on-LAN functionality. Allowed values: Unknown, None, SubnetDirectedBroadcast, Unicast.

    .PARAMETER TenancyOcid
        Oracle Cloud Infrastructure tenancy to connect to. Required.

    .PARAMETER ServiceAccountCredential
        The private key string to access the Oracle Cloud Infrastructure APIs. Required. Must be specified in the format indicated by ServiceAccountCredentialFormat. Pass a SecureString.

    .PARAMETER ServiceAccountCredentialFormat
        Supported formats for specifying a password. Allowed values: Unknown, PlainText, Base64.

    .PARAMETER ServiceAccountFingerprint
        The fingerprint of the public key associate with the ServiceAccountCredential.

    .PARAMETER OciEnvironment
        OCI environments Allowed values: Commercial, USGovernment, UKGovernment.

    .PARAMETER Body
        The request body as a JSON string, hashtable or object. Use this to send a body the individual parameters cannot express.

    .PARAMETER Path
        Path to the resource container within the hypervisor. The path may either be a relative path as specified by RelativePath, or may be a URL-encoded Virtual Apps & Desktops resource path starting with 'XDHyp:'; for example, as specified by XDPath.

    .PARAMETER Children
        Specifies the number of levels of children to enumerate. Default is '0', meaning that only the object referred to by 'path' is returned and its Children array will be left null. A special value of '-1' indicates that the entire resource hierarchy should be enumerated. Use with care! It may take a very long time to enumerate a large number of resources from a hypervisor, and the call may time out before completing.

    .PARAMETER Type
        If specified, limits the results to the specified resource type(s).

    .PARAMETER ShowTagged
        By default, items which are tagged by XenDesktop are not shown. Set this to 'true' to override that behavior.

    .PARAMETER DetailFilter
        If 'true', full details of VMs, snapshots, and templates will be retrieved. This can be very time-consuming and will reduce the performance of the call. May only be used if 'path' refers to a VM, snapshot, or template resource. <!-- Internally this calls Get-HypConfigurationObjectForItem -->

    .PARAMETER Force
        Get the VMs provisioned by MCS.

    .PARAMETER Recurse
        Fetch all resources under this folder.

    .PARAMETER SiteId
        The site ID sent in the Citrix-InstanceId header. When omitted, the cmdlet looks up your site with GET /me and caches it for the session. Use this when your account has more than one site.

    .PARAMETER BaseUri
        The base URI of the Citrix Virtual Apps and Desktops API, for example https://ddc01.corp.example.com/cvad/manage. Defaults to the one used with Connect-Cvad.

    .PARAMETER Locale
        The locale for messages in the response (Citrix-Locale header), for example en-US.

    .PARAMETER Async
        Run the operation as a background job. The cmdlet returns the job ID immediately; follow it with Get-CvadJob.

    .EXAMPLE
        PS C:\> Get-CvadHypervisorResource -Name 'Example' -ConnectionType 'Unknown'

        Get all resources within a hypervisor, _without_ creating a persistent connection to the hypervisor.

    .EXAMPLE
        PS C:\> Get-CvadHypervisorResource -Body '{}' -WhatIf

        Sends a request body you build yourself instead of using the individual parameters.

    .EXAMPLE
        PS C:\> Get-CvadHypervisorResource -Name 'Example' -ConnectionType 'Unknown' -Async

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
    [CmdletBinding(DefaultParameterSetName = 'Properties', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [string]$Name,
        [Parameter(ParameterSetName = 'Properties', Mandatory)]
        [ValidateSet('Unknown', 'XenServer', 'SCVMM', 'VCenter', 'Custom', 'AWS', 'WakeOnLAN', 'AzureRM', 'GoogleCloudPlatform', 'CloudPlatform', 'OracleCloudInfrastructure', 'AzureArc', 'OpenShift', 'AmazonWorkSpacesCore', 'NutanixAhvPC', 'OracleC3')]
        [string]$ConnectionType,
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
        [string]$Zone,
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
        [string]$Region,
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
        [string]$SubscriptionId,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ActiveDirectoryId,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Custom', 'AzureCloud', 'AzureChinaCloud', 'AzureUSGovernment', 'AzureGermanCloud')]
        [string]$Environment,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ManagementEndpoint,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$AuthenticationAuthority,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$StorageSuffix,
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
        [string]$PluginId,
        [Parameter(ParameterSetName = 'Properties')]
        [string[]]$SslThumbprints,
        [Parameter(ParameterSetName = 'Properties')]
        [bool]$SccmWakeUpProxy,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'None', 'SubnetDirectedBroadcast', 'Unicast')]
        [string]$WakeOnLanPackets,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$TenancyOcid,
        [Parameter(ParameterSetName = 'Properties')]
        [securestring]$ServiceAccountCredential,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Unknown', 'PlainText', 'Base64')]
        [string]$ServiceAccountCredentialFormat,
        [Parameter(ParameterSetName = 'Properties')]
        [string]$ServiceAccountFingerprint,
        [Parameter(ParameterSetName = 'Properties')]
        [ValidateSet('Commercial', 'USGovernment', 'UKGovernment')]
        [string]$OciEnvironment,
        [Parameter(ParameterSetName = 'Body', Mandatory)]
        [object]$Body,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [string]$Path,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [int]$Children,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [string[]]$Type,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$ShowTagged,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$DetailFilter,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$Force,
        [Parameter(ParameterSetName = 'Properties')]
        [Parameter(ParameterSetName = 'Body')]
        [switch]$Recurse,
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
        $operationId = "Hypervisors_GetHypervisorAllResourcesWithoutConnection"; $zMethod = 'POST'; $zPath = '/hypervisors/$GetResources'; $zRequiresSite = $true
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
            if ($PSBoundParameters.ContainsKey('Path')) { $zQuery['path'] = $Path }
            if ($PSBoundParameters.ContainsKey('Children')) { $zQuery['children'] = [string]$Children }
            if ($PSBoundParameters.ContainsKey('Type')) { $zQuery['type'] = @($Type | ForEach-Object { [string]$_ }) }
            if ($ShowTagged.IsPresent) { $zQuery['showTagged'] = $true }
            if ($DetailFilter.IsPresent) { $zQuery['detail'] = $true }
            if ($Force.IsPresent) { $zQuery['force'] = $true }
            if ($Recurse.IsPresent) { $zQuery['recurse'] = $true }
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
                if ($PSBoundParameters.ContainsKey('Name')) { $zBodyTable['Name'] = $Name }
                if ($PSBoundParameters.ContainsKey('ConnectionType')) { $zBodyTable['ConnectionType'] = $ConnectionType }
                if ($PSBoundParameters.ContainsKey('Scopes')) { $zBodyTable['Scopes'] = $Scopes }
                if ($PSBoundParameters.ContainsKey('Tenants')) { $zBodyTable['Tenants'] = $Tenants }
                if ($PSBoundParameters.ContainsKey('MaxAbsoluteActiveActions')) { $zBodyTable['MaxAbsoluteActiveActions'] = $MaxAbsoluteActiveActions }
                if ($PSBoundParameters.ContainsKey('MaxAbsoluteNewActionsPerMinute')) { $zBodyTable['MaxAbsoluteNewActionsPerMinute'] = $MaxAbsoluteNewActionsPerMinute }
                if ($PSBoundParameters.ContainsKey('MaxPowerActionsPercentageOfMachines')) { $zBodyTable['MaxPowerActionsPercentageOfMachines'] = $MaxPowerActionsPercentageOfMachines }
                if ($PSBoundParameters.ContainsKey('ConnectionOptions')) { $zBodyTable['ConnectionOptions'] = $ConnectionOptions }
                if ($PSBoundParameters.ContainsKey('Zone')) { $zBodyTable['Zone'] = $Zone }
                if ($PSBoundParameters.ContainsKey('Metadata')) { $zBodyTable['Metadata'] = $Metadata }
                if ($PSBoundParameters.ContainsKey('ApiKey')) { $zBodyTable['ApiKey'] = (New-Object System.Net.NetworkCredential('', $ApiKey)).Password }
                if ($PSBoundParameters.ContainsKey('SecretKey')) { $zBodyTable['SecretKey'] = (New-Object System.Net.NetworkCredential('', $SecretKey)).Password }
                if ($PSBoundParameters.ContainsKey('SecretKeyFormat')) { $zBodyTable['SecretKeyFormat'] = $SecretKeyFormat }
                if ($PSBoundParameters.ContainsKey('Region')) { $zBodyTable['Region'] = $Region }
                if ($PSBoundParameters.ContainsKey('Address')) { $zBodyTable['Address'] = $Address }
                if ($PSBoundParameters.ContainsKey('CustomProperties')) { $zBodyTable['CustomProperties'] = $CustomProperties }
                if ($PSBoundParameters.ContainsKey('ApplicationId')) { $zBodyTable['ApplicationId'] = $ApplicationId }
                if ($PSBoundParameters.ContainsKey('ApplicationSecret')) { $zBodyTable['ApplicationSecret'] = (New-Object System.Net.NetworkCredential('', $ApplicationSecret)).Password }
                if ($PSBoundParameters.ContainsKey('ApplicationSecretFormat')) { $zBodyTable['ApplicationSecretFormat'] = $ApplicationSecretFormat }
                if ($PSBoundParameters.ContainsKey('SubscriptionId')) { $zBodyTable['SubscriptionId'] = $SubscriptionId }
                if ($PSBoundParameters.ContainsKey('ActiveDirectoryId')) { $zBodyTable['ActiveDirectoryId'] = $ActiveDirectoryId }
                if ($PSBoundParameters.ContainsKey('Environment')) { $zBodyTable['Environment'] = $Environment }
                if ($PSBoundParameters.ContainsKey('ManagementEndpoint')) { $zBodyTable['ManagementEndpoint'] = $ManagementEndpoint }
                if ($PSBoundParameters.ContainsKey('AuthenticationAuthority')) { $zBodyTable['AuthenticationAuthority'] = $AuthenticationAuthority }
                if ($PSBoundParameters.ContainsKey('StorageSuffix')) { $zBodyTable['StorageSuffix'] = $StorageSuffix }
                if ($PSBoundParameters.ContainsKey('ServiceAccountId')) { $zBodyTable['ServiceAccountId'] = $ServiceAccountId }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentials')) { $zBodyTable['ServiceAccountCredentials'] = (New-Object System.Net.NetworkCredential('', $ServiceAccountCredentials)).Password }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentialsFormat')) { $zBodyTable['ServiceAccountCredentialsFormat'] = $ServiceAccountCredentialsFormat }
                if ($PSBoundParameters.ContainsKey('UserName')) { $zBodyTable['UserName'] = $UserName }
                if ($PSBoundParameters.ContainsKey('Password')) { $zBodyTable['Password'] = (New-Object System.Net.NetworkCredential('', $Password)).Password }
                if ($PSBoundParameters.ContainsKey('PasswordFormat')) { $zBodyTable['PasswordFormat'] = $PasswordFormat }
                if ($PSBoundParameters.ContainsKey('Addresses')) { $zBodyTable['Addresses'] = $Addresses }
                if ($PSBoundParameters.ContainsKey('PluginId')) { $zBodyTable['PluginId'] = $PluginId }
                if ($PSBoundParameters.ContainsKey('SslThumbprints')) { $zBodyTable['SslThumbprints'] = $SslThumbprints }
                if ($PSBoundParameters.ContainsKey('SccmWakeUpProxy')) { $zBodyTable['SccmWakeUpProxy'] = $SccmWakeUpProxy }
                if ($PSBoundParameters.ContainsKey('WakeOnLanPackets')) { $zBodyTable['WakeOnLanPackets'] = $WakeOnLanPackets }
                if ($PSBoundParameters.ContainsKey('TenancyOcid')) { $zBodyTable['TenancyOcid'] = $TenancyOcid }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredential')) { $zBodyTable['ServiceAccountCredential'] = (New-Object System.Net.NetworkCredential('', $ServiceAccountCredential)).Password }
                if ($PSBoundParameters.ContainsKey('ServiceAccountCredentialFormat')) { $zBodyTable['ServiceAccountCredentialFormat'] = $ServiceAccountCredentialFormat }
                if ($PSBoundParameters.ContainsKey('ServiceAccountFingerprint')) { $zBodyTable['ServiceAccountFingerprint'] = $ServiceAccountFingerprint }
                if ($PSBoundParameters.ContainsKey('OciEnvironment')) { $zBodyTable['OciEnvironment'] = $OciEnvironment }
                if ($zBodyTable.Count -gt 0) { $zBody = ConvertTo-Json -InputObject $zBodyTable -Depth 20 -Compress }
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
