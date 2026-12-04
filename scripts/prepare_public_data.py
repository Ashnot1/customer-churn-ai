"""
Prepare aggregate datasets for public-facing Tableau dashboards.
Individual customer records are not included in the exports.
"""

from pathlib import Path
import pandas as pd

# 1. Configure project paths

ROOT = Path(__file__).resolve().parents[1]

SOURCE = ROOT / "data/processed/customer_churn_scored.csv"
OUTPUT = ROOT / "data/public"

OUTPUT.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(SOURCE)

assert df["customerID"].is_unique
assert df["ChurnFlag"].isin([0, 1]).all()

# 2. Recreate customer tenure groups

df["Tenure Group"] = pd.cut(
    df["tenure"],
    bins=[-1, 6, 12, 24, 48, 72],
    labels=[
        "0-6 Months",
        "7-12 Months",
        "13-24 Months",
        "25-48 Months",
        "49-72 Months"
    ]
)

assert df["Tenure Group"].notna().all()

# 3. Calculate historical churn revenue exposure

df["Churn Revenue Exposure"] = (
    df["MonthlyCharges"] * df["ChurnFlag"]
)

# 4. Executive KPI summary

executive_kpis = pd.DataFrame([{
    "Total Customers": len(df),
    "Churned Customers": df["ChurnFlag"].sum(),
    "Observed Churn Rate": df["ChurnFlag"].mean(),
    "Revenue Exposure": df["Churn Revenue Exposure"].sum(),
    "High and Critical Risk": df["RiskCategory"]
        .isin(["High", "Critical"]).sum()
}])

# 5. Reusable customer segmentation function

def summarize_segment(data, column):
    summary = (
        data.groupby(column, observed=True)
        .agg(
            Customers=("customerID", "count"),
            Churned_Customers=("ChurnFlag", "sum"),
            Churn_Rate=("ChurnFlag", "mean"),
            Revenue_Exposure=("Churn Revenue Exposure", "sum")
        )
        .reset_index()
    )

    return summary


# 6. Aggregate churn by contract

contract_summary = summarize_segment(
    df, "Contract"
)

# 7. Aggregate churn by internet service

internet_summary = summarize_segment(
    df, "InternetService"
)

# 8. Aggregate churn by tenure

tenure_summary = summarize_segment(
    df, "Tenure Group"
)

# 9. Aggregate revenue exposure

revenue_summary = (
    contract_summary[
        ["Contract", "Revenue_Exposure"]
    ]
    .sort_values("Revenue_Exposure", ascending=False)
)

# 10. Aggregate customer risk distribution

risk_summary = (
    df.groupby("RiskCategory")
    .agg(
        Customers=("customerID", "count")
    )
    .reset_index()
)

risk_order = ["Critical", "High", "Moderate", "Low"]

risk_summary["RiskCategory"] = pd.Categorical(
    risk_summary["RiskCategory"],
    categories=risk_order,
    ordered=True
)

risk_summary = risk_summary.sort_values(
    "RiskCategory"
)

# 11. Validate aggregate customer counts

for summary in [
    contract_summary,
    internet_summary,
    tenure_summary,
    risk_summary
]:
    assert summary["Customers"].sum() == len(df)

# 12. Export aggregate datasets

datasets = {
    "public_executive_kpis.csv": executive_kpis,
    "public_churn_by_contract.csv": contract_summary,
    "public_churn_by_internet.csv": internet_summary,
    "public_churn_by_tenure.csv": tenure_summary,
    "public_revenue_by_contract.csv": revenue_summary,
    "public_risk_distribution.csv": risk_summary
}

for filename, dataset in datasets.items():

    assert "customerID" not in dataset.columns

    dataset.to_csv(
        OUTPUT / filename,
        index=False
    )

    print(f"Exported {filename}: {len(dataset)} rows")

# 13. Display validation results

print("\nEXECUTIVE KPI VALIDATION")
print(executive_kpis.T)

print("\nCONTRACT SUMMARY")
print(contract_summary.to_string(index=False))

print("\nINTERNET SERVICE SUMMARY")
print(internet_summary.to_string(index=False))

print("\nTENURE SUMMARY")
print(tenure_summary.to_string(index=False))

print("\nRISK DISTRIBUTION")
print(risk_summary.to_string(index=False))

print("\nAggregate dataset generation complete.")
