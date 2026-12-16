<#
.SYNOPSIS
    Configures Windows PowerShell Script Block Logging by creating the required registry path (if it does not exist) and setting EnableScriptBlockLogging to 1 as a REG_DWORD.

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd/srpedlar-cmd
    Date Created    : 2026-12-16
    Last Modified   : 2026-12-16
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000326
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-CC-000326/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000326).ps1 

    
# Enable PowerShell Script Block Logging
# Registry: HKLM\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging
# STIG Value: EnableScriptBlockLogging = 1

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging"
$ValueName = "EnableScriptBlockLogging"
$ValueData = 1

# Create the registry path if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Create or update the registry DWORD value
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -PropertyType DWord `
    -Value $ValueData `
    -Force | Out-Null

Write-Host "Script Block Logging has been enabled." -ForegroundColor Green

# Verify configuration
$Result = Get-ItemProperty -Path $RegistryPath -Name $ValueName

if ($Result.$ValueName -eq 1) {
    Write-Host "STIG CHECK: PASS" -ForegroundColor Green
    Write-Host "EnableScriptBlockLogging = $($Result.$ValueName)"
}
else {
    Write-Host "STIG CHECK: FAIL" -ForegroundColor Red
}

