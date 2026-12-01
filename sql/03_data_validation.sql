-- the next phase is to validate the data. the purpose of this is to
-- evaluate the quality, completeness, and consistency of the cleaned
-- dataset before performing any analysis. i reviewed record counts, verified
-- reporting periods and idenfitied missing and supressed values

--Validate cleaned dataset--

SELECT COUNT(*) AS total_records -- COUNT determined the total number of records in the cleaned dataset
FROM medicaid_nc_clean;

--reporting periods--

SELECT
    year,                    -- GROUP BY and ORDER BY review reporting periods and confirmed the 
    quarter,                -- distribution of records across  years and quarters --
    COUNT(*) AS record_count
FROM medicaid_nc_clean
GROUP BY year, quarter
ORDER BY year, quarter;

--missing and suppressed financial information--

SELECT
    COUNT(*) AS total_records, -- COUNT, FILTER, ISNULL to idenfity missing remimbursement values, missing rx values
    COUNT(*) FILTER (               -- and supressed records --
        WHERE total_amount_reimbursed IS NULL
    ) AS missing_reimbursement,

    COUNT(*) FILTER (
        WHERE number_of_prescriptions IS NULL
    ) AS missing_prescriptions,

    COUNT(*) FILTER (
        WHERE suppression_used = 'true'
    ) AS suppressed_records

FROM medicaid_nc_clean;

-- the validation process idenfitied data limitations and helped establish proper
-- filtering criteria for analysis. this analysis is focusing on records with available resimbursement
-- and prescription amounts
