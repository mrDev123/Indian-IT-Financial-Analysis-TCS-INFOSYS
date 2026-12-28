SELECT
    company,
    financial_year,
    revenue,

    LAG(revenue) OVER (
        PARTITION BY company
        ORDER BY financial_year
    ) AS previous_revenue

FROM finance.financial_master;