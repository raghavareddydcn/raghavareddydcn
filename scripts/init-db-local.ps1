#!/usr/bin/env powershell
# Initialize database using local PostgreSQL
# Run from project root: .\scripts\init-db-local.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Local PostgreSQL - Initialize Database" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)

# Check if psql is available
try {
    psql --version | Out-Null
    Write-Host "✓ PostgreSQL is installed" -ForegroundColor Green
} catch {
    Write-Host "✗ PostgreSQL not found in PATH!" -ForegroundColor Red
    Write-Host "Please install PostgreSQL or add it to your PATH" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Initializing database with schema..." -ForegroundColor Yellow
Write-Host ""

psql -U postgres -f "$projectRoot\database\init.sql"

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=================================" -ForegroundColor Green
    Write-Host "✓ Database initialized successfully!" -ForegroundColor Green
    Write-Host "=================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Connection Details:" -ForegroundColor Cyan
    Write-Host "Host:     localhost" -ForegroundColor White
    Write-Host "Port:     5432" -ForegroundColor White
    Write-Host "Database: money_broker_db" -ForegroundColor White
    Write-Host "User:     broker_user" -ForegroundColor White
    Write-Host "Password: broker_secure_pass" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "✗ Database initialization failed!" -ForegroundColor Red
}
