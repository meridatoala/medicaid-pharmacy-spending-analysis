-- The frst step was database creation and data import --
-- The objective was to create a database to store the raw data obtained from CMS--
-- I created a PostgreSQL database using pgadmin 4 and used the CREATE TABLE 
-- statement to establish a raw staging table --
-- Source: CMS State Drug Utilization Data (2024)

CREATE TABLE medicaid_raw (        --create table builds the table schema in the database and defines rules for how the data will be structured after we bring it in--
    utilization_type TEXT,
    state TEXT,
    ndc TEXT,
    labeler_code TEXT,            -- column names were defined and assigned as TEXT data types 
    product_code TEXT,            -- to make importing the oriignal CSV file easier --
    package_size TEXT,
    year TEXT,
    quarter TEXT,
    suppression_used TEXT,
    product_name TEXT,
    units_reimbursed TEXT,
    number_of_prescriptions TEXT,
    total_amount_reimbursed TEXT,
    medicaid_amount_reimbursed TEXT,
    non_medicaid_amount_reimbursed TEXT  -- a raw table names medicaid_raw was created allowing the 
                                        -- oriignal data set to be imported and preserved before
                                        -- data cleaning and transformation --
);
