# CIS 10.1 - Windows Workstation
# Blue Team - Microsoft Defender Security Verification

Write-Host "CIS 10.1 - WINDOWS WORKSTATION BLUE TEAM"

$Failed = $false

try {
    $Status = Get-MpComputerStatus -ErrorAction Stop

    if ($Status.AMServiceEnabled) {
        Write-Host "[PASS] Defender service is enabled"
    }
    else {
        Write-Host "[FAIL] Defender service is disabled"
        $Failed = $true
    }

    if ($Status.AntivirusEnabled) {
        Write-Host "[PASS] Antivirus protection is enabled"
    }
    else {
        Write-Host "[FAIL] Antivirus protection is disabled"
        $Failed = $true
    }

    if ($Status.RealTimeProtectionEnabled) {
        Write-Host "[PASS] Real-time protection is enabled"
    }
    else {
        Write-Host "[FAIL] Real-time protection is disabled"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Defender verification failed"
    Write-Host $_.Exception.Message
    exit 1
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
