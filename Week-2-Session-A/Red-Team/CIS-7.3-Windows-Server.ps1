# CIS 7.3 - Windows Server
# Red Team - Windows Update Security Assessment

Write-Host "CIS 7.3 - WINDOWS SERVER UPDATE CHECK"

$Failed = $false

# Check Windows Update service
try {
    $Service = Get-CimInstance Win32_Service `
        -Filter "Name='wuauserv'" `
        -ErrorAction Stop

    if ($Service.StartMode -eq "Auto") {
        Write-Host "[PASS] Windows Update service startup is Automatic"
    }
    else {
        Write-Host "[FAIL] Windows Update service startup: $($Service.StartMode)"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Windows Update service check failed"
    Write-Host $_.Exception.Message
    $Failed = $true
}

# Check Automatic Updates configuration
$Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

try {
    $AUOptions = (Get-ItemProperty -Path $Path -Name AUOptions -ErrorAction Stop).AUOptions

    if ($AUOptions -eq 4) {
        Write-Host "[PASS] Automatic Updates option is 4"
    }
    else {
        Write-Host "[FAIL] Automatic Updates option: $AUOptions"
        $Failed = $true
    }
}
catch {
    Write-Host "[FAIL] AUOptions registry value not found"
    $Failed = $true
}

# Final result
if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
    exit 0
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
    exit 1
}
