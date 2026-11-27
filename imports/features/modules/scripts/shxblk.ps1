<#
.SYNOPSIS
  Blocks or unblocks a shell extension via
  HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked,
  then restarts Explorer so the change takes effect.
.EXAMPLE
  shxblk.ps1 -Guid '{5250E46F-BB09-D602-5891-F476DC89B700}' -Name '[OneDrive] Folder Colors'
  shxblk.ps1 -Guid '{5250E46F-BB09-D602-5891-F476DC89B700}' -Unblock
#>
param(
    [Parameter(Mandatory)][string]$Guid,
    [string]$Name = '',
    [switch]$Unblock
)

$key = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Blocked'

if ($Unblock) {
    Remove-ItemProperty -Path $key -Name $Guid -ErrorAction SilentlyContinue
}
else {
    if (-not (Test-Path $key)) { New-Item -Path $key -Force | Out-Null }
    New-ItemProperty -Path $key -Name $Guid -Value $Name -PropertyType String -Force | Out-Null
}

# Blocked list is read at Explorer startup; winlogon relaunches it (non-elevated) automatically
Stop-Process -Name explorer -Force