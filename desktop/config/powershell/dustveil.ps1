# Dustveil colors for PowerShell 7.2+. Dot-source this file from $PROFILE.

if (-not (Get-Variable -Name PSStyle -ErrorAction SilentlyContinue)) {
    return
}

$Foreground = $PSStyle.Foreground
$Background = $PSStyle.Background

if (Get-Module -Name PSReadLine) {
    Set-PSReadLineOption -Colors @{
        Default                = $Foreground.FromRgb(226, 226, 226)
        Command                = $Foreground.FromRgb(226, 226, 226)
        Variable               = $Foreground.FromRgb(226, 226, 226)
        Member                 = $Foreground.FromRgb(226, 226, 226)
        Parameter              = $Foreground.FromRgb(226, 226, 226)
        Keyword                = $Foreground.FromRgb(214, 201, 154)
        String                 = $Foreground.FromRgb(188, 199, 167)
        Comment                = $PSStyle.Italic + $Foreground.FromRgb(142, 142, 142)
        Number                 = $Foreground.FromRgb(172, 172, 172)
        Operator               = $Foreground.FromRgb(172, 172, 172)
        Type                   = $Foreground.FromRgb(172, 172, 172)
        Error                  = $Foreground.FromRgb(194, 149, 147)
        Emphasis               = $Foreground.FromRgb(214, 201, 154)
        Selection              = $Background.FromRgb(82, 82, 82) + $Foreground.FromRgb(244, 244, 244)
        ListPredictionSelected = $Background.FromRgb(82, 82, 82) + $Foreground.FromRgb(244, 244, 244)
        InlinePrediction       = $Foreground.FromRgb(129, 129, 129)
        ContinuationPrompt     = $Foreground.FromRgb(129, 129, 129)
    }
}

$PSStyle.FileInfo.Directory = $Foreground.FromRgb(226, 226, 226)
$PSStyle.FileInfo.SymbolicLink = $Foreground.FromRgb(142, 142, 142)
$PSStyle.FileInfo.Executable = $Foreground.FromRgb(214, 201, 154)
$PSStyle.FileInfo.Extension.Clear()

$PSStyle.Formatting.TableHeader = $Foreground.FromRgb(129, 129, 129)
$PSStyle.Formatting.CustomTableHeaderLabel = $Foreground.FromRgb(129, 129, 129)
$PSStyle.Formatting.FormatAccent = $Foreground.FromRgb(129, 129, 129)
$PSStyle.Formatting.Error = $Foreground.FromRgb(194, 149, 147)
$PSStyle.Formatting.ErrorAccent = $Foreground.FromRgb(194, 149, 147)
$PSStyle.Formatting.Warning = $Foreground.FromRgb(205, 169, 139)
$PSStyle.Formatting.Verbose = $Foreground.FromRgb(142, 142, 142)
$PSStyle.Formatting.Debug = $Foreground.FromRgb(142, 142, 142)
$PSStyle.Progress.Style = $Foreground.FromRgb(214, 201, 154)

Remove-Variable -Name @('Foreground', 'Background')
