# Medicaid Pharmacy Spending Analysis

### North Carolina | 2024 |

## Project Overview

This SQL project examines pharmacy reimbursement and prescription utilization patterns within North Carolina Medicaid using publicly available State Drug Utilization Data from the Centers for Medicare & Medicaid Services (CMS).

The objective of this project is to analyze pharmacy reimbursement trends, identify medications contributing to overall expenditures, evaluate reimbursement relative to prescription utilization, and compare spending across Medicaid program types.

Through five business questions, this project demonstrates the application of SQL, data validation, relational database concepts, and data visualization to generate actionable business insights that may support financial monitoring and decision-making within the pharmacy benefits industry.

## Tools and Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- Tableau
- GitHub

## Dataset

- **Source:** Centers for Medicare & Medicaid Services (CMS), State Drug Utilization Data
- **Reporting period:** 2024
- **Geographic scope:** North Carolina
- **Total records:** 147,875
- **Records included in analysis:** 75,838
- **Unique product names:** 1,786
- **Unique National Drug Codes (NDCs):** 14,996

The dataset contains aggregated pharmacy reimbursement and prescription utilization records across reporting quarters, medications, and Medicaid program types.

## Analytical Methodology

1. **Data Collection:** Obtained raw data from the CMS website.

2. **Database Creation:** Created a PostgreSQL database using pgAdmin 4, established a raw data table, and imported the original dataset.

3. **Data Cleaning and Transformation:** Standardized text fields, converted data types, handled blank values, and created a cleaned dataset specific to North Carolina.

4. **Data Validation:** Reviewed record counts, reporting periods, missing values, and suppressed records to assess data completeness and quality.

5. **Analytical Data Preparation:** Created a SQL view containing 2024 records with available reimbursement and prescription values to ensure consistent filtering across the analysis. Created a Medicaid program lookup table with a primary key to support relational analysis.

6. **Business Analysis:** Developed five business questions and applied SQL techniques including aggregate functions, filtering, grouping, calculated metrics, Common Table Expressions (CTEs), window functions, and JOINs.

7. **Results Validation:** Compared revised query outputs against previously generated results and reconciled quarterly and program-level reimbursement and prescription totals against the annual totals.

8. **Data Visualization and Reporting:** Exported analytical results into CSV files for visualization in Tableau. Findings and business recommendations were documented in GitHub to communicate results to technical and nontechnical audiences.

## Executive Summary

| Key Performance Indicator | Result |
|---|---:|
| Total reported pharmacy reimbursement | $3.53 billion |
| Total reported prescriptions | 19.82 million |
| Average reimbursement per prescription | $178.27 |
| Q1–Q4 reimbursement growth | 20.39% |
| Largest quarter-over-quarter increase | 13.25% (Q3) |
| Highest-reimbursement medication | Humira (CF) |
| Highest reimbursement per prescription (minimum 100 prescriptions) | Ravicti |
| Managed care reimbursement share | 82.40% |
| Analytical record inclusion rate | 51.29% |

## Tableau Dashboard

The following dashboard summarizes the findings from
the five business questions using Tableau.

The dashboard provides an overview of pharmacy
reimbursement, prescription utilization, quarterly
trends, high-reimbursement medications, and Medicaid
program comparisons.

<img width="2398" height="1998" alt="Medicaid Pharmacy Spending Dashboard" src="https://github.com/user-attachments/assets/ce1c6373-7b4d-4634-991f-dcd1e5d0a00c" />


The analysis identified an increase in reported pharmacy reimbursement throughout 2024, with the largest quarterly increase occurring during the third quarter.

Humira (CF), Ozempic, and Biktarvy were the three medications with the highest reported reimbursement. However, medications with high total reimbursement did not necessarily have the highest reimbursement per prescription.

Managed care accounted for the majority of observed reimbursement and prescription utilization, highlighting the importance of program-level financial monitoring.

## Business Questions and Findings

### Question 1: What were the total pharmacy reimbursement, prescription volume, and average reimbursement per prescription in 2024?

**SQL Techniques:** SUM, ROUND, NULLIF, calculated metrics, and SQL views.

**Findings:**

| Metric | Result |
|---|---:|
| Total reimbursement | $3,533,513,571.09 |
| Total prescriptions | 19,820,757 |
| Average reimbursement per prescription | $178.27 |

North Carolina Medicaid generated approximately $3.53 billion in reported pharmacy reimbursement across 19.82 million prescriptions included in the analysis.

