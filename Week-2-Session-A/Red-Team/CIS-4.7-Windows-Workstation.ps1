# CIS 4.7 - Windows Workstation
# Red Team - Local Account Security Assessment

Write-Host "CIS 4.7 - WINDOWS WORKSTATION ACCOUNT CHECK"

$Failed = $false

# Check Guest account
try {
    $Guest = Get-LocalUser -Name "Guest" -ErrorAction Stop

    if (-not $Guest.Enabled) {
        Write-Host "[PASS] Guest account is disabled"
    }
    else {
        Write-Host "[FAIL] Guest account is enabled"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Guest account check failed"
    Write-Host $_.Exception.Message
    $Failed = $true
}

# Review DefaultAccount
try {
    $DefaultAccount = Get-LocalUser -Name "DefaultAccount" -ErrorAction Stop
    Write-Host "[INFO] DefaultAccount Enabled status: $($DefaultAccount.Enabled)"
}
catch {
    Write-Host "[REVIEW] DefaultAccount was not found"
}

# Review WDAGUtilityAccount
try {
    $WDAG = Get-LocalUser -Name "WDAGUtilityAccount" -ErrorAction Stop
    Write-Host "[INFO] WDAGUtilityAccount Enabled status: $($WDAG.Enabled)"
}
catch {
    Write-Host "[REVIEW] WDAGUtilityAccount was not found"
}

# Review built-in Administrator account
try {
    $Administrator = Get-LocalUser | Where-Object {
        $_.SID.Value -match '-500$'
    }

    if ($Administrator) {
        if ($Administrator.Enabled) {
            Write-Host "[REVIEW] Built-in Administrator account is enabled"
        }
        else {
            Write-Host "[PASS] Built-in Administrator account is disabled"
        }
    }
    else {
        Write-Host "[ERROR] Built-in Administrator account not found"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Administrator account check failed"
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
