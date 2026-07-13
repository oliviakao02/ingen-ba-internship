CREATE VIEW vw_portfolio_summary AS
WITH topdown AS (
    SELECT
        product_id,
        AVG(tam_proxy_usd_bn) AS avg_tam_proxy_usd_bn,
        AVG(sam_proxy_usd_bn) AS avg_sam_proxy_usd_bn,
        AVG(som_proxy_usd_mn) AS avg_som_proxy_usd_mn
    FROM fact_market_topdown
    GROUP BY product_id
),
base_scenario AS (
    SELECT
        product_id,
        hardware_revenue_usd_mn,
        recurring_arr_usd_mn,
        first_year_revenue_usd_mn,
        revenue_basis,
        confidence AS scenario_confidence
    FROM fact_market_scenario
    WHERE scenario = 'Base'
),
competitor_summary AS (
    SELECT
        c.product_id,
        COUNT(DISTINCT c.competitor_id) AS competitor_count,
        AVG(s.score) AS avg_competitor_score
    FROM dim_competitor c
    LEFT JOIN fact_competitor_score s
      ON s.competitor_id = c.competitor_id
    GROUP BY c.product_id
)
SELECT
    p.product_id,
    p.product_name,
    p.product_anchor,
    p.model_confidence,
    p.primary_validation_need,
    t.avg_tam_proxy_usd_bn,
    t.avg_sam_proxy_usd_bn,
    t.avg_som_proxy_usd_mn,
    b.hardware_revenue_usd_mn,
    b.recurring_arr_usd_mn,
    b.first_year_revenue_usd_mn,
    b.revenue_basis,
    b.scenario_confidence,
    c.competitor_count,
    ROUND(c.avg_competitor_score, 2) AS avg_competitor_score
FROM dim_product p
LEFT JOIN topdown t ON t.product_id = p.product_id
LEFT JOIN base_scenario b ON b.product_id = p.product_id
LEFT JOIN competitor_summary c ON c.product_id = p.product_id;

CREATE VIEW vw_market_scenario_detail AS
SELECT
    s.scenario_id,
    s.product_id,
    p.product_name,
    s.scenario,
    s.target_units,
    s.units_per_target,
    s.price_primary_usd,
    s.price_recurring_usd,
    s.adoption_rate,
    s.hardware_revenue_usd_mn,
    s.recurring_arr_usd_mn,
    s.first_year_revenue_usd_mn,
    s.revenue_basis,
    s.confidence,
    s.validation_needed,
    CASE
        WHEN s.first_year_revenue_usd_mn > 0
        THEN ROUND(100.0 * s.recurring_arr_usd_mn / s.first_year_revenue_usd_mn, 2)
    END AS recurring_share_pct,
    CASE s.scenario
        WHEN 'Conservative' THEN 1
        WHEN 'Base' THEN 2
        WHEN 'Upside' THEN 3
        ELSE 99
    END AS scenario_sort
FROM fact_market_scenario s
JOIN dim_product p ON p.product_id = s.product_id;

CREATE VIEW vw_topdown_source_detail AS
SELECT
    m.market_record_id,
    m.product_id,
    p.product_name,
    m.source_id,
    m.source_name,
    m.market_category,
    m.base_year,
    m.reported_market_size_usd_bn,
    m.forecast_year,
    m.forecast_size_usd_bn,
    m.cagr,
    m.product_fit_adjustment,
    m.geo_vertical_adjustment,
    m.tam_proxy_usd_bn,
    m.sam_proxy_usd_bn,
    m.som_share,
    m.som_proxy_usd_mn,
    m.inclusion_note,
    COALESCE(ds.reliability, 'Not rated') AS source_reliability,
    COALESCE(ds.limitation, '') AS source_limitation,
    COALESCE(ds.url, m.source_url) AS source_url,
    ds.access_date
FROM fact_market_topdown m
JOIN dim_product p ON p.product_id = m.product_id
LEFT JOIN dim_source ds ON ds.source_id = m.source_id;

CREATE VIEW vw_competitor_rank AS
WITH scores AS (
    SELECT
        c.competitor_id,
        c.product_id,
        c.competitor_name,
        c.competitor_category,
        c.competitive_role,
        c.target_verticals,
        c.pricing_signal,
        c.recent_traction,
        c.validation_caveat,
        ROUND(AVG(s.score), 2) AS average_score
    FROM dim_competitor c
    JOIN fact_competitor_score s
      ON s.competitor_id = c.competitor_id
    GROUP BY
        c.competitor_id,
        c.product_id,
        c.competitor_name,
        c.competitor_category,
        c.competitive_role,
        c.target_verticals,
        c.pricing_signal,
        c.recent_traction,
        c.validation_caveat
)
SELECT
    scores.*,
    DENSE_RANK() OVER (
        PARTITION BY product_id
        ORDER BY average_score DESC, competitor_name
    ) AS product_rank
FROM scores;

CREATE VIEW vw_competitor_heatmap AS
SELECT
    s.score_id,
    s.product_id,
    p.product_name,
    s.competitor_id,
    c.competitor_name,
    c.competitor_category,
    s.dimension_name,
    s.dimension_group,
    s.score,
    s.evidence
FROM fact_competitor_score s
JOIN dim_product p ON p.product_id = s.product_id
JOIN dim_competitor c ON c.competitor_id = s.competitor_id;

CREATE VIEW vw_assumption_register AS
SELECT
    a.assumption_id,
    a.product_id,
    p.product_name,
    a.assumption_area,
    a.assumption_description,
    a.assumption_value,
    a.assumption_value_numeric,
    a.unit,
    a.confidence,
    a.source_proxy,
    a.validation_needed,
    a.source_url
FROM fact_assumption a
JOIN dim_product p ON p.product_id = a.product_id;
