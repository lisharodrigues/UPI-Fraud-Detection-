-- =====================================
-- UPI FRAUD DETECTION ANALYSIS
-- =====================================

-- Total Transactions

SELECT COUNT(*) AS total_transactions
FROM transactions;

-- Fraud Transactions

SELECT COUNT(*) AS fraud_transactions
FROM transactions
WHERE fraud_flag='Y';

-- Fraud Rate

SELECT
ROUND(
COUNT(CASE WHEN fraud_flag='Y' THEN 1 END)
*100.0/COUNT(*),2
) AS fraud_rate
FROM transactions;

-- High Risk Transactions

SELECT *
FROM transactions
WHERE risk_score > 70;

-- Monthly Fraud Trend

SELECT
DATE_TRUNC('month',transaction_date) AS month,
COUNT(*) AS fraud_count
FROM transactions
WHERE fraud_flag='Y'
GROUP BY month
ORDER BY month;

-- Fraud Amount by State

SELECT
state,
SUM(amount) AS fraud_amount
FROM transactions
WHERE fraud_flag='Y'
GROUP BY state
ORDER BY fraud_amount DESC;

-- Fraud Amount by Merchant

SELECT
merchant_name,
SUM(amount) fraud_amount
FROM transactions
WHERE fraud_flag='Y'
GROUP BY merchant_name
ORDER BY fraud_amount DESC;

-- Top High Risk Customers

SELECT
customer_id,
AVG(risk_score) avg_risk_score
FROM transactions
GROUP BY customer_id
ORDER BY avg_risk_score DESC
LIMIT 10;

-- Repeat Fraudsters

SELECT
customer_id,
COUNT(*) fraud_count
FROM transactions
WHERE fraud_flag='Y'
GROUP BY customer_id
HAVING COUNT(*) > 3;

-- Open Alert Summary

SELECT
alert_status,
COUNT(*) alert_count
FROM fraud_alerts
GROUP BY alert_status;
