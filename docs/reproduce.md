# Reproduction Guide – Mega Supermart 2025 BI Analytics

This guide outlines the project structure, database requirements, execution workflow and validation checks for reviewing the published analysis.

## 1. Project Structure

| File / Folder | Description |
|---|---|
| `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` | Final BI report |
| `Mega_Supermart_2025_Executive_Dashboard_Colour.png` | Executive dashboard |
| `02_SQL_Analysis/` | 22 numbered SQL queries and Python notebook |
| `docs/reproduce.md` | Reproduction guide |
| `README.md` | Project overview and key findings |

## 2. Prerequisites

- Original source datasets.
- Microsoft SQL Server (T-SQL).
- Database: `Mega_Supermart_Task2`.
- SQL Server client.
- Python and Jupyter Notebook or JupyterLab.

**Limitation:** Original source files, import procedures and historical software versions were not retained in the public repository. Independent reproduction requires access to the original inputs.

## 3. Database Configuration

| Setting | Documented value |
|---|---|
| Database engine | Microsoft SQL Server |
| SQL dialect | T-SQL |
| Database | `Mega_Supermart_Task2` |
| Schema | `dbo` |
| SQL Server version | Not recorded |

Confirm that required source and analytical tables exist, particularly `dbo.SalesLineItems_Fixed`, before executing dependent queries. Use a test database for scripts that modify database objects.

## 4. SQL Execution Workflow

The repository contains 22 numbered analytical queries, with Queries 05 and 06 documented in a combined script.

| Queries | Analytical purpose |
|---|---|
| 01–06 | Database inspection and data profiling |
| 07–13 | Data quality and integrity |
| 14–20 | Revenue, profitability and sales analysis |
| 21–22 | Labour cost and absence analysis |

Execute in numerical order, subject to database dependencies. Review outputs and document execution errors or discrepancies.

## 5. Python Environment

**Notebook:** `02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

| Dependency | Recorded version |
|---|---|
| Pandas | 2.3.3 |
| NumPy | 2.3.5 |
| Matplotlib | Not recorded |
| Pillow | Not recorded |
| IPython | Not recorded |
| Python | Not recorded |

Install dependencies:

```bash
python -m pip install pandas numpy matplotlib pillow ipython
```

Check versions:

```bash
python --version
python -m pip show pandas numpy matplotlib pillow ipython
```

Run the notebook sequentially in Jupyter.

Run the notebook sequentially in Jupyter.

**Note:** The notebook visualises supplied analytical results; it does not independently connect to SQL Server or refresh query results. Validate outputs against the published report and dashboard.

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

These are published reference figures, not independently reproduced results. Allow for rounding differences during reconciliation.

## 7. Reconciliation Checklist

- [ ] Original source data and database objects confirmed.
- [ ] SQL scripts executed successfully.
- [ ] Data quality and integrity checks completed.
- [ ] Gross Sales less Discounts reconciles to Net Revenue.
- [ ] Net Revenue less COGS reconciles to Gross Profit.
- [ ] Gross Margin and transaction counts reconciled.
- [ ] Employee and absence metrics validated.
- [ ] Queries 15, 21 and 22 independently verified.
- [ ] Notebook outputs reconciled with published results.
- [ ] Discrepancies documented and resolved.

Only tick completed tests.

## 8. Reproduction Record

| Item | Result |
|---|---|
| Test date | |
| SQL Server / client versions | |
| Python / package versions | |
| Source data verified | |
| SQL execution | |
| Notebook execution | |
| KPI reconciliation | |
| Outstanding discrepancies | |
| Reproduction outcome | Not yet independently verified |

Classify the outcome as **Successful**, **Partially Successful** or **Unsuccessful**, based on actual execution and reconciliation evidence.

**Documentation note:** Undocumented historical environment details are disclosed rather than assumed. Independent reproduction should only be claimed after successful execution and validation of the SQL workflow, notebook and published results.
