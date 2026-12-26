# CIS 10.1 - Windows Workstation Defender Verification
# Purpose: Verify Microsoft Defender protection status.

Write-Host "CIS 10.1 - WINDOWS WORKSTATION DEFENDER VERIFICATION"

$Failed = $false

try {
    $Defender = Get-MpComputerStatus -ErrorAction Stop

    if ($Defender.AMServiceEnabled) {
        Write-Host "Antimalware Service: PASS"
    }
    else {
        Write-Host "Antimalware Service: FAIL"
        $Failed = $true
    }

    if ($Defender.AntivirusEnabled) {
        Write-Host "Antivirus Protection: PASS"
    }
    else {
        Write-Host "Antivirus Protection: FAIL"
        $Failed = $true
    }

    if ($Defender.RealTimeProtectionEnabled) {
        Write-Host "Real-Time Protection: PASS"
    }
    else {
        Write-Host "Real-Time Protection: FAIL"
        $Failed = $true
    }
}
catch {
    Write-Host "ERROR: Unable to retrieve Defender status."
    Write-Host $_.Exception.Message
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
