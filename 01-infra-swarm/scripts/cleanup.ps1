# End-of-project cleanup script (removes all VMs and C:\BDIA-VMs)
param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$InfraDir = Split-Path -Parent $PSScriptRoot
$IsoDir = "C:\BDIA-VMs"

if (-not $Force) {
    $confirm = Read-Host "This will DESTROY all 4 VMs and delete $IsoDir. Type YES to confirm"
    if ($confirm -ne "YES") {
        Write-Host "Aborted." -ForegroundColor Yellow
        exit 0
    }
}

Push-Location $InfraDir
try {
    if (Get-Command vagrant -ErrorAction SilentlyContinue) {
        Write-Host "Destroying Vagrant VMs..." -ForegroundColor Cyan
        vagrant destroy -f
    }
} finally {
    Pop-Location
}

if (Test-Path $IsoDir) {
    Write-Host "Removing isolated VM folder $IsoDir..." -ForegroundColor Cyan
    Remove-Item -Recurse -Force $IsoDir
}

Write-Host "Cleanup complete! Zero VM leftovers remain." -ForegroundColor Green
