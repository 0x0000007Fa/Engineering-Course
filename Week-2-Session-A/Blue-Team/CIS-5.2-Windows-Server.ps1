# CIS 5.2 - Windows Server
# Blue Team - Password Policy Configuration

Write-Host "CIS 5.2 - WINDOWS SERVER BLUE TEAM"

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

    Write-Host "[ACTION] Domain password policy configured"

}
catch {
    Write-Host "[ERROR] Password policy configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}

$Policy = Get-ADDefaultDomainPasswordPolicy

$Failed = $false

if ($Policy.MinPasswordLength -ge 14 -and
    $Policy.ComplexityEnabled -and
    $Policy.PasswordHistoryCount -ge 24 -and
    $Policy.LockoutThreshold -ge 1 -and
    $Policy.LockoutDuration.TotalMinutes -ge 30 -and
    $Policy.LockoutObservationWindow.TotalMinutes -ge 30) {

    Write-Host "[PASS] Password policy verification successful"
}
else {
    Write-Host "[FAIL] Password policy verification failed"
    $Failed = $true
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
