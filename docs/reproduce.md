# Reproduction Guide – Mega Supermart 2025 BI Analytics

This guide documents the project structure, database requirements, SQL execution workflow, Python environment and validation checks for reviewing the published analysis.

## 1. Project Structure

| File / Folder | Description |
|---|---|
| `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` | Final Business Intelligence report |
| `Mega_Supermart_2025_Executive_Dashboard_Colour.png` | Executive dashboard |
| `02_SQL_Analysis/` | 22 numbered SQL queries and Python visualisation notebook |
| `docs/reproduce.md` | Reproduction instructions |
| `README.md` | Project overview, methodology and key findings |

## 2. Prerequisites

- Original source datasets used in the analysis.
- Microsoft SQL Server (T-SQL compatible environment).
- Database: `Mega_Supermart_Task2`.
- SQL Server client.
- Python and Jupyter Notebook or JupyterLab.

**Limitation:** Original source-data files, import procedures, SQL Server version and SQL client version were not retained in the public repository. A complete independent rebuild therefore requires access to the original inputs.

## 3. Database Configuration

| Setting | Documented value |
|---|---|
| Database engine | Microsoft SQL Server |
| SQL dialect | T-SQL |
| Database name | `Mega_Supermart_Task2` |
| Schema | `dbo` |
| SQL Server version | Not recorded |

Confirm that the required source and analytical tables exist before executing the queries, particularly `dbo.SalesLineItems_Fixed`.

Use a test database when executing scripts that modify database objects.

## 4. SQL Execution Workflow

The repository contains 22 numbered SQL queries, with Queries 05 and 06 combined.

| Queries | Analytical purpose |
|---|---|
| 01–06 | Database inspection and data profiling |
| 07–13 | Data quality and integrity validation |
| 14–20 | Revenue, profitability, discounts and sales analysis |
| 21–22 | Labour cost and absence efficiency analysis |

Execute scripts in numerical order, subject to actual table and view dependencies. Confirm prerequisite objects exist before running dependent queries.

Review query outputs and document any execution errors or discrepancies.

## 5. Python Environment

**Notebook:** `02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

Verified dependencies and recorded versions:

| Package | Recorded version |
|---|---|
| Pandas | 2.3.3 |
| NumPy | 2.3.5 |
| Matplotlib | Not recorded |
| Pillow | Not recorded |
| IPython | Not recorded |
| Python | Not recorded |

Install the required packages:

```bash
python -m pip install pandas numpy matplotlib pillow ipython
```

Check the environment:

```bash
python --version
python -m pip show pandas numpy matplotlib pillow ipython
```

Run the notebook sequentially in Jupyter Notebook or JupyterLab.

**Important:** The notebook uses supplied analytical result data for visualisation. It does not independently connect to SQL Server or refresh query results. Validate chart outputs against the published report and dashboard.

## 6. Published KPI Control Totals

| KPI | Published result |
|---|---:|
| Gross Sales | CAD 123.36M |
| Discounts | CAD 2.24M |
| Net Revenue | CAD 121.12M |
| COGS | CAD 76.82M |
| Gross Profit | CAD 44.30M |
| Gross Margin | 36.58% |
| Transactions | 426,130 |
| Employees | 1,200 |
| Weighted Absence Rate | 2.364% |
| CAD 500+ Revenue Contribution | 45.19% |

These figures are published reference values, not proof of independent reproduction. Reconcile calculated results against the project definitions and allow for rounding differences.

## 7. Reconciliation Checklist

Use this checklist when performing an independent reproduction.

- [ ] Original source data and database objects confirmed.
- [ ] SQL scripts executed successfully.
- [ ] Data quality and integrity checks completed.
- [ ] Gross Sales less Discounts reconciles to Net Revenue.
- [ ] Net Revenue less COGS reconciles to Gross Profit.
- [ ] Gross Margin and transaction counts reconciled.
- [ ] Employee and absence metrics validated.
- [ ] Queries 15, 21 and 22 independently verified.
- [ ] Notebook outputs reconciled with the published dashboard and report.
- [ ] Discrepancies documented and resolved.

Only tick items after completing the corresponding tests.

## 8. Reproduction Record

Record the environment and results of each independent reproduction.

| Item | Result |
|---|---|
| Test date | |
| SQL Server version | |
| SQL client and version | |
| Python version | |
| Package versions | |
| Source data verified | |
| SQL execution | |
| Notebook execution | |
| KPI reconciliation | |
| Outstanding discrepancies | |
| Reproduction outcome | Not yet independently verified |

**Reproduction outcome:** Classify the result as successful, partially successful or unsuccessful based on actual execution and reconciliation evidence.

**Documentation note:** Undocumented historical environment details are explicitly disclosed rather than assumed. The published report and dashboard are reference outputs; independent reproduction should only be claimed after successfully executing the SQL workflow, running the notebook and reconciling the results.
