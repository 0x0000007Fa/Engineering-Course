# CIS 4.4 - Windows Server Firewall Hardening
# Purpose: Enable Windows Firewall and block unsolicited inbound traffic.

Write-Host "CIS 4.4 - WINDOWS SERVER FIREWALL HARDENING"

$Profiles = @("Domain", "Private", "Public")

try {
    # Enable Firewall and block inbound traffic
    Set-NetFirewallProfile `
        -Profile $Profiles `
        -Enabled True `
        -DefaultInboundAction Block `
        -ErrorAction Stop

    Write-Host "[PASS] Firewall configuration applied successfully."
}
catch {
    Write-Host "[ERROR] Firewall configuration failed."
    Write-Host $_.Exception.Message
    exit 1
}

# Verify applied configuration
$Failed = $false

try {
    $CurrentProfiles = @(Get-NetFirewallProfile -PolicyStore ActiveStore -ErrorAction Stop)

    if ($CurrentProfiles.Count -ne 3) {
        Write-Host "[FAIL] Expected 3 Firewall profiles."
        $Failed = $true
    }

    foreach ($Profile in $CurrentProfiles) {

        if ($Profile.Enabled -eq $true) {
            Write-Host "[PASS] $($Profile.Name) Firewall is enabled."
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Firewall is disabled."
            $Failed = $true
        }

        if ($Profile.DefaultInboundAction.ToString() -eq "Block") {
            Write-Host "[PASS] $($Profile.Name) Inbound traffic is blocked."
        }
        else {
            Write-Host "[FAIL] $($Profile.Name) Inbound traffic is not blocked."
            $Failed = $true
        }
    }
}
catch {
    Write-Host "[ERROR] Firewall verification failed."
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
