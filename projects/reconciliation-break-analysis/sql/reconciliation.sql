-- Reconciliation Break Analysis
-- Generic SQL examples. Load the two CSV files into tables named
-- internal_ledger and counterparty_statement.
-- All sample data is fictional.

-- 1. Check duplicate trade references in the internal ledger.
SELECT trade_ref, COUNT(*) AS record_count
FROM internal_ledger
GROUP BY trade_ref
HAVING COUNT(*) > 1;

-- 2. Check duplicate trade references in the counterparty statement.
SELECT trade_ref, COUNT(*) AS record_count
FROM counterparty_statement
GROUP BY trade_ref
HAVING COUNT(*) > 1;

-- 3. Compare records and classify missing records / field mismatches.
-- FULL OUTER JOIN is supported by PostgreSQL and several other SQL engines.
SELECT
    COALESCE(i.trade_ref, c.trade_ref) AS trade_ref,
    CASE
        WHEN i.trade_ref IS NULL THEN 'MISSING_IN_INTERNAL'
        WHEN c.trade_ref IS NULL THEN 'MISSING_IN_COUNTERPARTY'
        WHEN i.security <> c.security
          OR i.side <> c.side
          OR i.trade_date <> c.trade_date
          OR i.currency <> c.currency THEN 'TRADE_DETAIL_MISMATCH'
        WHEN i.quantity <> c.quantity THEN 'QUANTITY_MISMATCH'
        WHEN i.price <> c.price THEN 'PRICE_MISMATCH'
        ELSE 'MATCHED'
    END AS reconciliation_result,
    i.quantity AS internal_quantity,
    c.quantity AS counterparty_quantity,
    i.price AS internal_price,
    c.price AS counterparty_price
FROM internal_ledger i
FULL OUTER JOIN counterparty_statement c
    ON i.trade_ref = c.trade_ref
ORDER BY trade_ref;

-- 4. Show only exceptions for investigation.
SELECT *
FROM (
    SELECT
        COALESCE(i.trade_ref, c.trade_ref) AS trade_ref,
        CASE
            WHEN i.trade_ref IS NULL THEN 'MISSING_IN_INTERNAL'
            WHEN c.trade_ref IS NULL THEN 'MISSING_IN_COUNTERPARTY'
            WHEN i.security <> c.security
              OR i.side <> c.side
              OR i.trade_date <> c.trade_date
              OR i.currency <> c.currency THEN 'TRADE_DETAIL_MISMATCH'
            WHEN i.quantity <> c.quantity THEN 'QUANTITY_MISMATCH'
            WHEN i.price <> c.price THEN 'PRICE_MISMATCH'
            ELSE 'MATCHED'
        END AS break_type
    FROM internal_ledger i
    FULL OUTER JOIN counterparty_statement c
        ON i.trade_ref = c.trade_ref
) results
WHERE break_type <> 'MATCHED'
ORDER BY trade_ref;

-- 5. Summarise exceptions by break type.
-- Use the result of query 4 as a view or CTE in a reporting workflow.
