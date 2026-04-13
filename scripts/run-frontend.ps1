#!/usr/bin/env powershell
# Run Frontend only
# Run from project root: .\scripts\run-frontend.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Money Broker Frontend - Starting" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)
Set-Location "$projectRoot\frontend-service"

Write-Host "Starting React Frontend..."
Write-Host "Port: 3000"
Write-Host "API: http://localhost:8080/api"
Write-Host ""

npm run dev

