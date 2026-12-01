-- clean columns ke saath main table banana
CREATE TABLE upi_transactions (
    transaction_id VARCHAR(50) PRIMARY KEY, -- Har transaction ki unique ID
    timestamp TIMESTAMP,                    -- Date aur time dono ke liye
    transaction_type VARCHAR(50),
    merchant_category VARCHAR(50),
    amount_inr NUMERIC(12, 2),              
    transaction_status VARCHAR(20),
    sender_age_group VARCHAR(20),
    receiver_age_group VARCHAR(20),
    sender_state VARCHAR(50),
    sender_bank VARCHAR(50),
    receiver_bank VARCHAR(50),
    device_type VARCHAR(20),
    network_type VARCHAR(20),
    fraud_flag INT,                         
    hour_of_day INT,
    day_of_week VARCHAR(20),
    is_weekend INT,                        
    month VARCHAR(20),
    month_num INT
);


-- Poora business summary ek hi table mein nikalna
SELECT 
    COUNT(*) AS total_transactions,                                                        
    ROUND(SUM(amount_inr) / 10000000.0, 2) AS total_value_crore,                           
    ROUND(AVG(amount_inr), 2) AS avg_transaction_value,                                  
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'FAILED' THEN 1 ELSE 0 END) / COUNT(*), 2) AS failure_rate_pct,
    ROUND(100.0 * SUM(fraud_flag) / COUNT(*), 3) AS fraud_rate_pct
FROM upi_transactions;


-- Sabse zyada transaction value wale Top 5 states
SELECT 
    sender_state,
    COUNT(*) AS total_txns,
    ROUND(SUM(amount_inr) / 10000000.0, 2) AS total_value_crore,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'FAILED' THEN 1 ELSE 0 END) / COUNT(*), 2) AS failure_rate_pct
FROM upi_transactions
GROUP BY sender_state
ORDER BY total_value_crore DESC
LIMIT 5;


-- Har ghante (0 se 23) ka total volume aur failure rate nikalna
SELECT 
    hour_of_day,
    COUNT(*) AS total_txns,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'FAILED' THEN 1 ELSE 0 END) / COUNT(*), 2) AS failure_rate_pct
FROM upi_transactions
GROUP BY hour_of_day
ORDER BY total_txns DESC
LIMIT 10;   


-- Kis category  par sabse zyada kharch ho raha hai
SELECT 
    merchant_category,
    COUNT(*) AS total_txns,
    ROUND(SUM(amount_inr) / 10000000.0, 2) AS total_value_crore,
    ROUND(AVG(amount_inr), 2) AS avg_ticket_size
FROM upi_transactions
GROUP BY merchant_category
ORDER BY total_value_crore DESC;


-- Kaunse Bank aur Network ka combination sabse zyada fail ho raha hai
SELECT 
    sender_bank,
    network_type,
    COUNT(*) AS total_txns,
    ROUND(100.0 * SUM(CASE WHEN transaction_status = 'FAILED' THEN 1 ELSE 0 END) / COUNT(*), 2) AS failure_rate_pct
FROM upi_transactions
GROUP BY sender_bank, network_type
ORDER BY failure_rate_pct DESC
LIMIT 5;