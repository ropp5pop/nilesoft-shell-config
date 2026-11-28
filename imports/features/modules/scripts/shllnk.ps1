param(
    [string]$Action,
    [string]$Path
)

$TaskName   = "\ropp\SkipUAC-Script\NSS\ps1-ShellLink"
$SourceFile = "$env:PUBLIC\nss_link_source.txt"
$DestFile   = "$env:PUBLIC\nss_link_dest.txt"
$ActionFile = "$env:PUBLIC\nss_link_action.txt"

$IsAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

# --- ENTRYPOINT: Launched directly from Nilesoft Shell (Non-Admin) ---
if ($Action -and $Path -and -not $IsAdmin) {
    $Path.Trim('"').Trim() | Out-File -FilePath $DestFile -Encoding UTF8 -NoNewline
    $Action.Trim()         | Out-File -FilePath $ActionFile -Encoding UTF8 -NoNewline

    # Check if the SkipUAC scheduled task exists
    schtasks.exe /query /tn $TaskName > $null 2>&1
    if ($LASTEXITCODE -eq 0) {
        schtasks.exe /run /tn $TaskName | Out-Null
    } else {
        # Fallback: Self-elevate via UAC using the current PowerShell host
        $PwshHost = (Get-Process -Id $PID).Path
        Start-Process -FilePath $PwshHost -ArgumentList "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$PSCommandPath`"" -Verb RunAs
    }
    exit
}

# --- WORKER: Running Elevated (via Scheduled Task or UAC fallback) ---
Add-Type -AssemblyName System.Windows.Forms

if (-not (Test-Path $SourceFile)) {
    [System.Windows.Forms.MessageBox]::Show("No source picked yet! Right-click a file or folder and select 'Pick Link Source' first.", "Nilesoft Linker", "OK", "Warning")
    exit
}

$Target   = (Get-Content -Path $SourceFile -Raw).Trim().Trim('"')
$DestPath = if ($Path) { $Path.Trim('"').Trim() } else { (Get-Content -Path $DestFile -Raw).Trim().Trim('"') }
$LinkType = if ($Action) { $Action.Trim() } else { (Get-Content -Path $ActionFile -Raw).Trim() }

$DestPath = $DestPath.TrimEnd('\')
if ($DestPath -match '^[a-zA-Z]:$') { $DestPath += '\' }

if (-not (Test-Path $Target)) {
    [System.Windows.Forms.MessageBox]::Show("The picked source no longer exists:`n$Target", "Nilesoft Linker", "OK", "Error")
    exit
}

$ItemName = Split-Path $Target -Leaf
$LinkPath = Join-Path $DestPath $ItemName

if (Test-Path $LinkPath) {
    [System.Windows.Forms.MessageBox]::Show("A file or folder named '$ItemName' already exists in:`n$DestPath", "Nilesoft Linker", "OK", "Error")
    exit
}

$IsDir = (Get-Item $Target).PSIsContainer

switch ($LinkType) {
    "SymbolicLink" {
        $flag = if ($IsDir) { "/D" } else { "" }
        $out = cmd /c mklink $flag "`"$LinkPath`"" "`"$Target`"" 2>&1
    }
    "Junction" {
        if (-not $IsDir) {
            [System.Windows.Forms.MessageBox]::Show("Junctions only work on folders.", "Nilesoft Linker", "OK", "Error")
            exit
        }
        $out = cmd /c mklink /J "`"$LinkPath`"" "`"$Target`"" 2>&1
    }
    "HardLink" {
        if ($IsDir) {
            [System.Windows.Forms.MessageBox]::Show("Hard links only work on files.", "Nilesoft Linker", "OK", "Error")
            exit
        }
        $out = cmd /c mklink /H "`"$LinkPath`"" "`"$Target`"" 2>&1
    }
}

if ($LASTEXITCODE -ne 0) {
    [System.Windows.Forms.MessageBox]::Show("Failed to create link:`n$out", "Nilesoft Linker", "OK", "Error")
}
