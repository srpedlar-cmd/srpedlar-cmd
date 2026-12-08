<#
.SYNOPSIS
    This PowerShell script ensures that the maximum size of the Windows Application event log is at least 32768 KB (32 MB).

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/joshmadakor/
    GitHub          : github.com/srpedlar-cmd/srpedlar-cmd
    Date Created    : 2026-12-08
    Last Modified   : 2026-12-08
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AU-000500
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-AU-000500/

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

# YOUR CODE GOES HERE
# Remediation: Configure Application Event Log maximum size
# OS: Windows 11
# PowerShell: 5.1 or later

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$ValueName = "MaxSize"
$ValueData = 32768

# Create registry key if it does not exist
if (-not (Test-Path -Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force | Out-Null
}

# Configure MaxSize as REG_DWORD
New-ItemProperty `
    -Path $RegistryPath `
    -Name $ValueName `
    -PropertyType DWord `
    -Value $ValueData `
    -Force | Out-Null

# Verify remediation
$Result = Get-ItemProperty -Path $RegistryPath -Name $ValueName

if ($Result.MaxSize -ge 32768) {
    Write-Host "[PASS] Application Event Log size configured successfully." -ForegroundColor Green
    Write-Host "Configured value: $($Result.MaxSize) KB"
    Write-Host "Configured size: $([math]::Round($Result.MaxSize / 1024, 2)) MB"
}
else {
    Write-Host "[FAIL] Registry configuration did not meet requirements." -ForegroundColor Red
}
