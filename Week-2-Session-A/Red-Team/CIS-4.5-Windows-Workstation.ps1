Write-Host "CIS 4.5 - WINDOWS WORKSTATION ASSESSMENT"

$Profiles = Get-NetFirewallProfile -PolicyStore ActiveStore
$Failed = $false

foreach ($Profile in $Profiles) {

    Write-Host "`nChecking $($Profile.Name) Profile"

    if ($Profile.Enabled -eq $true) {
        Write-Host "Firewall Enabled: PASS"
    }
    else {
        Write-Host "Firewall Enabled: FAIL"
        $Failed = $true
    }

    if ($Profile.DefaultInboundAction.ToString() -eq "Block") {
        Write-Host "Default Inbound Action: PASS"
    }
    else {
        Write-Host "Default Inbound Action: FAIL"
        $Failed = $true
    }

    if ($Profile.LogBlocked -eq $true) {
        Write-Host "Blocked Traffic Logging: PASS"
    }
    else {
        Write-Host "Blocked Traffic Logging: FAIL"
        $Failed = $true
    }
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
