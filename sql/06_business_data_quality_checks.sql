SELECT
    COUNT(*) AS total_rows,

    MIN(day_num) AS first_day,
    MAX(day_num) AS last_day,

    MIN(quantity) AS min_quantity,
    MAX(quantity) AS max_quantity,

    MIN(sales_value) AS min_sales,
    MAX(sales_value) AS max_sales,

    COUNT(*) FILTER (
        WHERE quantity < 0
    ) AS negative_quantity,

    COUNT(*) FILTER (
        WHERE quantity = 0
    ) AS zero_quantity,

    COUNT(*) FILTER (
        WHERE sales_value < 0
    ) AS negative_sales,

    COUNT(*) FILTER (
        WHERE sales_value = 0
    ) AS zero_sales,

    COUNT(*) FILTER (
        WHERE sales_value IS NULL
            OR quantity IS NULL
    ) AS missing_values

FROM analytics.transaction_data;

SELECT
    MIN(retail_disc) AS min_retail_disc,
    MAX(retail_disc) AS max_retail_disc,

    MIN(coupon_disc) AS min_coupon_disc,
    MAX(coupon_disc) AS max_coupon_disc,

    MIN(coupon_match_disc) AS min_coupon_match_disc,
    MAX(coupon_match_disc) AS max_coupon_match_disc,

    COUNT(*) FILTER (
        WHERE retail_disc > 0
    ) AS positive_retail_disc,

    COUNT(*) FILTER (
        WHERE coupon_disc > 0
    ) AS positive_coupon_disc,

    COUNT(*) FILTER (
        WHERE coupon_match_disc > 0
    ) AS positive_coupon_match_disc

FROM analytics.transaction_data;

WITH basket_checks AS (
    SELECT
        basket_id,
        COUNT(DISTINCT household_key) AS households,
        COUNT(DISTINCT store_id) AS stores,
        COUNT(DISTINCT day_num) AS days
    FROM analytics.transaction_data
    GROUP BY basket_id
)

SELECT
    COUNT(*) AS total_baskets,

    COUNT(*) FILTER (
        WHERE households > 1
    ) AS inconsistent_households,

    COUNT(*) FILTER (
        WHERE stores > 1
    ) AS inconsistent_stores,

    COUNT(*) FILTER (
        WHERE days > 1
    ) AS inconsistent_days

FROM basket_checks;