# creating the banking database 
CREATE DATABASE banking_reconciliation;

# use the banking database 
USE banking_reconciliation;

SHOW DATABASES;

# create table of bank statememt 
CREATE TABLE bank_statement (
    record_id VARCHAR(50),
    transaction_ref VARCHAR(50),
    transaction_date DATE,
    account_id VARCHAR(50),
    transaction_type VARCHAR(50),
    debit_credit VARCHAR(20),
    amount DECIMAL(15,2),
    currency VARCHAR(10),
    channel VARCHAR(50),
    batch_id VARCHAR(50),
    record_status VARCHAR(50),
    source VARCHAR(20)
);


# create table of internal ledger 
CREATE TABLE internal_ledger (
    record_id VARCHAR(50),
    transaction_ref VARCHAR(50),
    transaction_date DATE,
    account_id VARCHAR(50),
    transaction_type VARCHAR(50),
    debit_credit VARCHAR(20),
    amount DECIMAL(15,2),
    currency VARCHAR(10),
    channel VARCHAR(50),
    batch_id VARCHAR(50),
    record_status VARCHAR(50),
    source VARCHAR(20)
);


# creating table for reconciliation_data 
CREATE TABLE reconciliation_data (
    record_id VARCHAR(50),
    transaction_ref VARCHAR(50),
    transaction_date DATE,
    account_id VARCHAR(50),
    transaction_type VARCHAR(50),
    debit_credit VARCHAR(20),
    amount DECIMAL(15,2),
    currency VARCHAR(10),
    channel VARCHAR(50),
    batch_id VARCHAR(50),
    record_status VARCHAR(50),
    source VARCHAR(20)
);


# creating the table reconciliation_ground_truth
CREATE TABLE IF NOT EXISTS reconciliation_ground_truth (
    transaction_ref VARCHAR(50),
    expected_scenario VARCHAR(50)
);


SHOW TABLES;

# Import the Excel CSV to SQL table via python jupyter notebook ---------------------------------------

# checking the data into bank_statement table 
select count(*) from bank_statement;
select*from bank_statement;


# checking the data into internal_ledger table
select count(*) from internal_ledger;
select*from internal_ledger;


# checking the data into reconciliation_data table 
select count(*) from reconciliation_data;
select*from reconciliation_data;


# checking the data into reconciliation_ground_truth table 
select count(*) from reconciliation_ground_truth;
select*from reconciliation_ground_truth;

# creating the account master table
CREATE TABLE account_master (
    account_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50),
    account_type VARCHAR(50),
    branch_id VARCHAR(50),
    account_currency VARCHAR(10),
    account_status VARCHAR(50),
    account_open_date DATE
);


