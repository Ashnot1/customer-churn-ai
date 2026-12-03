# TELENOVA COMMUNICATIONS

## Customer Churn & Retention Strategy
### Executive Business Analysis Report

**Prepared by:** Ashton Mathew  
**Date:** December 2026  
**Project Type:** Independent Business Analytics Case Study  
**Audience:** Executive Leadership, Finance, Customer Retention and Operations

---

## 1. Executive Summary

Telenova Communications faces a significant customer retention challenge. Analysis of 7,043 historical customer records identified an observed churn rate of 26.54%, representing approximately $139,131 in monthly charges associated with customers who churned.

This project evaluates customer churn through descriptive analytics, customer segmentation, predictive machine learning, and financial simulation.

The analysis identified customer tenure, contract arrangements, internet service, and monthly charges as important characteristics associated with churn.

A predictive classification model achieved a ROC-AUC of 0.8421 on the held-out test dataset. At the selected 30% classification threshold, the model identified 75.40% of observed churners.

A simulated retention campaign targeting 500 customers generated an estimated base-case ROI of 55.90%, with a modeled net financial benefit of $6,987.49.

The recommended next step is a controlled retention pilot to validate intervention effectiveness, customer prioritization, and financial assumptions before operational implementation.

All financial projections are hypothetical and do not represent realized business results.

## 2. Business Problem

Customer churn reduces recurring revenue and can negatively impact customer lifetime value, acquisition efficiency, and long-term profitability.

Retention resources are limited. Management must determine:

- Which customer segments require additional attention?
- Which customers should be prioritized for retention interventions?
- How much should the company spend on retention?
- Can predictive analytics improve the allocation of retention resources?
- Under what conditions would a retention campaign be financially viable?

The proposed solution integrates historical business analysis with predictive customer risk scoring and financial decision-support modeling.

## 3. Current Business Performance

| Business Metric | Result |
|---|---:|
| Total Customers Analyzed | 7,043 |
| Observed Churned Customers | 1,869 |
| Observed Retained Customers | 5,174 |
| Observed Churn Rate | 26.54% |
| Total Monthly Customer Charges | $456,116.60 |
| Monthly Charges Associated with Churned Customers | $139,130.85 |
| Average Customer Tenure | 32.37 months |
| Average Monthly Charge | $64.76 |

The historical churn rate indicates that approximately one in four customers in the dataset discontinued their service.

Monthly charges associated with churned customers represent historical financial exposure, not a verified forecast of future monthly losses.

## 4. Key Business Findings

### 4.1 Contract Arrangements

Month-to-month customers demonstrated substantially higher observed churn rates than customers with longer-term contracts.

| Contract Type | Observed Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.83% |

Month-to-month customers also accounted for approximately $120,847 in monthly charges associated with historical churn.

Management should investigate whether contract flexibility, customer engagement, pricing, or competing service offerings contribute to this pattern.

### 4.2 Customer Tenure

| Customer Tenure | Observed Churn Rate |
|---|---:|
| 0–6 months | 52.94% |
| 7–12 months | 35.89% |
| 13–24 months | 28.71% |
| 25–48 months | 20.39% |
| 49–72 months | 9.51% |

Customers within their first six months demonstrated the highest observed churn rate.

This finding supports investigating customer onboarding, early service satisfaction, and proactive engagement initiatives.

### 4.3 Internet Service

| Internet Service | Observed Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 18.96% |
| No internet service | 7.40% |

Fiber optic customers exhibited elevated historical churn.

Management should investigate service reliability, competitive pricing, customer support experiences, and perceived service value.

The dataset does not establish which of these factors caused the observed difference.

### 4.4 Combined Customer Segments

Customers with month-to-month contracts and fiber optic internet service demonstrated an observed churn rate of 54.61%.

This segment accounted for approximately 72.22% of the monthly charges associated with historical churn.

The combination represents a high-priority segment for further customer research and retention experimentation.

## 5. Predictive Customer Retention Intelligence

A supervised machine learning model was developed to identify customer characteristics associated with historical churn and generate individual risk scores.

### Model Performance

| Performance Metric | Result |
|---|---:|
| ROC-AUC | 0.8421 |
| Selected Classification Threshold | 30.00% |
| Accuracy | 74.95% |
| Precision | 51.93% |
| Recall | 75.40% |
| F1 Score | 61.50% |

The selected classification threshold prioritizes identifying more potential churners at the expense of additional false positive predictions.

At a 50% threshold, recall decreases to 55.88%, while precision increases to 65.72%.

The preferred threshold should ultimately reflect intervention costs, operational capacity, and the consequences of incorrect customer classifications.

