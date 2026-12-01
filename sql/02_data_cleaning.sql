-- Step 2 Data Cleaning and Transformation --
-- during this step the raw data was prepared for analysis
-- by standardizing text values, converting data types,
-- handling missing values and filtering the datatset to north carolina --


--Filter Data to North Carolina --  -- CREATE TABLE AS SELECT created new cleaned table from the original dataset --
CREATE TABLE medicaid_nc_clean AS
SELECT
    TRIM(utilization_type) AS utilization_type, -- trim function removed any uneccessary spaces or characters  
    TRIM(state) AS state,
    TRIM(ndc) AS ndc,
    TRIM(product_name) AS product_name,

    CAST(NULLIF(TRIM(year), '') AS INTEGER) -- CAST converts from one data type to another, converting text to integer --
        AS year,

    CAST(NULLIF(TRIM(quarter), '') AS INTEGER) -- INTEGER stores whole number 
        AS quarter,

    LOWER(TRIM(suppression_used))
        AS suppression_used,

    CAST(
        NULLIF(TRIM(number_of_prescriptions), '')
        AS NUMERIC                                -- Numeric stores numbers including decimals
    ) AS number_of_prescriptions,

    CAST(
        NULLIF(TRIM(units_reimbursed), '')
        AS NUMERIC
    ) AS units_reimbursed,

    CAST(
        NULLIF(TRIM(total_amount_reimbursed), '')
        AS NUMERIC
    ) AS total_amount_reimbursed,

    CAST(
        NULLIF(TRIM(medicaid_amount_reimbursed), '')
        AS NUMERIC
    ) AS medicaid_amount_reimbursed,

    CAST(
        NULLIF(TRIM(non_medicaid_amount_reimbursed), '')
        AS NUMERIC
    ) AS non_medicaid_amount_reimbursed -- WHERE was used to filter for North Carolina records --

FROM medicaid_raw
WHERE UPPER(TRIM(state)) = 'NC'; -- UPPER converts text to uppercase 


-- a cleaned table was created while preserving the raw data, the cleaned table provided
-- a more structured foundation before validation and analysis.
