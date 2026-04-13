@echo off
REM =============================================
REM  Money Broker Platform - Start All Services
REM  Database (PostgreSQL) + Backend + Frontend
REM =============================================

echo.
echo =============================================
echo  Money Broker Platform - Starting All Services
echo =============================================
echo.

SET ROOT=%~dp0

REM ---- Option 1: Docker Compose (recommended) ----
REM Uncomment the lines below to use Docker Compose for everything:
REM echo Starting all services via Docker Compose...
REM docker-compose -f "%ROOT%docker-compose.yml" up --build
REM goto :end

REM ---- Option 2: Run services individually (local dev) ----

REM Step 1: Start Database (PostgreSQL via Docker)
echo [1/3] Starting PostgreSQL Database...
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%ROOT%scripts\start-db.ps1"
echo.

REM Step 2: Start Backend in a new window
echo [2/3] Starting Spring Boot Backend (port 8080)...
start "Money Broker - Backend" powershell.exe -NoProfile -ExecutionPolicy Bypass -NoExit -Command "cd '%ROOT%backend-service'; Write-Host 'Backend starting on http://localhost:8080' -ForegroundColor Green; mvn spring-boot:run"

REM Wait for backend to initialize
echo Waiting 15 seconds for backend to start...
timeout /t 15 /nobreak >nul

REM Step 3: Start Frontend in a new window
echo [3/3] Starting React Frontend (port 3000)...
start "Money Broker - Frontend" powershell.exe -NoProfile -ExecutionPolicy Bypass -NoExit -Command "cd '%ROOT%frontend-service'; Write-Host 'Frontend starting on http://localhost:3000' -ForegroundColor Green; npm run dev"

echo.
echo =============================================
echo  All Services Started!
echo =============================================
echo.
echo   Database:  localhost:5432
echo   Backend:   http://localhost:8080
echo   Frontend:  http://localhost:3000
echo   API Docs:  http://localhost:8080/api
echo.
echo   Test Login:
echo     Email:    test@example.com
echo     Password: password
echo.
echo Close each terminal window to stop that service.
echo To stop DB: docker stop money-broker-db
echo.

:end
pause