### Most Influential Predictive Features

1. Customer tenure
2. Internet service
3. Contract type
4. Monthly charges
5. Total charges

Feature importance identifies predictive contribution rather than causal relationships.

### Customer Risk Distribution

| Predicted Risk Category | Customers |
|---|---:|
| Critical | 1,043 |
| High | 1,620 |
| Moderate | 710 |
| Low | 3,670 |

The historical customer population contains 2,663 customers classified as high or critical risk.

These classifications are exploratory historical model outputs and have not been validated as prospective risk forecasts.

## 6. Proposed Retention Campaign

The proposed campaign allocates limited retention resources according to estimated customer churn risk and recurring monthly revenue.

The financial simulation identifies 1,235 eligible customers and prioritizes 500 for hypothetical retention interventions.

### Base-Case Assumptions

| Financial or Operational Assumption | Value |
|---|---:|
| Customers Targeted | 500 |
| Average Intervention Cost | $25 |
| Intervention Success Rate | 20% |
| Additional Retention Duration | 6 months |
| Contribution Margin | 60% |
| Total Campaign Budget | $12,500 |

Intervention success is defined as the assumed proportion of otherwise-churning customers successfully retained.

These assumptions are illustrative and require validation through actual campaign data.

## 7. Estimated Financial Impact

| Financial Metric | Estimated Value |
|---|---:|
| Expected Customers Saved | 61.34 |
| Potential Revenue Preserved | $32,479.14 |
| Contribution Benefit | $19,487.49 |
| Campaign Cost | $12,500.00 |
| Net Financial Benefit | $6,987.49 |
| Estimated Return on Investment | 55.90% |
| Break-even Intervention Success Rate | 12.83% |

### Financial Interpretation

Under the base-case assumptions, the campaign generates approximately $1.56 in contribution benefit for every $1.00 of campaign expenditure.

After recovering campaign costs, the estimated net benefit is approximately $0.56 per dollar spent.

The campaign requires an intervention success rate of approximately 12.83% to recover its modeled costs.

The assumed intervention success rate of 20% exceeds the break-even requirement by 7.17 percentage points.

These figures exclude additional implementation costs that may arise from deploying and maintaining the predictive system.

## 8. Financial Risk and Scenario Analysis

Three hypothetical financial scenarios were evaluated.

| Scenario | Estimated ROI |
|---|---:|
| Conservative | -76.8% |
| Base | 55.9% |
| Optimistic | 411.5% |

The substantial variation between scenarios demonstrates that financial outcomes depend heavily on operational and financial assumptions.

The conservative scenario produces a significant modeled loss, while the optimistic scenario assumes more favorable intervention and financial conditions.

### Sensitivity Analysis

The financial simulation evaluated 49 combinations of intervention success rate and cost per targeted customer.

Selected results are presented below.

| Success Rate | $20 Cost | $25 Cost | $30 Cost |
|---|---:|---:|---:|
| 10% | -2.6% | -22.1% | -35.0% |
| 15% | 46.2% | 16.9% | -2.6% |
| 20% | 94.9% | 55.9% | 29.9% |
| 25% | 143.6% | 94.9% | 62.4% |
| 30% | 192.3% | 133.8% | 94.9% |

Management should closely monitor campaign costs and intervention effectiveness before expanding retention activities.

These scenario results are not statistical confidence intervals or guaranteed financial outcomes.

## 9. Incremental Modeled Value of Predictive Analytics

Five targeting strategies were evaluated under consistent base-case financial assumptions.

| Targeting Strategy | Estimated ROI |
|---|---:|
| AI Financial Targeting | 55.90% |
| AI Probability Targeting | 47.33% |
| Revenue-Based Targeting | 40.21% |
| Random Selection | 9.59% |
| Traditional Business Rules | 0.93% |

The random selection benchmark was evaluated across 1,000 simulations.

Financially weighted AI targeting generated:

- A modeled ROI improvement of 46.31 percentage points relative to random selection.
- An incremental modeled net financial benefit of $5,788.82.

The findings illustrate how combining customer risk and financial value can improve modeled resource allocation.

However, because the simulation uses model-generated churn scores to calculate expected financial outcomes, the comparison does not independently validate the superiority of AI targeting in an actual retention campaign.

## 10. Strategic Business Recommendations

### Recommendation 1: Improve Early Customer Engagement

Investigate the causes of elevated churn among customers within their first six months.

Potential initiatives include:

- Structured customer onboarding
- Proactive service satisfaction assessments
- Early technical support outreach
- Personalized account reviews

### Recommendation 2: Review Month-to-Month Customer Retention

