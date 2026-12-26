# CIS 7.3 - Windows Server
# Blue Team - Windows Update Configuration

Write-Host "CIS 7.3 - WINDOWS SERVER BLUE TEAM"

$Failed = $false
$Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU"

try {
    # Configure Windows Update service
    Set-Service -Name wuauserv -StartupType Automatic -ErrorAction Stop

    # Create registry path if it does not exist
    if (-not (Test-Path $Path)) {
        New-Item -Path $Path -Force -ErrorAction Stop | Out-Null
    }

    # Configure Automatic Updates
    New-ItemProperty `
        -Path $Path `
        -Name AUOptions `
        -Value 4 `
        -PropertyType DWord `
        -Force `
        -ErrorAction Stop | Out-Null

    Write-Host "[ACTION] Windows Update configuration applied"
}
catch {
    Write-Host "[ERROR] Windows Update configuration failed"
    Write-Host $_.Exception.Message
    exit 1
}

# Verify configuration
try {
    # Verify service startup type
    $Service = Get-CimInstance Win32_Service `
        -Filter "Name='wuauserv'" `
        -ErrorAction Stop

    if ($Service.StartMode -eq "Auto") {
        Write-Host "[PASS] Windows Update service is Automatic"
    }
    else {
        Write-Host "[FAIL] Windows Update service startup is incorrect"
        $Failed = $true
    }

    # Verify registry path and AUOptions
    if (Test-Path $Path) {
        $AUOptions = (Get-ItemProperty `
            -Path $Path `
            -Name AUOptions `
            -ErrorAction Stop).AUOptions

        if ($AUOptions -eq 4) {
            Write-Host "[PASS] Automatic Updates configured"
        }
        else {
            Write-Host "[FAIL] Automatic Updates configuration incorrect"
            $Failed = $true
        }
    }
    else {
        Write-Host "[FAIL] Windows Update registry path not found"
        $Failed = $true
    }
}
catch {
    Write-Host "[ERROR] Windows Update verification failed"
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
