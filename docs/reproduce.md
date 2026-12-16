# Reproducing the Mega Supermart 2025 BI Analysis

This guide explains how to review and rerun the SQL and Python components documented in this repository. The public repository currently contains the final BI report, executive dashboard image, README and `02_SQL_Analysis/` folder.

**Important:** The original database engine, engine version, source-data import method and exact execution environment are not identified in the current README. These details must be completed from the original project environment. They are intentionally not guessed here.

## 1. Project contents

- `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` — published BI report.
- `executive_dashboard.png` — static executive dashboard preview.
- `02_SQL_Analysis/` — numbered SQL scripts and the SQL visualisation notebook.
- `README.md` — project overview, technology stack and published KPI summary.

The SQL folder is documented as containing 22 numbered SQL scripts and `Mega_Supermart_SQL_Visualisations.ipynb`. Confirm the exact filenames in that folder before finalising the script-order table below.

## 2. Required inputs

A complete reproduction requires:

1. A fresh copy of this repository.
2. The original source dataset(s) used to populate the SQL database.
3. Access to the database engine used for the original analysis, or a compatible environment confirmed by testing.
4. The SQL scripts in `02_SQL_Analysis/`.
5. Python and the packages imported by `Mega_Supermart_SQL_Visualisations.ipynb`.
6. Jupyter Notebook or JupyterLab.

If source data is not included in the repository, document its original source, exact filenames, required sheet/table names, data types and import procedure here. Do not substitute a different dataset and describe it as an exact reproduction.

## 3. Database engine and import procedure — complete before publishing

**Database engine:** `[ENTER THE ACTUAL ENGINE USED, e.g. SQL Server / MySQL / PostgreSQL / SQLite]`

**Engine version:** `[ENTER THE VERSION USED OR STATE THAT IT WAS NOT RECORDED]`

**Client/application:** `[ENTER THE ACTUAL SQL CLIENT USED, IF APPLICABLE]`

**Database/schema name:** `[ENTER THE ORIGINAL DATABASE OR SCHEMA NAME]`

**Source data files and tables:** `[LIST THE ACTUAL FILES AND RESULTING TABLE NAMES]`

**Import method:** `[DESCRIBE THE ACTUAL IMPORT PROCESS: for example, database import wizard, CSV bulk load, Excel import, or an existing database. Do not list methods that were not used.]`

Document any import settings that affect results, including delimiter, encoding, header-row handling, date parsing, decimal separators, null handling and column data types.

## 4. SQL script execution order

Run the scripts in their existing numeric order, from `01` through `22`, unless the script comments or original project notes explicitly establish dependencies requiring a different order.

Before committing this guide, replace this generic sequence with the exact filenames and a one-line purpose for each script:

| Order | Exact script filename | Purpose / dependency |
|---:|---|---|
| 01–05 | `[COPY EXACT FILENAMES]` | `[DESCRIBE]` |
| 06–10 | `[COPY EXACT FILENAMES]` | `[DESCRIBE]` |
| 11–15 | `[COPY EXACT FILENAMES]` | `[DESCRIBE]` |
| 16–20 | `[COPY EXACT FILENAMES]` | `[DESCRIBE]` |
| 21–22 | `[COPY EXACT FILENAMES]` | `[DESCRIBE]` |

Execution procedure:

1. Start the documented database engine and connect to the intended database.
2. Confirm that the imported source tables exist and that their row counts are plausible.
3. Open the first numbered SQL script in the SQL client used by the project.
4. Execute scripts in dependency order, checking for errors after each script.
5. Save or export the result sets required by the Python notebook or reporting process, if the original workflow uses exports.
6. Record any scripts that create or replace tables, views or other database objects.
7. Do not rerun destructive or table-replacement steps against a production or shared database. Use a disposable copy for reproduction.

## 5. Python visualisation notebook

Notebook: `02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

The current README identifies Python and Jupyter Notebook as part of the technology stack. The exact Python and package versions, and the complete dependency list, must be captured from the notebook's imports and original working environment.

Record versions from the environment used:

```bash
python --version
python -m pip freeze
```

Review the output and include only packages required by the notebook in a project dependency file. Do not claim that every package in a general environment export is a project dependency.

Run steps:

1. Complete the database and SQL steps above.
2. Open the notebook.
3. Check the connection details or input-file paths used by the notebook.
4. Update local paths or connection settings for the reviewer's environment without changing analytical logic.
5. Run all cells in order.
6. Confirm that all charts and tables are generated and compare them with the static dashboard and PDF report.

If the notebook reads exported CSV/Excel files rather than connecting directly to the database, document the exact export filenames and their expected folder location.

## 6. Published financial and operational control totals

The current README publishes the following headline results:

| KPI | Published result |
|---|---:|
| Gross Sales | CAD 123.36M |
| Discounts | CAD 2.24M |
| Net Revenue | CAD 121.12M |
| Cost of Goods Sold | CAD 76.82M |
| Gross Profit | CAD 44.30M |
| Gross Profit Margin | 36.58% |
| Transactions | 426,130 |
| Employees | 1,200 |
| Weighted Absence Rate | 2.364% |
| Revenue contribution from CAD 500+ transactions | 45.19% |

Use these as comparison points against the published report and dashboard. They are not evidence that a fresh database rebuild has already passed.

The README also flags SQL Query 15, Query 21 and Query 22 as requiring verification for category profitability, labour cost and absence-cost indicators. Resolve those checks before describing those specific dashboard metrics as independently verified.

## 7. Reconciliation checks

- [ ] Source-table row counts and key fields are checked after import.
- [ ] SQL scripts execute in the documented order.
- [ ] Gross Sales less Discounts reconciles to Net Revenue under the project's definitions.
- [ ] Net Revenue less COGS reconciles to Gross Profit.
- [ ] Gross Profit divided by Net Revenue reconciles to Gross Profit Margin, subject to rounding.
- [ ] Transaction count agrees across SQL outputs, notebook and report.
- [ ] Employee and weighted absence measures agree with the relevant source analysis.
- [ ] Query 15, Query 21 and Query 22 have been checked and any corrections reflected in all outputs.
- [ ] Notebook tables and charts agree with the PDF report and executive dashboard.

## 8. Reproduction record

Record the database engine and version, SQL client, import method, Python version, package versions, date tested, script execution result, notebook execution result and any discrepancies.

A clean reproduction should use a fresh database or disposable copy and a fresh repository copy. Do not claim independent reproduction until another person has completed the process and confirmed the reconciliation checks.

