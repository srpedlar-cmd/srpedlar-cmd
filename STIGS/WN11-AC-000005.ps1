<#
.SYNOPSIS
    STIG check: Account lockout duration must be 15 minutes or greater (or 0).

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd/srpedlar-cmd
    Date Created    : 2026-12-14
    Last Modified   : 2026-12-14
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-AC-000005
    Documentation   : https://stigaview.com/products/win11/v2r7/WN11-AC-000005/

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN10-AU-000500).ps1 

    #Requires -RunAsAdministrator

# Define the policy setting and value
$minutes = 15
$inf = "$env:TEMP\lockout.inf"
$sdb = "$env:TEMP\lockout.sdb"

# Build a security template that sets only the lockout duration
@"
[Unicode]
Unicode=yes
[System Access]
LockoutDuration = $minutes
[Version]
signature="`$CHICAGO`$"
Revision=1
"@ | Set-Content -Path $inf -Encoding Unicode

# Apply the setting
secedit /configure /db $sdb /cfg $inf /areas SECURITYPOLICY /quiet

# Clean up and output result
Remove-Item $inf, $sdb -Force -ErrorAction SilentlyContinue
if ($LASTEXITCODE -eq 0) {
    Write-Host "Account lockout duration set to $minutes minutes." -ForegroundColor Green
} else {
    Write-Host "Failed to set lockout duration (secedit exit code $LASTEXITCODE)." -ForegroundColor Red
}
