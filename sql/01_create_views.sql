--Clean base view
CREATE VIEW vw_german_credit_clean AS
SELECT
    *,
    CASE
        WHEN class = 'bad' THEN 1
        ELSE 0
    END AS is_default
FROM dbo.german_credit_data;

--Credit Risk Scoring View
CREATE VIEW vw_credit_risk_score AS
SELECT 
    *,
    -- Scoring logic based on analysis
    (CASE 
        WHEN checking_status IN ('<0', 'no checking') THEN 25
        WHEN checking_status = '0<=X<200' THEN 10
        ELSE 0 
    END +
    
    CASE 
        WHEN credit_history IN ('critical/other existing credit', 'delayed previously') THEN 20
        WHEN credit_history = 'existing paid' THEN 5
        ELSE 0 
    END +
    
    CASE 
        WHEN duration > 36 THEN 15
        WHEN duration > 24 THEN 10
        WHEN duration > 12 THEN 5
        ELSE 0 
    END +
    
    CASE 
        WHEN credit_amount > 7000 THEN 15
        WHEN credit_amount > 4000 THEN 10
        ELSE 5 
    END +
    
    CASE 
        WHEN savings_status IN ('<100', 'no known savings') THEN 15
        ELSE 0 
    END +
    
    CASE 
        WHEN age < 25 THEN 10
        ELSE 0 
    END +
    
    CASE 
        WHEN purpose IN ('education', 'retraining', 'other') THEN 10
        ELSE 0 
    END) AS risk_score
FROM vw_german_credit_clean;