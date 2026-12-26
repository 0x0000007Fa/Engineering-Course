# CIS 4.7 - Windows Workstation Account Security
# Purpose: Review built-in local account status.

Write-Host "CIS 4.7 - WINDOWS WORKSTATION ACCOUNT REVIEW"

$Accounts = Get-LocalUser

$BuiltInAccounts = @(
    @{ Name = "Administrator"; SID = "-500$" },
    @{ Name = "Guest"; SID = "-501$" },
    @{ Name = "DefaultAccount"; SID = "-503$" },
    @{ Name = "WDAGUtilityAccount"; SID = $null }
)

foreach ($AccountInfo in $BuiltInAccounts) {

    if ($AccountInfo.SID) {
        $Account = $Accounts | Where-Object {
            $_.SID.Value -match $AccountInfo.SID
        }
    }
    else {
        $Account = $Accounts | Where-Object {
            $_.Name -eq $AccountInfo.Name
        }
    }

    if ($Account -and -not $Account.Enabled) {
        Write-Host "$($AccountInfo.Name): PASS - Disabled"
    }
    elseif ($Account -and $Account.Enabled) {
        Write-Host "$($AccountInfo.Name): REVIEW - Enabled"
    }
    else {
        Write-Host "$($AccountInfo.Name): REVIEW - Not Found"
    }
}

Write-Host "`nACCOUNT REVIEW COMPLETED"
