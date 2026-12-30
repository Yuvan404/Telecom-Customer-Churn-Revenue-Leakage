-- Customer churn overview and segment analysis
-- Extracted from the original project SQL file; query logic preserved.

-- Query 1: Count customers by churn
SELECT Churn, COUNT(*) AS customer_count
FROM telco_churn
GROUP BY Churn;

-- Query 2: Overall churn percentage
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn;

-- Churn by contract type

SELECT
    Contract,
    COUNT(*) AS customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- Churn by tenure group

SELECT
    CASE
        WHEN tenure <= 12 THEN '1. 0-12 months'
        WHEN tenure <= 24 THEN '2. 13-24 months'
        WHEN tenure <= 48 THEN '3. 25-48 months'
        ELSE '4. 49+ months'
    END AS tenure_group,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_group
ORDER BY tenure_group;

-- Churn by internet service

SELECT
    InternetService,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY InternetService
ORDER BY churn_rate_pct DESC;

-- Churn by payment method

SELECT
    PaymentMethod,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_pct DESC;

-- Churn by tech support

SELECT
    TechSupport,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
WHERE InternetService <> 'No'
GROUP BY TechSupport
ORDER BY churn_rate_pct DESC;

-- Churn by senior citizen and family status

SELECT
    SeniorCitizen,
    Partner,
    Dependents,
    COUNT(*) AS customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY SeniorCitizen, Partner, Dependents
ORDER BY churn_rate_pct DESC;
