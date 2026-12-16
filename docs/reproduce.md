# Reproduction Guide — Mega Supermart 2025 BI Analytics

This guide documents the project structure, technical requirements, analytical workflow and validation procedures for the Mega Supermart 2025 Business Intelligence project.

**Repository:** [Mega-Supermart-2025-BI-Analytics](https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics)

**Technologies:** SQL | Python | Jupyter Notebook | Power BI | Excel

---

## 1. Project Structure

| Deliverable | Description |
|---|---|
| `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` | Final analytical report |
| `executive_dashboard.png` | Executive dashboard |
| `02_SQL_Analysis/` | 22 numbered SQL queries and Python notebook |
| `README.md` | Project overview and KPI summary |
| `docs/reproduce.md` | Reproduction and validation guide |

The project covers data quality, financial performance, product profitability, sales analysis, store performance and workforce analytics.

## 2. Requirements

A complete reproduction requires:

- Original Mega Supermart source dataset.
- Compatible SQL database engine and client.
- Python and Jupyter Notebook.
- Required Python packages identified from notebook imports.
- SQL scripts in `02_SQL_Analysis/`.

**Note:** The original database version, source-data import procedure and exact Python dependency versions should be confirmed from the working environment. The source dataset is not currently listed among the public repository deliverables.

## 3. Setup and Execution

Clone the repository:

```bash
git clone https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics.git
cd Mega-Supermart-2025-BI-Analytics
```

### SQL workflow

1. Import the original source data into the intended database.
2. Verify table structures, data types and relationships.
3. Review and execute the 22 numbered SQL queries in `02_SQL_Analysis/`, following their actual dependencies.
4. Query 05–06 is provided as one consolidated script.
5. Review outputs and record any execution issues.

The SQL framework includes data integrity checks, financial analysis, product profitability, discount effectiveness, transaction analysis, store performance and labour cost analysis.

### Python workflow

Open:

`02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

Install Jupyter Notebook if required:

```bash
python -m pip install notebook
```

Install additional dependencies identified from the notebook imports, then execute the notebook cells in order.

Check local file paths and database connections before execution.

## 4. Published KPI Control Totals

The following figures are the published project results and serve as reference values for validation.

| KPI | Published Result |
|---|---:|
| Gross Sales | CAD 123.36M |
| Discounts | CAD 2.24M |
| Net Revenue | CAD 121.12M |
| COGS | CAD 76.82M |
| Gross Profit | CAD 44.30M |
| Gross Profit Margin | 36.58% |
| Transactions | 426,130 |
| Employees | 1,200 |
| Weighted Absence Rate | 2.364% |
| Revenue Contribution from CAD 500+ Transactions | 45.19% |

### Financial reconciliation

- Net Revenue = Gross Sales − Discounts
- Gross Profit = Net Revenue − COGS
- Gross Profit Margin = Gross Profit ÷ Net Revenue × 100

Pay particular attention to Query 15 (business unit profitability), Query 21 (estimated labour cost) and Query 22 (absence and labour cost efficiency).

## 5. Validation Checklist

- [ ] Original source data and database tables verified.
- [ ] SQL scripts reviewed and executed.
- [ ] Data quality and referential integrity checked.
- [ ] Revenue, discounts, COGS and gross profit reconciled.
- [ ] Transaction and employee counts validated.
- [ ] Weighted absence rate independently checked.
- [ ] Queries 15, 21 and 22 reviewed.
- [ ] Python notebook executed successfully.
- [ ] PDF report and dashboard figures reconciled with analytical outputs.

Only mark checks complete after performing the corresponding validation.

## 6. Reproducibility and Limitations

The repository provides the final analytical report, executive dashboard, SQL scripts and Python notebook.

Independent reproduction requires access to the original source dataset and a compatible technical environment. Database configuration, source-data import details and Python dependencies must be established from the original working files.

Published KPI figures are reference control totals, not proof of independent reproduction. Any differences should be investigated and documented before claiming successful validation.

## 7. Deliverables

- **Report:** `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf`
- **Dashboard:** `executive_dashboard.png`
- **SQL:** `02_SQL_Analysis/`
- **Python:** `Mega_Supermart_SQL_Visualisations.ipynb`

**Project focus:** Business Intelligence | Financial Analytics | SQL | Python | Data Quality | Management Reporting

**Author:** Rainee (Ruirui) Mao
