-- Executive Summary View
SELECT 'Total Customers' AS metric, COUNT(*) AS value, NULL AS pct
FROM vw_german_credit_clean

UNION ALL

SELECT 'Default Rate',
       SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END),
       ROUND(100.0 * SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) / COUNT(*), 1)

FROM vw_german_credit_clean

UNION ALL

SELECT 'Total Exposure',
       SUM(credit_amount),
       NULL
FROM vw_german_credit_clean;
