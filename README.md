# TCS vs Infosys | Financial Performance & Capital Allocation Analysis

**Financial analyst / data analyst portfolio project**  
**Author:** Devendra Singh Mandloi  
**Period:** FY2021–FY2026 (six financial years ending 31 March)  
**Companies:** Tata Consultancy Services (TCS) and Infosys (INFY)  
**Tools:** Microsoft Excel, Power Query, Power BI, DAX, SQL; Python reference implementation  
**Reporting basis:** Consolidated financial statements; monetary amounts in INR crore unless otherwise stated.

## Table of contents

- [Project overview](#project-overview)
- [Business questions](#business-questions)
- [Key findings](#key-findings)
- [Financial overview](#financial-overview)
- [Data sources and scope](#data-sources-and-scope)
- [Data preparation and validation](#data-preparation-and-validation)
- [Excel workbook](#excel-workbook)
- [Data model and Power BI](#data-model-and-power-bi)
- [Financial metrics and methodology](#financial-metrics-and-methodology)
- [SQL analysis](#sql-analysis)
- [Python reference implementation](#python-reference-implementation)
- [Repository structure](#repository-structure)
- [How to reproduce the analysis](#how-to-reproduce-the-analysis)
- [Limitations and further investigation](#limitations-and-further-investigation)
- [Conclusion](#conclusion)

## Project overview

This project combines financial statement analysis, source reconciliation, exploratory data analysis, peer benchmarking and interactive reporting to evaluate the financial performance of two major Indian IT services companies.

Rather than comparing revenue or profit in isolation, the project investigates growth quality, the structure of operating expenses, profitability, liquidity, efficiency of capital, cash generation and how cash is returned to shareholders or reinvested in the business.

The analysis starts with financial statement data from Screener and the companies' annual reports. Excel is used to audit, standardize and enrich the source data. Company-year records are then combined in Power Query and analysed using DAX measures and an interactive Power BI report.

The SQL scripts complement the spreadsheet and business intelligence workflow with database-oriented checks, analytical queries and reporting views.

The primary outcome is a transparent, auditable comparison covering **12 company-year records: two companies across six financial years**. The project is descriptive and comparative; it does not attempt to predict stock prices or establish an investment recommendation.

## Business questions

1. Which company has achieved stronger revenue, operating EBIT and profit growth over time?
2. Has revenue growth translated into better operating profitability?
3. What expense categories explain the operating EBIT margin gap between TCS and Infosys?
4. How have short-term liquidity, working capital and receivables efficiency changed?
5. Which company generates stronger returns on assets, equity and capital employed, and what drives its ROE?
6. How effectively does each company convert accounting profit into operating cash flow?
7. How much operating and free cash flow is distributed through dividends and buybacks?
8. Where is free cash flow comparable, and where do source-data limitations prevent a reliable conclusion?
9. Do the cleaned financial statements reconcile to the reported figures?

## Key findings

### 1. Infosys grew faster in revenue; TCS retained higher operating profitability

- FY2021–FY2026 revenue CAGR was **12.20% for Infosys** and **10.22% for TCS**, calculated across five annual growth intervals.
- FY2026 revenue growth was **9.61% for Infosys** compared with **4.58% for TCS**.
- Despite faster revenue growth, Infosys recorded an FY2026 operating EBIT margin of **20.92%**, below TCS at **25.03%**. The gap was **4.11 percentage points (pp)**.
- The operating EBIT margin gap increased from approximately **1.37 pp in FY2021** to **4.11 pp in FY2026**, although it did not widen every year.
- Operating EBIT CAGR for the same period was approximately **9.49% for TCS** and **8.71% for Infosys**, as shown in the project report.

Growth in revenue does not automatically imply an improvement in profit margin. A company can grow its absolute profit while earning a lower percentage of revenue as profit.

### 2. Operating cost structure offers an explanation of the margin difference

The EBIT margin bridge decomposes the difference into employee expenses, equipment and software licence costs, other operating expenses, and depreciation and amortization (D&A), each measured as a percentage of revenue.

Equipment and software costs are a positive contributor to the TCS margin advantage in the project comparison, while employee costs partially offset that advantage. The bridge is an accounting decomposition, not proof of why the companies incurred those costs. Headcount, subcontracting, pricing, geographic and service mix, accounting classifications and business disclosures would be needed for a causal conclusion.

Exceptional expenses are reconciled separately from core operating profitability. For example, the FY2026 TCS source reconciliation shows official other income of ₹4,402 crore and exceptional expenses of ₹4,526 crore, yielding net other income of −₹124 crore in the corresponding Screener presentation. The exceptional item is not deducted twice.

### 3. Liquidity and capital efficiency tell different stories

- TCS had a higher FY2026 current ratio (**2.23x** versus **1.98x**) and working capital (₹74,791 crore versus ₹51,167 crore).
- Infosys had a higher cash ratio (**0.42x** versus **0.11x**) and cash and cash equivalents of ₹22,201 crore versus ₹6,417 crore.
- TCS achieved a higher FY2026 ROCE (**58.61%** versus **35.65%**) and DuPont ROE (**48.72%** versus **31.21%**) using the project definitions.
- FY2026 revenue-based receivable days were approximately **86.64 for TCS** and **67.82 for Infosys**, calculated using average receivables. A longer collection cycle may warrant investigation; it is not by itself evidence of financial distress.

A stronger current ratio is not the same as higher immediately available cash. Similarly, stronger ROE can arise from margins, asset utilization, leverage or a combination of these factors.

### 4. Cash conversion and capital allocation reveal important trade-offs

- Infosys recorded stronger FY2026 operating cash conversion: **1.15x** versus **1.05x** for TCS.
- Across FY2021–FY2026, TCS generated ₹266,056 crore of operating cash flow and distributed ₹237,955 crore through dividends and buybacks, equivalent to **89.44%** of operating cash flow.
- Infosys generated ₹164,466 crore of operating cash flow and distributed ₹129,714 crore, equivalent to **78.87%** of operating cash flow.
- Annual shareholder outflows exceeded operating cash flow for TCS in FY2023 and FY2024, and for Infosys in FY2023 and FY2026. These observations do not establish that the payout policy is unsustainable.
- TCS reported negative net cash flow in FY2026 (−₹1,925 crore on the project's pre-FX basis) despite generating ₹52,094 crore of operating cash flow. Investing and financing outflows must be examined separately from cash conversion.

### 5. Data completeness matters for a fair peer comparison

Gross cash CapEx was verified for all six TCS years but only FY2025 and FY2026 for Infosys. Therefore, the six-year total gross FCF and FCF-based payout comparison for Infosys is not presented as a complete period result.

The **common verified comparison window is FY2025–FY2026**.

| Common-period metric, FY2025–FY2026 | TCS | Infosys |
| --- | ---: | ---: |
| Gross free cash flow (₹ crore) | 93,104 | 64,274 |
| Shareholder cash outflow (₹ crore) | 84,301 | 56,998 |
| FCF payout ratio | 90.54% | 88.68% |
| FCF remaining after shareholder outflow (₹ crore) | 8,803 | 7,276 |

Remaining FCF here is a specific allocation metric, not the change in cash balance or an estimate of all discretionary cash.

## Financial overview

### FY2026 executive scorecard

| Metric | TCS | Infosys |
| --- | ---: | ---: |
| Revenue (₹ crore) | 267,021 | 178,650 |
| Revenue YoY growth | 4.58% | 9.61% |
| Operating EBIT (₹ crore) | 66,838 | 37,378 |
| Operating EBIT margin | 25.03% | 20.92% |
| PAT attributable to owners (₹ crore) | 49,210 | 29,440 |
| Consolidated PAT (₹ crore) | 49,454 | 29,474 |
| Official total assets (₹ crore) | 182,372 | 155,967 |
| Current ratio | 2.23x | 1.98x |
| Cash ratio | 0.11x | 0.42x |
| Working capital (₹ crore) | 74,791 | 51,167 |
| ROCE | 58.61% | 35.65% |
| DuPont ROE | 48.72% | 31.21% |
| Operating cash flow (₹ crore) | 52,094 | 33,986 |
| Operating cash conversion | 1.05x | 1.15x |
| Gross cash CapEx (₹ crore) | 4,037 | 2,998 |
| Gross free cash flow (₹ crore) | 48,057 | 30,988 |
| Dividends and buyback cash outflows (₹ crore) | 39,437 | 36,711 |
| OCF payout ratio | 75.70% | 108.02% |

### Six-year revenue and operating cash flow series

| Financial year | TCS revenue | Infosys revenue | TCS OCF | Infosys OCF |
| --- | ---: | ---: | ---: | ---: |
| FY2021 | 164,177 | 100,472 | 38,802 | 23,224 |
| FY2022 | 191,754 | 121,641 | 39,949 | 23,885 |
| FY2023 | 225,458 | 146,767 | 41,965 | 22,467 |
| FY2024 | 240,893 | 153,670 | 44,338 | 25,210 |
| FY2025 | 255,324 | 162,990 | 48,908 | 35,694 |
| FY2026 | 267,021 | 178,650 | 52,094 | 33,986 |

### Free cash flow and shareholder distributions

| Financial year | TCS gross FCF | Infosys gross FCF | TCS shareholder outflow | Infosys shareholder outflow |
| --- | ---: | ---: | ---: | ---: |
| FY2021 | 35,727 | N/A | 30,607 | 9,117 |
| FY2022 | 36,969 | N/A | 31,366 | 23,777 |
| FY2023 | 39,078 | N/A | 45,539 | 25,130 |
| FY2024 | 41,694 | N/A | 46,142 | 14,692 |
| FY2025 | 45,047 | 33,286 | 44,864 | 20,287 |
| FY2026 | 48,057 | 30,988 | 39,437 | 36,711 |

All monetary values in these tables are in ₹ crore. Figures are taken from the project worksheet and dashboard snapshots; rounded ratios are shown to two decimal places. The complete row-level dataset, reconciliations and source references belong in the Excel model, not as duplicated raw data in this README.

## Data sources and scope

| Source | Use |
| --- | --- |
| Screener financial statement export | Initial annual P&L, balance sheet and cash flow data; source profiling and cleaning |
| TCS consolidated annual reports | Official consolidated statements, expense breakdowns, exceptional expenses, assets, liabilities, cash CapEx and distributions |
| Infosys consolidated annual reports | Comparable peer financial statements, expense detail, cash flow and capital allocation |
| Workbook source logs | Annual report name, reporting period, source page and reconciliation notes where recorded |

Annual reports and their comparative columns provide the source evidence for the six-year period. The original raw export and annual-report PDFs are retained locally and are not included in the public repository unless redistribution rights are confirmed. The workbook's enrichment sheets and `Peer_Source_Log` retain the report/page references. Use those references to trace individual figures and do not assume that an aggregate provider's classification matches the statutory financial statements.

**Source conventions**

- Fiscal years represent the year ending 31 March (FY2026 means the year ended 31 March 2026).
- All analysis uses consolidated rather than standalone results.
- The model uses INR crore, not millions of rupees or US dollars.
- Company codes are `TCS` and `INFY`.
- Profit before tax, consolidated PAT and PAT attributable to owners are separate fields.
- Flow metrics such as revenue, cash flow and profit can be summed over a complete period. Balance-sheet stocks such as assets, equity and cash are snapshots, not annual values to be summed.
- An unverified or unavailable amount remains blank / N/A; an explicit reported zero represents zero.

## Data preparation and validation

### End-to-end workflow

```mermaid
flowchart TD
    A[Screener financial export] --> B[Data audit and profiling]
    B --> C[Clean P&L, balance sheet and cash flow]
    D[Company annual reports] --> E[Source extraction and reconciliation]
    C --> E
    E --> F[TCS Financial Master]
    E --> G[Infosys Peer Master]
    E --> H[Capital Allocation]
    F --> I[Power Query: standardize and append]
    G --> I
    H --> J[Join or relate on company-year]
    I --> J
    J --> K[Power BI model and DAX measures]
    K --> L[Five report pages and insights]
    E --> M[Cleaning log, source log and data dictionary]
    J --> N[Python reference: optional independent validation]
    F --> O[SQL analysis and financial KPI queries]
    G --> O
```

### Cleaning and transformation

1. Audit the original workbook, statement structure, reporting years and metric labels.
2. Remove irrelevant empty rows and columns without deleting missing financial observations.
3. Standardize statement names, financial years, number formats, signs and units.
4. Prevent duplication of operating profit and distinguish operating profit before D&A from operating EBIT.
5. Reconcile PBT and PAT, including exceptional expenses and non-controlling interests (NCI).
6. Enrich the balance sheet with official current/non-current assets and liabilities, equity attribution, cash and lease liabilities.
7. Extract gross cash CapEx from cash purchases of property, plant and equipment (PPE) and intangible assets, keeping reported net/alternative CapEx definitions separate.
8. Record source reports, pages, reconciliation differences, cleaning decisions and incomplete data in the appropriate logs.
9. Append the six TCS and six Infosys standardized annual records, check their company-year key, and connect capital allocation data at the same grain.
10. Build analytical measures, peer comparisons and validation visuals before presenting findings.

Some source differences require interpretation rather than forcing an artificial zero. For example, TCS FY2026 official total assets were ₹182,372 crore, while the Screener figure in the original worksheet was ₹181,167 crore; the ₹1,205 crore difference is recorded as a source reconciliation difference. The final model uses the official consolidated total for balance-sheet metrics.

### Accounting validation checks

Each check compares independent reported and calculated figures at the company-year grain. A zero difference represents reconciliation, subject to the stated reporting/rounding basis. Missing required data should be flagged as unavailable, not silently counted as a pass.

| Validation | Calculation / expected result |
| --- | --- |
| Operating expenses | Employee + equipment/software + other operating expenses − reported operating expenses = 0 |
| Operating profit before D&A | Revenue − operating expenses − reported operating profit before D&A = 0 |
| Operating EBIT | Operating profit before D&A − D&A − operating EBIT = 0 |
| PBT | Operating EBIT + official other income − finance costs − exceptional expenses − reported PBT = 0 |
| Consolidated PAT | PBT − tax expense − consolidated PAT = 0 |
| PAT attribution / NCI | Owners' PAT + NCI profit − consolidated PAT = 0 |
| Assets | Current assets + non-current assets − official total assets = 0 |
| Balance sheet | Current liabilities + non-current liabilities + owners' equity + NCI equity − official total assets = 0 |
| Cash flow | OCF + investing CF + financing CF − reported pre-FX net cash flow = 0 |
| EBIT margin bridge | TCS minus Infosys EBIT margin − sum of expense contributions = 0 pp |
| DuPont ROE | Three-factor DuPont ROE − directly calculated ROE = 0 pp |

Where the reported net cash movement includes exchange effects or other cash reconciliation items, those must be reconciled separately.

### Data quality summary

The final Power BI data-quality page displayed the following project status:

| Data quality indicator | Result |
| --- | ---: |
| Financial records | 12 |
| Distinct company-year combinations expected | 12 |
| Duplicate records | 0 |
| Audit DAX failures shown | 0 |
| Verified gross cash CapEx records | 8 of 12 |
| Overall gross CapEx coverage | 66.67% |
| TCS gross CapEx coverage | 100.00% |
| Infosys gross CapEx coverage | 33.33% |

These are the reported dashboard results for the available model, not a fresh independent audit of every underlying annual report or formula. The CapEx coverage metric explicitly distinguishes financial record completeness from metric-level completeness.

## Excel workbook

The Excel model is the primary record of the data extraction, financial reconciliation and exploratory analysis. The `Workbook_Guide` tab documents worksheet purpose, recommended ordering, evidence and handling.

| Layer | Main worksheets | Purpose |
| --- | --- | --- |
| Navigation and findings | `Workbook_Guide`, `Executive_Summary`, `Insight_Register` | Workbook index, conclusions, evidence and investigation points |
| Original data | `Profit & Loss`, `Balance Sheet`, `Cash Flow`, `Quarters`, `Data Sheet`, `Customization` | Preserve the original export and its supporting tabs |
| Data audit | `Data_audit_sheet` | Document source structure and data quality issues |
| Statement cleaning | `Clean_PL`, `Clean_BS`, `Clean_CF` | Standardize and validate financial statements |
| Annual report enrichment | `PL_Enrichment`, `BS_Enrichment`, `CF_Enrichment` | Source additional detail and reconcile differences |
| TCS EDA | `EDA_Profitability`, `EDA_Financial_Health`, `EDA_Cash_Quality` | Explore trends, ratios, cash generation and efficiency |
| Financial master tables | `Financial_Master`, `Peer_Master` | Six company-year records each for TCS and Infosys |
| Peer profitability | `Peer_Benchmark`, `Peer_Margin_Bridge` | Growth, margins and expense-driven EBIT gap |
| Peer financial health | `Peer_Liquidity`, `Peer_Capital_Efficiency` | Liquidity, returns on capital and DuPont analysis |
| Peer cash flow and allocation | `Peer_Cash_Flow_Analysis`, `Peer_Capital_Allocation`, `Peer_CapEx_Reconciliation` | Cash conversion, CapEx, FCF, distributions and coverage |
| Documentation | `Data_Dictionary`, `Cleaning_Log`, `Peer_Cleaning_Log`, `Peer_Source_Log` | Metric definitions, decision log and provenance |
| Working calculations | `Rough_Sheet`, `Rough_Sheet_Infosys`, `Sheet12` (if retained) | Temporary investigation or scratch work; inspect before hiding or deleting |

Worksheet names reflect the project screenshots, including earlier tabs that should be confirmed in the final workbook. Avoid renaming `Financial_Master`, `Peer_Master` and `Peer_Capital_Allocation` or their underlying tables without updating Power Query references. Preserve source dependencies when arranging tabs.

## Data model and Power BI

### Model grain and relationships

The model operates at **one record per company per financial year**. The two source masters contain six annual records each, not twelve each.

- `Staging_TCS`: standardized TCS master.
- `Staging_INFY`: standardized Infosys peer master.
- Combined financial fact (referred to as `FactFinancial`): appended 12-row financial dataset.
- Capital allocation data (source: `Peer_Capital_Allocation` / `tblCapitalAllocation`): dividends, buybacks, acquisitions, gross CapEx, gross FCF and related measures.
- `DimCompany`: two company codes.
- `DimFinancialYear`: FY2021–FY2026, with a chronological numeric year for sorting and period calculations.

Power Query excludes cumulative summary rows from the annual capital allocation fact. A company-year join must match the same grain and must not duplicate a financial record. Shared company and year dimensions are the appropriate filter paths for separately loaded financial and allocation facts. If allocation fields are merged instead, use both keys and verify the resulting row count.

The company and financial-year dimensions support filtering by peer and reporting period. Flow totals, weighted ratios, annual growth and latest-year balance-sheet measures require distinct aggregation logic. The fixed EBIT margin gap is a **TCS-minus-Infosys comparison**, not a company-level metric to be repeated and interpreted as if it were a separate gap for each company.

### Dashboard pages

| Page | Main visuals and analytical purpose |
| --- | --- |
| **1. Executive Overview** | Company scorecard, revenue trend, operating EBIT margin trend and profitability gap; selected financial year |
| **2. Growth & Profitability** | Revenue, EBIT and PAT CAGR; YoY growth; EBIT margin gap trend; expense-driver margin bridge |
| **3. Financial Health & Capital Efficiency** | Liquidity matrix, ROA/ROE/ROCE, receivable-days trend and three-factor DuPont analysis |
| **4. Cash Flow & Capital Allocation** | Cash conversion trend, OCF versus gross FCF, shareholder cash distributions, allocation summary and CapEx coverage |
| **5. Data Quality & Methodology** | Record count, duplicate count, reconciliation failures, company-year completeness, CapEx availability, definitions and limitations |

The report uses year selectors, company comparisons, cards, matrices, trend charts, bar/column charts and conditional formatting. It separates the executive-level view from detailed diagnostics and data quality.

### Dashboard previews

**1. Executive Overview**

![Executive Overview](09_visuals/01%20Overview.png)

**2. Growth & Profitability**

![Growth and Profitability](09_visuals/02%20Growth%20%26%20Profitability.png)

**3. Financial Health & Capital Efficiency**

![Financial Health and Capital Efficiency](09_visuals/03%20Financial%20Health.png)

**4. Cash Flow & Capital Allocation**

![Cash Flow and Capital Allocation](09_visuals/04%20Cash%20Flow%20%26%20Capital%20Allocation.png)

**5. Data Quality & Methodology**

![Data Quality and Methodology](09_visuals/05%20Data%20Quality.png)

Download the [Power BI report](08_power_bi/TCS_Infosys_Financial_Analysis_v1.0.pbix) to explore it in Power BI Desktop.

## Financial metrics and methodology

| Metric | Project definition |
| --- | --- |
| Revenue YoY growth | (Current-year revenue ÷ previous-year revenue − 1) × 100 |
| CAGR | [(Ending value ÷ starting value)^(1 ÷ number of annual intervals) − 1] × 100 |
| Operating profit before D&A | Revenue − core operating expenses |
| Operating EBIT | Operating profit before D&A − depreciation and amortization |
| EBITDA-style operating margin | Operating profit before D&A ÷ revenue |
| Operating EBIT margin | Operating EBIT ÷ revenue |
| Owners' net profit margin | PAT attributable to owners ÷ revenue |
| Expense ratio | Selected expense category ÷ revenue |
| EBIT margin gap (pp) | TCS EBIT margin (%) − Infosys EBIT margin (%) |
| Margin bridge contribution (pp) | Infosys category expense ratio (%) − TCS category expense ratio (%) |
| Current ratio | Current assets ÷ current liabilities |
| Cash ratio | Cash and cash equivalents ÷ current liabilities |
| Working capital | Current assets − current liabilities |
| Capital employed | Official total assets − current liabilities |
| ROA | Consolidated PAT ÷ average total assets |
| ROE | PAT attributable to owners ÷ average equity attributable to owners |
| ROCE | Operating EBIT ÷ average capital employed |
| Asset turnover | Revenue ÷ average total assets |
| Equity multiplier | Average total assets ÷ average owners' equity |
| DuPont ROE | Owners' net profit margin × asset turnover × equity multiplier |
| Receivable days | Average trade receivables ÷ revenue × 365 (credit-sales proxy) |
| Operating cash conversion | Operating cash flow ÷ consolidated PAT |
| OCF margin | Operating cash flow ÷ revenue |
| Gross cash CapEx | Cash purchases of PPE + cash purchases of intangible assets |
| Gross FCF | Operating cash flow − verified gross cash CapEx |
| Shareholder cash outflow | Dividends paid to owners + buyback cash outflow including costs and taxes |
| OCF payout ratio | Shareholder cash outflow ÷ OCF |
| FCF payout ratio | Shareholder cash outflow ÷ gross FCF (only if CapEx coverage is complete) |
| FCF after shareholder outflow | Gross FCF − shareholder cash outflow |
| Acquisition-to-OCF ratio | Business acquisitions net of cash acquired ÷ OCF |
| CapEx data coverage | Verified available gross CapEx company-years ÷ selected company-years |

Format margins, growth rates, returns and payout ratios as percentages. Format multiples as x and margin differences as percentage points (pp). When DAX returns fractional ratios, multiply by 100 only where a percentage-point calculation requires it; use percentage formatting for fractional percentage measures.

### Aggregation rules

- FY2021 has no FY2020 comparison within the project range; YoY and opening/closing average-balance metrics start in FY2022 where applicable.
- For FY2021–FY2026 CAGR, use five growth intervals, not six.
- A period margin is total relevant profit divided by total revenue, rather than the arithmetic average of annual margins.
- A period payout ratio is cumulative shareholder outflow divided by cumulative OCF or complete-period gross FCF.
- Balance-sheet ratios and capital-efficiency scorecards use the latest selected year; capital returns use the average of opening and closing balances.
- A missing gross CapEx observation must not be replaced with zero to create artificial FCF. Full-period FCF comparisons require common verified coverage.
- The source and data dictionary take precedence if local workbook definitions differ.

## SQL analysis

The `06_sql/` folder contains 13 scripts that organize the database analysis from schema creation through financial reporting and competitor benchmarking. Their purposes are summarized from the script names; inspect the SQL itself for exact table definitions, database dialect, query dependencies and formulas. This README does not claim that every SQL result has been independently re-executed.

| Script | Analytical purpose |
| --- | --- |
| [01_create_schema.sql](06_sql/01_create_schema.sql) | Define the database schema for the financial dataset |
| [02_data_profiling.sql](06_sql/02_data_profiling.sql) | Explore record counts, structure, coverage and data quality |
| [03_financial_validation.sql](06_sql/03_financial_validation.sql) | Reconcile financial statement values |
| [04_profitability_analysis.sql](06_sql/04_profitability_analysis.sql) | Evaluate operating profitability and financial margins |
| [05_window_functions.sql](06_sql/05_window_functions.sql) | Apply window-based financial comparisons |
| [06_capital_efficiency.sql](06_sql/06_capital_efficiency.sql) | Analyze returns and capital utilization |
| [07_ranking_analysis.sql](06_sql/07_ranking_analysis.sql) | Rank financial performance within defined comparison groups |
| [08_cagr_analysis.sql](06_sql/08_cagr_analysis.sql) | Calculate compound annual growth |
| [09_EBIT_margin_ranking.sql](06_sql/09_EBIT_margin_ranking.sql) | Compare and rank operating EBIT margins |
| [10_financial_kpi_view.sql](06_sql/10_financial_kpi_view.sql) | Define a reusable financial KPI view |
| [11_executive_kpi_report.sql](06_sql/11_executive_kpi_report.sql) | Generate an executive-level KPI summary |
| [12_business_exception_report.sql](06_sql/12_business_exception_report.sql) | Identify business exceptions requiring review |
| [13_competitor_benchmarking.sql](06_sql/13_competitor_benchmarking.sql) | Benchmark competing companies |

**Suggested execution:** create the schema, load the reconciled financial records using the schema's actual column mappings, verify the company-year grain, run the profiling and reconciliation scripts, then run the analytical queries. Create the KPI view before any downstream reports that depend on it. Confirm the required SQL dialect and dependencies directly in the scripts before execution.

## Python reference implementation

The file [python_financial_analysis.txt](07_python/python_financial_analysis.txt) contains a reconstructed Python implementation of the Excel and Power BI methodology. It was prepared as a reproducibility and learning artifact; it is **not an execution history of the original project** and must be run against the final reconciled workbook before claiming equivalent Python results.

The implementation uses:

- **pandas** for Excel/CSV ingestion, null and duplicate checks, standardization, joins, grouping, time-period calculations, peer summaries and CSV outputs.
- **NumPy** for safe numerical division and validation status logic.
- **Matplotlib** for financial trend and margin bridge charts.
- **openpyxl** for reading Excel input through pandas.

To run it, copy or rename the reference text file to `python_financial_analysis.py`. From the repository root, enter the `07_python/` directory, install the dependencies, and supply a reconciled input. The example uses the actual workbook filename in the copied repository. Use the data dictionary to resolve any header or sheet-name differences.

```powershell
cd 07_python
Copy-Item python_financial_analysis.txt python_financial_analysis.py
python -m pip install pandas numpy matplotlib openpyxl
python python_financial_analysis.py --input "../05_excel_model/Processed Data Excel File.xlsx"
```

For the common verified FCF period, use:

```powershell
python python_financial_analysis.py --input "../05_excel_model/Processed Data Excel File.xlsx" --start-year 2025 --end-year 2026
```

The script also supports a cleaned `FactFinancial.csv` or an Excel workbook with a `FactFinancial` sheet. By default, outputs are written to `python_outputs/`. The script creates reconciliation results, annual metrics, period summaries and comparison charts; resolve any missing columns, mapping differences or failed checks before relying on the outputs.

## Repository structure

The following structure matches the project files copied into the local Git clone for publication. The numbering is retained from the original project; raw data (02) and third-party source reports (03) remain outside this public copy pending redistribution permission.

```text
Indian-IT-Financial-Analysis-TCS-INFOSYS/
├── .gitignore
├── README.md
├── 01_project_documentation/
│   ├── Indian IT Sector Financial Performance and Strategic Benchmarking.pdf
│   └── Report_Theme.txt
├── 04_processed_data/
│   └── Processed Data.xlsx
├── 05_excel_model/
│   ├── Processed Data Excel File.xlsx
│   └── Workbook_Guide.xlsx
├── 06_sql/
│   ├── 01_create_schema.sql
│   ├── 02_data_profiling.sql
│   ├── 03_financial_validation.sql
│   ├── 04_profitability_analysis.sql
│   ├── 05_window_functions.sql
│   ├── 06_capital_efficiency.sql
│   ├── 07_ranking_analysis.sql
│   ├── 08_cagr_analysis.sql
│   ├── 09_EBIT_margin_ranking.sql
│   ├── 10_financial_kpi_view.sql
│   ├── 11_executive_kpi_report.sql
│   ├── 12_business_exception_report.sql
│   └── 13_competitor_benchmarking.sql
├── 07_python/
│   └── python_financial_analysis.txt
├── 08_power_bi/
│   └── TCS_Infosys_Financial_Analysis_v1.0.pbix
└── 09_visuals/
    ├── 01 Overview.png
    ├── 02 Growth & Profitability.png
    ├── 03 Financial Health.png
    ├── 04 Cash Flow & Capital Allocation.png
    └── 05 Data Quality.png
```

### Main project files

- [Project documentation PDF](01_project_documentation/Indian%20IT%20Sector%20Financial%20Performance%20and%20Strategic%20Benchmarking.pdf)
- [Processed financial workbook](04_processed_data/Processed%20Data.xlsx)
- [Excel analytical model](05_excel_model/Processed%20Data%20Excel%20File.xlsx)
- [Workbook guide](05_excel_model/Workbook_Guide.xlsx)
- [SQL scripts](06_sql/)
- [Python analytical reference](07_python/python_financial_analysis.txt)
- [Power BI model](08_power_bi/TCS_Infosys_Financial_Analysis_v1.0.pbix)
- [Dashboard screenshots](09_visuals/)

The processed dataset and Excel model are listed separately as found in the project copy; their exact contents should be compared before removing a redundant copy. Original provider exports and report PDFs are kept locally. Refer to the source records inside the model for provenance, and obtain reports from the original publishers rather than redistributing restricted third-party files.

## How to reproduce the analysis

1. Open the Excel model and read `Workbook_Guide` and `Data_Dictionary`.
2. Inspect the original source sheets, official report references and validation logs.
3. Confirm that `Financial_Master` and `Peer_Master` each have six unique annual company records and that capital allocation excludes cumulative summary rows.
4. Open the Power BI report in Power BI Desktop. Update local Excel source paths in Power Query if necessary, refresh the data and verify the relationships and chronological year sorting.
5. Confirm that the financial model contains 12 unique company-year records and review the data-quality page.
6. Use the FY2026 selector for the executive scorecard and FY2021–FY2026 for trend and growth analysis. Use FY2025–FY2026 when comparing complete gross FCF and FCF payout metrics across the two companies.
7. Inspect measure definitions and validate financial totals, margins and balance-sheet ratios against Excel.
8. Review and run the SQL scripts against the reconciled database in the appropriate dependency order.
9. Optionally run the Python reference against the final model and compare its outputs with Power BI; do not treat the reference code as a replacement for manual source verification.

## Limitations and further investigation

- **Historical scope:** the project covers six annual observations per company, not all available historical or quarterly data. This is not sufficient to validate a forecasting model.
- **Gross CapEx comparability:** verified gross CapEx for Infosys FY2021–FY2024 is unavailable in the project. Reported CapEx values are not automatically equivalent to gross cash purchases.
- **Acquisition coverage:** missing acquisition entries must remain missing unless verified as zero. Full-period acquisition comparisons require complete source coverage.
- **Opening balances:** FY2020 opening balances are outside the model scope, so average-balance ratios begin FY2022 rather than using unsupported substitutes.
- **Receivable days:** revenue is used as a proxy for credit sales; the metric does not directly identify overdue invoices or customer-specific collection issues.
- **Accounting presentation:** source providers and companies may classify expenses, exceptional items, lease-related balances, and cash flows differently. Reconciliation is necessary for a consistent comparison.
- **Causality:** ratio movements and margin bridges identify accounting differences and investigation opportunities. They do not prove operational causes. Further research could include headcount, utilization, subcontracting, service mix, pricing, geography, currency movements and detailed company disclosures.
- **Cash allocation:** payout ratios above 100% do not by themselves establish a liquidity problem or unsustainable policy. Cash reserves, financing, asset sales, acquisitions and investment priorities also matter.
- **Validation status:** the dashboard displayed zero audit DAX failures, but the full underlying workbook and report were not independently re-executed when this README was prepared. Confirm source page references, formulas and DAX before publishing.
- **Python status:** the optional Python code reconstructs the methodology and needs a real-data run and review. It is not evidence that Python was used historically.
- **No valuation or investment recommendation:** the project evaluates financial reporting and comparative performance, not valuation, share prices or buy/sell decisions.

## Conclusion

TCS showed stronger operating profitability, capital efficiency and absolute cash generation, while Infosys demonstrated faster six-year revenue growth, stronger FY2026 cash conversion and a higher closing cash ratio.

The central analytical conclusion is that financial performance must be evaluated across growth, quality of earnings, capital efficiency, working capital, cash conversion and capital allocation together. No single ratio establishes an overall winner. The explicit separation of unavailable CapEx data from verified amounts, the reconciliation of source differences and the distinction between observations and causal explanations are core features of this project.

This portfolio demonstrates financial statement interpretation, data cleaning, source reconciliation, financial modelling, Power Query transformation, SQL query organization, dimensional modelling, DAX, exploratory data analysis, KPI design, dashboard communication and methodological documentation.

---

**Author:** Devendra Singh Mandloi  
**Portfolio focus:** Financial analysis | Data analytics | Business intelligence
