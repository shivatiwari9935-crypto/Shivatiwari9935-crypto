-- Trade Life Cycle project: illustrative SQL checks
-- The sample data is fictional. Adapt table/column names to your own schema.

-- 1. Find duplicate trade references.
SELECT
    trade_ref,
    COUNT(*) AS record_count
FROM trades
GROUP BY trade_ref
HAVING COUNT(*) > 1;

-- 2. Identify records with invalid quantity or price.
SELECT *
FROM trades
WHERE quantity <= 0
   OR price <= 0;

-- 3. Review trades that are not marked as settled.
SELECT
    trade_ref,
    trade_date,
    settlement_date,
    account_ref,
    settlement_status
FROM trades
WHERE settlement_status <> 'SETTLED';

-- 4. Calculate the gross trade value for each record.
SELECT
    trade_ref,
    security,
    side,
    quantity,
    price,
    quantity * price AS gross_trade_value
FROM trades;

-- 5. Summarise trade status for an operations dashboard.
SELECT
    settlement_status,
    COUNT(*) AS trade_count
FROM trades
GROUP BY settlement_status
ORDER BY trade_count DESC;

-- Note: These are basic learning queries. Production controls need
-- market-specific rules, data validation, access controls and approvals.
