BEGIN;

INSERT INTO analytics.households (household_key)

SELECT household_key::INTEGER
FROM staging.transaction_data

UNION

SELECT household_key::INTEGER
FROM staging.campaign_table

UNION

SELECT household_key::INTEGER
FROM staging.coupon_redempt

UNION

SELECT household_key::INTEGER
FROM staging.hh_demographic;


INSERT INTO analytics.hh_demographic (
    household_key,
    age_desc,
    marital_status_code,
    income_desc,
    homeowner_desc,
    hh_comp_desc,
    household_size_desc,
    kid_category_desc
)
SELECT
    household_key::INTEGER,
    age_desc,
    marital_status_code,
    income_desc,
    homeowner_desc,
    hh_comp_desc,
    household_size_desc,
    kid_category_desc
FROM staging.hh_demographic;

COMMIT;

BEGIN;

INSERT INTO analytics.product (
    product_id,
    manufacturer,
    department,
    brand,
    commodity_desc,
    sub_commodity_desc,
    curr_size_of_product
)
SELECT
    product_id::BIGINT,
    manufacturer::INTEGER,
    department,
    brand,
    commodity_desc,
    sub_commodity_desc,
    curr_size_of_product
FROM staging.product;


INSERT INTO analytics.campaign_desc (
    campaign,
    description,
    start_day,
    end_day
)
SELECT
    campaign::INTEGER,
    description,
    start_day::INTEGER,
    end_day::INTEGER
FROM staging.campaign_desc;


INSERT INTO analytics.campaign_table (
    household_key,
    campaign,
    description
)
SELECT
    household_key::INTEGER,
    campaign::INTEGER,
    description
FROM staging.campaign_table;


INSERT INTO analytics.coupon (
    coupon_upc,
    product_id,
    campaign
)
SELECT DISTINCT
    coupon_upc,
    product_id::BIGINT,
    campaign::INTEGER
FROM staging.coupon;

COMMIT;

BEGIN;

INSERT INTO analytics.coupon_redempt (
    household_key,
    day_num,
    coupon_upc,
    campaign
)
SELECT
    household_key::INTEGER,
    day::INTEGER,
    coupon_upc,
    campaign::INTEGER
FROM staging.coupon_redempt;


INSERT INTO analytics.transaction_data (
    household_key,
    basket_id,
    day_num,
    product_id,
    quantity,
    sales_value,
    store_id,
    retail_disc,
    trans_time,
    week_no,
    coupon_disc,
    coupon_match_disc
)
SELECT
    household_key::INTEGER,
    basket_id::BIGINT,
    day::INTEGER,
    product_id::BIGINT,
    quantity::INTEGER,
    sales_value::NUMERIC,
    store_id::INTEGER,
    retail_disc::NUMERIC,
    trans_time::INTEGER,
    week_no::INTEGER,
    coupon_disc::NUMERIC,
    coupon_match_disc::NUMERIC
FROM staging.transaction_data;

COMMIT;

BEGIN;

INSERT INTO analytics.causal_data (
    product_id,
    store_id,
    week_no,
    display,
    mailer
)
SELECT
    product_id::BIGINT,
    store_id::INTEGER,
    week_no::INTEGER,
    display,
    mailer
FROM staging.causal_data;

COMMIT;