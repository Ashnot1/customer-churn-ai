-- TELENOVA COMMUNICATIONS
-- Customer Retention Intelligence
-- 03: Revenue Exposure Analysis
-- Database: SQLite
-- Table: customers


-- 1. Monthly revenue exposure by contract

SELECT
    Contract,
    COUNT(*) AS churned_customers,
    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_exposure,
    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge
FROM customers
WHERE Churn = 'Yes'
GROUP BY Contract
ORDER BY monthly_revenue_exposure DESC;


-- 2. Percentage contribution to total revenue exposure

WITH contract_exposure AS (
    SELECT
        Contract,
        SUM(MonthlyCharges) AS revenue_exposure
    FROM customers
    WHERE Churn = 'Yes'
    GROUP BY Contract
)

SELECT
    Contract,
    ROUND(revenue_exposure, 2)
        AS revenue_exposure,
    ROUND(
        100.0 * revenue_exposure
        / SUM(revenue_exposure) OVER (), 2
    ) AS exposure_share_pct
FROM contract_exposure
ORDER BY revenue_exposure DESC;


-- 3. Rank customer segments by financial exposure

WITH segment_exposure AS (
    SELECT
        Contract,
        InternetService,
        COUNT(*) AS churned_customers,
        SUM(MonthlyCharges) AS revenue_exposure
    FROM customers
    WHERE Churn = 'Yes'
    GROUP BY Contract, InternetService
)

SELECT
    RANK() OVER (
        ORDER BY revenue_exposure DESC
    ) AS exposure_rank,
    Contract,
    InternetService,
    churned_customers,
    ROUND(revenue_exposure, 2)
        AS revenue_exposure,
    ROUND(
        100.0 * revenue_exposure
        / SUM(revenue_exposure) OVER (), 2
    ) AS exposure_share_pct
FROM segment_exposure
ORDER BY exposure_rank;


-- 4. Cumulative revenue exposure by customer segment

WITH segment_exposure AS (
    SELECT
        Contract,
        InternetService,
        SUM(MonthlyCharges) AS revenue_exposure
    FROM customers
    WHERE Churn = 'Yes'
    GROUP BY Contract, InternetService
)

SELECT
    Contract,
    InternetService,
    ROUND(revenue_exposure, 2)
        AS revenue_exposure,
    ROUND(
        SUM(revenue_exposure) OVER (
            ORDER BY revenue_exposure DESC,
                     Contract,
                     InternetService
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ), 2
    ) AS cumulative_exposure,
    ROUND(
        100.0 * SUM(revenue_exposure) OVER (
            ORDER BY revenue_exposure DESC,
                     Contract,
                     InternetService
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) / SUM(revenue_exposure) OVER (), 2
    ) AS cumulative_exposure_pct
FROM segment_exposure
ORDER BY revenue_exposure DESC,
         Contract,
         InternetService;