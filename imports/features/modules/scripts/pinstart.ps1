param(
    [Parameter(Mandatory = $true)]
    [string]$Path
)

# Use the same shell verb exposed by ExplorerPatcher/Explorer's Windows 10
# context menu. This keeps the Start-menu pin store managed by Windows.
$shell = New-Object -ComObject Shell.Application
$fullPath = [System.IO.Path]::GetFullPath($Path)
$parentPath = [System.IO.Path]::GetDirectoryName($fullPath)
$itemName = [System.IO.Path]::GetFileName($fullPath)

if ([string]::IsNullOrWhiteSpace($parentPath) -or [string]::IsNullOrWhiteSpace($itemName)) {
    exit 2
}

$folder = $shell.Namespace($parentPath)
$item = $folder.ParseName($itemName)
if ($null -eq $item) {
    exit 3
}

$verb = $item.Verbs() |
    Where-Object { ($_.Name -replace '&', '') -match '^Pin to Start( menu)?$' } |
    Select-Object -First 1

if ($null -eq $verb) {
    exit 4
}

$verb.DoIt()
