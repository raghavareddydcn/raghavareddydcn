#!/usr/bin/env powershell
# Run all services - Backend, Frontend
# Run from project root: .\scripts\run-all.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Money Broker Platform - Running All Services" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)

Write-Host "Services will start in separate terminals:" -ForegroundColor Yellow
Write-Host "1. PostgreSQL Database (if using Docker)" -ForegroundColor White
Write-Host "2. Spring Boot Backend (port 8080)" -ForegroundColor White
Write-Host "3. React Frontend (port 3000)" -ForegroundColor White
Write-Host ""
Write-Host "Make sure PostgreSQL is running before starting!" -ForegroundColor Yellow
Write-Host ""

# Start Backend
Write-Host "Starting Backend..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$projectRoot\backend-service'; Write-Host 'Backend is starting...' -ForegroundColor Green; mvn spring-boot:run"

# Wait 5 seconds for backend to start
Start-Sleep -Seconds 5

# Start Frontend
Write-Host "Starting Frontend..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$projectRoot\frontend-service'; Write-Host 'Frontend is starting...' -ForegroundColor Green; npm run dev"

Write-Host ""
Write-Host "=================================" -ForegroundColor Green
Write-Host "Services Starting!" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Green
Write-Host ""
Write-Host "Backend:   http://localhost:8080" -ForegroundColor Cyan
Write-Host "Frontend:  http://localhost:3000" -ForegroundColor Cyan
Write-Host "API Docs:  http://localhost:8080/api" -ForegroundColor Cyan
Write-Host ""
Write-Host "Test Login:" -ForegroundColor Yellow
Write-Host "Email:    test@example.com" -ForegroundColor White
Write-Host "Password: password" -ForegroundColor White
Write-Host ""
Write-Host "Close any terminal window to stop that service" -ForegroundColor Yellow
Write-Host ""
