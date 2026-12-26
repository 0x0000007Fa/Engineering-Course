# CIS 4.4 - Windows Server
# Red Team - Firewall Security Assessment

Write-Host "CIS 4.4 - WINDOWS SERVER FIREWALL CHECK"

$Profiles = Get-NetFirewallProfile -PolicyStore ActiveStore
$Failed = $false

foreach ($Profile in $Profiles) {

    if ($Profile.Enabled -eq $true) {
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
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