The average reimbursement per prescription was $178.27, calculated by dividing total reimbursement by total prescription volume.

**Business Recommendation:**

Establish these metrics as financial performance indicators to monitor pharmacy reimbursement and prescription utilization. Tracking these metrics over time may help identify changes in overall expenditures and reimbursement relative to utilization.

### Question 2: Which 10 medications accounted for the highest total pharmacy reimbursement in 2024?

**SQL Techniques:** SUM, WHERE, GROUP BY, ORDER BY, and LIMIT.

**Findings:**

| Medication | Total Reimbursement | Prescriptions |
|---|---:|---:|
| Humira (CF) | $163.07M | 15,315 |
| Ozempic | $124.59M | 117,797 |
| Biktarvy | $111.81M | 27,663 |
| Trikafta | $83.86M | 3,129 |
| Dupixent P | $81.82M | 21,312 |
| Vyvanse | $68.55M | 180,682 |
| Stelara | $61.61M | 2,482 |
| Invega Sus | $57.43M | 20,552 |
| Vraylar | $55.94M | 35,244 |
| Wegovy | $46.46M | 35,243 |

Humira (CF) accounted for the highest total reimbursement at approximately $163.07 million, followed by Ozempic and Biktarvy.

The results demonstrate that high reimbursement is not necessarily associated with high prescription volume. For example, Humira (CF) generated more reimbursement than Vyvanse despite having substantially fewer reported prescriptions.

This suggests that prescription volume alone does not explain differences in medication reimbursement.

**Business Recommendation:**

Prioritize financial monitoring of medications with the highest reimbursement. Conduct further analysis of reimbursement per prescription, medication quantities, utilization patterns, and formulary considerations to better understand potential spending drivers.


### Question 3: Which medications had the highest average reimbursement per prescription among medications with at least 100 reported prescriptions?

**SQL Techniques:** SUM, GROUP BY, HAVING, NULLIF, ROUND, and calculated metrics.

**Findings:**

| Medication | Average Reimbursement per Prescription |
|---|---:|
| Ravicti | $70,607.10 |
| Vimizim | $54,222.66 |
| Gattex | $50,213.91 |
| Tepezza | $45,489.69 |
| Daybue | $44,007.97 |
| Ocrevus | $35,498.82 |
| Hemlibra | $33,571.96 |
| Crysvita | $30,728.60 |
| Amondys-45 | $30,141.56 |
| Vyjuvek | $28,684.01 |

Ravicti had the highest average reimbursement per prescription at $70,607.10, generating approximately $9.60 million in reimbursement across 136 reported prescriptions.

The findings demonstrate that medications with relatively low prescription volume may still have substantial financial impact due to their high reimbursement per prescription.

Business Recommendation:

Establish targeted financial monitoring for medications with high reimbursement per prescription. Further investigate medication strength, formulation, quantity, clinical indications, and reimbursement arrangements before making cost-management recommendations.


### **Question 4: How did pharmacy reimbursement change quarter over quarter in 2024?**

SQL Techniques: Common Table Expressions (CTEs), SUM, GROUP BY, LAG(), OVER(), ORDER BY, and percentage change calculations.

Findings:

| Quarter | Total Reimbursement | Prescriptions | QoQ Change |
|---|---:|---:|---:|
| Q1 | $810.53M | 4,778,210 | N/A |
| Q2 | $819.32M | 4,758,463 | 1.08% |
| Q3 | $927.86M | 5,009,728 | 13.25% |
| Q4 | $975.80M | 5,274,356 | 5.17% |







Reported pharmacy reimbursement increased in every quarter, rising from approximately $810.53 million in Q1 to $975.80 million in Q4, representing an overall increase of 20.39%.

The largest quarter-over-quarter increase occurred during Q3, when reimbursement increased by 13.25%.

Additionally, reimbursement increased during Q2 despite a slight decrease in prescription volume, suggesting that changes in utilization alone do not fully explain reimbursement growth.

Business Recommendation:

Establish quarterly financial monitoring to identify significant changes in pharmacy reimbursement. Investigate medication mix, prescription utilization, reimbursement per prescription, and Medicaid program changes to better understand spending trends and support financial forecasting.


## **Question 5: How does pharmacy reimbursement and prescription utilization differ between Medicaid program types?**
SQL Techniques: INNER JOIN, ON, table aliases, primary keys, SUM, GROUP BY, and calculated metrics.

