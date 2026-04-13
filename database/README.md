# PostgreSQL Database Setup

Money Broker Platform database using PostgreSQL.

## Prerequisites

- PostgreSQL 13+
- psql CLI (for running scripts)

## Setup Instructions

### Windows (PostgreSQL Installed)

1. **Create Database and Schema:**
```bash
cd database
psql -U postgres -f init.sql
```

2. **Insert Sample Data (Optional):**
```bash
psql -U postgres -d money_broker_db -f sample-data.sql
```

### Using Docker

1. **Pull PostgreSQL Image:**
```bash
docker pull postgres:15
```

2. **Run PostgreSQL Container:**
```bash
docker run -d \
  --name money-broker-db \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_USER=postgres \
  -p 5432:5432 \
  postgres:15
```

3. **Copy SQL Script to Container and Run:**
```bash
docker cp init.sql money-broker-db:/init.sql
docker exec -it money-broker-db psql -U postgres -f /init.sql
```

### Using Docker Compose

See root `docker-compose.yml` for complete setup.

## Database Structure

### Tables

**users**
- User accounts and authentication
- Tracks balance and status

**transactions**
- Payment transaction history
- Commission calculation records

**commission_config**
- Global commission settings
- Percentage, fixed, min, max amounts

**audit_log**
- Security and activity logging

**wallet_transactions**
- Wallet activity details
- Credit/Debit tracking

## Connection Details

- **Host:** localhost
- **Port:** 5432
- **Database:** money_broker_db
- **User:** broker_user
- **Password:** broker_secure_pass (change in production!)

## Cloud Deployment

### AWS RDS
```bash
# Create RDS instance with same credentials
# Run init.sql against RDS endpoint
psql -h <rds-endpoint> -U postgres -f init.sql
```

###Azure Database for PostgreSQL
```bash
# Create database in Azure Portal
# Connect with Azure CLI
az postgres server create --resource-group mygroup --name myserver --admin-user postgres
psql -h myserver.postgres.database.azure.com -U postgres@myserver -f init.sql
```

### Supabase (FREE)
```bash
# Sign up at supabase.com
# Use their SQL editor to run init.sql
# Get connection string and update backend config
```

### Railway.app (FREE)
```bash
# Create new PostgreSQL project
# Copy connection URL to backend config
```

## Maintenance

### Backup Database
```bash
pg_dump -U broker_user -d money_broker_db > backup.sql
```

### Restore Database
```bash
psql -U broker_user -d money_broker_db < backup.sql
```

### Delete Database
```bash
psql -U postgres -c "DROP DATABASE money_broker_db;"
psql -U postgres -c "DROP USER broker_user;"
```

## Important Notes

1. Change default password (`broker_secure_pass`) before production
2. Use connection pooling (PgBouncer) for high traffic
3. Enable SSL for remote connections
4. Regular backups are essential
5. Use separate credentials for read-only replicas
