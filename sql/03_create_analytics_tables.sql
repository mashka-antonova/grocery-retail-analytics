CREATE TABLE analytics.households (
    household_key INTEGER PRIMARY KEY
);

CREATE TABLE analytics.hh_demographic (
    household_key INTEGER PRIMARY KEY,
    age_desc TEXT,
    marital_status_code TEXT,
    income_desc TEXT,
    homeowner_desc TEXT,
    hh_comp_desc TEXT,
    household_size_desc TEXT,
    kid_category_desc TEXT,

    FOREIGN KEY (household_key)
        REFERENCES analytics.households(household_key)
);

CREATE TABLE analytics.product (
    product_id BIGINT PRIMARY KEY,
    manufacturer INTEGER,
    department TEXT,
    brand TEXT,
    commodity_desc TEXT,
    sub_commodity_desc TEXT,
    curr_size_of_product TEXT
);

CREATE TABLE analytics.campaign_desc (
    campaign INTEGER PRIMARY KEY,
    description TEXT,
    start_day INTEGER,
    end_day INTEGER
);

CREATE TABLE analytics.campaign_table (
    household_key INTEGER,
    campaign INTEGER,
    description TEXT,

    PRIMARY KEY (household_key, campaign),

    FOREIGN KEY (household_key)
        REFERENCES analytics.households(household_key),

    FOREIGN KEY (campaign)
        REFERENCES analytics.campaign_desc(campaign)
);

CREATE TABLE analytics.coupon (
    coupon_upc TEXT,
    product_id BIGINT,
    campaign INTEGER,

    PRIMARY KEY (coupon_upc, product_id, campaign),

    FOREIGN KEY (product_id)
        REFERENCES analytics.product(product_id),

    FOREIGN KEY (campaign)
        REFERENCES analytics.campaign_desc(campaign)
);

CREATE TABLE analytics.coupon_redempt (
    household_key INTEGER,
    day_num INTEGER,
    coupon_upc TEXT,
    campaign INTEGER,

    PRIMARY KEY (
        household_key,
        day_num,
        coupon_upc,
        campaign
    ),

    FOREIGN KEY (household_key)
        REFERENCES analytics.households(household_key),

    FOREIGN KEY (campaign)
        REFERENCES analytics.campaign_desc(campaign)
);


CREATE TABLE analytics.transaction_data (
    household_key INTEGER NOT NULL,
    basket_id BIGINT,
    day_num INTEGER,
    product_id BIGINT,
    quantity INTEGER,
    sales_value NUMERIC,
    store_id INTEGER,
    retail_disc NUMERIC,
    trans_time INTEGER,
    week_no INTEGER,
    coupon_disc NUMERIC,
    coupon_match_disc NUMERIC,

    PRIMARY KEY (basket_id, product_id),

    FOREIGN KEY (household_key)
        REFERENCES analytics.households(household_key),

    FOREIGN KEY (product_id)
        REFERENCES analytics.product(product_id)
);

CREATE TABLE analytics.causal_data (
    product_id BIGINT,
    store_id INTEGER,
    week_no INTEGER,
    display TEXT,
    mailer TEXT,

    PRIMARY KEY (
        product_id,
        store_id,
        week_no,
        display,
        mailer
    ),

    FOREIGN KEY (product_id)
        REFERENCES analytics.product(product_id)
);