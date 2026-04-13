#!/usr/bin/env powershell
# Setup all services - Backend, Frontend, and Database
# Run from project root: .\scripts\setup-all.ps1

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Money Broker Platform - Setup" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommandPath)
Set-Location $projectRoot

# Check prerequisites
Write-Host "Checking prerequisites..." -ForegroundColor Yellow

$checks = @{
    "Node.js" = { node --version }
    "npm" = { npm --version }
    "Java" = { java -version 2>&1 | Select-Object -First 1 }
    "Maven" = { mvn --version 2>&1 | Select-Object -First 1 }
}

foreach ($check in $checks.GetEnumerator()) {
    try {
        $result = & $check.Value
        Write-Host "✓ $($check.Key) installed" -ForegroundColor Green
    } catch {
        Write-Host "✗ $($check.Key) NOT found - Please install it first" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Step 1: Installing Backend" -ForegroundColor Yellow
Write-Host "=================================" -ForegroundColor Cyan

Set-Location "$projectRoot\backend-service"
Write-Host "Building Maven project..."
mvn clean install -q
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Backend built successfully" -ForegroundColor Green
} else {
    Write-Host "✗ Backend build failed" -ForegroundColor Red
    Read-Host "Press Enter to continue or Ctrl+C to exit"
}

Write-Host ""
Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Step 2: Installing Frontend" -ForegroundColor Yellow
Write-Host "=================================" -ForegroundColor Cyan

Set-Location "$projectRoot\frontend-service"
Write-Host "Installing npm packages..."
npm install --quiet
if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Frontend dependencies installed" -ForegroundColor Green
} else {
    Write-Host "✗ Frontend installation failed" -ForegroundColor Red
    Read-Host "Press Enter to continue or Ctrl+C to exit"
}

Write-Host ""
Write-Host "=================================" -ForegroundColor Cyan
Write-Host "Step 3: Database Setup" -ForegroundColor Yellow
Write-Host "=================================" -ForegroundColor Cyan

Write-Host ""
Write-Host "PostgreSQL Database Setup Instructions:" -ForegroundColor Cyan
Write-Host "========================================" 
Write-Host ""
Write-Host "IMPORTANT: You need to have PostgreSQL installed and running" -ForegroundColor Yellow
Write-Host ""
Write-Host "Option 1: Using PostgreSQL installed on Windows"
Write-Host "  1. Open Command Prompt or PowerShell"
Write-Host "  2. Run: psql -U postgres -f $projectRoot\database\init.sql"
Write-Host "  3. When prompted, enter postgres password"
Write-Host ""
Write-Host "Option 2: Using Docker (Recommended)"
Write-Host "  1. Install Docker from https://www.docker.com"
Write-Host "  2. Run: docker run -d --name mb-postgres -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgres:15"
Write-Host "  3. Wait 10 seconds, then run: docker exec -i mb-postgres psql -U postgres < $projectRoot\database\init.sql"
Write-Host ""
Write-Host "Option 3: Using docker-compose"
Write-Host "  1. Run: docker-compose -f $projectRoot\docker-compose.yml up -d"
Write-Host ""

Read-Host "Press Enter once database is set up and ready"

Write-Host ""
Write-Host "=================================" -ForegroundColor Cyan
Write-Host "✓ Setup Complete!" -ForegroundColor Green
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Ensure PostgreSQL is running"
Write-Host "2. Run: .\scripts\run-all.ps1"
Write-Host ""
Write-Host "Or run services individually:" -ForegroundColor Cyan
Write-Host "- Backend:  .\scripts\run-backend.ps1"
Write-Host "- Frontend: .\scripts\run-frontend.ps1"
Write-Host "- Database: .\scripts\start-db.ps1"
Write-Host ""
