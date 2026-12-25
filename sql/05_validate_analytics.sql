SELECT
    COUNT(*) AS total_households,
    COUNT(d.household_key) AS households_with_demographics,
    COUNT(*) - COUNT(d.household_key)
        AS households_without_demographics,
    ROUND(
        100.0 * COUNT(d.household_key) / NULLIF(COUNT(*), 0),
        2
    ) AS demographic_coverage_pct
FROM analytics.households AS h
LEFT JOIN analytics.hh_demographic AS d
    ON h.household_key = d.household_key;

SELECT 'product' AS table_name, COUNT(*) AS row_count
FROM analytics.product

UNION ALL

SELECT 'campaign_desc', COUNT(*)
FROM analytics.campaign_desc

UNION ALL

SELECT 'campaign_table', COUNT(*)
FROM analytics.campaign_table

UNION ALL

SELECT 'coupon', COUNT(*)
FROM analytics.coupon;

SELECT 'coupon_redempt' AS table_name, COUNT(*) AS row_count
FROM analytics.coupon_redempt

UNION ALL

SELECT 'transaction_data', COUNT(*)
FROM analytics.transaction_data;