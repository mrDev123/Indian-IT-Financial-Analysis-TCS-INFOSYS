WITH revenue_periods AS (

    SELECT
        company,

        MAX(revenue) FILTER (
            WHERE financial_year = 'FY2022'
        ) AS beginning_revenue,

        MAX(revenue) FILTER (
            WHERE financial_year = 'FY2026'
        ) AS ending_revenue

    FROM finance.financial_master

    GROUP BY company
)

SELECT
    company,
    beginning_revenue,
    ending_revenue,

    CASE
        WHEN beginning_revenue > 0
         AND ending_revenue > 0

        THEN ROUND(
            (
                POWER(
                    ending_revenue
                    / beginning_revenue,
                    1.0 / 4
                ) - 1
            ) * 100, 2
        )
    END AS revenue_cagr_pct

FROM revenue_periods;