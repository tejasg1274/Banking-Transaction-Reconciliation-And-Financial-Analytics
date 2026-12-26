# Banking Transaction Reconciliation & Financial Analytics

## 📌 Project Overview

The **Banking Transaction Reconciliation & Financial Analytics** project focuses on analyzing banking transactions, comparing bank statements with internal financial ledger records, and generating meaningful financial insights through data analytics.

In banking operations, transaction records maintained by banks and internal accounting systems may differ due to missing entries, duplicate transactions, amount differences, date discrepancies, or differences in transaction statuses.

This project follows an end-to-end data analytics workflow using **Microsoft Excel, Python, SQL, and Power BI** to examine transaction data, perform data preparation, analyze financial records, and present key findings through an interactive dashboard.

The objective is to demonstrate how data analytics can support financial monitoring, transaction analysis, data quality checks, and better operational visibility.

---

## 🎯 Business Problem
This project addresses the following business questions:

- How do transaction volumes and financial amounts differ between bank statements and internal ledgers?
- Which transaction types contribute the most to total transaction volume?
- How are transactions distributed across different banking channels?
- How do debit and credit transactions contribute to total transaction amounts?
- How does transaction activity vary over time?
- How do transaction volumes differ across branches?
- How can duplicate, missing, and inconsistent transaction references be identified?
- How can financial data be transformed into meaningful business insights?

---

## 🎯 Project Objectives

1. Understand and inspect banking transaction datasets.
2. Perform data profiling and identify data quality issues.
3. Clean and standardize transaction records using Python and Excel.
4. Use SQL to analyze banking and ledger data.
5. Explore transaction references, duplicate records, and reconciliation scenarios.
6. Analyze account-wise, branch-wise, and transaction-level information.
7. Develop an interactive Power BI dashboard.
8. Identify business observations and provide data-driven recommendations.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Initial data inspection, duplicate checks, validation, and data preparation |
| Python | Data profiling, cleaning, exploratory data analysis, and preprocessing |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualization and exploratory analysis |
| MySQL | Data storage, querying, joins, aggregations, and reconciliation analysis |
| Power BI | Interactive dashboard development and financial analytics |
| DAX | KPI calculations and measures |
| Jupyter Notebook | Python analysis environment |
| Git & GitHub | Version control and project documentation |

---

## 📂 Dataset Description
The dataset is organized into the following files:

| Dataset | Description |
|---|---|
| `bank_statement.csv` | Banking transaction records |
| `internal_ledger.csv` | Internal financial ledger entries |
| `account_master.csv` | Account-level information |
| `branch_master.csv` | Branch-level information |
| `reconciliation_ground_truth.csv` | Expected reconciliation scenarios used for validation |
| `data_dictionary.csv` | Dataset and column descriptions |

### Dataset Summary

| Dataset | Records |
|---|---:|
| Bank Statement | 10,800 |
| Internal Ledger | 12,000 |
| Account Master | 80 |
| Branch Master | 10 |
| Combined Reconciliation Data | 22,800 |

**Dataset characteristics:**
- Transaction data spans the year 2025.
- Transaction records are associated with 80 accounts.
- Account information covers 10 branches.
- Transaction records contain debit and credit entries.
- Both bank and ledger datasets contain repeated transaction references.


---

## 🔄 Project Workflow

The project follows a structured end-to-end data analytics process.

### 1. Data Inspection – Microsoft Excel

Initial examination of raw datasets was performed using Microsoft Excel.

Activities:
- Reviewed dataset structure and column names.
- Checked row counts and data types.
- Identified missing values.
- Examined duplicate transaction references.
- Checked uniqueness of bank and ledger record IDs.
- Inspected account and branch master data.
- Performed initial data validation.

**Outcome:** Better understanding of the datasets and identification of important data quality considerations before analysis.

### 2. Data Profiling & Cleaning – Python

Python was used for detailed data profiling, exploratory data analysis, and preprocessing.

**Libraries used:**
- Pandas
- NumPy
- Matplotlib
- Seaborn

