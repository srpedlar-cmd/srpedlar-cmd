<#
.SYNOPSIS
    This remediation strengthens the security of Windows Hello facial recognition by enabling a feature called Enhanced Anti-Spoofing.

.NOTES
    Author          : Steven Pedlar
    LinkedIn        : linkedin.com/in/steven-pedlar
    GitHub          : github.com/srpedlar-cmd/srpedlar-cmd
    Date Created    : 2026-12-09
    Last Modified   : 2026-12-09
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A
    STIG-ID         : WN11-CC-000195
    Documentation   : 

.TESTED ON
    Date(s) Tested  : 
    Tested By       : 
    Systems Tested  : 
    PowerShell Ver. : 

.USAGE
    Put any usage instructions here.
    Example syntax:
    PS C:\> .\__remediation_template(STIG-ID-WN11-CC-000195).ps1 
#>




# STIG Remediation: WN11-CC-000195
# Enable Enhanced Anti-Spoofing for Facial Recognition
# Windows 11 - PowerShell 5.1+

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures"
$ValueName = "EnhancedAntiSpoofing"
$ValueData = 1

Write-Host "Starting Facial Recognition Anti-Spoofing Remediation..." -ForegroundColor Cyan

try {

    # Check whether registry key exists
    if (-not (Test-Path -Path $RegistryPath)) {

        # Create missing registry key
        New-Item -Path $RegistryPath -Force -ErrorAction Stop | Out-Null

        Write-Host "[INFO] Registry key created." -ForegroundColor Yellow
    }

    # Configure EnhancedAntiSpoofing
    New-ItemProperty `
        -Path $RegistryPath `
        -Name $ValueName `
        -PropertyType DWord `
        -Value $ValueData `
        -Force `
        -ErrorAction Stop | Out-Null

    # Verify registry value
    $Result = Get-ItemProperty `
        -Path $RegistryPath `
        -Name $ValueName `
        -ErrorAction Stop

    $ActualValue = [int]$Result.$ValueName

    # Confirm remediation
    if ($ActualValue -eq $ValueData) {

        Write-Host "[PASS] Enhanced Anti-Spoofing successfully enabled." -ForegroundColor Green

        Write-Host "Registry Path: $RegistryPath"
        Write-Host "Value Name: $ValueName"
        Write-Host "Registry Type: REG_DWORD"
        Write-Host "Configured Value: $ActualValue"
    }
    else {

        Write-Host "[FAIL] Registry value does not match required configuration." -ForegroundColor Red
    }

}
catch {

    Write-Host "[ERROR] Remediation failed: $($_.Exception.Message)" -ForegroundColor Red

}


$Path = "HKLM:\SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures"

Get-ItemProperty -Path $Path -Name EnhancedAntiSpoofing
