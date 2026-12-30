-- Cumulative churn by tenure and Power BI view
-- Extracted from the original project SQL file; query logic preserved.

-- Query 14: Top 10 at-risk active customers

SELECT
    customerID,
    tenure,
    Contract,
    InternetService,
    PaymentMethod,
    MonthlyCharges
FROM telco_churn
WHERE Churn = 'No'
    AND Contract = 'Month-to-month'
    AND InternetService = 'Fiber optic'
    AND tenure <= 12
    AND TechSupport = 'No'
ORDER BY MonthlyCharges DESC
LIMIT 10;

-- Query 15: Cumulative churn by tenure month

WITH by_month AS (
    SELECT
        tenure,
        COUNT(*) AS customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned
    FROM telco_churn
    GROUP BY tenure
)

SELECT
    tenure,
    customers,
    churned,
    SUM(churned) OVER (
        ORDER BY tenure
    ) AS cumulative_churned
FROM by_month
ORDER BY tenure;

-- Create a view for Power BI

CREATE OR REPLACE VIEW vw_telco_analysis AS
SELECT
    *,
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,
    CASE
        WHEN Churn = 'Yes' THEN 1
        ELSE 0
    END AS churn_flag
FROM telco_churn;
SELECT *
FROM vw_telco_analysis
LIMIT 10;
