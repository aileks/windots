#Requires -Version 5.1
param([switch]$Link)

$ErrorActionPreference = 'Stop'
$msys = 'C:\msys64'

function Install-Applications {
    foreach ($id in Get-Content "$PSScriptRoot\system\packages.txt") {
        winget.exe install --id $id --exact --source winget --no-upgrade --silent --accept-package-agreements --accept-source-agreements
        # WinGet reports an already installed package as 0x8A150061.
        if ($LASTEXITCODE -notin 0, -1978335135) {
            throw "WinGet failed for $id (exit $LASTEXITCODE)."
        }
    }
}

function Install-MsysPackages {
    $bash = "$msys\usr\bin\bash.exe"
    # A runtime update can end the first shell before other packages are updated.
    foreach ($pass in 1, 2) {
        & $bash -lc 'pacman -Syu --noconfirm'
        if ($LASTEXITCODE -ne 0) { throw "MSYS2 update failed. Close MSYS2 shells and rerun install.ps1." }
    }

    $packages = Get-Content "$PSScriptRoot\system\msys2.txt"
    & $bash -lc 'pacman -S --needed --noconfirm -- $@' install @packages
    if ($LASTEXITCODE -ne 0) { throw 'MSYS2 package installation failed.' }
}

function Enable-OpenSshAgent {
    $agent = Get-Service ssh-agent -ErrorAction SilentlyContinue
    if ($agent.Status -eq 'Running' -and $agent.StartType -eq 'Automatic' -and
        (Test-Path "$env:SystemRoot\System32\OpenSSH\ssh.exe")) { return }

    $setup = {
        $ErrorActionPreference = 'Stop'
        if (!(Test-Path (Join-Path $env:SystemRoot 'System32\OpenSSH\ssh.exe'))) {
            Add-WindowsCapability -Online -Name OpenSSH.Client~~~~0.0.1.0
        }
        Set-Service ssh-agent -StartupType Automatic
        Start-Service ssh-agent
    }
    $process = Start-Process powershell.exe -Verb RunAs -Wait -PassThru -ArgumentList "-NoProfile -Command & { $setup }"
    if ($process.ExitCode -ne 0) { throw 'Failed to enable the Windows OpenSSH client and agent.' }
}

function Install-Ubuntu {
    $distros = Get-ChildItem 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Lxss' -ErrorAction SilentlyContinue
    $ubuntu = $distros | Where-Object { $_.GetValue('DistributionName') -eq 'Ubuntu' }
    if ($ubuntu) {
        if ($ubuntu.GetValue('Version') -ne 2) {
            throw 'Ubuntu already exists on WSL 1. Convert it with wsl --set-version Ubuntu 2 before running wsl.sh.'
        }
        return
    }

    $process = Start-Process wsl.exe -Verb RunAs -Wait -PassThru -ArgumentList '--install -d Ubuntu --no-launch'
    if ($process.ExitCode -notin 0, 3010) {
        throw "Ubuntu installation failed (exit $($process.ExitCode)). Run wsl --install -d Ubuntu from an elevated terminal."
    }
    Write-Host 'Restart Windows if prompted, then open Ubuntu and create your Linux account.'
}

if ($env:PROCESSOR_ARCHITECTURE -ne 'AMD64') { throw 'Run this in x64 PowerShell on Windows 11 x64.' }
if (!$Link) {
    Install-Applications
    Install-MsysPackages
    Enable-OpenSshAgent
}

$pwsh = "$env:ProgramFiles\PowerShell\7\pwsh.exe"
& $pwsh -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\desktop\configure.ps1" -MsysRoot $msys
if ($LASTEXITCODE -ne 0) { throw 'Desktop configuration failed.' }
Write-Host 'Windows setup complete.'

if (!$Link) {
    Install-Ubuntu
    Write-Host 'Run bash wsl.sh from this directory inside Ubuntu to finish SSH setup.'
}
