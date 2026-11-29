# Medicaid Pharmacy Spending Analysis

### North Carolina | 2024 | Healthcare Business Intelligence

## Project Overview

This independent healthcare analytics project examines pharmacy reimbursement and prescription utilization patterns within North Carolina Medicaid using publicly available CMS State Drug Utilization Data.

The objective is to identify medication reimbursement trends, evaluate potential spending drivers, assess reimbursement concentration, and develop data-driven business recommendations to support financial monitoring and decision-making.

## Tools and Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub
- Tableau (dashboard in development)

## Dataset

- **Source:** Centers for Medicare & Medicaid Services (CMS), State Drug Utilization Data
- **Reporting period:** 2024
- **Geographic scope:** North Carolina
- **Total records:** 147,875
- **Records included in analysis:** 75,838
- **Unique product names:** 1,786
- **Unique National Drug Codes:** 14,996

The dataset contains aggregated medication reimbursement and prescription utilization records across reporting quarters and Medicaid program types.

## Analytical Methodology

1. Created a PostgreSQL database and established the raw data table.
2. Imported publicly available CMS data.
3. Standardized text fields, converted data types, handled blank values, and created a North Carolina analytical subset.
4. Conducted data validation and assessed missing and suppressed records.
5. Performed exploratory data analysis using SQL.
6. Applied trend analysis, weighted-average calculations, concentration analysis, sensitivity analysis, segmentation, and program-level comparisons.
7. Exported analytical results and developed business recommendations.

## Executive Summary

| Key Performance Indicator | Result |
|---|---:|
| Total reported reimbursement | $3.53 billion |
| Total reported prescriptions | 19.82 million |
| Average reimbursement per prescription | $178.27 |
| Q1–Q4 reimbursement growth | 20.39% |
| Top 10 medication reimbursement share | 24.20% |
| Managed care reimbursement share | 82.40% |
| Analytical record inclusion rate | 51.29% |

## Business Questions and Findings

### Question 1: Which medications account for the highest total reimbursement?

Humira (CF) generated the highest reimbursement at $163.07 million, followed by Ozempic at $124.59 million and Biktarvy at $111.81 million.

The results also demonstrated that high reimbursement is not necessarily associated with high prescription volume. Certain medications generated substantial reimbursement despite relatively low utilization.

**Business Recommendation:** Prioritize monitoring high-reimbursement medications and investigate the relative contributions of prescription volume, reimbursement per prescription, and medication mix.

### Question 2: How did pharmacy reimbursement change throughout 2024?

Reimbursement increased in every quarter, rising from $810.53 million in Q1 to $975.80 million in Q4, representing an overall increase of 20.39%.

Q3 experienced the largest quarterly increase at 13.25%, equivalent to approximately $108.54 million.

Reimbursement also increased during Q2 despite a slight decline in prescription utilization, indicating that prescription volume alone did not explain reimbursement growth.

**Business Recommendation:** Establish quarterly reimbursement monitoring and investigate changes in medication utilization, reimbursement per prescription, and program-level expenditure to support financial forecasting.

### Question 3: Which medications have the highest average reimbursement per prescription?

Lumizyme recorded the highest average reimbursement per prescription at $92,032.94, generating approximately $1.10 million in reimbursement across 12 reported prescriptions.

A sensitivity analysis applying a minimum threshold of 100 prescriptions changed five of the original top 10 medications. Ravicti became the highest-ranked medication at $70,607.10 per prescription.

**Business Recommendation:** Evaluate reimbursement per prescription alongside total utilization. Monitor low-volume, high-reimbursement medications separately and account for differences in medication quantities, strengths, and formulations.

### Question 4: What percentage of reimbursement is concentrated among the top 10 medications?

The top 10 medications generated approximately $855.13 million in reimbursement, representing 24.20% of total observed reimbursement.

Approximately 0.56% of reported products accounted for nearly one-quarter of reimbursement.

**Business Recommendation:** Establish targeted financial monitoring for medications with substantial reimbursement exposure and evaluate opportunities for clinically appropriate cost-management strategies.

### Question 5: Which medications have high reimbursement relative to prescription utilization?

Medications were classified into four segments using median reimbursement and prescription volume as benchmarks.

The high-spend, low-utilization segment contained 287 products, generating approximately $371.23 million in reimbursement across 53,921 prescriptions.

This segment represented approximately 10.51% of total reimbursement despite accounting for only 0.27% of prescription utilization.

**Business Recommendation:** Develop differentiated monitoring strategies based on medication spending and utilization. Prioritize high-spend, high-utilization medications for financial planning and high-spend, low-utilization medications for targeted reimbursement investigation.

### Question 6: How does reimbursement differ between Medicaid program types?

Managed care accounted for 82.40% of total reimbursement, generating approximately $2.91 billion, while fee-for-service generated approximately $621.86 million.

Between Q2 and Q3, managed care reimbursement increased by 40.13%, while fee-for-service reimbursement declined by 58.28%.

The findings demonstrate a significant shift in the distribution of reported pharmacy reimbursement between Medicaid program types.

**Business Recommendation:** Investigate enrollment changes, program transitions, reporting practices, policy changes, and medication utilization to better understand the factors contributing to the observed reimbursement shift.

## Overall Business Recommendations

- Prioritize financial monitoring of high-reimbursement medications.
- Develop a dashboard to track reimbursement and utilization trends.
- Establish targeted monitoring for high-cost, low-utilization medications.
- Investigate program-level reimbursement shifts to improve forecasting.
- Strengthen data quality reporting and analytical transparency.

## Technical Skills Demonstrated

- Relational database management
- Data cleaning and transformation
- Data validation and quality assessment
- SQL aggregations and conditional filtering
- Common Table Expressions (CTEs)
- Window functions
- LAG and PARTITION BY
- CASE WHEN conditional logic
- Weighted-average calculations
- Cumulative percentage calculations
- Percentile calculations and segmentation
- Sensitivity analysis
- Business intelligence and analytical reporting

## Data Validation

Annual reimbursement and prescription totals were reconciled against quarterly totals, medication segmentation results, and Medicaid program comparisons.

The top 10 medication reimbursement totals and cumulative concentration calculations were also reconciled.

## Limitations

Approximately 48.71% of dataset records were excluded because reimbursement or prescription values were unavailable. Therefore, the findings represent reported observations included in the analysis rather than necessarily all North Carolina Medicaid pharmacy spending.

The dataset contains aggregated utilization records rather than individual patient-level claims. It does not establish patient-level outcomes, treatment appropriateness, actual drug acquisition costs, or net reimbursement after rebates.

Differences in medication strength, quantity, formulation, patient population, and program characteristics may affect comparisons.

The analysis is descriptive and does not establish causal relationships.

## Repository Organization

- `sql/` — Database creation, data cleaning, validation, and business analysis scripts.
- `results/` — Exported analytical results in CSV format.
- `README.md` — Project methodology, findings, and business recommendations.

## Conclusion

This project demonstrates the application of SQL and healthcare business intelligence techniques to a publicly available pharmacy reimbursement dataset.

The analysis identifies significant reimbursement trends, medication-level financial concentration, high-cost utilization patterns, and program-level differences that may support further investigation and strategic decision-making.

The project combines healthcare domain knowledge with technical analytical skills to transform structured data into meaningful business insights.

 



