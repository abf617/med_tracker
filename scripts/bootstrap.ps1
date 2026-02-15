#!/usr/bin/env pwsh
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Push-Location "$PSScriptRoot/../app"
flutter pub get
flutter doctor -v
Pop-Location
Write-Host 'Bootstrap complete.'