Activities:
- Loaded and inspected all major datasets.
- Examined dataset dimensions, column information, and data types.
- Checked missing values and duplicate records.
- Analyzed transaction amounts and distributions.
- Examined debit and credit transaction patterns.
- Analyzed transaction types, channels, and batches.
- Performed date-based and monthly transaction analysis.
- Examined duplicate transaction references.
- Standardized text fields.
- Converted amount columns into appropriate numeric formats.
- Validated date fields and important identifiers.
- Prepared standardized bank and ledger datasets.
- Combined bank and ledger records into a unified reconciliation dataset.

**Outcome:** Prepared cleaned datasets for SQL analysis and Power BI reporting.

### 3. SQL Analysis – MySQL

MySQL was used to store, query, compare, and analyze the prepared banking datasets.

**SQL concepts applied:**

- SELECT, DISTINCT, WHERE, ORDER BY, LIMIT
- AND, OR, IN, BETWEEN, LIKE
- NULL handling
- Aggregate functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- CASE WHEN statements
- INNER JOIN and LEFT JOIN
- Multi-table joins
- Subqueries
- Common Table Expressions (CTEs)
- EXISTS and NOT EXISTS
- Date functions and date-based aggregation
- Window functions:
  - ROW_NUMBER()
  - RANK()
  - DENSE_RANK()
  - LAG()
- CREATE VIEW and view-based analysis

**Key analysis areas:**

1. Bank transaction summary.
2. Internal ledger transaction summary.
3. Bank versus ledger record comparison.
4. Duplicate transaction reference identification.
5. Missing transaction reference analysis.
6. Amount discrepancy analysis.
7. Date discrepancy analysis.
8. Account-wise transaction analysis.
9. Branch-wise financial analysis.
10. Transaction type and channel analysis.
11. Debit and credit analysis.
12. Reconciliation scenario examination.

**Outcome:** Developed practical SQL experience in relational data analysis, multi-table queries, and financial transaction investigation.

### 4. Financial Dashboard – Microsoft Power BI

An interactive Power BI dashboard was developed to present banking transaction information in a clear and understandable format.

**Dashboard: Banking Transaction Overview**

#### Key Performance Indicators (KPIs)

- Total Bank Transactions
- Total Ledger Transactions
- Total Bank Amount
- Total Ledger Amount

#### Dashboard Visualizations

| Visualization | Analysis |
|---|---|
| Bank vs Ledger KPIs | Compares transaction volumes and financial amounts |
| Transaction Distribution by Channel | Examines transaction activity across banking channels |
| Monthly Transaction Trend | Shows transaction activity over time |
| Transaction Volume by Type | Compares different transaction categories |
| Transactions by Branch | Examines branch-wise transaction volume |
| Debit vs Credit Analysis | Shows the contribution of debit and credit amounts |

#### Interactive Filters

- Transaction Date
- Branch
- Transaction Type
- Channel

#### DAX Measures

```dax
Total Bank Records =
COUNTROWS(bank_recon)

Total Ledger Records =
COUNTROWS(ledger_recon)

Total Bank Amount =
SUM(bank_recon[amount])

Total Ledger Amount =
SUM(ledger_recon[amount])
```

**Outcome:** A consolidated dashboard that provides an overview of banking transactions, financial amounts, transaction patterns, and branch-level activity.

---

## 📊 Business Insights & Recommendations

The dashboard supports the examination of several important business areas.

### 1. Bank vs Ledger Financial Comparison

**Observation:** Bank statement amounts and internal ledger amounts can be compared to identify differences between the two financial records.

**Business Implication:** Differences in reported amounts require further investigation before financial reporting is finalized.

**Recommendation:** Establish periodic bank-to-ledger comparisons and investigate unexplained differences.

### 2. Transaction Channel Analysis

**Observation:** Channel-wise transaction distribution helps identify the channels contributing to overall transaction activity.

**Business Implication:** Understanding channel usage can help banking teams monitor transaction patterns and allocate operational resources.

**Recommendation:** Monitor transaction volumes across channels and investigate unusual changes in activity.

### 3. Monthly Transaction Trends

