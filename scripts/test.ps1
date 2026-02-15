#!/usr/bin/env pwsh
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Push-Location "$PSScriptRoot/../app"
flutter test
Pop-Location
Write-Host 'Tests complete.'

