# CIS 10.1 - Windows Workstation
# Red Team - Microsoft Defender Security Assessment

Write-Host "CIS 10.1 - WINDOWS WORKSTATION DEFENDER CHECK"

$Failed = $false

try {
    $Status = Get-MpComputerStatus -ErrorAction Stop

    # Check Defender service
    if ($Status.AMServiceEnabled) {
        Write-Host "[PASS] Defender service is enabled"
    }
    else {
        Write-Host "[FAIL] Defender service is disabled"
        $Failed = $true
    }

    # Check antivirus protection
    if ($Status.AntivirusEnabled) {
        Write-Host "[PASS] Antivirus protection is enabled"
    }
    else {
        Write-Host "[FAIL] Antivirus protection is disabled"
        $Failed = $true
    }

    # Check real-time protection
    if ($Status.RealTimeProtectionEnabled) {
        Write-Host "[PASS] Real-time protection is enabled"
    }
    else {
        Write-Host "[FAIL] Real-time protection is disabled"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Defender status could not be retrieved"
    Write-Host $_.Exception.Message
    exit 1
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