# creating the branch master table 
CREATE TABLE branch_master (
    branch_id VARCHAR(50) PRIMARY KEY,
    branch_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

SHOW TABLES;


USE banking_reconciliation;
SHOW TABLES;

# Basic SQL queries-----------------------------------------------------
SELECT * FROM bank_statement;
SELECT * FROM internal_ledger;
SELECT * FROM account_master;
SELECT * FROM branch_master;


# Specific columns 
SELECT transaction_ref, amount, transaction_date FROM bank_statement;

# Distinct values 
SELECT DISTINCT transaction_type
FROM bank_statement;

SELECT DISTINCT channel
FROM bank_statement;

SELECT DISTINCT debit_credit
FROM bank_statement;


# WHERE condition
SELECT * FROM bank_statement WHERE amount > 50000;


# AND / OR 
SELECT *
FROM bank_statement
WHERE amount > 10000
AND debit_credit = 'DEBIT';

SELECT *
FROM bank_statement
WHERE channel = 'ATM'
OR channel = 'UPI';


# IN / NOT IN
SELECT *
FROM bank_statement
WHERE channel IN ('UPI', 'ATM', 'NEFT');

SELECT *
FROM bank_statement
WHERE channel NOT IN ('UPI', 'ATM');


# BETWEEN
SELECT *
FROM bank_statement
WHERE amount BETWEEN 10000 AND 50000;


# LIKE 
SELECT *
FROM bank_statement
WHERE transaction_ref LIKE 'TXN%';


# NULL VALUES 
SELECT *
FROM bank_statement
WHERE account_id IS NULL;


# ORDER BY + LIMIT 
SELECT *
FROM bank_statement
ORDER BY amount DESC
LIMIT 10;


# Aggregate Functions--------------------------------------
# Total transactions 
SELECT COUNT(*) AS total_transactions
FROM bank_statement;


# Total transaction amount 
SELECT SUM(amount) AS total_amount
FROM bank_statement;


# Average transaction amount 
SELECT AVG(amount) AS average_amount
FROM bank_statement;


# Minimum and Maximum amount 
SELECT
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount
FROM bank_statement;


# Group by transaction type 
SELECT
    transaction_type,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY transaction_type;


# Debit and credit analysis 
SELECT
    debit_credit,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY debit_credit;


# Channelwise analysis
SELECT
    channel,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY channel
ORDER BY total_amount DESC;


# Having condition 
SELECT
    account_id,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY account_id
HAVING SUM(amount) > 100000;


# Count distinct 
SELECT
    COUNT(DISTINCT account_id) AS unique_accounts,
    COUNT(DISTINCT transaction_ref) AS unique_references
FROM bank_statement;


# Join Queries ----------------------------------------------
# Inner join - Account and Branch 
SELECT
    a.account_id,
    a.customer_id,
    a.account_type,
    a.branch_id,
    b.*
FROM account_master AS a
INNER JOIN branch_master AS b
    ON a.branch_id = b.branch_id;
    
    
# Left join - All accounts and their branch details 
SELECT
    a.account_id,
    a.branch_id,
    b.*
FROM account_master AS a
LEFT JOIN branch_master AS b
    ON a.branch_id = b.branch_id;
    
    
# Account and Branch transaction join 
SELECT
    b.transaction_ref,
    b.amount,
    b.transaction_date,
    a.account_id,
    a.customer_id,
    a.account_type
FROM bank_statement AS b
INNER JOIN account_master AS a
    ON b.account_id = a.account_id;
    
    
# Three tables join 
SELECT
    b.transaction_ref,
    b.amount,
    a.customer_id,
    a.account_type,
    a.branch_id,
    br.*
FROM bank_statement AS b
INNER JOIN account_master AS a
    ON b.account_id = a.account_id
INNER JOIN branch_master AS br
    ON a.branch_id = br.branch_id;
    
    
# Find unmatched columns using left join 
SELECT
    b.*
FROM bank_statement AS b
LEFT JOIN account_master AS a
    ON b.account_id = a.account_id
WHERE a.account_id IS NULL;


# CASE WHEN - Business logic 
# Transaction amount category 
SELECT
    transaction_ref,
    amount,
    CASE
        WHEN amount < 10000 THEN 'LOW VALUE'
        WHEN amount BETWEEN 10000 AND 50000 THEN 'MEDIUM VALUE'
        ELSE 'HIGH VALUE'
    END AS transaction_category
FROM bank_statement;


# Debit / Credit classification 
SELECT
    transaction_ref,
    debit_credit,
    CASE
        WHEN debit_credit = 'DEBIT' THEN 'MONEY OUT'
        WHEN debit_credit = 'CREDIT' THEN 'MONEY IN'
        ELSE 'UNKNOWN'
    END AS transaction_direction
FROM bank_statement;


# Account status classification 
SELECT
    account_id,
    account_status,
    CASE
        WHEN account_status = 'ACTIVE' THEN 'ACTIVE ACCOUNT'
        ELSE 'OTHER STATUS'
    END AS status_category
FROM account_master;


# Date Functions --------------------------------------------------
# Monthly transaction analysis 
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;


# Year wise anlysis 
SELECT
    YEAR(transaction_date) AS transaction_year,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY YEAR(transaction_date);


# Month wise Debit / Credit 
SELECT
    MONTHNAME(transaction_date) AS month_name,
    debit_credit,
    SUM(amount) AS total_amount
FROM bank_statement
GROUP BY MONTHNAME(transaction_date), MONTH(transaction_date), debit_credit
ORDER BY MONTH(transaction_date);


# Specific date range 
SELECT *
FROM bank_statement
WHERE transaction_date
BETWEEN '2025-01-01' AND '2025-03-31';


# Subqueries and CTE ---------------------------------------------------------------
# More than average amount transactions 
SELECT *
FROM bank_statement
WHERE amount > (
    SELECT AVG(amount)
    FROM bank_statement
);


# Higest transactions 
SELECT *
FROM bank_statement
WHERE amount = (
    SELECT MAX(amount)
    FROM bank_statement
);


# Account wise analysis using CTEs 
WITH account_analysis AS (
    SELECT
        account_id,
        COUNT(*) AS total_transactions,
        SUM(amount) AS total_amount
    FROM bank_statement
    GROUP BY account_id
)
SELECT *
FROM account_analysis
WHERE total_amount > 100000;


# Exists 
SELECT *
FROM account_master AS a
WHERE EXISTS (
    SELECT 1
    FROM bank_statement AS b
    WHERE b.account_id = a.account_id
);


# Not exists 
SELECT *
FROM account_master AS a
WHERE NOT EXISTS (
    SELECT 1
    FROM bank_statement AS b
    WHERE b.account_id = a.account_id
);


# Window function ------------------------------------------------- 
# Row Number 
SELECT
    transaction_ref,
    account_id,
    amount,
    ROW_NUMBER() OVER (
        PARTITION BY account_id
        ORDER BY amount DESC
    ) AS row_num
FROM bank_statement;


# Rank 
SELECT
    account_id,
    SUM(amount) AS total_amount,
    RANK() OVER (
        ORDER BY SUM(amount) DESC
    ) AS account_rank
FROM bank_statement
GROUP BY account_id;


# Dense rank 
SELECT
    account_id,
    SUM(amount) AS total_amount,
    DENSE_RANK() OVER (
        ORDER BY SUM(amount) DESC
    ) AS account_rank
FROM bank_statement
GROUP BY account_id;


# Running total 
SELECT
    transaction_date,
    amount,
    SUM(amount) OVER (
        ORDER BY transaction_date
    ) AS running_total
FROM bank_statement;


# LAG - previous transaction 
SELECT
    transaction_date,
    amount,
    LAG(amount) OVER (
        ORDER BY transaction_date
    ) AS previous_amount
FROM bank_statement;


# Banking Reconciliation – Project-Specific Queries-----------------------------------
# Bank Statement Duplicate References
SELECT
    transaction_ref,
    COUNT(*) AS duplicate_count
FROM bank_statement
GROUP BY transaction_ref
HAVING COUNT(*) > 1;


# Internal Ledger Duplicate References
SELECT
    transaction_ref,
    COUNT(*) AS duplicate_count
FROM internal_ledger
GROUP BY transaction_ref
HAVING COUNT(*) > 1;


# Comparing transaction reference counts of bank and ledger 
SELECT
    transaction_ref,
    COUNT(*) AS total_records,
    SUM(source = 'BANK') AS bank_records,
    SUM(source = 'LEDGER') AS ledger_records
FROM reconciliation_data
GROUP BY transaction_ref
HAVING COUNT(*) > 1;


# Total amount from Bank 
SELECT
    COUNT(*) AS bank_transactions,
    SUM(amount) AS bank_total_amount
FROM bank_statement;


# Total amount from ledger 
SELECT
    COUNT(*) AS ledger_transactions,
    SUM(amount) AS ledger_total_amount
FROM internal_ledger;


# Ledger references not in bank 
SELECT l.*
FROM internal_ledger AS l
WHERE NOT EXISTS (
    SELECT 1
    FROM bank_statement AS b
    WHERE b.transaction_ref = l.transaction_ref
);


# Account wise total bank vs ledger 
SELECT
    account_id,
    SUM(bank_amount) AS bank_total,
    SUM(ledger_amount) AS ledger_total
FROM (
    SELECT
        account_id,
        amount AS bank_amount,
        0 AS ledger_amount
    FROM bank_statement

    UNION ALL

    SELECT
        account_id,
        0 AS bank_amount,
        amount AS ledger_amount
    FROM internal_ledger
) AS combined_data
GROUP BY account_id;


# Branch wise transaction analysis 
SELECT
    a.branch_id,
    COUNT(*) AS total_transactions,
    SUM(b.amount) AS total_amount
FROM bank_statement AS b
INNER JOIN account_master AS a
    ON b.account_id = a.account_id
GROUP BY a.branch_id
ORDER BY total_amount DESC;


SHOW tables;


WITH bank_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS bank_count,
        SUM(amount) AS bank_amount
    FROM bank_statement
    GROUP BY transaction_ref
),

