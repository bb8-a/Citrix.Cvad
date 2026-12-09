function Connect-Cvad
{
<#
    .SYNOPSIS
        Signs in to a Citrix Virtual Apps and Desktops Delivery Controller and stores the token for this session.

    .DESCRIPTION
        Exchanges your credential for a Citrix (FMA) token at the Delivery Controller and keeps the token for the other Cvad cmdlets. There are two ways to sign in:

        -Credential sends a domain user name and password (basic authentication) to POST /tokens. -UseDefaultCredentials sends your current Windows sign-in (Kerberos or NTLM) to GET /tokens; it works on Windows only.

        The password is never stored. Only the token is kept, as a SecureString, and the other cmdlets renew it through POST /tokens/$refresh shortly before it expires. All requests use HTTPS.

        Compatible with Windows PowerShell 5.1 and PowerShell 7+ (Windows, macOS, Linux; integrated authentication is Windows only).

    .PARAMETER BrokerController
        The name of the Delivery Controller, for example ddc01.corp.example.com. A port can be added (ddc01:8443). Defaults to this computer's name.

    .PARAMETER Credential
        The Citrix administrator account, as DOMAIN\user or user@domain, with its password.

    .PARAMETER UseDefaultCredentials
        Signs in with your current Windows credentials (Kerberos or NTLM) instead of a user name and password. Windows only.

    .PARAMETER SiteId
        The site ID to use by default. When omitted, the cmdlets look it up once with GET /me.

    .PARAMETER SkipCertificateCheck
        Does not check the Delivery Controller's TLS certificate. PowerShell 7 only, and only for a network you trust. In Windows PowerShell 5.1, make the computer trust the certificate instead.

    .PARAMETER PassThru
        Returns the connection details (without the token).

    .EXAMPLE
        PS C:\> Connect-Cvad -BrokerController 'ddc01.corp.example.com' -Credential (Get-Credential)

        Signs in with a domain user name and password.

    .EXAMPLE
        PS C:\> Connect-Cvad -BrokerController 'ddc01.corp.example.com' -UseDefaultCredentials -PassThru

        Signs in as the current Windows user and shows when the token expires.

    .INPUTS
        None. This cmdlet does not accept pipeline input.

    .OUTPUTS
        System.Management.Automation.PSCustomObject (only with -PassThru)

    .NOTES
        Licensed under the MIT License; see the LICENSE file in the repository root.

    .LINK
        Disconnect-Cvad

    .LINK
        https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis
#>
    [CmdletBinding(DefaultParameterSetName = 'Credential', PositionalBinding = $false, HelpUri = 'https://developer-docs.citrix.com/en-us/citrix-virtual-apps-desktops/citrix-cvad-rest-apis/citrix-virtual-apps-and-desktops-apis')]
    [OutputType([System.Management.Automation.PSCustomObject])]
    param
    (
        [Parameter()]
        [Alias('DdcAddress', 'ComputerName', 'Controller')]
        [ValidateNotNullOrEmpty()]
        [string]$BrokerController = [System.Environment]::MachineName,
        [Parameter(ParameterSetName = 'Credential', Mandatory)]
        [ValidateNotNull()]
        [pscredential]$Credential,
        [Parameter(ParameterSetName = 'Integrated', Mandatory)]
        [switch]$UseDefaultCredentials,
        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,
        [Parameter()]
        [switch]$SkipCertificateCheck,
        [Parameter()]
        [switch]$PassThru
    )
    begin
    {
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        $cmdName = $PSCmdlet.MyInvocation.MyCommand.Name
        $operationId = 'ConnectCvad'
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
            if ($SkipCertificateCheck -and $PSVersionTable.PSVersion.Major -lt 6)
            {
                throw '-SkipCertificateCheck needs PowerShell 7. In Windows PowerShell 5.1, make this computer trust the Delivery Controller certificate instead.'
            }
            if ($UseDefaultCredentials -and $PSVersionTable.PSVersion.Major -ge 6 -and -not $IsWindows)
            {
                throw 'Integrated Windows authentication works only on Windows. Use -Credential instead.'
            }
            # Accept a name, a name with a port, or a pasted address such as https://ddc01.corp.example.com/
            $zHost = $BrokerController.Trim()
            $zHost = $zHost -replace '^(?i)https?://', ''
            $zHost = ($zHost -split '/')[0]
            if ([string]::IsNullOrWhiteSpace($zHost) -or $zHost -notmatch '^[A-Za-z0-9._\-\[\]:]+$')
            {
                throw "'$BrokerController' is not a valid Delivery Controller name."
            }
            $zBaseUri = 'https://{0}/cvad/manage' -f $zHost
            $zUri = '{0}/tokens' -f $zBaseUri
            $zHeaders = @{ 'Citrix-CustomerId' = 'CitrixOnPremises'; 'Citrix-TransactionId' = [guid]::NewGuid().ToString(); 'Accept' = 'application/json' }
            $zParams = @{ Uri = $zUri; Headers = $zHeaders; ErrorAction = 'Stop' }
            if ($SkipCertificateCheck)
            {
                $zParams['SkipCertificateCheck'] = $true
            }
            if ($PSCmdlet.ParameterSetName -eq 'Integrated')
            {
                $zParams['Method'] = 'Get'
                $zParams['UseDefaultCredentials'] = $true
                $zMethodText = 'GET'
            }
            else
            {
                $zNetwork = $Credential.GetNetworkCredential()
                $zPair = '{0}:{1}' -f $Credential.UserName, $zNetwork.Password
                $zHeaders['Authorization'] = 'Basic ' + [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($zPair))
                $zPair = $null
                $zParams['Method'] = 'Post'
                $zMethodText = 'POST'
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Request $zMethodText $zUri.")
            try
            {
                $zToken = Invoke-RestMethod @zParams
            }
            finally
            {
                $zHeaders['Authorization'] = $null
            }
            if ($null -eq $zToken -or [string]::IsNullOrEmpty([string]$zToken.Token))
            {
                throw 'The Delivery Controller did not return a token.'
            }
            $zExpires = $null
            if ($zToken.ExpiresAt)
            {
                $zExpires = ([DateTime]$zToken.ExpiresAt).ToUniversalTime()
            }
            $script:CvadConnection = [pscustomobject]@{
                BrokerController = $zHost
                BaseUri = $zBaseUri
                Token = ConvertTo-SecureString -String ([string]$zToken.Token) -AsPlainText -Force
                ExpiresAt = $zExpires
                Principal = [string]$zToken.Principal
                UserId = [string]$zToken.UserId
                CustomerId = [string]$zToken.CustomerId
                AuthMethod = $PSCmdlet.ParameterSetName
                SiteId = $SiteId
                SkipCertificateCheck = [bool]$SkipCertificateCheck
                ConnectedAt = [DateTime]::Now
            }
            $PSCmdlet.WriteVerbose("$([DateTime]::Now.ToString('yyyy-MM-dd hh:mm:ss tt zzz')),$operationId,Information,Connected to $zHost as $($zToken.Principal). The token expires at $zExpires (UTC).")
            if ($PassThru)
            {
                $PSCmdlet.WriteObject([pscustomobject]@{
                    BrokerController = $script:CvadConnection.BrokerController
                    BaseUri = $script:CvadConnection.BaseUri
                    Principal = $script:CvadConnection.Principal
                    UserId = $script:CvadConnection.UserId
                    AuthMethod = $script:CvadConnection.AuthMethod
                    SiteId = $script:CvadConnection.SiteId
                    ExpiresAt = $script:CvadConnection.ExpiresAt
                })
            }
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
