# CIS 4.7 - Windows Server Account Security
# Purpose: Verify built-in account security status.

Write-Host "CIS 4.7 - WINDOWS SERVER ACCOUNT HARDENING REVIEW"

$Accounts = Get-LocalUser
$Failed = $false

$Guest = $Accounts | Where-Object { $_.SID.Value -match '-501$' }
$Krbtgt = $Accounts | Where-Object { $_.Name -eq 'krbtgt' }
$Administrator = $Accounts | Where-Object { $_.SID.Value -match '-500$' }

if ($Guest -and -not $Guest.Enabled) {
    Write-Host "Guest Account: PASS - Disabled"
}
else {
    Write-Host "Guest Account: FAIL - Review required"
    $Failed = $true
}

if ($Krbtgt -and -not $Krbtgt.Enabled) {
    Write-Host "krbtgt Account: PASS - Disabled"
}
else {
    Write-Host "krbtgt Account: REVIEW - Check domain account status"
}

if ($Administrator) {
    Write-Host "Administrator Account: REVIEW"
    Write-Host "Current Enabled Status: $($Administrator.Enabled)"
}
else {
    Write-Host "Administrator Account: REVIEW - Not found"
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
