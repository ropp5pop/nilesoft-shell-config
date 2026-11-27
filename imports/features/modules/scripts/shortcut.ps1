# New-Shortcut-Wizard.ps1
param([string]$Directory)

Add-Type -AssemblyName Microsoft.VisualBasic

$target = [Microsoft.VisualBasic.Interaction]::InputBox("Target path or URL:", "New Shortcut", "")
if ([string]::IsNullOrWhiteSpace($target)) { exit }

$default = [System.IO.Path]::GetFileNameWithoutExtension($target)
$name = [Microsoft.VisualBasic.Interaction]::InputBox("Shortcut name:", "New Shortcut", $default)
if ([string]::IsNullOrWhiteSpace($name)) { $name = $default }

$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut((Join-Path $Directory "$name.lnk"))

# Check if target is a complex command (e.g. contains cmd.exe /c or arguments)
if ($target -match 'cmd\.exe' -or $target -match 'powershell\.exe' -or $target -match ' /') {
    # Split the executable binary from its arguments for WScript.Shell
    if ($target -match '^(".*?"|\S+)\s+(.*)$') {
        $shortcut.TargetPath = $Matches[1].Trim('"')
        $shortcut.Arguments = $Matches[2]
    } else {
        $shortcut.TargetPath = $target
    }
} else {
    $shortcut.TargetPath = $target
}

$shortcut.Save()