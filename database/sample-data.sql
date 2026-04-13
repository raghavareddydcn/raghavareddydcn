-- Sample data for testing

-- Insert test user
INSERT INTO users (email, password, name, phone, balance, active)
VALUES ('test@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86AGR0Ifun', 'Test User', '9787654321', 5000.00, TRUE);

INSERT INTO users (email, password, name, phone, balance, active)
VALUES ('demo@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcg7b3XeKeUxWdeS86AGR0Ifun', 'Demo User', '9876543210', 10000.00, TRUE);

-- Password is 'password' (bcrypt hashed)

-- Insert sample transactions
INSERT INTO transactions (user_id, amount, commission, total_amount, status, card_last4, card_holder, description, timestamp)
VALUES (1, 1000.00, 70.00, 1070.00, 'COMPLETED', '1234', 'TEST USER', 'Sample Payment', CURRENT_TIMESTAMP);

INSERT INTO transactions (user_id, amount, commission, total_amount, status, card_last4, card_holder, description, timestamp)
VALUES (1, 5000.00, 150.00, 5150.00, 'COMPLETED', '5678', 'TEST USER', 'Transfer', CURRENT_TIMESTAMP - INTERVAL '1 day');

INSERT INTO transactions (user_id, amount, commission, total_amount, status, card_last4, card_holder, description, timestamp)
VALUES (2, 2500.00, 100.00, 2600.00, 'COMPLETED', '9012', 'DEMO USER', 'Payment', CURRENT_TIMESTAMP - INTERVAL '2 days');

-- Insert wallet transactions
INSERT INTO wallet_transactions (user_id, type, amount, description, balance_after, transaction_id)
VALUES (1, 'DEBIT', 70.00, 'Commission for transaction 1', 4930.00, 1);

INSERT INTO wallet_transactions (user_id, type, amount, description, balance_after, transaction_id)
VALUES (1, 'DEBIT', 150.00, 'Commission for transaction 2', 4780.00, 2);

-- Verify
SELECT COUNT(*) as total_users FROM users;
SELECT COUNT(*) as total_transactions FROM transactions;
SELECT COUNT(*) as total_wallet_transactions FROM wallet_transactions;
