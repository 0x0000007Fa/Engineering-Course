# CIS 7.3 - Windows Server
# Blue Team - Windows Update Configuration

Write-Host "CIS 7.3 - WINDOWS SERVER BLUE TEAM"

$Failed = $false

try {

    # Configure Windows Update service
    Set-Service -Name wuauserv -StartupType Automatic -ErrorAction Stop

    # Configure Automatic Updates
    $Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

    if (-not (Test-Path $Path)) {
        New-Item -Path $Path -Force | Out-Null
    }

    New-ItemProperty `
        -Path $Path `
        -Name AUOptions `
        -Value 4 `
        -PropertyType DWord `
        -Force | Out-Null

    Write-Host "[ACTION] Windows Update configuration applied"

}
catch {
    Write-Host "[ERROR] Windows Update configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}

# Verify service configuration
$Service = Get-CimInstance Win32_Service -Filter "Name='wuauserv'"

if ($Service.StartMode -eq "Auto") {
    Write-Host "[PASS] Windows Update service is Automatic"
}
else {
    Write-Host "[FAIL] Windows Update service configuration incorrect"
    $Failed = $true
}

# Verify registry configuration
$AUOptions = (Get-ItemProperty -Path $Path -Name AUOptions).AUOptions

if ($AUOptions -eq 4) {
    Write-Host "[PASS] Automatic Updates configured"
}
else {
    Write-Host "[FAIL] Automatic Updates configuration incorrect"
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
