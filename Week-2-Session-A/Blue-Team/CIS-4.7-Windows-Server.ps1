# CIS 4.7 - Windows Server
# Blue Team - Active Directory Guest Account Security

Write-Host "CIS 4.7 - WINDOWS SERVER BLUE TEAM"

Import-Module ActiveDirectory -ErrorAction Stop

try {

    # Find the built-in Guest account
    $Guest = Get-ADUser -Identity "Guest" -Properties Enabled

    # Disable Guest account if enabled
    if ($Guest.Enabled) {
        Disable-ADAccount -Identity $Guest.DistinguishedName -ErrorAction Stop
        Write-Host "[ACTION] Guest account disabled"
    }
    else {
        Write-Host "[INFO] Guest account already disabled"
    }

    # Verify Guest account status
    $GuestCheck = Get-ADUser -Identity "Guest" -Properties Enabled

    if (-not $GuestCheck.Enabled) {
        Write-Host "[PASS] Guest account is disabled"
        Write-Host "FINAL RESULT: PASS"
    }
    else {
        Write-Host "[FAIL] Guest account is still enabled"
        Write-Host "FINAL RESULT: FAIL"
        exit 1
    }

}
catch {
    Write-Host "[ERROR] Account configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}
