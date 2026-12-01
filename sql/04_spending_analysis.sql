-- step 4 business analysis
-- the objective of this analysis is to identify trends, prescription utilization data, 
-- and potential opportunies for financial monitoring. 
-- SQL aggregate functions, calculated metrics, JOINS, window functions, and CTES were used 
-- to answer the five questions--

--create view-- analytical view created to apply consistent filtering for all questions
CREATE OR REPLACE VIEW medicaid_2024 AS 
SELECT *
FROM medicaid_nc_clean
WHERE year = 2024
AND total_amount_reimbursed IS NOT NULL
AND number_of_prescriptions IS NOT NULL;

-- create a mediciad program lookup table --  with primary key to support relational analysis
  CREATE TABLE IF NOT EXISTS medicaid_programs (
    utilization_type VARCHAR(4) PRIMARY KEY,
    program_name VARCHAR(50) NOT NULL
);

INSERT INTO medicaid_programs
VALUES
    ('MCOU', 'Managed Care'),
    ('FFSU', 'Fee-for-Service')
ON CONFLICT (utilization_type) DO NOTHING;

--Q1 what were the total pharmacy reimbursement, prescription volume, and average reimbursement per prescription?
SELECT
    SUM(total_amount_reimbursed) AS total_reimbursement,
    SUM(number_of_prescriptions) AS total_prescriptions,
    ROUND(
        SUM(total_amount_reimbursed) /
        NULLIF(SUM(number_of_prescriptions), 0), 2
    ) AS avg_reimbursement_per_rx
FROM medicaid_2024;

--Q2 Which 10 medications accounted for the highest total reimbursement?--
SELECT
    product_name,
    SUM(total_amount_reimbursed) AS total_reimbursement,
    SUM(number_of_prescriptions) AS total_prescriptions
FROM medicaid_2024
WHERE product_name IS NOT NULL
GROUP BY product_name
ORDER BY total_reimbursement DESC
LIMIT 10;

--Q3 Which medications had the highest average reimbursement per rx?--
SELECT
    product_name,
    SUM(total_amount_reimbursed) AS total_reimbursement,
    SUM(number_of_prescriptions) AS total_prescriptions,
    ROUND(
        SUM(total_amount_reimbursed) /
        NULLIF(SUM(number_of_prescriptions), 0), 2
    ) AS avg_reimbursement_per_rx
FROM medicaid_2024
WHERE product_name IS NOT NULL
GROUP BY product_name
HAVING SUM(number_of_prescriptions) >= 100
ORDER BY avg_reimbursement_per_rx DESC
LIMIT 10;

--Q4 How did pharmacy reimbursement changer quarter over quarter?--
WITH quarterly_spending AS (
    SELECT
        quarter,
        SUM(total_amount_reimbursed) AS total_reimbursement,
        SUM(number_of_prescriptions) AS total_prescriptions
    FROM medicaid_2024
    GROUP BY quarter
)

SELECT
    quarter,
    total_reimbursement,
    total_prescriptions,
    ROUND(
        100.0 *
        (total_reimbursement -
         LAG(total_reimbursement) OVER (ORDER BY quarter))
        /
        NULLIF(
            LAG(total_reimbursement) OVER (ORDER BY quarter),
            0
        ), 2
    ) AS qoq_change_pct
FROM quarterly_spending
ORDER BY quarter;

--Q5 How does pharmacy reimbursement differ between medicaid program types?--
SELECT
    p.program_name,
    SUM(m.total_amount_reimbursed) AS total_reimbursement,
    SUM(m.number_of_prescriptions) AS total_prescriptions,
    ROUND(
        SUM(m.total_amount_reimbursed) /
        NULLIF(SUM(m.number_of_prescriptions), 0), 2
    ) AS avg_reimbursement_per_rx
FROM medicaid_2024 m
INNER JOIN medicaid_programs p
    ON m.utilization_type = p.utilization_type
GROUP BY p.program_name
ORDER BY total_reimbursement DESC;

-- validation query--
SELECT DISTINCT m.utilization_type
FROM medicaid_2024 m
LEFT JOIN medicaid_programs p
    ON m.utilization_type = p.utilization_type
WHERE p.utilization_type IS NULL;

-- Outcome -- 
-- the analysis identified  approximately $3.53 billion in reporrted reimbursement 
-- across 19.82 million prescriptions, with an avg reimbursement amount of $178.27 per prescription.
-- the analysis also identified high reimbursment medications, quarterly spending trends, and differences
-- between Medicaid program types --
-- results exported into csv files for visualization and reporting in Tableau
