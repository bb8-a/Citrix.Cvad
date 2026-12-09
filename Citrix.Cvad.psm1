<#
    Module Name: Citrix.Cvad
    Description: Cross-platform (Windows PowerShell 5.1, and PowerShell 7 on Windows, macOS and Linux) module with cmdlets for the Citrix Virtual Apps and Desktops REST APIs on an on-premises Delivery Controller (the "cvad/manage" service): machine catalogs, delivery groups, machines, sessions, applications, hypervisors, provisioning, policies (GPO), tags, zones, jobs, administrators, backup and restore, and more. Connect-Cvad signs in with a domain credential or Windows integrated authentication and stores a token for the session; every other cmdlet uses it.
    Security and privacy notes:
        -Token handling, TLS and write operations
        -The module never stores a password. Only the Citrix token is kept in memory, as a SecureString, and it is converted to plain text only while a request header is built; it is renewed through the token refresh endpoint before it expires. Requests use HTTPS only (a base address that does not start with https:// is refused). -SkipCertificateCheck is PowerShell 7 only and should be used only on a trusted network. Passwords, secrets and keys are SecureString parameters and are never written to the verbose log; request bodies are never logged. Cmdlets that change the site (New-, Set-, Add-, Remove- and similar) support -WhatIf and -Confirm, and the removing and disruptive cmdlets (Remove-, Stop-, Restart-, Reset- and similar) ask for confirmation by default. Test them with -WhatIf first. The connection lives in the module's memory, so every script in the same PowerShell process that imports this module shares it.
#>

# Windows PowerShell 5.1 does not negotiate TLS 1.2 by default on older .NET configurations
if ($PSVersionTable.PSVersion.Major -lt 6)
{
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
}

# The connection made by Connect-Cvad (BaseUri, Token as SecureString, ExpiresAt, ...)
$script:CvadConnection = $null

# Join-Path and $PSScriptRoot keep this working on Linux/macOS, where paths are case-sensitive and use '/'
$privateFiles = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'private') -Filter 'priv_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)
$publicFiles  = @(Get-ChildItem -Path (Join-Path $PSScriptRoot 'public')  -Filter 'func_*.ps1' -File -Recurse -ErrorAction SilentlyContinue)

# Private helpers first, then public cmdlets
foreach ($file in ($privateFiles + $publicFiles))
{
    try
    {
        . $file.FullName
    }
    catch
    {
        throw "Failed to load '$($file.FullName)': $($_.Exception.Message)"
    }
}
if ($publicFiles.Count -gt 0)
{
    Export-ModuleMember -Function ($publicFiles.BaseName | ForEach-Object { ($_ -split '_', 2)[1] })
}
