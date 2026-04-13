#!/usr/bin/env powershell
# Run Backend only
# Run from project root: .\scripts\run-backend.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Money Broker Backend - Starting" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)
Set-Location "$projectRoot\backend-service"

Write-Host "Starting Spring Boot Backend..."
Write-Host "Port: 8080"
Write-Host "Database: localhost:5432"
Write-Host ""

mvn spring-boot:run

