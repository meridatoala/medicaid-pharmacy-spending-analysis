
-- Project: Medicaid Pharmacy Spending Analysis
-- Step 1: Create raw data staging table
-- Source: CMS State Drug Utilization Data (2024)

CREATE TABLE medicaid_raw (        --create table builds the table schema in the database and defines rules for how the data will be structured after we bring it in--
    utilization_type TEXT,
    state TEXT,
    ndc TEXT,
    labeler_code TEXT,
    product_code TEXT,
    package_size TEXT,
    year TEXT,
    quarter TEXT,
    suppression_used TEXT,
    product_name TEXT,
    units_reimbursed TEXT,
    number_of_prescriptions TEXT,
    total_amount_reimbursed TEXT,
    medicaid_amount_reimbursed TEXT,
    non_medicaid_amount_reimbursed TEXT
);
