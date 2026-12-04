# AI-Powered Customer Churn & Retention Intelligence

## Interactive Tableau Dashboards

[View the Interactive Tableau Dashboards][View the Interactive Tableau Dashboards] (https://public.tableau.com/views/AI-PoweredCustomerChurnRetentionIntelligence/ExecutiveChurnOverview?:showVizHome=no)

The Tableau workbook contains three interactive dashboards:

- Executive Customer Churn Overview
- AI Retention Intelligence
- Retention Strategy & Financial Impact

The analysis uses IBM's fictional telecommunications
sample dataset. Published dashboards contain aggregate
analytical results, and projected financial outcomes
are based on modeled campaign assumptions.

### Telenova Communications | End-to-End Business Analytics Project

An end-to-end business analytics solution integrating SQL, Python, machine learning, Tableau, and financial modeling to investigate customer churn, identify at-risk customers, and evaluate targeted retention strategies.

## Executive Summary

Customer churn represents a significant financial and operational challenge for telecommunications companies. This project develops a data-driven decision-support solution for Telenova Communications, a fictional telecommunications provider, to understand churn patterns, prioritize retention opportunities, and evaluate the potential financial impact of customer interventions.

The project integrates descriptive, diagnostic, predictive, and prescriptive analytics into a unified business intelligence solution.

### Key Results

| Metric | Result |
|---|---:|
| Customers Analyzed | 7,043 |
| Observed Churn Rate | 26.54% |
| Historical Monthly Churn Revenue Exposure | $139,130.85 |
| High and Critical Risk Customers | 2,663 |
| Predictive Model ROC-AUC | 0.8421 |
| Churn Recall at Selected Threshold | 75.40% |
| Estimated Retention Campaign ROI | 55.90% |
| Modeled Net Financial Benefit | $6,987.49 |
| Incremental Modeled AI Benefit vs. Random Targeting | $5,788.82 |

All financial projections are hypothetical simulations, not realized business outcomes.

## 1. Business Problem

Telecommunications providers must allocate limited retention resources while identifying customers who are most likely to discontinue their services.

Traditional retention strategies may rely on broad customer segments, simple business rules, or random customer selection. These approaches may overlook differences in individual churn risk and financial value.

This project investigates how predictive analytics can support more informed customer retention decisions.

### Business Objectives

- Quantify historical customer churn and associated revenue exposure.
- Identify customer segments with elevated churn rates.
- Develop a predictive customer churn classification model.
- Assess model performance and interpret influential features.
- Prioritize customers according to estimated churn risk and financial exposure.
- Evaluate the economics of targeted retention campaigns.
- Communicate actionable business insights through interactive dashboards.

## 2. Project Architecture

The analytical workflow follows a structured business intelligence lifecycle:

Data Acquisition
→ Data Quality Assessment
→ Data Cleaning
→ SQL Business Analysis
→ Exploratory Data Analysis
→ Predictive Modeling
→ Model Evaluation and Explainability
→ Customer Risk Scoring
→ Financial Simulation
→ Tableau Dashboards
→ Strategic Recommendations

## 3. Technology Stack

| Technology | Application |
|---|---|
| Python | Data preparation, analytics, modeling, simulation |
| pandas | Data manipulation and transformation |
| NumPy | Numerical calculations |
| SQLite | Relational data storage and SQL analysis |
| SQL | Business metrics, segmentation, financial exposure |
| scikit-learn | Machine learning and model evaluation |
| Matplotlib | Analytical visualizations |
| Seaborn | Statistical visualizations and sensitivity analysis |
| Tableau | Interactive business intelligence dashboards |
| Jupyter Notebook | Analytical development and documentation |
| Visual Studio Code | Development environment |
| Git and GitHub | Version control and project distribution |

## 4. Dataset Description

The project uses a telecommunications customer churn dataset consistent with the IBM Telco Customer Churn sample dataset.

The original dataset contains 7,043 customer records and 21 fields covering:

- Customer demographics
- Account characteristics
- Customer tenure
- Contract arrangements
- Telecommunications services
- Internet subscriptions
- Monthly and total charges
- Historical churn status

### Dataset Reference Sources

- IBM: https://github.com/IBM/telco-customer-churn-on-icp4d
- Kaggle: https://www.kaggle.com/datasets/blastchar/telco-customer-churn

The original download location and applicable redistribution terms have not been independently confirmed.

Customer-level datasets and derived individual predictions are excluded from the planned public repository pending redistribution review.

Telenova Communications is a fictional company created for this independent portfolio project.

## 5. SQL Business Analysis

A SQLite database was developed to support structured customer analytics.

Four standalone SQL scripts address distinct business objectives:

| SQL Script | Business Objective |
|---|---|
| 01_customer_overview.sql | Customer population, churn rate, and financial overview |
| 02_churn_segmentation.sql | Churn patterns across customer segments |
| 03_revenue_exposure.sql | Financial exposure and segment contribution |
| 04_customer_retention_analysis.sql | Business-rule-based retention prioritization |

SQL techniques include:

- Aggregate functions
- Conditional aggregation
- CASE expressions
- GROUP BY and HAVING
- Common table expressions
- Window functions
- Customer ranking
- Cumulative financial contribution analysis

## 6. Exploratory Data Analysis

Exploratory analysis identified substantial differences in churn across customer characteristics.

### Churn by Contract

| Contract | Observed Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.83% |

### Churn by Internet Service

| Internet Service | Observed Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 18.96% |
| No internet service | 7.40% |

### Churn by Customer Tenure

| Tenure | Observed Churn Rate |
|---|---:|
| 0–6 months | 52.94% |
| 7–12 months | 35.89% |
| 13–24 months | 28.71% |
| 25–48 months | 20.39% |
| 49–72 months | 9.51% |

The analysis indicates that customers with shorter tenure, month-to-month contracts, and fiber optic service warrant further retention investigation.

These relationships are observational and do not establish causation.

## 7. Predictive Modeling

A supervised machine learning workflow was developed to estimate customer churn risk.

The modeling process includes:

- Feature preparation
- Training and test dataset separation
- Classification model development
- Model performance evaluation
- Classification threshold analysis
- Feature importance assessment
- Customer-level risk scoring

### Model Performance

Performance was evaluated using a held-out test dataset.

| Metric | 30% Threshold | 50% Threshold |
|---|---:|---:|
| Accuracy | 74.95% | 80.55% |
| Precision | 51.93% | 65.72% |
| Recall | 75.40% | 55.88% |
| F1 Score | 61.50% | 60.40% |
| ROC-AUC | 0.8421 | 0.8421 |

### Threshold Selection

A 30% classification threshold was selected to prioritize identifying potentially at-risk customers.

Compared with the conventional 50% threshold, this decision increases recall while reducing precision.

The trade-off reflects the business objective of identifying more potential churners, subject to intervention costs and operational capacity.

The selected threshold has not been validated through a live retention campaign.

## 8. Model Explainability

Feature importance was assessed using the decrease in ROC-AUC associated with feature permutation.

| Feature | Mean Decrease in ROC-AUC |
|---|---:|
| Customer Tenure | 0.1705 |
| Internet Service | 0.0377 |
| Contract | 0.0344 |
| Monthly Charges | 0.0320 |
| Total Charges | 0.0144 |

Customer tenure emerged as the most influential feature in the evaluated model.

Feature importance measures predictive contribution rather than causal impact.

### Customer Risk Distribution

| Risk Category | Customers |
|---|---:|
| Critical | 1,043 |
| High | 1,620 |
| Moderate | 710 |
| Low | 3,670 |

These scores summarize the historical dataset and should not be interpreted as validated future churn forecasts.

## 9. Retention Strategy and Financial Modeling

A financial simulation was developed to evaluate the potential economic impact of targeted retention campaigns.

Customer prioritization incorporates estimated churn probability and monthly customer charges.

### Base-Case Financial Assumptions

| Assumption | Value |
|---|---:|
| Eligible Customers | 1,235 |
| Campaign Capacity | 500 customers |
| Intervention Cost | $25 per customer |
| Intervention Success Rate | 20% |
| Additional Retention Period | 6 months |
| Contribution Margin | 60% |

The intervention success rate represents the assumed proportion of otherwise-churning customers successfully retained through intervention.

### Simulated Financial Results

| Metric | Result |
|---|---:|
| Expected Customers Saved | 61.34 |
| Potential Revenue Preserved | $32,479.14 |
| Contribution Benefit | $19,487.49 |
| Campaign Cost | $12,500.00 |
| Net Financial Benefit | $6,987.49 |
| Estimated ROI | 55.90% |
| Break-even Intervention Success Rate | 12.83% |

Estimated ROI is calculated as net financial benefit divided by total campaign cost.

Expected customers saved represents a modeled expected value rather than an observed customer count.

## 10. Financial Scenario and Sensitivity Analysis

Three financial scenarios were evaluated to assess uncertainty in retention campaign economics.

| Scenario | Estimated ROI |
|---|---:|
| Conservative | -76.8% |
| Base | 55.9% |
| Optimistic | 411.5% |

A sensitivity analysis evaluated 49 combinations of intervention success rate and campaign cost.

The analysis demonstrates that financial viability depends substantially on intervention effectiveness, campaign costs, retention duration, and contribution margin.

The scenarios are illustrative assumptions, not statistical forecasts or guaranteed outcomes.

## 11. Customer Targeting Strategy Comparison

Five customer targeting approaches were evaluated under consistent base-case financial assumptions.

| Targeting Strategy | Estimated ROI |
|---|---:|
| AI Financial Targeting | 55.90% |
| AI Probability Targeting | 47.33% |
| Revenue-Based Targeting | 40.21% |
| Random Selection | 9.59% |
| Business Rules | 0.93% |

The random selection benchmark was evaluated across 1,000 simulations.

All five targeting strategies are evaluated within the same eligible customer population, which was previously screened using model-generated churn risk scores. Consequently, the incremental financial benefit demonstrates the modeled value of financially informed prioritization within an AI-screened population, rather than an independently validated comparison between AI and non-AI retention programs.

### Incremental Modeled Value of AI

- ROI improvement over random targeting: 46.31 percentage points.
- Incremental net financial benefit: $5,788.82.

Under the specified assumptions, financially weighted AI targeting produced the highest modeled ROI among the evaluated strategies.

Because the simulation uses model-generated churn scores to estimate financial outcomes, these results do not independently establish real-world superiority or causal intervention effectiveness.

## Tableau Business Intelligence Dashboards

Three interconnected Tableau dashboards were developed to translate customer analytics, predictive modeling, and financial simulations into actionable business insights.

### Dashboard 1 — Executive Customer Churn Overview

Provides executive-level visibility into customer churn, historical revenue exposure, and high-risk customer segments.

![Executive Customer Churn Overview](dashboards/images/executive_churn_overview.png)

**Key insights:**
- 7,043 customer records analyzed.
- 26.54% observed customer churn rate.
- $139,131 in monthly charges associated with historical churn.
- Month-to-month customers exhibited a 42.71% churn rate.
- Customers within their first six months exhibited a 52.94% churn rate.

### Dashboard 2 — AI Customer Retention Intelligence

Translates logistic regression model predictions into customer risk classifications and financially informed retention prioritization.

![AI Customer Retention Intelligence](dashboards/images/ai_retention_intelligence.png)

**Key insights:**
- ROC-AUC of 0.8421 on 1,409 held-out customer records.
- Churn recall of 75.40% at the selected classification threshold.
- Precision of 51.93% at a 30% classification threshold.
- Customer tenure was the strongest predictive feature.
- Financial prioritization combines predicted churn probability with monthly subscription revenue.

### Dashboard 3 — Retention Strategy & Financial Impact

Evaluates the modeled financial viability of targeted retention campaigns through scenario analysis, sensitivity analysis, and strategy comparisons.

![Retention Strategy and Financial Impact](dashboards/images/retention_financial_impact.png)

**Key insights:**
- 55.90% estimated base-case campaign ROI.
- $6,987 in modeled net financial benefit.
- Approximately 61 expected customer saves.
- 12.83% break-even intervention success rate.
- $5,789 in incremental modeled net benefit compared with random targeting.
- Five customer targeting strategies evaluated.

**Disclaimer:** Financial projections represent hypothetical simulations based on historical customer data and assumed intervention effectiveness. They do not represent realized business outcomes.

Static dashboard previews are provided for portfolio demonstration. Individual customer records are excluded from these previews.

## 13. Responsible AI and Model Limitations

The project includes a preliminary demographic fairness assessment using the held-out test dataset.

Model performance was evaluated across gender and senior citizen groups.

Differences in recall, precision, and customer flagging rates were observed, with more substantial disparities between senior and non-senior customers.

These findings warrant further investigation before operational deployment.

### Key Limitations

- The dataset represents a historical customer snapshot.
- Historical churn relationships do not establish causal effects.
- Model probabilities have not been validated as prospective churn forecasts.
- Intervention success rates are hypothetical.
- Retention duration and contribution margin are assumed.
- Financial outcomes have not been validated through a live campaign.
- The targeting simulation does not independently demonstrate real-world AI effectiveness.
- Demographic fairness assessment is preliminary.
- External validation and ongoing model monitoring would be required before deployment.

## 14. Strategic Business Recommendations

### Prioritize Financially Weighted Customer Risk

Evaluate customer churn probability alongside recurring customer revenue when allocating limited retention resources.

### Investigate Early Customer Churn

Develop targeted onboarding and engagement initiatives for customers within their first six months of service.

### Review Month-to-Month Contract Retention

Test appropriate incentives and service improvements for customers with flexible contract arrangements.

### Conduct a Controlled Retention Pilot

Use a randomized control group to estimate the incremental effectiveness of customer interventions before scaling.

### Monitor Financial and Operational Performance

Track actual campaign costs, retention outcomes, contribution benefit, customer experience, and demographic performance differences.

## 15. Repository Structure

   customer-churn-ai/
├── dashboards/
│   └── images/
├── data/
│   ├── raw/
│   ├── processed/
│   └── public/
├── licenses/
│   └── IBM-DATASET-LICENSE.txt
├── models/
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_sql_business_analysis.ipynb
│   ├── 03_exploratory_data_analysis.ipynb
│   ├── 04_predictive_modeling.ipynb
│   └── 05_retention_strategy_roi.ipynb
├── reports/
│   └── executive_business_report.md
├── scripts/
│   └── prepare_public_data.py
├── sql/
│   ├── 01_customer_overview.sql
│   ├── 02_churn_segmentation.sql
│   ├── 03_revenue_exposure.sql
│   └── 04_customer_retention_analysis.sql
├── .gitignore
├── requirements.txt
└── README.md

This represents the local development structure. Customer-level data, generated models, virtual environments, databases, and packaged Tableau workbooks are excluded from the planned public repository.

## 16. Reproducing the Analysis

### Development Environment

The original analytical workflow was developed and tested using Python 3.9.6.

Python 3.9 is no longer supported. A supported Python environment is recommended for future development, subject to dependency compatibility testing.

### Environment Setup

From the project root:

   python3 -m venv .venv
    source .venv/bin/activate
    python -m pip install -r requirements.txt

    mkdir -p data/raw data/processed data/public models

### Dataset Setup

Obtain an appropriately licensed copy of the matching 21-field telecommunications customer churn dataset.

Create the data directories if necessary and place the source file at:

    data/raw/telco_churn.csv

### Notebook Execution

Launch Jupyter:

    jupyter notebook

Execute the five notebooks sequentially, starting with 01_data_exploration.ipynb.

Run the notebooks with their expected working directory and relative file paths.

The notebooks generate analytical datasets, database files, model artifacts, and financial simulation outputs.

Public notebook versions have saved execution outputs removed as a data governance precaution.

Reproduction from a fresh environment and independently acquired dataset remains subject to compatibility and data availability checks.

### SQL Execution

After generating the SQLite database, execute the standalone SQL scripts from the project root.

Example:

    sqlite3 -header -column data/processed/customer_churn.db < sql/01_customer_overview.sql


### Dataset Attribution

- **Dataset:** IBM Telco Customer Churn
- **Source:** https://github.com/IBM/telco-customer-churn-on-icp4d
- **Original dataset:** 7,043 customer records and 21 fields
- **Source repository license:** Apache License 2.0
- **Verification date:** December 3, 2026

The source dataset used in this project was verified against
IBM's published dataset using Python and pandas. The comparison
confirmed identical dimensions, column names, and parsed data values.

This project is an independent business analytics portfolio
case study. Telenova Communications is a fictional company
created for demonstration purposes.

The original customer-level dataset and individually scored
customer records are excluded from public project deliverables.
Public-facing dashboards use aggregate statistics, model
performance metrics, and simulated financial outcomes.


## 17. Conclusion

This project demonstrates how descriptive, diagnostic, predictive, and prescriptive analytics can be integrated into a business decision-support solution.

By combining customer churn analysis, machine learning, financial simulation, and business intelligence dashboards, the project illustrates how analytical insights can inform customer retention decisions and resource allocation.

The proposed retention strategy requires prospective validation before operational implementation.

---

Developed by Ashton Mathew

Independent Business Analytics Portfolio Project
