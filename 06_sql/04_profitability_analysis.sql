SELECT
    company,
    financial_year,
    revenue,

    ROUND(
        operating_ebit / NULLIF(revenue, 0) * 100,
        2
    ) AS ebit_margin_pct,

    ROUND(
        consolidated_pat / NULLIF(revenue, 0) * 100,
        2
    ) AS net_profit_margin_pct,

    ROUND(
        employee_expenses / NULLIF(revenue, 0) * 100,
        2
    ) AS employee_cost_ratio_pct

FROM finance.financial_master
ORDER BY financial_year;



