
.SYNOPSIS
    The following PowerShell script configures the Windows telemetry policy to 0 (Security) by creating the required registry path and setting the AllowTelemetry DWORD value..

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd/srpedlar-cmd
    Date Created    : 2026-12-16
    Last Modified   : 2026-12-16
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000205
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-CC-000205/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000205).ps1 

    
# Configure Windows Telemetry to Security Level (0)
# Registry: HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection
# Value: AllowTelemetry = 0 (REG_DWORD)

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection"
$ValueName = "AllowTelemetry"
$ValueData = 0

# Create registry path if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Create or modify registry value
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -PropertyType DWord `
    -Value $ValueData `
    -Force | Out-Null

# Verify configuration
$Result = Get-ItemProperty -Path $RegistryPath -Name $ValueName

if ($Result.$ValueName -eq 0) {
    Write-Host "STIG CHECK: PASS" -ForegroundColor Green
    Write-Host "AllowTelemetry = 0 (Security)"
}
else {
    Write-Host "STIG CHECK: FAIL" -ForegroundColor Red
}

