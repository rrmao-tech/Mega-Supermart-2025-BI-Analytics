# Reproduction Guide — Mega Supermart 2025 BI Analytics

This guide describes the project structure, technical requirements, analytical workflow and validation procedures for the Mega Supermart 2025 Business Intelligence project.

**Repository:** [Mega-Supermart-2025-BI-Analytics](https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics)

**Technology Stack:** SQL | Python | Jupyter Notebook | Power BI | Excel

---

## 1. Project Contents

| Deliverable | Description |
|---|---|
| `01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf` | Final BI analytical report |
| `executive_dashboard.png` | Executive dashboard preview |
| `02_SQL_Analysis/` | Numbered SQL scripts and Python notebook |
| `README.md` | Project overview and KPI summary |
| `docs/reproduce.md` | Reproduction and validation guide |

The project covers data quality, financial performance, product profitability, sales analysis, store performance and workforce analytics.

## 2. Requirements

A complete reproduction requires:

- Original Mega Supermart source dataset.
- Compatible SQL database engine and client.
- Python and Jupyter Notebook.
- Python packages required by the visualisation notebook.
- SQL scripts contained in `02_SQL_Analysis/`.

**Environment note:** The original database engine, version, source-data import procedure and exact Python dependency versions are not established in the public documentation. These should be confirmed from the original working environment.

The original source dataset is not currently listed among the public repository deliverables and must be obtained separately.

## 3. Setup and Execution

Clone the repository:

```bash
git clone https://github.com/rrmao-tech/Mega-Supermart-2025-BI-Analytics.git
cd Mega-Supermart-2025-BI-Analytics
```

### SQL workflow

1. Import the original source data into the database.
2. Verify table structures, data types and relationships.
3. Review the 22 numbered SQL scripts in `02_SQL_Analysis/`.
4. Execute the scripts in numerical order, subject to their actual dependencies.
5. Check execution results and record any errors or discrepancies.

The SQL analysis covers data integrity, financial performance, product profitability, discount effectiveness, transaction analysis, store performance and labour cost.

### Python workflow

Open:

`02_SQL_Analysis/Mega_Supermart_SQL_Visualisations.ipynb`

Check the Python version and installed packages:

```bash
python --version
python -m pip freeze
```

Install Jupyter Notebook if required:

```bash
python -m pip install notebook
```

Install the additional dependencies identified from the notebook imports.

Open the notebook, verify local file paths and database connections, and execute the cells in order.

## 4. Published KPI Control Totals

The following figures are the published project results and serve as reference values for analytical validation.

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

- **Net Revenue** = Gross Sales − Discounts
- **Gross Profit** = Net Revenue − COGS
- **Gross Profit Margin** = Gross Profit ÷ Net Revenue × 100

Particular attention should be given to:

- **Query 15:** Business unit profitability.
- **Query 21:** Estimated labour cost.
- **Query 22:** Absence and labour cost efficiency.

These calculations should be checked against the original source data and project definitions.

## 5. Validation Checklist

- [ ] Original source data and database tables verified.
- [ ] SQL scripts reviewed and executed.
- [ ] Data quality and referential integrity checked.
- [ ] Gross Sales, Discounts and Net Revenue reconciled.
- [ ] COGS, Gross Profit and Gross Profit Margin reconciled.
- [ ] Transaction and employee counts validated.
- [ ] Weighted Absence Rate independently checked.
- [ ] Queries 15, 21 and 22 reviewed.
- [ ] Python notebook executed successfully.
- [ ] PDF report and dashboard reconciled against analytical outputs.

Only mark an item complete after the corresponding validation has been performed.

## 6. Reproducibility and Limitations

The repository provides the final analytical report, executive dashboard, SQL scripts, Python visualisation notebook and supporting documentation.

Independent reproduction requires access to the original source dataset and a compatible technical environment.

Database configuration, data-import details and Python dependencies should be established from the original working files rather than assumed.

Published KPI figures are reference control totals, not evidence of an independently completed reproduction. Any discrepancies should be investigated and documented before claiming successful validation.

---

**Project Focus:** Business Intelligence | Financial Analytics | SQL | Python | Data Quality | Management Reporting

**Author:** Rainee (Ruirui) Mao


