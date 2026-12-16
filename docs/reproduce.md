# Reproduction Guide — Mega Supermart 2025 BI Analytics

This guide outlines the project requirements, analytical workflow and validation procedures for the Mega Supermart 2025 Business Intelligence project.

**Repository:** [Mega-Supermart-2025-BI-Analytics](https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics)

**Technologies:** SQL | Python | Jupyter Notebook | Power BI | Excel

---

## 1. Project Structure

| Deliverable | Description |
|---|---|
| `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` | Final analytical report |
| `executive_dashboard.png` | Executive dashboard preview |
| `02_SQL_Analysis/` | 22 numbered analytical queries and Python notebook |
| `README.md` | Project overview and KPI summary |
| `docs/reproduce.md` | Reproduction guide |

Queries 05 and 06 are consolidated into one SQL script.

## 2. Requirements

A complete reproduction requires:

- Original Mega Supermart source dataset.
- Compatible SQL database engine and client.
- Python and Jupyter Notebook.
- Python packages required by the visualisation notebook.
- SQL scripts in `02_SQL_Analysis/`.

**Environment note:** The original database version, SQL client, data-import procedure and exact Python dependency versions are not fully documented. These should be established from the original working environment. The original source dataset is not currently included in the public repository.

## 3. Setup and Execution

Clone the repository:

```bash
git clone https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics.git
cd Mega-Supermart-2025-BI-Analytics
```

### SQL workflow

1. Import the original source data into the database.
2. Verify table structures, data types and relationships.
3. Review the 22 numbered SQL queries.
4. Execute scripts in numerical order, subject to their actual dependencies.
5. Review query outputs and investigate discrepancies.

The SQL analysis covers data quality, financial performance, product profitability, discount effectiveness, transaction analysis, store performance and workforce analytics.

### Python workflow

Open:

`02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

Check Python and package versions:

```bash
python --version
python -m pip freeze
```

Install Jupyter Notebook if necessary:

```bash
python -m pip install notebook
```

Install the additional packages required by the notebook, verify local file paths and database connections, and execute the notebook cells in order.

## 4. Published KPI Control Totals

The following published results serve as reference values for analytical validation.

| KPI | Published Result |
|---|---:|
| Gross Sales | CAD 123.36M |
| Discounts | CAD 2.24M |
| Net Revenue | CAD 121.12M |
| Cost of Goods Sold (COGS) | CAD 76.82M |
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

Particular attention should be given to:

- **Query 15:** Business unit profitability.
- **Query 21:** Estimated labour cost.
- **Query 22:** Absence and labour cost efficiency.

## 5. Validation Checklist

- [ ] Original source data and database tables verified.
- [ ] SQL scripts reviewed and executed.
- [ ] Data quality and referential integrity checked.
- [ ] Revenue, discounts, COGS and gross profit reconciled.
- [ ] Transaction counts and employee headcount verified.
- [ ] Weighted absence rate independently checked.
- [ ] Queries 15, 21 and 22 reviewed.
- [ ] Python notebook executed successfully.
- [ ] PDF report and dashboard reconciled against analytical outputs.

Only mark items complete after performing the corresponding checks.

## 6. Reproducibility and Limitations

The repository provides the final analytical report, executive dashboard, SQL scripts, Python notebook and supporting documentation.

Independent reproduction requires access to the original source dataset and a compatible technical environment. Database configuration, data-import details and Python dependencies must be confirmed from the original working files.

Published KPI figures are reference control totals, not proof of independent reproduction. Any discrepancies should be investigated and documented before claiming successful validation.

---

**Project Focus:** Business Intelligence | Financial Analytics | SQL | Python | Data Quality | Management Reporting

**Author:** Rainee (Ruirui) Mao