ledger_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS ledger_count,
        SUM(amount) AS ledger_amount
    FROM internal_ledger
    GROUP BY transaction_ref
),

all_refs AS (
    SELECT transaction_ref FROM bank_statement
    UNION
    SELECT transaction_ref FROM internal_ledger
)

SELECT
    r.transaction_ref,
    COALESCE(b.bank_count, 0) AS bank_count,
    COALESCE(l.ledger_count, 0) AS ledger_count,
    b.bank_amount,
    l.ledger_amount
FROM all_refs AS r
LEFT JOIN bank_summary AS b
    ON r.transaction_ref = b.transaction_ref
LEFT JOIN ledger_summary AS l
    ON r.transaction_ref = l.transaction_ref
ORDER BY r.transaction_ref;


# Duplicate References Summary
SELECT
    transaction_ref,
    COUNT(*) AS duplicate_count,
    SUM(amount) AS total_amount,
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount
FROM bank_statement
GROUP BY transaction_ref
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


# complex data of duplicate transaction 
SELECT
    record_id,
    transaction_ref,
    transaction_date,
    account_id,
    amount,
    debit_credit,
    channel,
    record_status
FROM bank_statement
WHERE transaction_ref IN (
    SELECT transaction_ref
    FROM bank_statement
    GROUP BY transaction_ref
    HAVING COUNT(*) > 1
)
ORDER BY transaction_ref, transaction_date;


