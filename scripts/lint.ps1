#!/usr/bin/env pwsh
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Push-Location "$PSScriptRoot/../app"
flutter analyze
Pop-Location
Write-Host 'Lint complete.'

