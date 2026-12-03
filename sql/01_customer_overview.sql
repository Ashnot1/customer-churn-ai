-- TELENOVA COMMUNICATIONS
-- Customer Retention Intelligence
-- 01: Executive Customer Overview
-- Database: SQLite
-- Table: customers

-- Total customers, churn count and churn rate

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END)
        AS retained_customers,
    ROUND(
        100.0 * SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) / COUNT(*), 2
    ) AS churn_rate_pct
FROM customers;


-- Customer financial overview

SELECT
    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge,
    ROUND(AVG(tenure), 2)
        AS average_customer_tenure,
    ROUND(SUM(MonthlyCharges), 2)
        AS total_monthly_charges,
    ROUND(SUM(
        CASE WHEN Churn = 'Yes'
        THEN MonthlyCharges ELSE 0 END
    ), 2) AS churn_revenue_exposure
FROM customers;


-- Compare churned and retained customers

SELECT
    Churn AS churn_status,
    COUNT(*) AS customer_count,
    ROUND(AVG(tenure), 2) AS average_tenure,
    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge,
    ROUND(SUM(MonthlyCharges), 2)
        AS total_monthly_charges
FROM customers
GROUP BY Churn;