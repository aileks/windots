#Requires -Version 7.4
param([Parameter(Mandatory)][string]$MsysRoot)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$config = "$PSScriptRoot\config"
$bin = "$MsysRoot\ucrt64\bin"
$backupSuffix = '.windots-' + (Get-Date -Format 'yyyyMMdd-HHmmss-fff') + '.bak'

function Backup-File($Path) {
    if (Test-Path -LiteralPath $Path) {
        Copy-Item -LiteralPath $Path -Destination "$Path$backupSuffix"
        Write-Host "Saved $Path$backupSuffix"
    }
}

function Write-Configuration($Path, [string]$Content) {
    if (Test-Path -LiteralPath $Path) {
        if ([IO.File]::ReadAllText($Path) -ceq $Content) { return }
        Backup-File $Path
    }
    [IO.Directory]::CreateDirectory((Split-Path $Path)) | Out-Null
    [IO.File]::WriteAllText($Path, $Content)
}

function Install-Configuration($Source, $Path) {
    Write-Configuration $Path ([IO.File]::ReadAllText("$config\$Source"))
}

function Add-StartupLine($Path, $Line) {
    $content = ''
    if (Test-Path -LiteralPath $Path) {
        $content = [IO.File]::ReadAllText($Path)
        if (($content -split '\r?\n') -ccontains $Line) { return }
    }
    Write-Configuration $Path ($content.TrimEnd("`r", "`n") + "`n$Line`n")
}

function Set-Git {
    $git = "$env:ProgramFiles\Git\cmd\git.exe"
    Install-Configuration 'git\.gitconfig' "$HOME\.config\windots\gitconfig"
    Install-Configuration 'git\.gitignore_global' "$HOME\.gitignore_global"

    $include = '~/.config/windots/gitconfig'
    $current = & $git config --global --get --default missing --fixed-value include.path $include
    if ($current -eq $include) { return }

    $gitConfig = "$HOME\.gitconfig"
    if ($env:GIT_CONFIG_GLOBAL) { $gitConfig = $env:GIT_CONFIG_GLOBAL }
    elseif (!(Test-Path $gitConfig) -and (Test-Path "$HOME\.config\git\config")) {
        $gitConfig = "$HOME\.config\git\config"
    }
    Backup-File $gitConfig
    & $git config --global --add include.path $include
}

function Set-KeePassXC {
    $path = "$env:APPDATA\KeePassXC\keepassxc.ini"
    $settings = [string[]]@('Enabled=true', 'UseOpenSSH=true', 'UsePageant=false')
    $lines = [Collections.Generic.List[string]]::new()
    if (Test-Path -LiteralPath $path) { $lines.AddRange([IO.File]::ReadAllLines($path)) }
    if (!$lines.Contains('[SSHAgent]')) { $lines.Add('[SSHAgent]') }
    $start = $lines.IndexOf('[SSHAgent]') + 1
    $current = [Collections.Generic.List[string]]::new()
    for ($i = $start; $i -lt $lines.Count -and $lines[$i] -notmatch '^\['; ) {
        if ($lines[$i] -match '^(Enabled|UseOpenSSH|UsePageant)=') {
            $current.Add($lines[$i])
            $lines.RemoveAt($i)
        }
        else { $i++ }
    }
    if ($current.Count -eq $settings.Count -and !(Compare-Object $current $settings)) { return }

    if (Get-Process KeePassXC -ErrorAction SilentlyContinue) { throw 'Quit KeePassXC before configuring SSH.' }
    $lines.InsertRange($start, $settings)
    Write-Configuration $path (($lines -join "`r`n") + "`r`n")
}

function Install-Iosevka {
    $directory = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
    $key = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    [IO.Directory]::CreateDirectory($directory) | Out-Null
    if (!(Test-Path $key)) { New-Item $key | Out-Null }
    foreach ($style in 'Regular', 'Bold', 'Italic', 'BoldItalic') {
        $file = "IosevkaNerdFont-$style.ttf"
        $source = "$MsysRoot\ucrt64\share\fonts\TTF\$file"
        $target = "$directory\$file"
        if (!(Test-Path $target) -or (Get-FileHash $target).Hash -ne (Get-FileHash $source).Hash) {
            Backup-File $target
            Copy-Item $source $target
        }
        New-ItemProperty $key -Name "Iosevka NF $style (TrueType)" -Value $target -PropertyType String -Force | Out-Null
    }
}

