Write-Host "CIS 7.3 - WINDOWS SERVER UPDATE ASSESSMENT"

$Failed = $false

$Service = Get-CimInstance Win32_Service -Filter "Name='wuauserv'"

if ($Service.StartMode -eq "Auto") {
    Write-Host "Windows Update Startup Type: PASS"
}
else {
    Write-Host "Windows Update Startup Type: FAIL"
    $Failed = $true
}

$AUKey = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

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
