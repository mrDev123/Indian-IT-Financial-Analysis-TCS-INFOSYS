SELECT
    company,
    financial_year,

    operating_ebit
        + other_income
        - finance_costs
        - exceptional_expenses
        - reported_pbt
        AS pbt_validation,

    reported_pbt
        - tax_expense
        - consolidated_pat
        AS pat_validation,

    consolidated_pat
        - pat_attributable_to_owners
        - nci_profit
        AS nci_validation,

    current_assets
        + non_current_assets
        - total_assets
        AS asset_validation,

    current_liabilities
        + non_current_liabilities
        + equity_attributable_to_owners
        + nci_equity
        - total_assets
        AS balance_sheet_validation,

    operating_cash_flow
        + investing_cash_flow
        + financing_cash_flow
        - reported_net_cash_flow
        AS cash_flow_validation

FROM finance.financial_master
ORDER BY financial_year;