Findings:

| Metric | Managed Care | Fee-for-Service |
|---|---:|---:|
| Total reimbursement | $2.91B | $621.86M |
| Total prescriptions | 16,383,456 | 3,437,301 |
| Average reimbursement per prescription | $177.72 | $180.92 |
| Share of total reimbursement | 82.40% | 17.60% |
A Medicaid program lookup table was created to associate utilization codes with their corresponding program names. An INNER JOIN was used to combine the analytical view with the lookup table.

Managed care accounted for approximately 82.40% of total observed reimbursement and the majority of reported prescription utilization.

However, fee-for-service had a slightly higher average reimbursement per prescription at $180.92 compared with $177.72 for managed care.

These findings demonstrate that higher overall reimbursement does not necessarily correspond to higher reimbursement per prescription.

Business Recommendation:

Prioritize managed care financial monitoring due to its substantial share of overall reimbursement. Conduct further analysis of enrollment, medication mix, utilization, reimbursement structures, and program characteristics to better understand differences between Medicaid program types.



Overall Business Recommendations

Establish recurring financial monitoring using total reimbursement, prescription utilization, and average reimbursement per prescription as key performance indicators.

Prioritize monitoring medications that account for the highest pharmacy reimbursement.

Conduct targeted analysis of medications with high reimbursement per prescription.

Investigate significant quarterly spending changes to identify potential expenditure drivers.

Evaluate differences in pharmacy reimbursement and utilization across Medicaid program types.

Maintain consistent data quality standards and transparent reporting of missing and suppressed records.


## **Technical Skills Demonstrated**
PostgreSQL database creation and management

Data cleaning and transformation

Data type conversions

Data validation and quality assessment

SQL aggregate functions

Filtering, grouping, and sorting

Calculated business metrics

SQL views

Common Table Expressions (CTEs)

Window functions using LAG()

Relational database concepts

Primary keys and lookup tables

INNER JOIN and LEFT JOIN techniques

Data visualization and business intelligence

Analytical reporting and business recommendations


## **Data Validation**
Data validation was performed throughout the analytical process to improve the reliability and consistency of the results.

**Validation procedures included:**

Reviewing column names and data types.

Verifying reporting years and quarters.

Identifying missing and suppressed records.

Applying consistent analytical filtering across the five business questions.

Comparing revised query results against previously exported results.

Reconciling quarterly reimbursement and prescription totals against annual totals.

Reconciling Medicaid program totals against annual totals.

Establishing a unique primary key in the program lookup table to prevent duplicate program-code matches.

Using NULLIF to prevent division-by-zero errors.

A LEFT JOIN validation query is also provided to identify any utilization codes without a corresponding lookup-table record.

## **Data Limitations**
Approximately 48.71% of records were excluded from the primary analysis because reimbursement or prescription values were unavailable. Therefore, the findings represent the reported observations included in the analysis rather than necessarily all North Carolina Medicaid pharmacy expenditures.

The dataset contains aggregated pharmacy utilization records rather than individual patient-level claims. As a result, the analysis cannot evaluate individual patient behavior, clinical outcomes, medication adherence, or treatment effectiveness.


Average reimbursement per prescription may also be influenced by differences in medication strength, formulation, quantity, and treatment requirements.

Additionally, the analysis focuses on North Carolina during 2024, limiting its generalizability to other states and reporting periods.

This analysis is descriptive and does not establish causal relationships between prescription utilization, reimbursement, and program characteristics.


## **Dashboard**

An interactive Tableau dashboard is being developed to communicate the findings from the five business questions.

The dashboard includes planned visualizations for:

Executive summary KPIs

Top 10 medications by total reimbursement

Top 10 medications by average reimbursement per prescription

Quarterly reimbursement trends

Medicaid program reimbursement comparison


## **Conclusion**

This project demonstrates the application of SQL and business intelligence techniques to publicly available healthcare data.

Through five business questions, the analysis identified significant pharmacy reimbursement trends, medications contributing to overall expenditures, high reimbursement per prescription, and differences between Medicaid program types.

The findings highlight the importance of evaluating reimbursement alongside prescription utilization rather than relying on a single financial metric.

This project also demonstrates the importance of data cleaning, data validation, relational database concepts, and effective communication throughout the analytical process.

By combining healthcare domain knowledge with technical analytical skills, this project transforms public data into meaningful business insights that may support financial monitoring, further investigation, and informed decision-making.