**Observation:** Monthly analysis helps examine changes in transaction activity over time.

**Business Implication:** Transaction trends can support operational planning and help identify unusual fluctuations.

**Recommendation:** Review monthly transaction patterns and compare activity across reporting periods.

### 4. Transaction Type Analysis

**Observation:** Different transaction types contribute differently to overall transaction volume.

**Business Implication:** Identifying high-volume transaction categories helps prioritize monitoring activities.

**Recommendation:** Monitor transaction categories with higher activity and investigate unexpected variations.

### 5. Branch-wise Transaction Analysis

**Observation:** Branch-level transaction analysis provides visibility into the distribution of banking activity across branches.

**Business Implication:** Branch-level comparisons can help identify differences in transaction activity and operational requirements.

**Recommendation:** Review branch-level transaction trends regularly and investigate significant deviations.

### 6. Debit and Credit Analysis

**Observation:** Debit and credit amounts provide an overview of the movement of money within the analyzed transaction records.

**Business Implication:** Understanding debit and credit distribution supports financial monitoring and reporting.

**Recommendation:** Track debit and credit trends over time and investigate unusual changes.

**Note:** These are analytical observations and recommendations. They should not be interpreted as confirmed fraud, financial loss, or operational failure. Exact business conclusions should be based on validated dashboard values and reconciliation results.

---

## 🗂️ Project Folder Structure

```text
Banking-Transaction-Reconciliation/
│
├── Dataset/
│   ├── Raw/
│   │   ├── account_master.csv
│   │   ├── bank_statement.csv
│   │   ├── branch_master.csv
│   │   ├── data_dictionary.csv
│   │   ├── internal_ledger.csv
│   │   └── reconciliation_ground_truth.csv
│   │
│   └── Processed/
│       ├── account_master.xlsx
│       ├── bank_statement.xlsx
│       ├── branch_master.xlsx
│       ├── data_dictionary.xlsx
│       ├── internal_ledger.xlsx
│       └── reconciliation_ground_truth.xlsx
│
├── Excel/
│   └── Cleaned/
│       ├── account_master_clean.csv
│       ├── bank_recon.csv
│       ├── branch_master_clean.csv
│       ├── ledger_recon.csv
│       └── reconciliation_data.csv
│
├── Python/
│   ├── python_EDA.ipynb
│   ├── import_data_to_account_master.ipynb
│   ├── import_data_to_bank_statement.ipynb
│   ├── import_data_to_branch_master.ipynb
│   ├── import_data_to_internal_ledger.ipynb
│   ├── import_data_to_reconciliation_Data.ipynb
│   └── Import_data_to_reconciliation_ground_truth.ipynb
│
├── SQL/
│   └── Queries_3.sql
│
├── PowerBI/
│   └── Banking_dashboard.pbix
│
└── README.md
```

---

## 📈 Key Learning Outcomes

Through this project, I gained practical experience in:

- Understanding financial transaction datasets and relational data structures.
- Performing data profiling and exploratory data analysis.
- Identifying duplicate references and data quality issues.
- Cleaning and standardizing datasets using Python.
- Writing SQL queries for financial and operational analysis.
- Working with multi-table relationships and joins.
- Applying aggregations, subqueries, CTEs, and window functions.
- Creating DAX measures and interactive Power BI visualizations.
- Translating analytical observations into business recommendations.
- Managing project files and version control using Git and GitHub.


---

## 🚀 Future Improvements

- Implement robust record-level matching for repeated transaction references.
- Improve reconciliation validation against expected scenarios.
- Develop exception monitoring for unmatched and inconsistent transactions.
- Add more detailed account-level financial analysis.
- Explore automated reporting and reconciliation monitoring.
- Improve dashboard reporting with validated reconciliation KPIs.

---


- **Author:** Tejas Gangapurkar
- **LinkedIn:** www.linkedin.com/in/tejas-gangapurkar-3b2ab32b2
- **GitHub:** https://github.com/tejasg1274
- **Email:** tejasg1274@gmail.com


## Support these Project - 
⭐ If you find this project useful, consider giving it a star! Your support is appreciated.

---

