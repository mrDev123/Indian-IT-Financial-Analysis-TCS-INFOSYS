WITH margins AS (

    SELECT
        company,
        financial_year,

        operating_ebit
        / NULLIF(revenue, 0) * 100
            AS ebit_margin

    FROM finance.financial_master

    WHERE financial_year
          BETWEEN 'FY2022' AND 'FY2026'
)

SELECT
    company,
    financial_year,
    ROUND(ebit_margin, 2) AS ebit_margin_pct,

    RANK() OVER (
        PARTITION BY company
        ORDER BY ebit_margin DESC NULLS LAST
    ) AS margin_rank

FROM margins

ORDER BY company, margin_rank;