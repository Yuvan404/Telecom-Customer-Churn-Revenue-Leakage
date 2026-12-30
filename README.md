# Telecom Customer Churn & Revenue Leakage Intelligence System

An end-to-end data analytics portfolio project using the fictional IBM Telco Customer Churn sample dataset to analyse customer churn, quantify revenue leakage, and recommend customer-retention actions.

## Business objective
Identify customer groups with elevated churn, understand the patterns associated with churn, and estimate the monthly revenue associated with customers who left.

## Dataset
- IBM Telco Customer Churn sample dataset
- 7,043 customer records and 21 original columns
- Fictional sample data; not live customer or company information.

## Tools
- **Excel:** data review, cleaning, pivot-table analysis, and what-if analysis
- **MySQL:** SQL analysis, aggregation, ranking, window functions, and a Power BI view
- **Power BI:** interactive executive-summary dashboard
- **DAX:** KPI measures

## Data preparation
- Reviewed customer IDs for duplicates.
- Identified 11 blank `TotalCharges` values, corresponding to zero-tenure customers, and replaced them with 0.
- Converted `TotalCharges` to a numeric data type.
- Created tenure groups and a churn flag for analysis.

## Key results
| KPI | Result |
|---|---:|
| Total customers | 7,043 |
| Churned customers | 1,869 |
| Overall churn rate | 26.54% |
| Total monthly revenue | 456,116.60 |
| Monthly revenue associated with churned customers | 139,130.85 |
| Annualized monthly revenue run-rate | 1,669,570.20 |
| Revenue lost as a share of monthly revenue | 30.50% |
| Average customer tenure | 32.37 months |

*The dataset does not specify a currency, so monetary values are shown without a currency symbol. Annualized revenue is the monthly revenue associated with churned customers multiplied by 12; it is a run-rate estimate, not a forecast.*

## Key business insights
1. **Contract risk:** Month-to-month customers have a 42.71% churn rate, compared with 11.27% for one-year and 2.83% for two-year contracts.
2. **Early churn:** Customers in the first 12 months have the highest tenure-group churn rate at 47.44%.
3. **Revenue leakage:** Churned customers account for 139,130.85 in monthly charges, approximately 30.50% of total monthly charges.

## Recommendations
- Test incentives that encourage suitable month-to-month customers to move to longer-term contracts.
- Improve onboarding and proactive support during the first year.
- Prioritize retention outreach using customer risk and value signals, and measure campaign outcomes.

## Repository structure
```text
01_Dataset/
  Raw_Data/
02_Excel/
03_MySQL/
04_PowerBI/
05_Documentation/
06_Images/
```

## Reproduction overview
1. Import `01_Dataset/Raw_Data/Telco_Customer_Churn_Raw.csv` into a MySQL table named `telco_churn`.
2. Apply the cleaning steps documented above (11 blank `TotalCharges` values set to 0; convert the column to numeric).
3. Run the SQL scripts in `03_MySQL/` in numerical order. The last script creates `vw_telco_analysis` for Power BI.
4. Review the Excel workbook in `02_Excel/`.
5. Open the Power BI report in `04_PowerBI/`. Its original data connection used a local MySQL instance; update the source connection and credentials when reproducing on another machine.

## Dashboard preview
Add a screenshot of the final dashboard to `06_Images/` and link it here when available.

## Limitations
- This is exploratory analysis of fictional sample data, not live telecom-company data.
- Observed associations do not establish causation.
- Revenue values are sample monthly charges, not audited financial results.
