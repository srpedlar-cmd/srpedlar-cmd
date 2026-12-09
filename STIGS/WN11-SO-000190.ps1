<#
.SYNOPSIS
    This remediation configures Kerberos encryption to prevent the use of DES and RC4 encryption suites while allowing AES encryption and future encryption types

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd
    Date Created    : 2026-12-09
    Last Modified   : 2026-12-09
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
    PS C:\> .\__remediation_template(STIG-ID- WN11-SO-000190).ps1 
#>

# STIG Remediation: WN11-SO-000190
# Kerberos encryption types must prevent DES and RC4.
# Windows 11 - PowerShell 5.1+

$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\Parameters"
$ValueName = "SupportedEncryptionTypes"
$ValueData = [int]2147483640

Write-Host "Starting Kerberos encryption remediation..." -ForegroundColor Cyan

try {
    # Create registry key if missing
    if (-not (Test-Path -Path $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null
    }

    # Configure SupportedEncryptionTypes as REG_DWORD
    New-ItemProperty `
        -Path $RegistryPath `
        -Name $ValueName `
        -PropertyType DWord `
        -Value $ValueData `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify registry configuration
    $Result = Get-ItemProperty `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    $ActualValue = [int]$Result.$ValueName

    if ($ActualValue -eq $ValueData) {
        Write-Host "[PASS] Kerberos encryption remediation successful." -ForegroundColor Green

        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name: $ValueName"
        Write-Host "Registry Type: REG_DWORD"
        Write-Host "Decimal Value: $ActualValue"
        Write-Host ("Hexadecimal Value: 0x{0:X8}" -f $ActualValue)
    }
    else {
        Write-Host "[FAIL] Registry value does not match required configuration." -ForegroundColor Red
    }
}
catch {
    Write-Host "[ERROR] Remediation failed: $($_.Exception.Message)" -ForegroundColor Red
}