# Internal Ledger Duplicate Detection
SELECT
    transaction_ref,
    COUNT(*) AS duplicate_count,
    SUM(amount) AS total_amount,
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount
FROM internal_ledger
GROUP BY transaction_ref
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

# Complete Duplicate Ledger Details
SELECT
    record_id,
    transaction_ref,
    transaction_date,
    account_id,
    amount,
    debit_credit,
    channel,
    record_status
FROM internal_ledger
WHERE transaction_ref IN (
    SELECT transaction_ref
    FROM internal_ledger
    GROUP BY transaction_ref
    HAVING COUNT(*) > 1
)
ORDER BY transaction_ref, transaction_date;


# Matched Transactions Analysis
# Transaction Matching
WITH bank_ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    b.transaction_ref,
    b.record_id AS bank_record_id,
    l.record_id AS ledger_record_id,
    b.account_id AS bank_account_id,
    l.account_id AS ledger_account_id,
    b.transaction_date AS bank_date,
    l.transaction_date AS ledger_date,
    b.amount AS bank_amount,
    l.amount AS ledger_amount,
    b.debit_credit AS bank_type,
    l.debit_credit AS ledger_type
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn;
    

# Exact Matched Transactions
WITH bank_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    b.transaction_ref,
    b.amount,
    b.transaction_date,
    b.account_id
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn
WHERE b.amount = l.amount
  AND b.transaction_date = l.transaction_date
  AND b.account_id = l.account_id
  AND b.debit_credit = l.debit_credit;
  
  
# Amount Mismatch Analysis
# Amount Mismatch Transactions
WITH bank_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    b.transaction_ref,
    b.record_id AS bank_record_id,
    l.record_id AS ledger_record_id,
    b.amount AS bank_amount,
    l.amount AS ledger_amount,
    (b.amount - l.amount) AS amount_difference,
    b.account_id AS bank_account,
    l.account_id AS ledger_account
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn
WHERE b.amount <> l.amount
ORDER BY ABS(b.amount - l.amount) DESC;

# Mismatch Summary
WITH bank_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    COUNT(*) AS mismatch_count,
    SUM(ABS(b.amount - l.amount)) AS total_amount_difference
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn
WHERE b.amount <> l.amount;


# Date Mismatch Analysis
# Date Mismatch Transactions
WITH bank_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    b.transaction_ref,
    b.record_id AS bank_record_id,
    l.record_id AS ledger_record_id,
    b.transaction_date AS bank_date,
    l.transaction_date AS ledger_date,
    DATEDIFF(b.transaction_date, l.transaction_date) AS date_difference,
    b.amount AS bank_amount,
    l.amount AS ledger_amount
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn
WHERE b.transaction_date <> l.transaction_date
ORDER BY ABS(DATEDIFF(b.transaction_date, l.transaction_date)) DESC;

# Date Mismatch Summary
WITH bank_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    COUNT(*) AS date_mismatch_count,
    SUM(
        ABS(DATEDIFF(b.transaction_date, l.transaction_date))
    ) AS total_date_difference_days
FROM bank_ranked AS b
INNER JOIN ledger_ranked AS l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn
WHERE b.transaction_date <> l.transaction_date;


# Missing Transactions Analysis
# Missing in Bank
SELECT
    l.record_id,
    l.transaction_ref,
    l.transaction_date,
    l.account_id,
    l.amount,
    l.debit_credit,
    l.channel
FROM internal_ledger AS l
WHERE NOT EXISTS (
    SELECT 1
    FROM bank_statement AS b
    WHERE b.transaction_ref = l.transaction_ref
)
ORDER BY l.transaction_ref;

