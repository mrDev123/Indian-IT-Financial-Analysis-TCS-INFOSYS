CREATE SCHEMA IF NOT EXISTS finance;

CREATE TABLE finance.financial_master (

    company VARCHAR(50),
    financial_year VARCHAR(6),

    -- Profit and Loss
    revenue NUMERIC(18,2),
    employee_expenses NUMERIC(18,2),
    equipment_software_costs NUMERIC(18,2),
    other_operating_expenses NUMERIC(18,2),
    operating_expenses NUMERIC(18,2),
    operating_profit_before_da NUMERIC(18,2),
    depreciation_amortization NUMERIC(18,2),
    operating_ebit NUMERIC(18,2),
    other_income NUMERIC(18,2),
    finance_costs NUMERIC(18,2),
    exceptional_expenses NUMERIC(18,2),
    reported_pbt NUMERIC(18,2),
    tax_expense NUMERIC(18,2),
    consolidated_pat NUMERIC(18,2),
    pat_attributable_to_owners NUMERIC(18,2),
    nci_profit NUMERIC(18,2),

    -- Balance Sheet
    total_assets NUMERIC(18,2),
    current_assets NUMERIC(18,2),
    current_liabilities NUMERIC(18,2),
    non_current_assets NUMERIC(18,2),
    non_current_liabilities NUMERIC(18,2),
    equity_attributable_to_owners NUMERIC(18,2),
    nci_equity NUMERIC(18,2),
    cash_and_cash_equivalents NUMERIC(18,2),
    total_lease_liabilities NUMERIC(18,2),
    trade_receivables NUMERIC(18,2),

    -- Cash Flow
    operating_cash_flow NUMERIC(18,2),
    investing_cash_flow NUMERIC(18,2),
    financing_cash_flow NUMERIC(18,2),
    cash_capex NUMERIC(18,2),
    free_cash_flow NUMERIC(18,2),
    reported_net_cash_flow NUMERIC(18,2),

    PRIMARY KEY (company, financial_year),

    CHECK (financial_year ~ '^FY[0-9]{4}$')
);