# Spring Boot Backend API

Money Broker REST API built with Spring Boot 3.2, PostgreSQL, and JWT authentication.

## Setup

```bash
# Build project
mvn clean install

# Run application
mvn spring-boot:run
```

## Configuration

Update `application.properties`:
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/money_broker_db
spring.datasource.username=broker_user
spring.datasource.password=broker_secure_pass
spring.jpa.hibernate.ddl-auto=validate
jwt.secret=your-secret-key-here-min-256-bits-long
```

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `POST /api/auth/logout` - Logout user

### Payments
- `POST /api/payments/process` - Process payment
- `GET /api/payments/history` - Get transactions
- `POST /api/payments/calculate-commission` - Calculate commission
- `GET /api/payments/{id}` - Get transaction details

### Wallet
- `GET /api/wallet/balance` - Get wallet balance
- `GET /api/wallet/transactions` - Get wallet transactions
- `POST /api/wallet/add-funds` - Add funds
- `POST /api/wallet/withdraw` - Withdraw funds

### Admin
- `GET /api/admin/transactions` - List all transactions
- `PUT /api/admin/commission` - Update commission rules

## Project Structure

- `controller/` - REST API endpoints
- `service/` - Business logic
- `repository/` - Database access
- `entity/` - JPA entities
- `dto/` - Data transfer objects
- `config/` - Spring configuration
- `security/` - JWT and security config

## Database Migrations

Handled by Hibernate with `spring.jpa.hibernate.ddl-auto=validate`

See `/database` folder for schema setup.
