# CIS 5.2 - Windows Server
# Red Team - Domain Password Policy Assessment

Write-Host "CIS 5.2 - WINDOWS SERVER PASSWORD POLICY CHECK"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    $Policy = Get-ADDefaultDomainPasswordPolicy
    $Failed = $false

    # Check minimum password length
    if ($Policy.MinPasswordLength -ge 14) {
        Write-Host "[PASS] Minimum password length: $($Policy.MinPasswordLength)"
    }
    else {
        Write-Host "[FAIL] Minimum password length: $($Policy.MinPasswordLength)"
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
        Write-Host "[FAIL] Password history: $($Policy.PasswordHistoryCount)"
        $Failed = $true
    }

    # Check maximum password age
    if ($Policy.MaxPasswordAge.TotalDays -le 42 -and
        $Policy.MaxPasswordAge.TotalDays -gt 0) {
        Write-Host "[PASS] Maximum password age: $($Policy.MaxPasswordAge.TotalDays) days"
    }
    else {
        Write-Host "[FAIL] Maximum password age: $($Policy.MaxPasswordAge.TotalDays) days"
        $Failed = $true
    }

    # Check account lockout threshold
    if ($Policy.LockoutThreshold -ge 1 -and
        $Policy.LockoutThreshold -le 5) {
        Write-Host "[PASS] Account lockout threshold: $($Policy.LockoutThreshold)"
    }
    else {
        Write-Host "[FAIL] Account lockout threshold: $($Policy.LockoutThreshold)"
        $Failed = $true
    }

    # Check lockout duration
    if ($Policy.LockoutDuration.TotalMinutes -ge 30) {
        Write-Host "[PASS] Lockout duration: $($Policy.LockoutDuration.TotalMinutes) minutes"
    }
    else {
        Write-Host "[FAIL] Lockout duration is less than 30 minutes"
        $Failed = $true
    }

    # Check lockout observation window
    if ($Policy.LockoutObservationWindow.TotalMinutes -ge 30) {
        Write-Host "[PASS] Lockout observation window: $($Policy.LockoutObservationWindow.TotalMinutes) minutes"
    }
    else {
        Write-Host "[FAIL] Lockout observation window is less than 30 minutes"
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
    Write-Host "[ERROR] Password policy assessment failed"
    Write-Host $_.Exception.Message
    exit 1
}
