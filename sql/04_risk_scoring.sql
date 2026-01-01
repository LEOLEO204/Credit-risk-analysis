-- Risk tier analysis
SELECT *
FROM (
    SELECT 
        CASE 
            WHEN risk_score >= 60 THEN 'HIGH RISK'
            WHEN risk_score >= 40 THEN 'MEDIUM RISK'
            WHEN risk_score >= 20 THEN 'LOW-MEDIUM RISK'
            ELSE 'LOW RISK'
        END AS risk_tier,

        COUNT(*) AS customer_count,
        ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 1) AS pct_of_total,
        SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) AS bad_count,
        ROUND(SUM(CASE WHEN is_default = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS bad_rate,

        SUM(credit_amount) AS total_exposure,
        SUM(CASE WHEN is_default = 1 THEN credit_amount ELSE 0 END) AS potential_loss,
        ROUND(SUM(CASE WHEN is_default = 1 THEN credit_amount ELSE 0 END) * 100.0 
              / SUM(credit_amount), 2) AS loss_rate_pct
    FROM vw_credit_risk_score
    GROUP BY 
        CASE 
            WHEN risk_score >= 60 THEN 'HIGH RISK'
            WHEN risk_score >= 40 THEN 'MEDIUM RISK'
            WHEN risk_score >= 20 THEN 'LOW-MEDIUM RISK'
            ELSE 'LOW RISK'
        END
) t
ORDER BY 
    CASE risk_tier
        WHEN 'HIGH RISK' THEN 1
        WHEN 'MEDIUM RISK' THEN 2
        WHEN 'LOW-MEDIUM RISK' THEN 3
        ELSE 4
    END;
