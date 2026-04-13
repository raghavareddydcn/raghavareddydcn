# Deployment Guide - Money Broker Platform

Complete guide for deploying to cloud platforms.

## 🌐 Cloud Deployment Options

### Tier 1: Complete Free Tier Solution

#### Option 1: Supabase + Railway + Vercel (RECOMMENDED)

**Database: Supabase**
- PostgreSQL managed database
- Free tier: 500MB storage
- No credit card required initially
- Connection: postgresql://user:password@db.supabase.co:5432/postgres

**Backend: Railway.app**
- Spring Boot deployment
- Free tier: $5 credit monthly
- Auto-scaling
- Environment variables support

**Frontend: Vercel**
- React deployment
- Free tier: unlimited projects
- Built-in CI/CD with GitHub
- Automatic SSL

#### Option 2: AWS Free Tier (12 months)

**Database: AWS RDS**
- PostgreSQL 13+
- Free: 750 hours/month
- 20GB storage
- Backup: 20GB

**Backend: AWS Elastic Beanstalk**
- Java/Spring Boot support
- EC2 t2.micro (free tier)
- Load balancing included

**Frontend: AWS S3 + CloudFront**
- S3: 5GB free storage
- CloudFront: 1TB free bandwidth

### Tier 2: Balanced Cost Solution

#### Docker Hub + AWS ECR + ECS

- Containerize using Docker Compose
- Push to Docker Hub or AWS ECR
- Deploy to AWS ECS or App Runner
- Estimated cost: $5-20/month

---

## 🚀 Deployment Steps

### Step 1: Prepare Application for Production

```bash
# Backend: Update application.properties
spring.jpa.hibernate.ddl-auto=validate # Never use 'create'
logging.level.root=WARN
```

```bash
# Frontend: Build production bundle
cd frontend-service
npm run build
```

### Step 2: Choose & Setup Deployment Platform

#### **Option A: Supabase + Railway (Easiest)**

**1. Create Supabase Account**
- Sign up: https://supabase.com
- Create new project
- Copy connection string

**2. Migrate Database**
```bash
# In Supabase SQL editor, paste contents of database/init.sql
```

**3. Deploy Backend to Railway**
```bash
# Install Railway CLI
npm i -g @railway/cli

# Login
railway login

# Create project
cd backend-service
railway init

# Deploy
railway up
```

**4. Deploy Frontend to Vercel**
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
cd frontend-service
vercel
```

#### **Option B: AWS (More Control)**

**1. Create AWS Account**
- Sign up: https://aws.amazon.com

**2. Create RDS Database**
```bash
# AWS Console -> RDS -> Create Database
# Use PostgreSQL 15
# Free tier eligible: db.t3.micro
# Copy endpoint
```

**3. Connect and Initialize**
```bash
psql -h <aws-endpoint> -U postgres -d postgres -f database/init.sql
```

**4. Deploy Backend (Elastic Beanstalk)**
```bash
# Create WAR/JAR
cd backend-service
mvn clean package

# Deploy to Elastic Beanstalk via console or CLI
```

**5. Deploy Frontend (S3 + CloudFront)**
```bash
cd frontend-service
npm run build

# Upload dist/ to S3
aws s3 sync dist/ s3://my-bucket-name
```

---

## 🔑 Environment Variables for Production

### Backend (Spring Boot)

```properties
# Database
spring.datasource.url=jdbc:postgresql://<cloud-db-host>:5432/<db-name>
spring.datasource.username=<db-user>
spring.datasource.password=<db-password>

# JWT - CHANGE THIS!
jwt.secret=<generate-256-bit-secret-key>

# CORS
cors.allowed-origins=https://yourdomain.com

# Logging
logging.level.root=WARN

# Hibernate
spring.jpa.hibernate.ddl-auto=validate
```

### Frontend (.env)

```
REACT_APP_API_URL=https://api.yourdomain.com/api
REACT_APP_COMMISSION_PERCENTAGE=2
REACT_APP_COMMISSION_FIXED=50
```

---

## 📊 Cost Comparison

| Platform | Database | Backend | Frontend | Monthly Cost |
|----------|----------|---------|----------|--------------|
| **Supabase + Railway + Vercel** | Free ($5) | $5 | Free | ~$10 |
| **AWS Free Tier** | Free (12mo) | Free (12mo) | Free (12mo) | Free |
| **Railway All-in-one** | Included | Included | Included | $7-35 |
| **Heroku** | $9 | $50 | $7 | $66 |
| **Production Ready** | $300 | $100 | $50 | $450 |

---

## 🔒 Security Checklist

Before production deployment:

- [ ] Change all default passwords
- [ ] Generate new JWT secret (256+ bits)
- [ ] Enable HTTPS/SSL
- [ ] Setup firewall rules
- [ ] Enable database backups
- [ ] Setup monitoring/alerts
- [ ] Enable rate limiting on API
- [ ] Setup CDN for frontend assets
- [ ] Enable CORS for specific domains only
- [ ] Use environment variables for secrets
- [ ] Enable WAF (Web Application Firewall)

---

## 🔄 CI/CD Pipeline Setup

### GitHub Actions Example

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v2

    - name: Deploy Backend
      run: |
        # Build and deploy backend

    - name: Deploy Frontend
      run: |
        # Build and deploy frontend
```

---

## 📈 Monitoring & Logs

### Application Monitoring
- AWS CloudWatch
- Datadog
- New Relic
- Sentry (error tracking)

### Database Monitoring
- Cloud provider's built-in monitoring
- Query performance analytics
- Backup verification

### Frontend Monitoring
- Google Analytics
- Sentry
- LogRocket

---

## 🔧 Scaling Strategy

### Phase 1: MVP (Free tier)
- Supabase + Railway + Vercel
- Load: ~100 concurrent users
- Cost: $10-15/month

### Phase 2: Growth ($100-500/month)
- Dedicated database (AWS RDS)
- Multiple backend instances
- CDN for static assets
- Load: ~1000 concurrent users

### Phase 3: Enterprise (Scales automatically)
- Kubernetes (EKS, GKE)
- Auto-scaling
- Multiple regions
- Load: 100k+ concurrent users

---

## 🆘 Troubleshooting Deployment

### Database Connection Failed
```bash
# Check credentials
# Verify firewall rules
# Check security group settings
# Verify database is online
```

### API Not Responding
```bash
# Check application logs
# Verify environment variables
# Check health endpoint
# Verify database connectivity
```

### Frontend Not Loading
```bash
# Check build succeeded
# Verify API URL is correct
# Check DNS propagation
# Clear browser cache
```

---

## 📚 Additional Resources

- [Spring Boot Deployment](https://spring.io/guides/gs/spring-boot/)
- [React Deployment Guide](https://create-react-app.dev/deployment/)
- [PostgreSQL Cloud Guide](https://www.postgresql.org/docs/current/sql-syntax.html)
- [Docker Deployment](https://docs.docker.com/get-started/)

---

For more help, refer to individual platform documentation or contact support.
