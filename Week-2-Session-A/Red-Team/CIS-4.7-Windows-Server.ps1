# CIS 4.7 - Windows Server
# Red Team - Active Directory Account Security Assessment

Write-Host "CIS 4.7 - WINDOWS SERVER SECURITY CHECK"

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    $Failed = $false

    # Check Guest account
    $Guest = Get-ADUser -Identity "Guest" -Properties Enabled

    if (-not $Guest.Enabled) {
        Write-Host "[PASS] Guest account is disabled"
    }
    else {
        Write-Host "[FAIL] Guest account is enabled"
        $Failed = $true
    }

    # Review krbtgt account
    $Krbtgt = Get-ADUser -Identity "krbtgt" -Properties Enabled

    Write-Host "[INFO] krbtgt account Enabled status: $($Krbtgt.Enabled)"
    Write-Host "[INFO] krbtgt is a special AD account; enabled status is not treated as a failure"

    # Review Administrator account
    $Administrator = Get-ADUser -Identity "Administrator" -Properties Enabled

    if ($Administrator.Enabled) {
        Write-Host "[REVIEW] Administrator account is enabled"
    }
    else {
        Write-Host "[INFO] Administrator account is disabled"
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
    Write-Host "[ERROR] Active Directory account check failed"
    Write-Host $_.Exception.Message
    exit 1
}