function Set-Terminal {
    $directory = "$env:LOCALAPPDATA\Microsoft\Windows Terminal"
    $fragment = Get-Content "$config\windows-terminal\dustveil.json" -Raw | ConvertFrom-Json -AsHashtable
    $guid = '{17da3cac-b318-431e-8a3e-7fcdefe6d114}'
    $msysHome = & "$MsysRoot\usr\bin\cygpath.exe" -u $HOME
    $fragment.profiles = @([ordered]@{
        guid = $guid
        name = 'MSYS2 UCRT64'
        commandline = 'cmd.exe /d /c set "HOME=' + $msysHome + '"&& ' + $MsysRoot + '\msys2_shell.cmd -defterm -here -no-start -ucrt64 -full-path'
        startingDirectory = '%USERPROFILE%'
        icon = "$MsysRoot\ucrt64.ico"
        colorScheme = 'Dustveil'
        font = @{ face = 'Iosevka NF' }
    })
    Write-Configuration "$directory\Fragments\Dustveil\dustveil.json" ($fragment | ConvertTo-Json -Depth 8)

    $path = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"
    $settings = @{}
    if (Test-Path $path) { $settings = Get-Content -LiteralPath $path -Raw | ConvertFrom-Json -AsHashtable }
    if ($settings.defaultProfile -ne $guid) {
        $settings.defaultProfile = $guid
        Write-Configuration $path ($settings | ConvertTo-Json -Depth 100)
    }
}

function Set-Shells {
    $shell = "$HOME\.config\bash"
    Install-Configuration 'bash\completions.bash' "$shell\completions.bash"
    Write-Configuration "$shell\windots.bash" ([IO.File]::ReadAllText("$PSScriptRoot\shell\.bashrc"))
    Add-StartupLine "$HOME\.bashrc" '[[ $MSYSTEM == UCRT64 ]] && source ~/.config/bash/windots.bash'
    $login = "$HOME\.bash_profile"
    if (!(Test-Path $login)) {
        Write-Configuration $login ([IO.File]::ReadAllText("$PSScriptRoot\shell\.bash_profile"))
    } elseif ((Get-Content -LiteralPath $login -Raw) -notmatch '\.bashrc') {
        Add-StartupLine $login '[[ $MSYSTEM == UCRT64 ]] && source ~/.bashrc'
    }

    $batConfig = & "$bin\bat.exe" --config-dir
    Install-Configuration 'bat\dustveil.tmTheme' "$batConfig\themes\dustveil.tmTheme"
    & "$bin\bat.exe" cache --build

    $profilePath = $PROFILE.CurrentUserAllHosts
    Install-Configuration 'powershell\dustveil.ps1' "$(Split-Path $profilePath)\dustveil.ps1"
    Add-StartupLine $profilePath '. "$PSScriptRoot\dustveil.ps1"'
}

function Set-Emacs {
    $emacs = "$bin\emacs.exe"
    $directory = & $emacs -Q --batch --eval '(princ (expand-file-name user-emacs-directory))'
    Install-Configuration 'emacs\dustveil-theme.el' (Join-Path $directory 'themes\dustveil-theme.el')
    $shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut("$([Environment]::GetFolderPath('Programs'))\Emacs (UCRT64).lnk")
    $shortcut.TargetPath = "$bin\runemacs.exe"
    $shortcut.WorkingDirectory = $HOME
    $shortcut.Save()

    $work = New-Item -ItemType Directory -Path "$env:TEMP\windots-$([guid]::NewGuid())"
    try {
        Set-Content "$work\check.el" @(';;; -*- lexical-binding: t; -*-', '(defun windots-check () 42)')
        Push-Location $work
        try {
            & $emacs -Q --batch --eval '(unless (native-comp-available-p) (kill-emacs 1))' `
                --eval '(native-compile "check.el" "check.eln")'
            if (!(Test-Path 'check.eln')) { throw 'Emacs native compilation failed.' }
        } finally { Pop-Location }
    } finally { Remove-Item -LiteralPath $work.FullName -Recurse -Force }
}

Set-Git
Set-KeePassXC
Install-Iosevka
Set-Terminal
Set-Shells
Set-Emacs
