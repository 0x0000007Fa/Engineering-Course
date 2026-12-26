# CIS 4.5 - Windows Workstation
# Red Team - Firewall Security Assessment

Write-Host "CIS 4.5 - WINDOWS WORKSTATION FIREWALL CHECK"

$Profiles = @(Get-NetFirewallProfile -PolicyStore ActiveStore)
$Failed = $false

# Check number of firewall profiles
if ($Profiles.Count -ne 3) {
    Write-Host "[FAIL] Expected 3 Firewall profiles"
    $Failed = $true
}

# Check each firewall profile
foreach ($Profile in $Profiles) {

    # Check firewall status
    if ($Profile.Enabled -eq $true) {
        Write-Host "[PASS] $($Profile.Name) Firewall is enabled"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Firewall is disabled"
        $Failed = $true
    }

    # Check inbound traffic policy
    if ($Profile.DefaultInboundAction.ToString() -eq "Block") {
        Write-Host "[PASS] $($Profile.Name) Inbound traffic is blocked"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Inbound traffic is not blocked"
        $Failed = $true
    }

    # Check blocked traffic logging
    if ($Profile.LogBlocked -eq $true) {
        Write-Host "[PASS] $($Profile.Name) Blocked traffic logging is enabled"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Blocked traffic logging is disabled"
        $Failed = $true
    }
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
