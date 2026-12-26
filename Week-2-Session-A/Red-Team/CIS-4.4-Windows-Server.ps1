# CIS 4.4 - Windows Server
# Red Team - Firewall Security Assessment

Write-Host "CIS 4.4 - WINDOWS SERVER FIREWALL CHECK"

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

    # Check outbound traffic policy
    if ($Profile.DefaultOutboundAction.ToString() -eq "Allow") {
        Write-Host "[PASS] $($Profile.Name) Outbound traffic is allowed"
    }
    else {
        Write-Host "[FAIL] $($Profile.Name) Outbound traffic is not allowed"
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
