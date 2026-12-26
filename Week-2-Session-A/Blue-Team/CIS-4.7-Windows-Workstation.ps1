# CIS 4.7 - Windows Workstation
# Blue Team - Disable Guest Account

Write-Host "CIS 4.7 - WINDOWS WORKSTATION"

try {
    $Guest = Get-LocalUser | Where-Object {
        $_.SID.Value -match '-501$'
    }

    if ($Guest -and $Guest.Enabled) {
        Disable-LocalUser -Name $Guest.Name -ErrorAction Stop
        Write-Host "Guest Account: DISABLED"
    }
    elseif ($Guest) {
        Write-Host "Guest Account: ALREADY DISABLED"
    }
    else {
        Write-Host "Guest Account: NOT FOUND"
        exit 1
    }

    $GuestCheck = Get-LocalUser | Where-Object {
        $_.SID.Value -match '-501$'
    }

    if ($GuestCheck -and -not $GuestCheck.Enabled) {
        Write-Host "Guest Account Verification: PASS"
    }
    else {
        Write-Host "Guest Account Verification: FAIL"
        exit 1
    }

    Write-Host "`nFINAL RESULT: PASS"
}
catch {
    Write-Host "ERROR"
    Write-Host $_.Exception.Message
    exit 1
}
