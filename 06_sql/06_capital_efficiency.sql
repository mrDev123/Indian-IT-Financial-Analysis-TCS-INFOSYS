WITH previous_year AS (

    SELECT
        company,
        financial_year,
        revenue,

        LAG(revenue) OVER (
            PARTITION BY company
            ORDER BY financial_year
        ) AS previous_revenue,

        LAG(financial_year) OVER (
            PARTITION BY company
            ORDER BY financial_year
        ) AS previous_fy

    FROM finance.financial_master
)

SELECT
    company,
    financial_year,
    revenue,
    previous_revenue,

    CASE
        WHEN RIGHT(financial_year, 4)::INT
             - RIGHT(previous_fy, 4)::INT = 1
        THEN ROUND(
            (revenue - previous_revenue)
            / NULLIF(previous_revenue, 0) * 100,
            2
        )
    END AS revenue_growth_pct

FROM previous_year
ORDER BY company, financial_year;