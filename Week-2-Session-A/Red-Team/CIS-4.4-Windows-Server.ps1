# CIS 4.4 - Windows Server
# Blue Team - Firewall Configuration

Write-Host "CIS 4.4 - WINDOWS SERVER BLUE TEAM"

$Profiles = @("Domain", "Private", "Public")

try {
    Set-NetFirewallProfile `
        -Profile $Profiles `
        -Enabled True `
        -DefaultInboundAction Block `
        -DefaultOutboundAction Allow `
        -ErrorAction Stop

    Write-Host "[ACTION] Firewall configuration applied"
}
catch {
    Write-Host "[ERROR] Firewall configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}

$Failed = $false

$CurrentProfiles = Get-NetFirewallProfile -PolicyStore ActiveStore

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
}

if (-not $Failed) {
    Write-Host "`nFINAL RESULT: PASS"
}
else {
    Write-Host "`nFINAL RESULT: FAIL"
}
