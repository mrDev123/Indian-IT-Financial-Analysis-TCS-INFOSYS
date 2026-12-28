SELECT
    company,
    financial_year,
    revenue,

    ROUND(revenue_growth_pct, 2)
        AS revenue_growth,

    ROUND(ebit_margin_pct, 2)
        AS ebit_margin,

    ROUND(roe_pct, 2)
        AS roe,

    ROUND(current_ratio, 2)
        AS current_ratio,

    ROUND(cash_conversion_ratio, 2)
        AS cash_conversion,

    ROUND(estimated_receivable_days, 2)
        AS receivable_days,

    free_cash_flow

FROM finance.vw_financial_kpis

WHERE financial_year = 'FY2026';