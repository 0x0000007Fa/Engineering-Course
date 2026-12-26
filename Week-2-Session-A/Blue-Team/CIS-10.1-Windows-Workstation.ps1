# CIS 10.1 - Windows Workstation
# Blue Team - Microsoft Defender Security Hardening

Write-Host "CIS 10.1 - WINDOWS WORKSTATION BLUE TEAM"

$Failed = $false

try {
    # Enable real-time protection
    Set-MpPreference -DisableRealtimeMonitoring $false -ErrorAction Stop

    Write-Host "[ACTION] Real-time protection enabled"

    # Get Defender status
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
    Write-Host "[ERROR] Defender configuration failed"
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
