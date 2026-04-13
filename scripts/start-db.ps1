#!/usr/bin/env powershell
# Start PostgreSQL using Docker
# Run from project root: .\scripts\start-db.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "PostgreSQL Database - Starting" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

# Check if Docker is installed
try {
    docker --version | Out-Null
    Write-Host "✓ Docker is installed" -ForegroundColor Green
} catch {
    Write-Host "✗ Docker is not installed!" -ForegroundColor Red
    Write-Host "Please install Docker from https://www.docker.com" -ForegroundColor Yellow
    exit 1
}

# Check if container exists
$containerExists = docker ps -a --filter "name=money-broker-db" --format "{{.Names}}" 2>$null

if ($containerExists -eq "money-broker-db") {
    Write-Host "Container exists, starting..."
    docker start money-broker-db
} else {
    Write-Host "Creating PostgreSQL container..."
    docker run -d `
        --name money-broker-db `
        -e POSTGRES_PASSWORD=postgres `
        -e POSTGRES_USER=postgres `
        -p 5432:5432 `
        postgres:15
    
    Write-Host "Waiting for database to be ready..."
    Start-Sleep -Seconds 5
    
    # Initialize database
    $projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)
    Write-Host "Initializing database schema..."
    docker exec -i money-broker-db psql -U postgres < "$projectRoot\database\init.sql"
}

Write-Host ""
Write-Host "=================================" -ForegroundColor Green
Write-Host "Database is Running!" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""
Write-Host "Connection Details:" -ForegroundColor Cyan
Write-Host "Host:     localhost" -ForegroundColor White
Write-Host "Port:     5432" -ForegroundColor White
Write-Host "Database: money_broker_db" -ForegroundColor White
Write-Host "User:     broker_user" -ForegroundColor White
Write-Host "Password: broker_secure_pass" -ForegroundColor White
Write-Host ""
Write-Host "To stop: docker stop money-broker-db" -ForegroundColor Yellow
Write-Host ""
