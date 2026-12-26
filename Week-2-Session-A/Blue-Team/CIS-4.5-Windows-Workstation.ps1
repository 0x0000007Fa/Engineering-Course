# CIS 4.5 - Windows Workstation Firewall Hardening
# Purpose: Enable firewall and blocked traffic logging.

Write-Host "CIS 4.5 - WINDOWS WORKSTATION FIREWALL HARDENING"

$Profiles = @("Domain", "Private", "Public")

try {
    Set-NetFirewallProfile `
        -Profile $Profiles `
        -Enabled True `
        -DefaultInboundAction Block `
        -LogBlocked True `
        -ErrorAction Stop

    Write-Host "Firewall configuration applied successfully."
}
catch {
    Write-Host "ERROR: Firewall configuration failed."
    Write-Host $_.Exception.Message
    exit 1
}

$Failed = $false

$CurrentProfiles = Get-NetFirewallProfile -PolicyStore ActiveStore

foreach ($Profile in $CurrentProfiles) {

    if ($Profile.Enabled -and
        $Profile.DefaultInboundAction.ToString() -eq "Block" -and
        $Profile.LogBlocked) {

        Write-Host "$($Profile.Name) Profile: PASS"
    }
    else {
        Write-Host "$($Profile.Name) Profile: FAIL"
        $Failed = $true
    }
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
