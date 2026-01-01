--Baseline — benchmark level
SELECT COUNT(*) [Total Customers],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean

--Default Rate by Credit Amount
SELECT
    CASE
		WHEN credit_amount < 2000 THEN '<2K'
        WHEN credit_amount BETWEEN 2000 AND 3999 THEN '2K–4K'
		WHEN credit_amount BETWEEN 4000 AND 6999 THEN '4K–7K'
        ELSE '>7K'
    END AS credit_bin,
    COUNT(*) AS total,
    SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS bad,
    1.0 * SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) / COUNT(*) AS default_rate
FROM vw_german_credit_clean
GROUP BY
    CASE
		WHEN credit_amount < 2000 THEN '<2K'
        WHEN credit_amount BETWEEN 2000 AND 3999 THEN '2K–4K'
		WHEN credit_amount BETWEEN 4000 AND 6999 THEN '4K–7K'
        ELSE '>7K'
    END
HAVING COUNT(*) >= 30

--Default Rate by Duration
SELECT
    CASE 
        WHEN Duration BETWEEN 4 AND 12 THEN 'Ngan han'
        WHEN Duration BETWEEN 13 AND 36 THEN 'Trung han'
        ELSE 'Dai han'
    END AS Duration_group,
    COUNT(*) AS total,
    SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS bad,
    ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY 
    CASE 
        WHEN Duration BETWEEN 4 AND 12 THEN 'Ngan han'
        WHEN Duration BETWEEN 13 AND 36 THEN 'Trung han'
        ELSE 'Dai han'
    END
HAVING COUNT(*) >= 30

--Default Rate by Checking_status
SELECT checking_status,COUNT(*) [Total],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY checking_status
HAVING COUNT(*) >= 30

--Default Rate by Employment
SELECT employment,COUNT(*) [Total],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY employment
HAVING COUNT(*) >= 30

--Default Rate by Job
SELECT job,COUNT(*) [Total],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY job
HAVING COUNT(*) >= 30

--Default Rate by Job and Employment
SELECT employment,job,COUNT(*) [Total],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY employment,job
HAVING COUNT(*) >= 30


--Default Rate by savings_status and checking_status
SELECT savings_status,checking_status,COUNT(*) [Total],SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS [Bad total],ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY savings_status,checking_status
HAVING COUNT(*) >= 30
ORDER BY savings_status

--Default Rate by credit_amount and Duration
SELECT
    CASE
        WHEN credit_amount < 2000 THEN '<2K'
        WHEN credit_amount BETWEEN 2000 AND 3999 THEN '2K–4K'
        WHEN credit_amount BETWEEN 4000 AND 6999 THEN '4K–7K'
        ELSE '>7K'
    END AS credit_amount_bin,

    CASE 
        WHEN Duration BETWEEN 4 AND 12 THEN 'Ngan han'
        WHEN Duration BETWEEN 13 AND 36 THEN 'Trung han'
        ELSE 'Dai han'
    END AS duration_bin,

    COUNT(*) AS total,
    SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS bad,
    1.0 * SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) / COUNT(*) AS default_rate
FROM vw_german_credit_clean
GROUP BY
    CASE
        WHEN credit_amount < 2000 THEN '<2K'
        WHEN credit_amount BETWEEN 2000 AND 3999 THEN '2K–4K'
        WHEN credit_amount BETWEEN 4000 AND 6999 THEN '4K–7K'
        ELSE '>7K'
    END,
    CASE 
        WHEN Duration BETWEEN 4 AND 12 THEN 'Ngan han'
        WHEN Duration BETWEEN 13 AND 36 THEN 'Trung han'
        ELSE 'Dai han'
    END
HAVING COUNT(*) >= 30

--Default Rate by credit_history
SELECT credit_history,COUNT(*) [Total],SUM(CASE WHEN is_default =1 THEN 1 ELSE 0 END) AS [Bad],ROUND(SUM(CASE WHEN is_default =1 THEN 1 ELSE 0 END)*100.0/COUNT(*),1) AS [Bad rate]
FROM dbo.vw_german_credit_clean
GROUP BY credit_history
having COUNT(*) >=30

--Default Rate by purpose
SELECT purpose,
    COUNT(*) AS total,
    SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS bad,
    ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS [Bad rate]
FROM vw_german_credit_clean
GROUP BY purpose
HAVING COUNT(*) >= 30
ORDER BY [Bad rate] DESC;