# Bank Only Transactions
SELECT
    b.record_id,
    b.transaction_ref,
    b.transaction_date,
    b.account_id,
    b.amount,
    b.debit_credit,
    b.channel
FROM bank_statement AS b
WHERE NOT EXISTS (
    SELECT 1
    FROM internal_ledger AS l
    WHERE l.transaction_ref = b.transaction_ref
)
ORDER BY b.transaction_ref;

# Missing Transactions Summary
SELECT
    'MISSING_IN_BANK' AS exception_type,
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount
FROM internal_ledger AS l
WHERE NOT EXISTS (
    SELECT 1
    FROM bank_statement AS b
    WHERE b.transaction_ref = l.transaction_ref
)

UNION ALL

SELECT
    'BANK_ONLY' AS exception_type,
    COUNT(*) AS total_records,
    SUM(amount) AS total_amount
FROM bank_statement AS b
WHERE NOT EXISTS (
    SELECT 1
    FROM internal_ledger AS l
    WHERE l.transaction_ref = b.transaction_ref
);


# Final Reconciliation Status
# Final Reconciliation Summary
USE banking_reconciliation;

WITH bank_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS bank_count,
        SUM(amount) AS bank_amount,
        MIN(amount) AS bank_min_amount,
        MAX(amount) AS bank_max_amount,
        MIN(transaction_date) AS bank_date,
        MIN(account_id) AS bank_account
    FROM bank_statement
    GROUP BY transaction_ref
),

ledger_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS ledger_count,
        SUM(amount) AS ledger_amount,
        MIN(amount) AS ledger_min_amount,
        MAX(amount) AS ledger_max_amount,
        MIN(transaction_date) AS ledger_date,
        MIN(account_id) AS ledger_account
    FROM internal_ledger
    GROUP BY transaction_ref
),

all_refs AS (
    SELECT transaction_ref FROM bank_statement
    UNION
    SELECT transaction_ref FROM internal_ledger
),

reconciliation AS (
    SELECT
        r.transaction_ref,
        COALESCE(b.bank_count, 0) AS bank_count,
        COALESCE(l.ledger_count, 0) AS ledger_count,
        b.bank_amount,
        l.ledger_amount,
        b.bank_date,
        l.ledger_date,
        b.bank_account,
        l.ledger_account,
        b.bank_min_amount,
        b.bank_max_amount,
        l.ledger_min_amount,
        l.ledger_max_amount
    FROM all_refs AS r
    LEFT JOIN bank_summary AS b
        ON r.transaction_ref = b.transaction_ref
    LEFT JOIN ledger_summary AS l
        ON r.transaction_ref = l.transaction_ref
)

SELECT
    *,
    CASE
        WHEN bank_count > 1 AND ledger_count > 1
            THEN 'DUPLICATE_BOTH'

        WHEN bank_count > 1
            THEN 'DUPLICATE_BANK'

        WHEN ledger_count > 1
            THEN 'DUPLICATE_LEDGER'

        WHEN bank_count = 0
            THEN 'MISSING_IN_BANK'

        WHEN ledger_count = 0
            THEN 'BANK_ONLY'

        WHEN bank_account <> ledger_account
            THEN 'ACCOUNT_MISMATCH'

        WHEN bank_min_amount <> ledger_min_amount
            THEN 'AMOUNT_MISMATCH'

        WHEN bank_date <> ledger_date
            THEN 'DATE_MISMATCH'

        ELSE 'MATCHED'
    END AS reconciliation_status

FROM reconciliation
ORDER BY transaction_ref;

# Final Status Summary
WITH bank_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS bank_count,
        SUM(amount) AS bank_amount,
        MIN(amount) AS bank_min_amount,
        MIN(transaction_date) AS bank_date,
        MIN(account_id) AS bank_account
    FROM bank_statement
    GROUP BY transaction_ref
),

ledger_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS ledger_count,
        SUM(amount) AS ledger_amount,
        MIN(amount) AS ledger_min_amount,
        MIN(transaction_date) AS ledger_date,
        MIN(account_id) AS ledger_account
    FROM internal_ledger
    GROUP BY transaction_ref
),

all_refs AS (
    SELECT transaction_ref FROM bank_statement
    UNION
    SELECT transaction_ref FROM internal_ledger
),

