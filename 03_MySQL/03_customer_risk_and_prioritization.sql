-- Risk segments, payment method ranking, and at-risk customers
-- Extracted from the original project SQL file; query logic preserved.

-- Query 11: Lifetime value lost

SELECT
    ROUND(SUM(TotalCharges), 2) AS total_paid_by_churned_customers,
    ROUND(AVG(TotalCharges), 2) AS avg_paid_per_churned_customer
FROM telco_churn
WHERE Churn = 'Yes';

-- Query 12: Customer risk segments

WITH segment AS (
    SELECT
        CASE
            WHEN Contract = 'Month-to-month'
                 AND InternetService = 'Fiber optic'
                 AND tenure <= 12
            THEN 'High Risk: new fiber month-to-month'

            WHEN Contract = 'Month-to-month'
            THEN 'Medium Risk: other month-to-month'

            ELSE 'Low Risk: contract customers'
        END AS risk_segment,
        Churn,
        MonthlyCharges
    FROM telco_churn
)

SELECT
    risk_segment,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
        2
    ) AS monthly_revenue_lost
FROM segment
GROUP BY risk_segment
ORDER BY churn_rate_pct DESC;

-- Query 13: Rank payment methods by revenue lost

SELECT
    PaymentMethod,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
        2
    ) AS monthly_revenue_lost,
    RANK() OVER (
        ORDER BY SUM(
            CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END
        ) DESC
    ) AS loss_rank
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY loss_rank;
