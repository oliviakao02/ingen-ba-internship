SELECT
    product_id,
    product_name,
    source_name,
    market_category,
    base_year,
    reported_market_size_usd_bn,
    forecast_year,
    forecast_size_usd_bn,
    ROUND(cagr * 100.0, 1) AS cagr_pct,
    ROUND(product_fit_adjustment * 100.0, 1) AS product_fit_adjustment_pct,
    ROUND(geo_vertical_adjustment * 100.0, 1) AS geo_vertical_adjustment_pct,
    ROUND(tam_proxy_usd_bn, 3) AS tam_proxy_usd_bn,
    ROUND(sam_proxy_usd_bn, 3) AS sam_proxy_usd_bn,
    ROUND(som_proxy_usd_mn, 3) AS som_proxy_usd_mn,
    source_reliability,
    inclusion_note,
    source_limitation,
    source_url,
    access_date
FROM vw_topdown_source_detail
ORDER BY product_id, source_name;
