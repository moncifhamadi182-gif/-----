#!/usr/bin/env pwsh
# setup-electron.ps1

param(
    [switch]$Install,
    [switch]$Dev,
    [switch]$Build,
    [switch]$Dist
)

$NodePath = "C:\Program Files\nodejs"
$npmCmd = Join-Path $NodePath "npm.cmd"
$nodeCmd = Join-Path $NodePath "node.exe"

function Test-Dependencies {
    if (-not (Test-Path $npmCmd)) {
        Write-Host "[ERROR] npm not found at $npmCmd" -ForegroundColor Red
        Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "[OK] Node.js found" -ForegroundColor Green
}

function Install-Dependencies {
    Write-Host "`nInstalling dependencies..." -ForegroundColor Cyan
    & $npmCmd install
}

function Run-Dev {
    Write-Host "`nStarting development environment..." -ForegroundColor Cyan
    & $npmCmd run electron-dev
}

function Build-App {
    Write-Host "`nBuilding application..." -ForegroundColor Cyan
    & $npmCmd run build-electron
}

function Build-Dist {
    Write-Host "`nCreating installer..." -ForegroundColor Cyan
    & $npmCmd run dist
}

# Main
Test-Dependencies

if ($Install) {
    Install-Dependencies
}
elseif ($Dev) {
    Install-Dependencies
    Run-Dev
}
elseif ($Build) {
    Install-Dependencies
    Build-App
}
elseif ($Dist) {
    Install-Dependencies
    Build-Dist
}
else {
    # Default: show menu
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "  Ramadan Daily Guide - Electron Setup" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    
    $nodeVersion = & $nodeCmd --version
    $npmVersion = & $npmCmd --version
    
    Write-Host "`nNode.js: $nodeVersion" -ForegroundColor Green
    Write-Host "npm: $npmVersion" -ForegroundColor Green
    
    Write-Host "`nUsage:"
    Write-Host "  .\setup-electron.ps1 -Install    # Install dependencies only"
    Write-Host "  .\setup-electron.ps1 -Dev        # Run in development mode"
    Write-Host "  .\setup-electron.ps1 -Build      # Build for production"
    Write-Host "  .\setup-electron.ps1 -Dist       # Create installer"
}
