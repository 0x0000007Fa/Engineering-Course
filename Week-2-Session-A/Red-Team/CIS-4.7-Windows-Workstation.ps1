# CIS 4.7 - Windows Workstation
# Red Team - Local Account Security Assessment

Write-Host "CIS 4.7 - WINDOWS WORKSTATION ACCOUNT CHECK"

$Failed = $false

# Built-in account names and their expected status
$Accounts = @(
    @{ Name = "Guest"; ExpectedEnabled = $false },
    @{ Name = "DefaultAccount"; ExpectedEnabled = $false },
    @{ Name = "WDAGUtilityAccount"; ExpectedEnabled = $false }
)

foreach ($Account in $Accounts) {

    try {
        $User = Get-LocalUser -Name $Account.Name -ErrorAction Stop

        if ($User.Enabled -eq $Account.ExpectedEnabled) {
            Write-Host "[PASS] $($Account.Name) account status is correct"
        }
        else {
            Write-Host "[FAIL] $($Account.Name) account status is incorrect"
            $Failed = $true
        }
    }
    catch {
        Write-Host "[REVIEW] $($Account.Name) account was not found"
    }
}

# Check built-in Administrator account
try {
    $Administrator = Get-LocalUser | Where-Object {
        $_.SID.Value -match '-500$'
    }

    if ($Administrator -and -not $Administrator.Enabled) {
        Write-Host "[PASS] Built-in Administrator account is disabled"
    }
    elseif ($Administrator) {
        Write-Host "[REVIEW] Built-in Administrator account is enabled"
    }
    else {
        Write-Host "[FAIL] Built-in Administrator account not found"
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