final_status AS (
    SELECT
        r.transaction_ref,
        COALESCE(b.bank_count, 0) AS bank_count,
        COALESCE(l.ledger_count, 0) AS ledger_count,
        b.bank_min_amount,
        l.ledger_min_amount,
        b.bank_date,
        l.ledger_date,
        b.bank_account,
        l.ledger_account
    FROM all_refs r
    LEFT JOIN bank_summary b
        ON r.transaction_ref = b.transaction_ref
    LEFT JOIN ledger_summary l
        ON r.transaction_ref = l.transaction_ref
),

classified AS (
    SELECT *,
        CASE
            WHEN bank_count > 1 AND ledger_count > 1
                THEN 'DUPLICATE_BOTH'
            WHEN bank_count > 1 THEN 'DUPLICATE_BANK'
            WHEN ledger_count > 1 THEN 'DUPLICATE_LEDGER'
            WHEN bank_count = 0 THEN 'MISSING_IN_BANK'
            WHEN ledger_count = 0 THEN 'BANK_ONLY'
            WHEN bank_account <> ledger_account
                THEN 'ACCOUNT_MISMATCH'
            WHEN bank_min_amount <> ledger_min_amount
                THEN 'AMOUNT_MISMATCH'
            WHEN bank_date <> ledger_date
                THEN 'DATE_MISMATCH'
            ELSE 'MATCHED'
        END AS reconciliation_status
    FROM final_status
)

SELECT
    reconciliation_status,
    COUNT(*) AS total_transactions
FROM classified
GROUP BY reconciliation_status
ORDER BY total_transactions DESC;


# Ground Truth Scenarios
SELECT
    expected_scenario,
    COUNT(*) AS total_records
FROM reconciliation_ground_truth
GROUP BY expected_scenario
ORDER BY total_records DESC; 

# checking the duplicate references in ground truth 
SELECT
    transaction_ref,
    COUNT(*) AS total_records
FROM reconciliation_ground_truth
GROUP BY transaction_ref
HAVING COUNT(*) > 1
ORDER BY total_records DESC;

# Total records and Unique references 
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT transaction_ref) AS unique_references
FROM reconciliation_ground_truth;


# Final stage 
# Record-Level Reconciliation
CREATE OR REPLACE VIEW vw_reconciliation_final AS

WITH bank_data AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_data AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM internal_ledger
)

SELECT
    COALESCE(b.transaction_ref, l.transaction_ref) AS transaction_ref,

    b.record_id AS bank_record_id,
    l.record_id AS ledger_record_id,

    b.account_id AS bank_account_id,
    l.account_id AS ledger_account_id,

    b.amount AS bank_amount,
    l.amount AS ledger_amount,

    b.transaction_date AS bank_date,
    l.transaction_date AS ledger_date,

    CASE
        WHEN b.record_id IS NULL THEN 'MISSING_IN_BANK'
        WHEN l.record_id IS NULL THEN 'BANK_ONLY'
        WHEN b.account_id <> l.account_id THEN 'ACCOUNT_MISMATCH'
        WHEN b.debit_credit <> l.debit_credit THEN 'DEBIT_CREDIT_MISMATCH'
        WHEN b.amount <> l.amount THEN 'AMOUNT_MISMATCH'
        WHEN b.transaction_date <> l.transaction_date THEN 'DATE_MISMATCH'
        ELSE 'MATCHED'
    END AS reconciliation_status

FROM bank_data b
LEFT JOIN ledger_data l
    ON b.transaction_ref = l.transaction_ref
    AND b.rn = l.rn

UNION ALL

SELECT
    l.transaction_ref,
    NULL,
    l.record_id,
    NULL,
    l.account_id,
    NULL,
    l.amount,
    NULL,
    l.transaction_date,
    'MISSING_IN_BANK'

FROM ledger_data l
LEFT JOIN bank_data b
    ON l.transaction_ref = b.transaction_ref
    AND l.rn = b.rn
WHERE b.record_id IS NULL;


# To check the results 
SELECT
    reconciliation_status,
    COUNT(*) AS total_records
FROM vw_reconciliation_final
GROUP BY reconciliation_status
ORDER BY total_records DESC;


# To see the records 
SELECT *
FROM vw_reconciliation_final
LIMIT 20;

# Output -------------------------------------------
SELECT
    reconciliation_status,
    COUNT(*) AS total_records
FROM vw_reconciliation_final
GROUP BY reconciliation_status
ORDER BY total_records DESC;


# Bank records 
SELECT COUNT(*) AS bank_records,
       SUM(record_id IS NULL) AS null_record_ids
FROM bank_statement;


