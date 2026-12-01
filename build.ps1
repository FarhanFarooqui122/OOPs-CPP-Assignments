# Compile every assignment into build\ with g++.
#
# Usage:
#   .\build.ps1
#   .\build.ps1 -Compiler clang++ -Standard c++20
param(
    [string]$Compiler = "g++",
    [string]$Standard = "c++17"
)

$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

$buildDir = Join-Path $PSScriptRoot "build"
New-Item -ItemType Directory -Force -Path $buildDir | Out-Null

$sources = Get-ChildItem -Path $PSScriptRoot -Filter *.cpp -File | Sort-Object Name
if (-not $sources) {
    Write-Error "No .cpp files found in $PSScriptRoot"
    exit 1
}

$failed = @()
foreach ($source in $sources) {
    $exe = Join-Path $buildDir ($source.BaseName + ".exe")
    Write-Host "Compiling $($source.Name)..."
    & $Compiler "-std=$Standard" -Wall -Wextra $source.FullName -o $exe
    if ($LASTEXITCODE -ne 0) {
        $failed += $source.Name
    }
}

if ($failed.Count -gt 0) {
    Write-Host ""
    Write-Host "Failed: $($failed -join ', ')" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Built $($sources.Count) programs in $buildDir" -ForegroundColor Green
