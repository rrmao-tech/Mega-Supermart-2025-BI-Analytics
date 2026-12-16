# Reproduction Guide – Mega Supermart 2025 BI Analytics

## 1. Overview

This guide outlines how to reproduce and validate the project's SQL analysis, Python visualisations and published business intelligence results.

The project analyses sales performance, profitability, workforce metrics and operational efficiency.

## 2. Repository Structure

```text
Mega-Supermart-2025-BI-Analytics/
├── 02_SQL_Analysis/
│   ├── 22 numbered SQL scripts
│   └── Mega_Supermart_SQL_Visualisations.ipynb
├── docs/
│   └── reproduce.md
├── 01_Mega_Supermart_2025_Improved_Final_BI_Report.pdf
├── Mega_Supermart_2025_Executive_Dashboard_Colour.png
└── README.md
```

## 3. Requirements

- Original source dataset.
- Compatible SQL database and SQL client.
- Python and Jupyter Notebook or JupyterLab.
- Python packages required by the notebook.

Database and package versions should be documented when reproducing the analysis.

## 4. Execution Workflow

**SQL Analysis**

1. Import the original source data into the database.
2. Verify table structures, data types and record counts.
3. Execute the 22 numbered SQL scripts in numerical order, subject to dependencies.
4. Validate query outputs and intermediate results.

**Python Visualisation**

1. Open `Mega_Supermart_SQL_Visualisations.ipynb`.
2. Configure database connections or input-file paths.
3. Install the required Python dependencies.
4. Execute the notebook sequentially.
5. Compare generated outputs with the published report and dashboard.

## 5. KPI Reference Results

| Metric | Published Result |
|---|---:|
| Net Revenue | CAD 121.12M |
| Gross Profit | CAD 44.30M |
| Gross Profit Margin | 36.58% |
| Transactions | 426,130 |
| Employees | 1,200 |
| Weighted Absence Rate | 2.364% |
| CAD 500+ Revenue Contribution | 45.19% |

These figures serve as reference control totals. Differences should be investigated against source data, calculation definitions and rounding conventions.

## 6. Validation Checklist

- [ ] Source data imported and verified.
- [ ] SQL scripts executed successfully.
- [ ] Key calculations and query outputs reconciled.
- [ ] Python notebook executed successfully.
- [ ] KPI results checked against published references.
- [ ] Discrepancies documented and investigated.

## 7. Reproducibility Notes

Record the database engine, software versions, source-data version, execution date and any deviations from the original analytical environment.

Independent reproduction should only be claimed after successful execution and validation.

---

**End of Reproduction Guide**
