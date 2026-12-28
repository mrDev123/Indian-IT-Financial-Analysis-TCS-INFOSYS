SELECT
    company,
    financial_year,

    ROUND(ebit_margin_pct, 2) AS ebit_margin,

    DENSE_RANK() OVER (
        PARTITION BY financial_year
        ORDER BY ebit_margin_pct DESC
    ) AS industry_peer_rank

FROM finance.vw_financial_kpis

WHERE ebit_margin_pct IS NOT NULL
  AND financial_year BETWEEN 'FY2022' AND 'FY2026'

ORDER BY financial_year, industry_peer_rank;