Evaluate the effectiveness of targeted incentives and service improvements for customers with month-to-month contracts.

Potential interventions should be tested for profitability rather than implemented through indiscriminate discounting.

### Recommendation 3: Investigate Fiber Optic Customer Experience

Conduct additional customer research to determine whether pricing, service quality, support experiences, or competitive offerings contribute to elevated churn.

### Recommendation 4: Adopt Financially Informed Risk Prioritization

Evaluate customer churn risk alongside expected customer financial value when allocating limited retention resources.

The model should support human decision-making rather than automatically determine customer treatment.

### Recommendation 5: Conduct a Controlled Retention Pilot

Validate the proposed intervention strategy through a randomized controlled pilot before scaling.

The pilot should compare actual retention outcomes between intervention and control groups.

## 11. Proposed Implementation Roadmap

| Phase | Proposed Activities | Indicative Timeline |
|---|---|---|
| 1. Preparation | Validate data quality, model suitability, governance, and campaign assumptions | Weeks 1–2 |
| 2. Pilot Design | Define customer eligibility, intervention types, budget, and control group | Weeks 3–4 |
| 3. Pilot Launch | Execute controlled customer retention interventions | Weeks 5–8 |
| 4. Monitoring | Track costs, customer responses, retention, and demographic outcomes | Weeks 9–12 |
| 5. Initial Evaluation | Review early campaign results and determine next steps | Week 13 |
| 6. Financial Validation | Assess sustained retention and contribution benefit | Following six-month observation period |

This roadmap is illustrative. Actual implementation timelines depend on organizational resources, data availability, and operational requirements.

A full rollout should not be approved solely on early campaign response metrics.

## 12. Business Performance Monitoring

Management should establish a performance framework that includes:

| KPI | Business Purpose |
|---|---|
| Observed Churn Rate | Monitor overall customer retention |
| Incremental Retention Lift | Measure intervention effectiveness relative to a control group |
| Intervention Cost per Customer | Control campaign expenditure |
| Cost per Incremental Customer Saved | Evaluate campaign efficiency |
| Revenue Preserved | Estimate incremental revenue retained |
| Contribution Benefit | Measure profitability before campaign costs |
| Net Financial Benefit | Evaluate financial value after costs |
| Campaign ROI | Assess return on campaign expenditure |
| Model Recall and Precision | Monitor predictive performance |
| Demographic Performance Differences | Identify potential fairness concerns |

Performance reporting should distinguish observed outcomes from model-generated estimates.

## 13. Responsible AI and Risk Management

A preliminary fairness assessment evaluated model performance across gender and senior citizen groups.

Differences were observed in model precision, recall, and customer flagging rates.

More substantial performance differences were identified between senior and non-senior customers.

Before operational deployment, management should:

- Investigate demographic performance differences.
- Validate model calibration and prospective performance.
- Establish appropriate human oversight.
- Monitor customer treatment and intervention outcomes.
- Protect customer information and restrict unnecessary data access.
- Establish procedures for model monitoring and periodic reassessment.
- Confirm compliance with applicable organizational and legal requirements.

The preliminary fairness assessment does not establish that the model is free from bias.

## 14. Project Limitations

The analytical findings are subject to the following limitations:

- The source dataset represents a historical customer snapshot.
- Observed relationships do not establish causation.
- Prospective churn prediction has not been validated.
- Intervention effectiveness is assumed rather than experimentally measured.
- Additional retention duration and contribution margin are hypothetical.
- Financial simulations do not represent actual campaign results.
- Targeting comparisons rely on predicted churn scores.
- The financial model excludes some potential implementation and maintenance costs.
- External model validation has not been performed.
- Demographic fairness assessment remains preliminary.

The dataset is consistent with the IBM Telco Customer Churn sample dataset. Its original download location and redistribution permissions have not been independently confirmed.

Telenova Communications is fictional, and this report is an independent portfolio case study.

## 15. Conclusion

The analysis demonstrates how descriptive, diagnostic, predictive, and prescriptive analytics can be combined into an integrated customer retention decision-support framework.

Historical customer analysis identified meaningful differences in churn across customer tenure, contract arrangements, and internet service.

Predictive modeling provided a mechanism for estimating customer churn risk, while financial simulation illustrated the potential economics of alternative retention strategies.

Under the specified base-case assumptions, financially weighted customer targeting produced an estimated ROI of 55.90% and a modeled net financial benefit of $6,987.49.

The recommended management decision is to investigate the identified churn patterns and evaluate the proposed retention strategy through a controlled pilot before committing to broader implementation.

---

**Prepared by Ashton Mathew**

Independent Business Analytics Portfolio Project

December 2026
