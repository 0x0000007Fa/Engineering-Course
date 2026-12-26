# CIS 7.3 - Windows Server
# Red Team - Windows Update Assessment

Write-Host "CIS 7.3 - WINDOWS SERVER UPDATE CHECK"

$Failed = $false

# Check Windows Update service
$Service = Get-CimInstance Win32_Service -Filter "Name='wuauserv'"

if ($Service.StartMode -eq "Auto") {
    Write-Host "[PASS] Windows Update service startup is Automatic"
}
else {
    Write-Host "[FAIL] Windows Update service startup: $($Service.StartMode)"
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

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
