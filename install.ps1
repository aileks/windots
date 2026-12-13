#Requires -Version 5.1
param([switch]$Link)

$ErrorActionPreference = 'Stop'
$msys = 'C:\msys64'

function Install-Applications {
    foreach ($id in Get-Content "$PSScriptRoot\system\packages.txt") {
        winget.exe install --id $id --exact --source winget --no-upgrade --silent --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -notin 0, -1978335135) {
            throw "WinGet failed for $id (exit $LASTEXITCODE)."
        }
    }
}

function Install-MsysPackages {
    $bash = "$msys\usr\bin\bash.exe"
    foreach ($pass in 1, 2) {
        & $bash -lc 'pacman -Syu --noconfirm'
        if ($LASTEXITCODE -ne 0) { throw "MSYS2 update failed. Close MSYS2 shells and rerun install.ps1." }
    }

    $packages = Get-Content "$PSScriptRoot\system\msys2.txt"
    & $bash -lc 'pacman -S --needed --noconfirm -- $@' install @packages
    if ($LASTEXITCODE -ne 0) { throw 'MSYS2 package installation failed.' }
}

function Enable-WindowsFeatures {
    $agent = Get-Service ssh-agent -ErrorAction SilentlyContinue
    $developerMode = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock' -ErrorAction SilentlyContinue
    $sudo = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Sudo' -ErrorAction SilentlyContinue
    if ($agent.Status -eq 'Running' -and $agent.StartType -eq 'Automatic' -and
        (Test-Path "$env:SystemRoot\System32\OpenSSH\ssh.exe") -and
        $developerMode.AllowDevelopmentWithoutDevLicense -eq 1 -and $sudo.Enabled -gt 0) { return }

    $setup = {
        $ErrorActionPreference = 'Stop'
        if (!(Test-Path (Join-Path $env:SystemRoot 'System32\OpenSSH\ssh.exe'))) {
            Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
        }
        Set-Service ssh-agent -StartupType Automatic
        Start-Service ssh-agent

        $key = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock'
        if (!(Test-Path $key)) { New-Item $key | Out-Null }
        Set-ItemProperty $key -Name AllowDevelopmentWithoutDevLicense -Value 1 -Type DWord

        $sudo = Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Sudo' -ErrorAction SilentlyContinue
        if (!($sudo.Enabled -gt 0)) {
            sudo.exe config --enable normal
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
        }
    }
    $process = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList "-NoProfile -Command & { $setup }"
    if ($process.ExitCode -ne 0) { throw 'Failed to enable OpenSSH, Developer Mode, or sudo. Sudo needs Windows 11 24H2 or later.' }
}

if ($env:PROCESSOR_ARCHITECTURE -ne 'AMD64') { throw 'Run this in x64 PowerShell on Windows 11 x64.' }
if (!$Link) {
    Install-Applications
    Install-MsysPackages
    Enable-WindowsFeatures
}

$pwsh = "pwsh"
& $pwsh -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\desktop\configure.ps1" -MsysRoot $msys
if ($LASTEXITCODE -ne 0) { throw 'Desktop configuration failed.' }
Write-Host 'Windows setup complete.'
