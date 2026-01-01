-- Confusion Matrix & Metrics
WITH predictions AS (
    SELECT 
        is_default AS actual,
        CASE WHEN risk_score >= 45 THEN 1 ELSE 0 END AS predicted,
        credit_amount
    FROM vw_credit_risk_score
)
SELECT 
    -- Confusion Matrix
    SUM(CASE WHEN actual = 1 AND predicted = 1 THEN 1 ELSE 0 END) AS true_positive,
    SUM(CASE WHEN actual = 0 AND predicted = 0 THEN 1 ELSE 0 END) AS true_negative,
    SUM(CASE WHEN actual = 0 AND predicted = 1 THEN 1 ELSE 0 END) AS false_positive,
    SUM(CASE WHEN actual = 1 AND predicted = 0 THEN 1 ELSE 0 END) AS false_negative,
    
    -- Metrics
    ROUND(100.0 * SUM(CASE WHEN actual = predicted THEN 1 ELSE 0 END) / COUNT(*), 2) AS accuracy,
    
    ROUND(100.0 * SUM(CASE WHEN actual = 1 AND predicted = 1 THEN 1 ELSE 0 END) / 
        NULLIF(SUM(CASE WHEN actual = 1 THEN 1 ELSE 0 END), 0), 2) AS recall,
    
    ROUND(100.0 * SUM(CASE WHEN actual = 1 AND predicted = 1 THEN 1 ELSE 0 END) / 
        NULLIF(SUM(CASE WHEN predicted = 1 THEN 1 ELSE 0 END), 0), 2) AS precision
FROM predictions;

-- ROI Analysis
WITH strategy_comparison AS (
    SELECT 
        'Current (No Model)' AS strategy,
        COUNT(*) AS loans_approved,
        SUM(credit_amount) AS total_amount,
        SUM(CASE WHEN is_default = 1 THEN credit_amount ELSE 0 END) AS loss_amount
    FROM vw_credit_risk_score
    
    UNION ALL
    
    SELECT 
        'With Risk Model (Reject HIGH RISK)',
        COUNT(*),
        SUM(credit_amount),
        SUM(CASE WHEN is_default = 1 THEN credit_amount ELSE 0 END)
    FROM vw_credit_risk_score
    WHERE risk_score < 60  -- Reject HIGH RISK
)
SELECT 
    strategy,
    loans_approved,
    total_amount,
    loss_amount,
    ROUND(100.0 * loss_amount / total_amount, 2) AS loss_rate_pct,
    total_amount - loss_amount AS net_amount
FROM strategy_comparison;