# Ledger records 
SELECT COUNT(*) AS ledger_records,
       SUM(record_id IS NULL) AS null_record_ids
FROM internal_ledger;


# View records 
SELECT COUNT(*) AS total_view_records
FROM vw_reconciliation_final;


# Duplicate id in ledger 
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT record_id) AS unique_record_ids,
    COUNT(*) - COUNT(DISTINCT record_id) AS duplicate_ids
FROM internal_ledger;


SELECT
    record_id,
    COUNT(*) AS occurrences
FROM internal_ledger
GROUP BY record_id
HAVING COUNT(*) > 1
LIMIT 20;


#  Final Reconciliation Query
CREATE OR REPLACE VIEW vw_reconciliation_final AS

WITH ledger_ranked AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY record_id
            ORDER BY record_id
        ) AS id_rank
    FROM internal_ledger
),

ledger_clean AS (
    SELECT *
    FROM ledger_ranked
    WHERE id_rank = 1
),

bank_data AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM bank_statement
),

ledger_data AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref
            ORDER BY record_id
        ) AS rn
    FROM ledger_clean
),

combined AS (
    SELECT
        COALESCE(b.transaction_ref, l.transaction_ref) AS transaction_ref,
        b.record_id AS bank_record_id,
        l.record_id AS ledger_record_id,
        b.account_id AS bank_account_id,
        l.account_id AS ledger_account_id,
        b.amount AS bank_amount,
        l.amount AS ledger_amount,
        b.transaction_date AS bank_date,
        l.transaction_date AS ledger_date,

        CASE
            WHEN b.record_id IS NULL THEN 'MISSING_IN_BANK'
            WHEN l.record_id IS NULL THEN 'BANK_ONLY'
            WHEN b.account_id <> l.account_id THEN 'ACCOUNT_MISMATCH'
            WHEN b.debit_credit <> l.debit_credit THEN 'DEBIT_CREDIT_MISMATCH'
            WHEN b.amount <> l.amount THEN 'AMOUNT_MISMATCH'
            WHEN b.transaction_date <> l.transaction_date THEN 'DATE_MISMATCH'
            ELSE 'MATCHED'
        END AS reconciliation_status

    FROM bank_data b
    LEFT JOIN ledger_data l
        ON b.transaction_ref = l.transaction_ref
        AND b.rn = l.rn

    UNION ALL

    SELECT
        l.transaction_ref,
        NULL,
        l.record_id,
        NULL,
        l.account_id,
        NULL,
        l.amount,
        NULL,
        l.transaction_date,
        'MISSING_IN_BANK'

    FROM ledger_data l
    LEFT JOIN bank_data b
        ON l.transaction_ref = b.transaction_ref
        AND l.rn = b.rn
    WHERE b.record_id IS NULL
)

SELECT * FROM combined;


# Final Analysis ----------------------------------------------------
SELECT
    reconciliation_status,
    COUNT(*) AS total_records
FROM vw_reconciliation_final
GROUP BY reconciliation_status
ORDER BY total_records DESC;


SELECT
    expected_scenario,
    COUNT(*) AS total_records
FROM reconciliation_ground_truth
GROUP BY expected_scenario
ORDER BY total_records DESC;

SELECT
    reconciliation_status,
    COUNT(*) AS total_records
FROM vw_reconciliation_final
GROUP BY reconciliation_status
ORDER BY total_records DESC;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT record_id) AS unique_records
FROM reconciliation_data;


# Bank vs Ledger records summary---------------------------------------
SELECT
    source,
    COUNT(*) AS total_records,
    COUNT(DISTINCT transaction_ref) AS unique_references,
    COUNT(DISTINCT account_id) AS unique_accounts,
    SUM(amount) AS total_amount
FROM reconciliation_data
GROUP BY source;


# Duplicate reference analysis -------------------------------
SELECT
    source,
    COUNT(*) AS duplicate_groups,
    SUM(ref_count) AS records_in_duplicate_groups
FROM (
    SELECT
        source,
        transaction_ref,
        COUNT(*) AS ref_count
    FROM reconciliation_data
    GROUP BY source, transaction_ref
    HAVING COUNT(*) > 1
) AS duplicates
GROUP BY source;


# Transaction Matching Logic
WITH bank_data AS (
    SELECT
        transaction_ref,
        account_id,
        transaction_date,
        amount,
        debit_credit,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref, account_id
            ORDER BY transaction_date, amount
        ) AS rn
    FROM bank_statement
),

