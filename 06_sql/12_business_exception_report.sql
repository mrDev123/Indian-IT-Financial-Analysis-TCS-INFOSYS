SELECT
    company,
    financial_year,

    ROUND(revenue_growth_pct, 2)
        AS revenue_growth,

    ROUND(receivables_growth_pct, 2)
        AS receivables_growth,

    ROUND(
        receivables_growth_pct
        - revenue_growth_pct, 2
    ) AS growth_gap_pp

FROM finance.vw_financial_kpis

WHERE receivables_growth_pct > revenue_growth_pct

ORDER BY growth_gap_pp DESC;