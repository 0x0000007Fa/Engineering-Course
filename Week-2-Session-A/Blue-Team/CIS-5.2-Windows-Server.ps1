# CIS 5.2 - Windows Server
# Blue Team - Password Policy Configuration

Write-Host "CIS 5.2 - WINDOWS SERVER BLUE TEAM"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    # Configure domain password policy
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

# Verify password policy
try {
    $Policy = Get-ADDefaultDomainPasswordPolicy -ErrorAction Stop

    $Failed = $false

    # Check minimum password length
    if ($Policy.MinPasswordLength -ge 14) {
        Write-Host "[PASS] Minimum password length: $($Policy.MinPasswordLength)"
    }
    else {
        Write-Host "[FAIL] Minimum password length is incorrect"
        $Failed = $true
    }

    # Check password complexity
    if ($Policy.ComplexityEnabled) {
        Write-Host "[PASS] Password complexity enabled"
    }
    else {
        Write-Host "[FAIL] Password complexity disabled"
        $Failed = $true
    }

    # Check password history
    if ($Policy.PasswordHistoryCount -ge 24) {
        Write-Host "[PASS] Password history: $($Policy.PasswordHistoryCount)"
    }
    else {
        Write-Host "[FAIL] Password history is incorrect"
        $Failed = $true
    }

    # Check maximum password age
    if ($Policy.MaxPasswordAge.TotalDays -gt 0 -and
        $Policy.MaxPasswordAge.TotalDays -le 42) {
        Write-Host "[PASS] Maximum password age: $($Policy.MaxPasswordAge.TotalDays) days"
    }
    else {
        Write-Host "[FAIL] Maximum password age is incorrect"
        $Failed = $true
    }

    # Check account lockout threshold
    if ($Policy.LockoutThreshold -ge 1 -and
        $Policy.LockoutThreshold -le 5) {
        Write-Host "[PASS] Lockout threshold: $($Policy.LockoutThreshold)"
    }
    else {
        Write-Host "[FAIL] Lockout threshold is incorrect"
        $Failed = $true
    }

    # Check lockout duration
    if ($Policy.LockoutDuration.TotalMinutes -ge 30) {
        Write-Host "[PASS] Lockout duration: $($Policy.LockoutDuration.TotalMinutes) minutes"
    }
    else {
        Write-Host "[FAIL] Lockout duration is incorrect"
        $Failed = $true
    }

    # Check lockout observation window
    if ($Policy.LockoutObservationWindow.TotalMinutes -ge 30) {
        Write-Host "[PASS] Lockout observation window: $($Policy.LockoutObservationWindow.TotalMinutes) minutes"
    }
    else {
        Write-Host "[FAIL] Lockout observation window is incorrect"
        $Failed = $true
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
}
catch {
    Write-Host "[ERROR] Password policy verification failed"
    Write-Host $_.Exception.Message
    exit 1
}