ledger_data AS (
    SELECT
        transaction_ref,
        account_id,
        transaction_date,
        amount,
        debit_credit,
        ROW_NUMBER() OVER (
            PARTITION BY transaction_ref, account_id
            ORDER BY transaction_date, amount
        ) AS rn
    FROM internal_ledger
)

SELECT
    b.transaction_ref,
    b.account_id,
    b.transaction_date AS bank_date,
    l.transaction_date AS ledger_date,
    b.amount AS bank_amount,
    l.amount AS ledger_amount,
    b.debit_credit AS bank_type,
    l.debit_credit AS ledger_type,

    CASE
        WHEN b.transaction_ref IS NULL THEN 'MISSING_IN_BANK'
        WHEN l.transaction_ref IS NULL THEN 'BANK_ONLY'
        WHEN b.amount <> l.amount THEN 'AMOUNT_MISMATCH'
        WHEN b.transaction_date <> l.transaction_date THEN 'DATE_MISMATCH'
        WHEN b.debit_credit <> l.debit_credit THEN 'TYPE_MISMATCH'
        ELSE 'MATCHED'
    END AS reconciliation_status

FROM bank_data b
LEFT JOIN ledger_data l
    ON b.transaction_ref = l.transaction_ref
    AND b.account_id = l.account_id
    AND b.rn = l.rn

UNION ALL

SELECT
    l.transaction_ref,
    l.account_id,
    NULL,
    l.transaction_date,
    NULL,
    l.amount,
    NULL,
    l.debit_credit,
    'MISSING_IN_BANK'
FROM ledger_data l
WHERE NOT EXISTS (
    SELECT 1
    FROM bank_data b
    WHERE b.transaction_ref = l.transaction_ref
      AND b.account_id = l.account_id
);


# Reconciliation Exception Classification-------------------------------
WITH bank_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS bank_count,
        MIN(amount) AS bank_amount,
        MIN(transaction_date) AS bank_date
    FROM bank_statement
    GROUP BY transaction_ref
),

ledger_summary AS (
    SELECT
        transaction_ref,
        COUNT(*) AS ledger_count,
        MIN(amount) AS ledger_amount,
        MIN(transaction_date) AS ledger_date
    FROM internal_ledger
    GROUP BY transaction_ref
),

all_refs AS (
    SELECT transaction_ref FROM bank_summary
    UNION
    SELECT transaction_ref FROM ledger_summary
)

SELECT
    a.transaction_ref,
    COALESCE(b.bank_count, 0) AS bank_count,
    COALESCE(l.ledger_count, 0) AS ledger_count,
    b.bank_amount,
    l.ledger_amount,
    b.bank_date,
    l.ledger_date,

    CASE
        WHEN b.bank_count IS NULL THEN 'MISSING_IN_BANK'
        WHEN l.ledger_count IS NULL THEN 'BANK_ONLY'
        WHEN b.bank_count > 1 AND l.ledger_count > 1 THEN 'DUPLICATE_BOTH'
        WHEN b.bank_count > 1 THEN 'DUPLICATE_BANK'
        WHEN l.ledger_count > 1 THEN 'DUPLICATE_LEDGER'
        WHEN b.bank_amount <> l.ledger_amount THEN 'AMOUNT_MISMATCH'
        WHEN b.bank_date <> l.ledger_date THEN 'DATE_MISMATCH'
        ELSE 'MATCHED'
    END AS reconciliation_status

FROM all_refs a
LEFT JOIN bank_summary b
    ON a.transaction_ref = b.transaction_ref
LEFT JOIN ledger_summary l
    ON a.transaction_ref = l.transaction_ref;
    
    
# Ground Truth Validation---------------------------------------
SELECT
    COUNT(*) AS total_ground_truth_rows,
    COUNT(DISTINCT transaction_ref) AS unique_references,
    COUNT(DISTINCT CASE
        WHEN v.transaction_ref IS NOT NULL
        THEN g.transaction_ref
    END) AS references_found_in_view,
    COUNT(DISTINCT CASE
        WHEN v.transaction_ref IS NULL
        THEN g.transaction_ref
    END) AS references_missing_in_view
FROM reconciliation_ground_truth g
LEFT JOIN vw_reconciliation_final v
    ON g.transaction_ref = v.transaction_ref;
    

# Final Reconciliation Summary ---------------------------------------
SELECT
    reconciliation_status,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM vw_reconciliation_final),
        2
    ) AS percentage
FROM vw_reconciliation_final
GROUP BY reconciliation_status
ORDER BY total_records DESC;


