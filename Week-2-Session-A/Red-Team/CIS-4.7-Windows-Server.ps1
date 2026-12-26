Write-Host "CIS 4.7 - WINDOWS SERVER ACCOUNT ASSESSMENT"

$Failed = $false

$Accounts = Get-LocalUser

$Guest = $Accounts | Where-Object { $_.SID.Value -match '-501$' }
$Krbtgt = $Accounts | Where-Object { $_.Name -eq 'krbtgt' }
$Administrator = $Accounts | Where-Object { $_.SID.Value -match '-500$' }

if ($Guest -and -not $Guest.Enabled) {
    Write-Host "Guest Account Disabled: PASS"
}
else {
    Write-Host "Guest Account Disabled: FAIL"
    $Failed = $true
}

if ($Krbtgt -and -not $Krbtgt.Enabled) {
    Write-Host "krbtgt Account Disabled: PASS"
}
else {
    Write-Host "krbtgt Account Disabled: FAIL"
    $Failed = $true
}

if ($Administrator) {
    Write-Host "Built-in Administrator Account: REVIEW"
    Write-Host "Current Status: $($Administrator.Enabled)"
}
else {
    Write-Host "Built-in Administrator Account: REVIEW"
    Write-Host "Account not found"
}

if (-not $Failed) {
    Write-Host "FINAL RESULT: PASS"
}
else {
    Write-Host "FINAL RESULT: FAIL"
}
