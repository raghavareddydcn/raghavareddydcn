# Scripts - Usage Guide

All scripts should be run from the project root directory.

## Setup Scripts

### setup-all.ps1
Complete setup including prerequisites check, Maven build, npm install, and database instructions.

```powershell
.\scripts\setup-all.ps1
```

**What it does:**
- ✅ Checks Node.js, npm, Java, Maven installation
- ✅ Builds backend with Maven
- ✅ Installs frontend dependencies
- ✅ Provides database setup instructions

**Time:** ~5-10 minutes

---

## Run Scripts

### run-all.ps1
Start all services (backend and frontend) in new terminal windows.

```powershell
.\scripts\run-all.ps1
```

**Services started:**
- Spring Boot Backend (port 8080)
- React Frontend (port 3000)

**Note:** Database must be running separately

---

### run-backend.ps1
Start only the Spring Boot backend.

```powershell
.\scripts\run-backend.ps1
```

**Requirements:**
- PostgreSQL running on localhost:5432
- Port 8080 available

---

### run-frontend.ps1
Start only the React frontend.

```powershell
.\scripts\run-frontend.ps1
```

**Requirements:**
- Backend running on localhost:8080
- Port 3000 available

---

## Database Scripts

### start-db.ps1
Start PostgreSQL using Docker.

```powershell
.\scripts\start-db.ps1
```

**What it does:**
- Checks if Docker is installed
- Creates or starts PostgreSQL container
- Initializes database schema
- Waits for database to be ready

**Requirements:** Docker installed

---

### init-db-local.ps1
Initialize database using local PostgreSQL installation.

```powershell
.\scripts\init-db-local.ps1
```

**What it does:**
- Checks if psql is available
- Runs database schema from `database/init.sql`
- Creates tables, users, and sample data

**Requirements:** PostgreSQL installed and running

---

## Complete Workflow

### First Time Setup
```powershell
# 1. Setup everything
.\scripts\setup-all.ps1

# 2. Start database (choose one)
.\scripts\start-db.ps1              # Docker
# OR
.\scripts\init-db-local.ps1         # Local PostgreSQL

# 3. Run all services
.\scripts\run-all.ps1
```

### Subsequent Runs
```powershell
# If database stopped, restart it
.\scripts\start-db.ps1

# Run all services
.\scripts\run-all.ps1
```

### Development (Individual Services)
```powershell
# Terminal 1: Database
.\scripts\start-db.ps1

# Terminal 2: Backend
.\scripts\run-backend.ps1

# Terminal 3: Frontend
.\scripts\run-frontend.ps1
```

---

## Docker Compose Alternative

Instead of individual scripts, use Docker Compose:

```powershell
# Start all services (db, backend, frontend)
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all
docker-compose down
```

---

## Stopping Services

### Stop Individual Service
- Close the terminal window for that service

### Stop All Services
```powershell
docker-compose down
```

Or manually stop in terminal windows and use:
```powershell
# Stop database
docker stop money-broker-db
```

---

## Troubleshooting

### Script Execution Error: "cannot be loaded"
```powershell
# Run this once to allow script execution:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Port Already in Use
```powershell
# Find what's using port
netstat -ano | findstr :3000

# Kill process (replace PID)
taskkill /PID <PID> /F
```

### Database Connection Failed
```powershell
# Check if database is running
docker ps

# Restart database
.\scripts\start-db.ps1

# OR using local PostgreSQL
.\scripts\init-db-local.ps1
```

---

## Performance Tips

- Run database script first
- Wait 5-10 seconds for database to be ready
- Then start backend
- Frontend usually starts last
- Close unused applications to free ports/RAM

---

For detailed setup instructions, see [QUICKSTART.md](../QUICKSTART.md)
