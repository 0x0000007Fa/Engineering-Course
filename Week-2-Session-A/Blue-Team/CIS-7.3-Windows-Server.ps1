# CIS 7.3 - Windows Server Update Hardening
# Purpose: Configure Windows Update service and automatic updates.

Write-Host "CIS 7.3 - WINDOWS SERVER UPDATE HARDENING"

$Failed = $false

try {
    Set-Service -Name wuauserv -StartupType Automatic -ErrorAction Stop
    Write-Host "Windows Update Startup Type: CONFIGURED"
}
catch {
    Write-Host "ERROR: Could not configure Windows Update service."
    Write-Host $_.Exception.Message
    $Failed = $true
}

$AUKey = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

try {
    if (-not (Test-Path $AUKey)) {
        New-Item -Path $AUKey -Force | Out-Null
    }

    New-ItemProperty `
        -Path $AUKey `
        -Name AUOptions `
        -Value 4 `
        -PropertyType DWord `
        -Force | Out-Null

    Write-Host "Automatic Updates Configuration: CONFIGURED"
}
catch {
    Write-Host "ERROR: Could not configure Automatic Updates."
    Write-Host $_.Exception.Message
    $Failed = $true
}

$Service = Get-CimInstance Win32_Service -Filter "Name='wuauserv'"

if ($Service.StartMode -eq "Auto") {
    Write-Host "Windows Update Startup Type: PASS"
}
else {
    Write-Host "Windows Update Startup Type: FAIL"
    $Failed = $true
}

if (Test-Path $AUKey) {
    $AUOptions = (Get-ItemProperty -Path $AUKey).AUOptions

    if ($AUOptions -eq 4) {
        Write-Host "Automatic Updates Configuration: PASS"
    }
    else {
        Write-Host "Automatic Updates Configuration: FAIL"
        $Failed = $true
    }
}
else {
    Write-Host "Automatic Updates Configuration: FAIL"
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
