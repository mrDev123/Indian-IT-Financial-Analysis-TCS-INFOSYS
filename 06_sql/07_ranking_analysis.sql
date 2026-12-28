WITH opening_balances AS (

    SELECT
        *,

        LAG(total_assets) OVER (
            PARTITION BY company
            ORDER BY financial_year
        ) AS opening_assets,

        LAG(equity_attributable_to_owners) OVER (
            PARTITION BY company
            ORDER BY financial_year
        ) AS opening_equity,

        LAG(financial_year) OVER (
            PARTITION BY company
            ORDER BY financial_year
        ) AS previous_fy

    FROM finance.financial_master
),

average_balances AS (

    SELECT
        *,
        (total_assets + opening_assets) / 2
            AS average_assets,

        (equity_attributable_to_owners
         + opening_equity) / 2
            AS average_equity

    FROM opening_balances

    WHERE RIGHT(financial_year, 4)::INT
          - RIGHT(previous_fy, 4)::INT = 1
)

SELECT
    company,
    financial_year,

    ROUND(
        consolidated_pat
        / NULLIF(average_assets, 0) * 100, 2
    ) AS roa_pct,

    ROUND(
        pat_attributable_to_owners
        / NULLIF(average_equity, 0) * 100, 2
    ) AS roe_pct,

    ROUND(
        pat_attributable_to_owners
        / NULLIF(revenue, 0) * 100, 2
    ) AS net_profit_margin_pct,

    ROUND(
        revenue / NULLIF(average_assets, 0), 2
    ) AS asset_turnover,

    ROUND(
        average_assets / NULLIF(average_equity, 0), 2
    ) AS equity_multiplier

FROM average_balances
ORDER BY company, financial_year;