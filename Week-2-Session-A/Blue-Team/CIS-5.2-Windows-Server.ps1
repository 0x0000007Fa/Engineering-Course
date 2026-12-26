# CIS 5.2 - Windows Server Password Policy Hardening
# Purpose: Configure domain password and account lockout policies.

Write-Host "CIS 5.2 - WINDOWS SERVER PASSWORD POLICY HARDENING"

Import-Module ActiveDirectory -ErrorAction Stop

try {
    Set-ADDefaultDomainPasswordPolicy `
        -Identity (Get-ADDomain).DNSRoot `
        -MinPasswordLength 14 `
        -ComplexityEnabled $true `
        -PasswordHistoryCount 24 `
        -MaxPasswordAge (New-TimeSpan -Days 42) `
        -LockoutThreshold 5 `
        -LockoutDuration (New-TimeSpan -Minutes 30) `
        -LockoutObservationWindow (New-TimeSpan -Minutes 30) `
        -ErrorAction Stop

    Write-Host "Domain password policy updated successfully."
}
catch {
    Write-Host "ERROR: Password policy update failed."
    Write-Host $_.Exception.Message
    exit 1
}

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
