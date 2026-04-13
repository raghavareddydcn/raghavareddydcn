-- Create database
CREATE DATABASE money_broker_db;

-- Connect to the database
\c money_broker_db

-- Create users table
CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    balance DECIMAL(18,2) DEFAULT 0.00,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create transactions table
CREATE TABLE transactions (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id),
    amount DECIMAL(18,2) NOT NULL,
    commission DECIMAL(18,2) NOT NULL,
    total_amount DECIMAL(18,2),
    status VARCHAR(20) DEFAULT 'PENDING',
    card_last4 VARCHAR(4),
    card_holder VARCHAR(255),
    description TEXT,
    recipient_email VARCHAR(255),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_transactions_users FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Create commission_config table
CREATE TABLE commission_config (
    id BIGSERIAL PRIMARY KEY,
    percentage_rate DECIMAL(5,2) DEFAULT 2.0,
    fixed_amount DECIMAL(10,2) DEFAULT 50,
    min_amount DECIMAL(10,2) DEFAULT 50,
    max_amount DECIMAL(10,2) DEFAULT 5000,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_transactions_user_id ON transactions(user_id);
CREATE INDEX idx_transactions_timestamp ON transactions(timestamp DESC);
CREATE INDEX idx_transactions_status ON transactions(status);

-- Insert default commission config
INSERT INTO commission_config (percentage_rate, fixed_amount, min_amount, max_amount)
VALUES (2.0, 50, 50, 5000);

-- Create audit_log table
CREATE TABLE audit_log (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(id),
    action VARCHAR(100),
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for audit_log
CREATE INDEX idx_audit_log_user_id ON audit_log(user_id);
CREATE INDEX idx_audit_log_created_at ON audit_log(created_at DESC);

-- Create wallet_transactions table
CREATE TABLE wallet_transactions (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id),
    type VARCHAR(10) NOT NULL, -- CREDIT, DEBIT
    amount DECIMAL(18,2) NOT NULL,
    description TEXT,
    balance_after DECIMAL(18,2),
    transaction_id BIGINT REFERENCES transactions(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for wallet_transactions
CREATE INDEX idx_wallet_transactions_user_id ON wallet_transactions(user_id);
CREATE INDEX idx_wallet_transactions_created_at ON wallet_transactions(created_at DESC);

-- Permissions
CREATE USER broker_user WITH PASSWORD 'broker_secure_pass';
GRANT CONNECT ON DATABASE money_broker_db TO broker_user;
GRANT USAGE ON SCHEMA public TO broker_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO broker_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO broker_user;

-- Display created tables
\dt
