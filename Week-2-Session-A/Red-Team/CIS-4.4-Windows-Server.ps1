Write-Host "CIS 4.4 - WINDOWS SERVER"

$Profiles = Get-NetFirewallProfile -PolicyStore ActiveStore
$Failed = $false

foreach ($Profile in $Profiles) {
    if ($Profile.Enabled -eq $true -and
        $Profile.DefaultInboundAction.ToString() -eq "Block") {
        Write-Host "$($Profile.Name): PASS"
    } else {
        Write-Host "$($Profile.Name): FAIL"
        $Failed = $true
    }
}

if (-not $Failed) {
    Write-Host "FINAL RESULT: PASS"
}
else {
    Write-Host "FINAL RESULT: FAIL"
}
