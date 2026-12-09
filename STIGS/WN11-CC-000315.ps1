<#
.SYNOPSIS
    This remediation disables AlwaysInstallElevated in the Windows Installer policy.

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd
    Date Created    : 2026-12-08
    Last Modified   : 2026-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000315
    Documentation   : https://stigaview.com/products/win11/v1r6/WN11-CC-000315/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN10-AU-000500).ps1 
#>

# Security Remediation: Disable AlwaysInstallElevated
# Operating System: Windows 11
# PowerShell: 5.1 or later

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Installer"
$ValueName = "AlwaysInstallElevated"
$ValueData = 0

Write-Host "Starting AlwaysInstallElevated remediation..." -ForegroundColor Cyan

try {
    # Create registry key if it does not exist
    if (-not (Test-Path -Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Set registry value to 0 (disabled)
    New-ItemProperty `
        -Path $RegistryPath `
        -Name $ValueName `
        -PropertyType DWord `
        -Value $ValueData `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify remediation
    $Result = Get-ItemPropertyValue `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    if ($Result -eq 0) {
        Write-Host "[PASS] AlwaysInstallElevated successfully disabled." -ForegroundColor Green
        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name: $ValueName"
        Write-Host "Configured Value: $Result"
    }
    else {
        Write-Host "[FAIL] Registry value does not match required configuration." -ForegroundColor Red
    }
}
catch {
    Write-Host "[ERROR] Remediation failed: $($_.Exception.Message)" -ForegroundColor Red
}
