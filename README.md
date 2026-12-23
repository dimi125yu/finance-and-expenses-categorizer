# Finance and Expenses Categorizer

## Description

The following project is an end-to-end extract, load, and transform pipeline that utilizes a raw personal finance dataset in order to transform the bank transactions into categorized spend and monthly-variance marts.

Kaggle Dataset Used: https://www.kaggle.com/datasets/ramyapintchy/personal-finance-data?select=Personal_Finance_Dataset.csv

### What is an Extract Load and Transform Pipeline?

For those who do not understand what an ELT or Extract, Load, and Transform Pipeline is, it is essentially the following:

Raw data is pulled from sources (kaggle in this case), loaded directly into a cloud data warehouse (snowflake in this case), and then transformed in the target system (using dbt in this case).

It is an efficient way to store raw data and keep it accessible for reprocessing and analysis.

## Creating the Pipeline

Here is a step-by-step procedure on how the pipeline was created

### Step 1: Ingestion

Load Personal_Finance_Dataset.csv into FINANCE_DB.RAW.RAW_TRANSACTIONS using Python and pyarrow (write_pandas).

### Step 2: Seeds

Add version-controlled lookup tables in seeds/ (merchant_mapping.csv, monthly_budgets.csv) and load them with dbt seed.

### Step 3: Staging

Define _sources.yml, type/trim/parse fields in stg_transactions.sql, and enforce not_null checks in _stg_schema.yml.

### Step 4: Intermediate

Join stg_transactions to merchant_mapping in int_transactions_categorized.sql to standardize merchants and resolve final_category.

### Step 5: Marts

Aggregate non-income spend by month and category in mart_monthly_budget_variance.sql, then run dbt build --full-refresh.

## Working With the Data