#!/usr/bin/env pwsh
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Write-Host 'Codex Demo Walkthrough'
Write-Host '1) Skills available under ./skills:'
Get-ChildItem "$PSScriptRoot/../skills" -Directory | ForEach-Object { Write-Host " - $($_.Name)" }
Write-Host '2) Agents metadata files:'
Get-ChildItem "$PSScriptRoot/../skills" -Recurse -Filter openai.yaml | ForEach-Object { Write-Host " - $($_.FullName)" }
Write-Host '3) Recommended commands:'
Write-Host ' - just bootstrap'
Write-Host ' - just lint'
Write-Host ' - just test'
Write-Host ' - just demo-codex'

