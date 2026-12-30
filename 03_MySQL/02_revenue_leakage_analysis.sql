-- Revenue leakage and customer lifetime value
-- Extracted from the original project SQL file; query logic preserved.

-- Do customers who leave pay more?

SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge,
    ROUND(AVG(tenure), 1) AS avg_tenure_months
FROM telco_churn
GROUP BY Churn;

-- Query 9: Total revenue leakage

SELECT
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) * 12, 2) AS annual_revenue_lost,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END) / SUM(MonthlyCharges), 2) AS pct_revenue_lost
FROM telco_churn;

-- Query 10: Revenue leakage by contract

SELECT
    Contract,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END),
        2
    ) AS monthly_revenue_lost,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END)
        / SUM(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END)) OVER (),
        2
    ) AS share_of_total_loss_pct
FROM telco_churn
GROUP BY Contract
ORDER BY monthly_revenue_lost DESC;
