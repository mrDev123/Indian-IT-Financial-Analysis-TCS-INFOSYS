CREATE OR REPLACE VIEW finance.vw_financial_kpis AS

WITH base AS (

    SELECT
        *,
        RIGHT(financial_year, 4)::INT AS fy

    FROM finance.financial_master
),

history AS (

    SELECT
        *,

        LAG(fy) OVER w AS previous_fy,
        LAG(revenue) OVER w AS previous_revenue,
        LAG(operating_ebit) OVER w AS previous_ebit,
        LAG(operating_cash_flow) OVER w AS previous_cfo,
        LAG(free_cash_flow) OVER w AS previous_fcf,
        LAG(trade_receivables) OVER w AS previous_receivables,
        LAG(total_assets) OVER w AS opening_assets,
        LAG(equity_attributable_to_owners)
            OVER w AS opening_equity

    FROM base

    WINDOW w AS (
        PARTITION BY company
        ORDER BY fy
    )
),

balances AS (

    SELECT
        *,

        CASE WHEN fy - previous_fy = 1
            THEN (total_assets + opening_assets) / 2
        END AS average_assets,

        CASE WHEN fy - previous_fy = 1
            THEN (equity_attributable_to_owners
                  + opening_equity) / 2
        END AS average_equity,

        CASE WHEN fy - previous_fy = 1
            THEN (trade_receivables
                  + previous_receivables) / 2
        END AS average_receivables

    FROM history
)

SELECT

    company,
    financial_year,
    fy,

    -- Core financial figures

    revenue,
    operating_ebit,
    consolidated_pat,
    total_assets,
    operating_cash_flow,
    free_cash_flow,
    trade_receivables,
    exceptional_expenses,

    -- Growth indicators

    CASE WHEN fy - previous_fy = 1
        THEN (revenue / NULLIF(previous_revenue, 0) - 1)
             * 100
    END AS revenue_growth_pct,

    CASE WHEN fy - previous_fy = 1
        THEN (operating_ebit / NULLIF(previous_ebit, 0) - 1)
             * 100
    END AS ebit_growth_pct,

    CASE WHEN fy - previous_fy = 1
        THEN (operating_cash_flow
             / NULLIF(previous_cfo, 0) - 1) * 100
    END AS cfo_growth_pct,

    CASE WHEN fy - previous_fy = 1
        THEN (free_cash_flow / NULLIF(previous_fcf, 0) - 1)
             * 100
    END AS fcf_growth_pct,

    CASE WHEN fy - previous_fy = 1
        THEN (trade_receivables
             / NULLIF(previous_receivables, 0) - 1) * 100
    END AS receivables_growth_pct,

    -- Profitability

    operating_ebit
        / NULLIF(revenue, 0) * 100
        AS ebit_margin_pct,

    consolidated_pat
        / NULLIF(revenue, 0) * 100
        AS net_profit_margin_pct,

    employee_expenses
        / NULLIF(revenue, 0) * 100
        AS employee_cost_ratio_pct,

    reported_pbt + exceptional_expenses
        AS pbt_before_exceptional_items,

    -- Liquidity

    current_assets - current_liabilities
        AS working_capital,

    current_assets
        / NULLIF(current_liabilities, 0)
        AS current_ratio,

    cash_and_cash_equivalents
        / NULLIF(current_liabilities, 0)
        AS cash_coverage_ratio,

    -- Financial structure

    total_lease_liabilities
        / NULLIF(
            equity_attributable_to_owners + nci_equity,
            0
        ) * 100
        AS lease_to_equity_pct,

    (current_liabilities + non_current_liabilities)
        / NULLIF(total_assets, 0) * 100
        AS liabilities_to_assets_pct,

    operating_ebit
        / NULLIF(finance_costs, 0)
        AS interest_coverage,

    -- Capital efficiency

    consolidated_pat
        / NULLIF(average_assets, 0) * 100
        AS roa_pct,

    pat_attributable_to_owners
        / NULLIF(average_equity, 0) * 100
        AS roe_pct,

    revenue
        / NULLIF(average_assets, 0)
        AS asset_turnover,

    average_assets
        / NULLIF(average_equity, 0)
        AS equity_multiplier,

    -- Cash generation

    operating_cash_flow
        / NULLIF(consolidated_pat, 0)
        AS cash_conversion_ratio,

    operating_cash_flow
        / NULLIF(revenue, 0) * 100
        AS cfo_margin_pct,

    free_cash_flow
        / NULLIF(revenue, 0) * 100
        AS fcf_margin_pct,

    cash_capex
        / NULLIF(revenue, 0) * 100
        AS capex_intensity_pct,

    average_receivables
        / NULLIF(revenue, 0) * 365
        AS estimated_receivable_days

FROM balances;



--Access financial KPI view
SELECT *
FROM finance.vw_financial_kpis
ORDER BY company, fy;


--Access financial ROE in Short Query
SELECT
    company,
    financial_year,
    ROUND(roe_pct, 2) AS roe
FROM finance.vw_financial_kpis
ORDER BY company, fy;

