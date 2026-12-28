SELECT *
FROM finance.financial_master
ORDER BY financial_year;

SELECT COUNT(*) AS total_records
FROM finance.financial_master;

SELECT
    company,
    COUNT(*) AS total_years,
    MIN(financial_year) AS earliest_year,
    MAX(financial_year) AS latest_year
FROM finance.financial_master
GROUP BY company;

SELECT *
FROM finance.financial_master
WHERE revenue IS NULL
   OR consolidated_pat IS NULL
   OR total_assets IS NULL
   OR operating_cash_flow IS NULL
   OR free_cash_flow IS NULL;

   