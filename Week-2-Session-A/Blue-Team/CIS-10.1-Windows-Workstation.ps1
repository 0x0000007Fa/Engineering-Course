# CIS 10.1 - Windows Workstation
# Blue Team - Windows Defender Verification

Write-Host "CIS 10.1 - WINDOWS WORKSTATION"

$Failed = $false

try {
    $Status = Get-MpComputerStatus -ErrorAction Stop

    if ($Status.AMServiceEnabled) {
        Write-Host "Defender Service: PASS"
    }
    else {
        Write-Host "Defender Service: FAIL"
        $Failed = $true
    }

    if ($Status.AntivirusEnabled) {
        Write-Host "Antivirus Protection: PASS"
    }
    else {
        Write-Host "Antivirus Protection: FAIL"
        $Failed = $true
    }

    if ($Status.RealTimeProtectionEnabled) {
        Write-Host "Real-Time Protection: PASS"
    }
    else {
        Write-Host "Real-Time Protection: FAIL"
        $Failed = $true
    }

    if (-not $Failed) {
        Write-Host "`nFINAL RESULT: PASS"
    }
    else {
        Write-Host "`nFINAL RESULT: FAIL"
    }
}
catch {
    Write-Host "ERROR"
    Write-Host $_.Exception.Message
    exit 1
}
