# CIS 4.5 - Windows Workstation
# Red Team - Firewall Security Assessment

Write-Host "CIS 4.5 - WINDOWS WORKSTATION FIREWALL CHECK"

$Profiles = Get-NetFirewallProfile -PolicyStore ActiveStore
$Failed = $false

foreach ($Profile in $Profiles) {

    if ($Profile.Enabled) {
        Write-Host "[PASS] $($Profile.Name) Firewall is enabled"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Firewall is disabled"
        $Failed = $true
    }

    if ($Profile.DefaultInboundAction.ToString() -eq "Block") {
        Write-Host "[PASS] $($Profile.Name) Inbound traffic is blocked"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Inbound traffic is not blocked"
        $Failed = $true
    }

    if ($Profile.LogBlocked) {
        Write-Host "[PASS] $($Profile.Name) Blocked traffic logging is enabled"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Blocked traffic logging is disabled"
        $Failed = $true
    }
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
