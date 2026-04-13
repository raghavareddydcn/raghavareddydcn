# Money Broker Platform - Quick Start Guide

## 🚀 Quick Start

### Prerequisites
- Node.js 16+ and npm
- Java JDK 17+
- Maven 3.8+
- PostgreSQL 13+ OR Docker
- Git

### Setup (Windows)

#### Step 1: Run Setup Script
```powershell
cd C:\Users\Raghava\money-broker-platform
.\scripts\setup-all.ps1
```

This will:
- ✅ Check prerequisites
- ✅ Build Spring Boot backend (Maven)
- ✅ Install React frontend (npm)
- ✅ Guide you through database setup

#### Step 2: Setup Database

**Option A: Using Docker (Easiest)**
```powershell
.\scripts\start-db.ps1
```

**Option B: Using Local PostgreSQL**
```powershell
.\scripts\init-db-local.ps1
```

**Option C: Using Docker Compose (All-in-one)**
```powershell
docker-compose up -d
```

#### Step 3: Run All Services
```powershell
.\scripts\run-all.ps1
```

Services will start in separate windows:
- 🗄️ PostgreSQL: localhost:5432
- 🔙 Backend: http://localhost:8080
- 🎨 Frontend: http://localhost:3000

### Run Individual Services

**Backend Only:**
```powershell
.\scripts\run-backend.ps1
```

**Frontend Only:**
```powershell
.\scripts\run-frontend.ps1
```

**Database Only:**
```powershell
.\scripts\start-db.ps1
```

## 📝 Test Credentials

After database initialization:
```
Email:    test@example.com
Password: password
```

Or create a new account through the registration form.

## 📚 Project Structure

```
money-broker-platform/
├── frontend-service/          # React 18 + TypeScript
├── backend-service/           # Spring Boot 3.2 + PostgreSQL
├── database/                  # PostgreSQL schemas
├── scripts/                   # Setup & run scripts
├── docker-compose.yml         # Docker orchestration
└── README.md
```

## 🛠️ Manual Setup (If Scripts Don't Work)

### Backend
```bash
cd backend-service
mvn clean install
mvn spring-boot:run
```

### Frontend
```bash
cd frontend-service
npm install
npm run dev
```

### Database
```bash
# Using psql
psql -U postgres -f database/init.sql

# Using Docker
docker run -d --name mb-db -e POSTGRES_PASSWORD=postgres -p 5432:5432 postgres:15
docker exec -i mb-db psql -U postgres < database/init.sql
```

## 🔧 Configuration

### Backend (application.properties)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/money_broker_db
spring.datasource.username=broker_user
spring.datasource.password=broker_secure_pass
```

### Frontend (.env.local)
```
REACT_APP_API_URL=http://localhost:8080/api
REACT_APP_COMMISSION_PERCENTAGE=2
REACT_APP_COMMISSION_FIXED=50
```

## 📖 API Documentation

### Authentication
- `POST /api/auth/register` - Register new account
- `POST /api/auth/login` - Login
- `POST /api/auth/logout` - Logout

### Payments
- `POST /api/payments/process` - Process payment
- `GET /api/payments/history` - Get transaction history
- `POST /api/payments/calculate-commission` - Calculate commission

### Wallet
- `GET /api/wallet/balance` - Get wallet balance
- `GET /api/wallet/transactions` - Get wallet transactions

## 🐳 Using Docker Compose

```bash
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f

# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

## ☁️ Cloud Deployment

### Deploy Backend to AWS EC2
```bash
# On EC2 instance
git clone <your-repo>
cd money-broker-platform/backend-service
mvn spring-boot:run
```

### Deploy Frontend to Vercel
```bash
cd frontend-service
npm install -g vercel
vercel
```

### Deploy Database (Free Options)
- **Supabase** (PostgreSQL): https://supabase.com
- **Railway** (PostgreSQL): https://railway.app
- **Render** (PostgreSQL): https://render.com
- **AWS RDS Free Tier**: https://aws.amazon.com/rds

See individual README files for detailed setup:
- [Backend Setup](backend-service/README.md)
- [Frontend Setup](frontend-service/README.md)
- [Database Setup](database/README.md)

## 🆘 Troubleshooting

### Backend Won't Start
- Check Java version: `java -version`
- Check Maven: `mvn --version`
- Verify database is running
- Check port 8080 is free: `netstat -ano | findstr :8080`

### Frontend Won't Start
- Check Node version: `node --version`
- Clear node_modules and reinstall: `rm -r node_modules && npm install`
- Check port 3000 is free: `netstat -ano | findstr :3000`

### Database Connection Failed
- Verify PostgreSQL is running
- Check credentials in properties file
- Verify database exists: `psql -U postgres -l`
- Check firewall allows port 5432

### API Calls Failing
- Verify backend is running: http://localhost:8080
- Check CORS in SecurityConfig
- Verify .env API URL is correct
- Check JWT token is valid

## 📧 Support

For issues or questions:
1. Check the individual README files
2. Verify all prerequisites are installed
3. Check logs in terminal windows
4. Ensure ports 3000, 8080, 5432 are available

## 📄 License

MIT
