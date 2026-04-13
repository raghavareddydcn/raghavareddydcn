# Money Broker Platform - Complete End-to-End Application

A full-stack money broker platform with React frontend, Spring Boot backend, and PostgreSQL database.

## 🏗️ Architecture

```
money-broker-platform/
├── frontend-service/          # React.js Web UI
├── backend-service/           # Spring Boot REST API
├── database/                  # PostgreSQL Schema & Setup
├── scripts/                   # Setup & Run Scripts
├── docker-compose.yml         # Docker orchestration (optional)
└── README.md
```

## 🎯 Features

### Frontend (React)
- User authentication & registration
- Credit card payment processing
- Real-time commission calculation
- Transaction history dashboard
- Wallet management
- Admin panel
- Responsive design

### Backend (Spring Boot)
- REST API for all operations
- User management & authentication (JWT)
- Payment processing
- Commission calculation engine
- Transaction management
- Wallet service
- Security & validation

### Database (PostgreSQL)
- User accounts & authentication
- Transaction history
- Commission configuration
- Payment methods
- Wallet/balance tracking
- Audit logs

## 📋 Prerequisites

- **Node.js** v16+ (for React)
- **Java** JDK 17+
- **Maven** 3.8+
- **PostgreSQL** 13+
- **Git**

## 🚀 Quick Start

### Option 1: Automated Setup (Windows)
```powershell
# Navigate to project root
cd money-broker-platform

# Run setup script
.\scripts\setup-all.ps1

# Run all services
.\scripts\run-all.ps1
```

### Option 2: Manual Setup

#### 1. Database Setup
```bash
cd database
# Update credentials in init.sql if needed
# For Windows with PostgreSQL installed:
psql -U postgres -f init.sql
```

#### 2. Backend Setup & Run
```bash
cd backend-service
mvn clean install
mvn spring-boot:run
# Backend will run on http://localhost:8080
```

#### 3. Frontend Setup & Run
```bash
cd frontend-service
npm install
npm run dev
# Frontend will run on http://localhost:3000
```

## 🔧 API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `POST /api/auth/logout` - User logout

### Payments
- `POST /api/payments/process` - Process payment
- `GET /api/payments/history` - Get transaction history
- `POST /api/payments/calculate-commission` - Calculate commission

### Wallet
- `GET /api/wallet/balance` - Get wallet balance
- `GET /api/wallet/transactions` - Get wallet transactions

### Admin
- `GET /api/admin/transactions` - List all transactions
- `PUT /api/admin/commission` - Update commission rules

## 🗄️ Database Connection

**Default Configuration:**
- Host: localhost
- Port: 5432
- Database: money_broker_db
- User: broker_user
- Password: broker_secure_pass (change in production!)

## 📝 Environment Configuration

### Backend (.env)
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/money_broker_db
spring.datasource.username=broker_user
spring.datasource.password=broker_secure_pass
spring.jpa.hibernate.ddl-auto=validate
jwt.secret=your-secret-key-here
```

### Frontend (.env)
```properties
REACT_APP_API_URL=http://localhost:8080/api
REACT_APP_COMMISSION_PERCENTAGE=2
REACT_APP_COMMISSION_FIXED=50
```

## 💾 Commission Model

By default:
- **Percentage-based**: 2% of transaction amount
- **Fixed amount**: ₹50 per transaction
- **Minimum**: ₹50
- **Maximum**: 5% of transaction

## 🐳 Docker Deployment

```bash
docker-compose up -d
```

This will start:
- PostgreSQL (port 5432)
- Spring Boot API (port 8080)
- React Frontend (port 3000)

## ☁️ Cloud Deployment

### PostgreSQL Cloud Options
- **AWS RDS** - PostgreSQL managed service
- **Azure Database for PostgreSQL** - Azure's managed service
- **Google Cloud SQL** - GCP's managed service
- **Supabase** - Postgres-based backend (Free tier available)
- **Railway.app** - Simple deployment (Free tier)
- **Render** - Database hosting (Free tier)

### Backend Deployment
- AWS Elastic Beanstalk
- Azure App Service
- Google Cloud Run
- Heroku (with free tier limitations)
- Railway.app

### Frontend Deployment
- Vercel (Free)
- Netlify (Free)
- AWS S3 + CloudFront
- Azure Static Web Apps (Free)
- GitHub Pages

## 📊 Project Structure Details

### Frontend Structure
```
frontend-service/
├── src/
│   ├── components/
│   ├── pages/
│   ├── services/
│   ├── hooks/
│   ├── types/
│   ├── styles/
│   ├── App.tsx
│   └── main.tsx
├── package.json
└── vite.config.ts
```

### Backend Structure
```
backend-service/
├── src/main/java/com/moneybroker/
│   ├── controller/
│   ├── service/
│   ├── repository/
│   ├── entity/
│   ├── dto/
│   ├── config/
│   ├── security/
│   └── MoneyBrokerApplication.java
├── src/main/resources/
│   ├── application.properties
│   └── application-dev.properties
└── pom.xml
```

## 🔐 Security Features

- JWT token authentication
- Password hashing (BCrypt)
- CORS configuration
- Input validation
- SQL injection prevention (Prepared statements)
- Rate limiting ready
- HTTPS support

## 📌 Important Notes

1. **Change default passwords** before production deployment
2. **Use environment variables** for sensitive data
3. **Enable HTTPS** in production
4. **Setup database backups** regularly
5. **Configure firewall rules** for cloud databases
6. **Use CDN** for frontend assets

## 🤝 Contributing

1. Create feature branch
2. Make changes
3. Commit with meaningful messages
4. Push and create Pull Request

## 📄 License

MIT

## 📧 Support

For issues or questions, please open a GitHub issue.

---

**Status**: Ready for Development & Deployment ✅

