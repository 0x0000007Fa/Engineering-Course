# CIS 5.2 - Windows Server
# Red Team - Password Policy Assessment

Write-Host "CIS 5.2 - WINDOWS SERVER PASSWORD POLICY CHECK"

Import-Module ActiveDirectory -ErrorAction Stop

$Policy = Get-ADDefaultDomainPasswordPolicy

$Failed = $false

if ($Policy.MinPasswordLength -ge 14) {
    Write-Host "[PASS] Minimum password length: $($Policy.MinPasswordLength)"
}
else {
    Write-Host "[FAIL] Minimum password length: $($Policy.MinPasswordLength)"
    $Failed = $true
}

if ($Policy.ComplexityEnabled) {
    Write-Host "[PASS] Password complexity enabled"
}
else {
    Write-Host "[FAIL] Password complexity disabled"
    $Failed = $true
}

if ($Policy.PasswordHistoryCount -ge 24) {
    Write-Host "[PASS] Password history: $($Policy.PasswordHistoryCount)"
}
else {
    Write-Host "[FAIL] Password history: $($Policy.PasswordHistoryCount)"
    $Failed = $true
}

if ($Policy.LockoutThreshold -ge 1 -and $Policy.LockoutThreshold -le 5) {
    Write-Host "[PASS] Account lockout threshold: $($Policy.LockoutThreshold)"
}
else {
    Write-Host "[FAIL] Account lockout threshold: $($Policy.LockoutThreshold)"
    $Failed = $true
}

if ($Policy.LockoutDuration.TotalMinutes -ge 30) {
    Write-Host "[PASS] Lockout duration: $($Policy.LockoutDuration.TotalMinutes) minutes"
}
else {
    Write-Host "[FAIL] Lockout duration is less than 30 minutes"
    $Failed = $true
}

if ($Policy.LockoutObservationWindow.TotalMinutes -ge 30) {
    Write-Host "[PASS] Lockout observation window: $($Policy.LockoutObservationWindow.TotalMinutes) minutes"
}
else {
    Write-Host "[FAIL] Lockout observation window is less than 30 minutes"
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
