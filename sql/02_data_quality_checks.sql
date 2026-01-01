--Check for NULL values
SELECT 
    SUM(CASE WHEN checking_status IS NULL THEN 1 ELSE 0 END) AS null_checking,
    SUM(CASE WHEN duration IS NULL THEN 1 ELSE 0 END) AS null_duration,
    SUM(CASE WHEN credit_amount IS NULL THEN 1 ELSE 0 END) AS null_amount,
    SUM(CASE WHEN savings_status IS NULL THEN 1 ELSE 0 END) AS null_savings,
    SUM(CASE WHEN credit_history IS NULL THEN 1 ELSE 0 END) AS null_history,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN purpose IS NULL THEN 1 ELSE 0 END) AS null_purpose
FROM vw_german_credit_clean;
