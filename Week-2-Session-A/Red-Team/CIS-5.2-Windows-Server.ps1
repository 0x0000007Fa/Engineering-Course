Write-Host "CIS 5.2 - WINDOWS SERVER PASSWORD POLICY ASSESSMENT"

Import-Module ActiveDirectory -ErrorAction Stop

$Policy = Get-ADDefaultDomainPasswordPolicy
$Failed = $false

if ($Policy.MinPasswordLength -ge 14) {
    Write-Host "Minimum Password Length: PASS"
}
else {
    Write-Host "Minimum Password Length: FAIL"
    $Failed = $true
}

if ($Policy.ComplexityEnabled) {
    Write-Host "Password Complexity: PASS"
}
else {
    Write-Host "Password Complexity: FAIL"
    $Failed = $true
}

if ($Policy.PasswordHistoryCount -ge 24) {
    Write-Host "Password History: PASS"
}
else {
    Write-Host "Password History: FAIL"
    $Failed = $true
}

if ($Policy.LockoutThreshold -ge 1 -and
    $Policy.LockoutThreshold -le 5) {
    Write-Host "Account Lockout Threshold: PASS"
}
else {
    Write-Host "Account Lockout Threshold: FAIL"
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
