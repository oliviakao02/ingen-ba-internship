PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS vw_portfolio_summary;
DROP VIEW IF EXISTS vw_market_scenario_detail;
DROP VIEW IF EXISTS vw_topdown_source_detail;
DROP VIEW IF EXISTS vw_competitor_rank;
DROP VIEW IF EXISTS vw_competitor_heatmap;
DROP VIEW IF EXISTS vw_assumption_register;

DROP TABLE IF EXISTS fact_competitor_score;
DROP TABLE IF EXISTS dim_competitor;
DROP TABLE IF EXISTS fact_assumption;
DROP TABLE IF EXISTS fact_market_scenario;
DROP TABLE IF EXISTS fact_market_topdown;
DROP TABLE IF EXISTS dim_source;
DROP TABLE IF EXISTS dim_product;

CREATE TABLE dim_product (
    product_id TEXT PRIMARY KEY,
    product_name TEXT NOT NULL,
    product_anchor TEXT NOT NULL,
    core_use_case TEXT,
    primary_users TEXT,
    economic_buyers TEXT,
    addressable_unit TEXT,
    revenue_model TEXT,
    excluded_market TEXT,
    model_confidence TEXT,
    primary_validation_need TEXT
);

CREATE TABLE dim_source (
    source_id TEXT PRIMARY KEY,
    source_name TEXT NOT NULL,
    product_id TEXT,
    source_type TEXT,
    used_for TEXT,
    reliability TEXT,
    limitation TEXT,
    url TEXT,
    access_date TEXT,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

CREATE TABLE fact_market_topdown (
    market_record_id TEXT PRIMARY KEY,
    product_id TEXT NOT NULL,
    source_id TEXT,
    source_name TEXT,
    market_category TEXT,
    base_year INTEGER,
    reported_market_size_usd_bn REAL,
    forecast_year INTEGER,
    forecast_size_usd_bn REAL,
    cagr REAL,
    product_fit_adjustment REAL,
    geo_vertical_adjustment REAL,
    tam_proxy_usd_bn REAL,
    sam_proxy_usd_bn REAL,
    som_share REAL,
    som_proxy_usd_mn REAL,
    inclusion_note TEXT,
    source_url TEXT,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    FOREIGN KEY (source_id) REFERENCES dim_source(source_id)
);

CREATE TABLE fact_market_scenario (
    scenario_id TEXT PRIMARY KEY,
    product_id TEXT NOT NULL,
    scenario TEXT NOT NULL,
    target_units INTEGER,
    units_per_target REAL,
    price_primary_usd REAL,
    price_recurring_usd REAL,
    adoption_rate REAL,
    hardware_revenue_usd_mn REAL,
    recurring_arr_usd_mn REAL,
    first_year_revenue_usd_mn REAL,
    revenue_basis TEXT,
    confidence TEXT,
    validation_needed TEXT,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

CREATE TABLE fact_assumption (
    assumption_id TEXT PRIMARY KEY,
    product_id TEXT NOT NULL,
    assumption_area TEXT,
    assumption_description TEXT,
    assumption_value TEXT,
    assumption_value_numeric REAL,
    unit TEXT,
    confidence TEXT,
    source_proxy TEXT,
    validation_needed TEXT,
    source_url TEXT,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

CREATE TABLE dim_competitor (
    competitor_id TEXT PRIMARY KEY,
    product_id TEXT NOT NULL,
    competitor_name TEXT NOT NULL,
    competitor_category TEXT,
    headquarters TEXT,
    ownership_funding TEXT,
    headcount_band TEXT,
    target_verticals TEXT,
    pricing_signal TEXT,
    recent_traction TEXT,
    competitive_role TEXT,
    validation_caveat TEXT,
    source_urls TEXT,
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

CREATE TABLE fact_competitor_score (
    score_id TEXT PRIMARY KEY,
    competitor_id TEXT NOT NULL,
    product_id TEXT NOT NULL,
    dimension_name TEXT NOT NULL,
    dimension_group TEXT,
    score INTEGER CHECK (score BETWEEN 1 AND 5),
    evidence TEXT,
    FOREIGN KEY (competitor_id) REFERENCES dim_competitor(competitor_id),
    FOREIGN KEY (product_id) REFERENCES dim_product(product_id)
);

CREATE INDEX idx_topdown_product ON fact_market_topdown(product_id);
CREATE INDEX idx_scenario_product ON fact_market_scenario(product_id);
CREATE INDEX idx_scenario_name ON fact_market_scenario(scenario);
CREATE INDEX idx_assumption_product ON fact_assumption(product_id);
CREATE INDEX idx_competitor_product ON dim_competitor(product_id);
CREATE INDEX idx_score_competitor ON fact_competitor_score(competitor_id);
CREATE INDEX idx_score_product ON fact_competitor_score(product_id);
CREATE INDEX idx_score_dimension ON fact_competitor_score(dimension_name);
CREATE INDEX idx_source_product ON dim_source(product_id);
