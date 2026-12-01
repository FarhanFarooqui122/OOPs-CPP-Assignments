# Compile and run one assignment.
#
# Usage:
#   .\run.ps1 Ass06
#   .\run.ps1 assignment4
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Name,
    [string]$Compiler = "g++",
    [string]$Standard = "c++17"
)

$ErrorActionPreference = "Stop"
Set-Location -Path $PSScriptRoot

$source = Join-Path $PSScriptRoot ($Name + ".cpp")
if (-not (Test-Path $source)) {
    $candidates = @(Get-ChildItem -Path $PSScriptRoot -Filter "$Name*.cpp" -File)
    if ($candidates.Count -eq 1) {
        $source = $candidates[0].FullName
    } else {
        $available = (Get-ChildItem -Path $PSScriptRoot -Filter *.cpp -File |
            ForEach-Object { $_.BaseName }) -join ", "
        Write-Host "No unique source found for '$Name'." -ForegroundColor Red
        Write-Host "Available: $available"
        exit 1
    }
}

$buildDir = Join-Path $PSScriptRoot "build"
New-Item -ItemType Directory -Force -Path $buildDir | Out-Null

$baseName = [IO.Path]::GetFileNameWithoutExtension($source)
$exe = Join-Path $buildDir ($baseName + ".exe")

Write-Host "Compiling $baseName..."
& $Compiler "-std=$Standard" -Wall -Wextra $source -o $exe
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Running $baseName..."
Write-Host ""
& $exe
exit $LASTEXITCODE
