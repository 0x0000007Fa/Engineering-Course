# CIS 4.5 - Windows Workstation
# Blue Team - Firewall Configuration

Write-Host "CIS 4.5 - WINDOWS WORKSTATION BLUE TEAM"

$Profiles = @("Domain", "Private", "Public")

try {
    # Apply firewall configuration
    Set-NetFirewallProfile `
        -Profile $Profiles `
        -Enabled True `
        -DefaultInboundAction Block `
        -DefaultOutboundAction Allow `
        -LogBlocked True `
        -ErrorAction Stop

    Write-Host "[ACTION] Firewall configuration applied"
}
catch {
    Write-Host "[ERROR] Firewall configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}

# Verify configuration
$Failed = $false

try {
    $CurrentProfiles = @(Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction Stop)

    if ($CurrentProfiles.Count -ne 3) {
        Write-Host "[FAIL] Expected 3 Firewall profiles"
        $Failed = $true
    }

    foreach ($Profile in $CurrentProfiles) {

        if ($Profile.Enabled) {
            Write-Host "[PASS] $($Profile.Name) Firewall enabled"
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Firewall disabled"
            $Failed = $true
        }

        if ($Profile.DefaultInboundAction.ToString() -eq "Block") {
            Write-Host "[PASS] $($Profile.Name) Inbound Block"
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Inbound policy incorrect"
            $Failed = $true
        }

        if ($Profile.DefaultOutboundAction.ToString() -eq "Allow") {
            Write-Host "[PASS] $($Profile.Name) Outbound Allow"
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Outbound policy incorrect"
            $Failed = $true
        }

        if ($Profile.LogBlocked) {
            Write-Host "[PASS] $($Profile.Name) Blocked traffic logging enabled"
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Blocked traffic logging disabled"
            $Failed = $true
        }
    }
}
catch {
    Write-Host "[ERROR] Firewall verification failed"
    Write-Host $_.Exception.Message
    exit 1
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
