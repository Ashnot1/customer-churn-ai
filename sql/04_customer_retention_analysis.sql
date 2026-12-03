-- TELENOVA COMMUNICATIONS
-- Customer Retention Intelligence
-- 04: Customer Retention Prioritization
-- Database: SQLite
-- Table: customers


-- 1. Establish illustrative business risk scores

WITH customer_risk AS (
    SELECT
        customerID,
        Contract,
        InternetService,
        tenure,
        MonthlyCharges,
        PaymentMethod,

        CASE
            WHEN Contract = 'Month-to-month'
            THEN 3 ELSE 0
        END +

        CASE
            WHEN tenure <= 6 THEN 3
            WHEN tenure <= 12 THEN 2
            ELSE 0
        END +

        CASE
            WHEN InternetService = 'Fiber optic'
            THEN 2 ELSE 0
        END +

        CASE
            WHEN PaymentMethod = 'Electronic check'
            THEN 1 ELSE 0
        END AS risk_score

    FROM customers
    WHERE Churn = 'No'
)

SELECT
    risk_score,
    COUNT(*) AS customer_count,
    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge,
    ROUND(SUM(MonthlyCharges), 2)
        AS total_monthly_charges
FROM customer_risk
GROUP BY risk_score
ORDER BY risk_score DESC;


-- 2. Identify the top 500 retention candidates

WITH customer_risk AS (
    SELECT
        customerID,
        Contract,
        InternetService,
        tenure,
        MonthlyCharges,

        CASE
            WHEN Contract = 'Month-to-month'
            THEN 3 ELSE 0
        END +

        CASE
            WHEN tenure <= 6 THEN 3
            WHEN tenure <= 12 THEN 2
            ELSE 0
        END +

        CASE
            WHEN InternetService = 'Fiber optic'
            THEN 2 ELSE 0
        END +

        CASE
            WHEN PaymentMethod = 'Electronic check'
            THEN 1 ELSE 0
        END AS risk_score

    FROM customers
    WHERE Churn = 'No'
),

ranked_customers AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            ORDER BY risk_score DESC,
                     MonthlyCharges DESC,
                     customerID
        ) AS retention_rank
    FROM customer_risk
)

SELECT
    retention_rank,
    customerID,
    Contract,
    InternetService,
    tenure,
    MonthlyCharges,
    risk_score
FROM ranked_customers
WHERE retention_rank <= 500
ORDER BY retention_rank;


-- 3. Summarize the highest-risk customer population

WITH customer_risk AS (
    SELECT
        customerID,
        MonthlyCharges,

        CASE
            WHEN Contract = 'Month-to-month'
            THEN 3 ELSE 0
        END +

        CASE
            WHEN tenure <= 6 THEN 3
            WHEN tenure <= 12 THEN 2
            ELSE 0
        END +

        CASE
            WHEN InternetService = 'Fiber optic'
            THEN 2 ELSE 0
        END +

        CASE
            WHEN PaymentMethod = 'Electronic check'
            THEN 1 ELSE 0
        END AS risk_score

    FROM customers
    WHERE Churn = 'No'
),

risk_categories AS (
    SELECT
        *,
        CASE
            WHEN risk_score >= 8 THEN 'Critical'
            WHEN risk_score >= 6 THEN 'High'
            WHEN risk_score >= 3 THEN 'Moderate'
            ELSE 'Low'
        END AS risk_category
    FROM customer_risk
)

SELECT
    risk_category,
    COUNT(*) AS customer_count,
    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge,
    ROUND(SUM(MonthlyCharges), 2)
        AS total_monthly_charges
FROM risk_categories
GROUP BY risk_category
ORDER BY MAX(risk_score) DESC;