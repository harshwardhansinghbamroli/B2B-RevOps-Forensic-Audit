CREATE DATABASE revops_forensic_audit_db;
USE revops_forensic_audit_db;
SELECT * FROM deals LIMIT 10;
SELECT deal_id, deal_name, amount, stage, close_date
FROM deals
WHERE stage = 'Closed Lost'
LIMIT 10;

SELECT
	CASE
    WHEN amount >= 250000 THEN '1. Enterprise Tier (>= 250k)'
    WHEN amount BETWEEN 100000 AND 249999 THEN '2. Mid-Market Tier (100k250k)'
    ELSE '3. SMB Tier (< 100k)'
END AS deal_segment,
COUNT(deal_id) AS failed_deals_count,
ROUND(SUM(amount),2) AS total_cash_leaked
FROM deals
WHERE stage = 'Closed Lost'
GROUP BY
	CASE
    WHEN amount >= 250000 THEN '1. Enterprise Tier (>= 250k)'
    WHEN amount Between 100000 AND 249999 THEN '2. Mid-Market Tier (100k250k)'
    ELSE '3. SMB Tier (< 100k)'
END
ORDER BY total_cash_leaked DESC;