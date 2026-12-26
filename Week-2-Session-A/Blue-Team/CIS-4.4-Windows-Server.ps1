# CIS 4.4 - Windows Server Firewall Hardening
# Purpose: Enable Windows Firewall and block unsolicited inbound traffic.

Write-Host "CIS 4.4 - WINDOWS SERVER FIREWALL HARDENING"

$Profiles = @("Domain", "Private", "Public")

try {
    Set-NetFirewallProfile `
        -Profile $Profiles `
        -Enabled True `
        -DefaultInboundAction Block `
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

    if ($Profile.Enabled -eq $true -and
        $Profile.DefaultInboundAction.ToString() -eq "Block") {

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
