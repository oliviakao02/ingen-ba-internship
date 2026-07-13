SELECT
    product_id,
    product_name,
    product_anchor,
    ROUND(avg_tam_proxy_usd_bn, 2) AS avg_tam_proxy_usd_bn,
    ROUND(avg_sam_proxy_usd_bn, 2) AS avg_sam_proxy_usd_bn,
    ROUND(avg_som_proxy_usd_mn, 2) AS avg_som_proxy_usd_mn,
    ROUND(hardware_revenue_usd_mn, 2) AS base_hardware_revenue_usd_mn,
    ROUND(recurring_arr_usd_mn, 2) AS base_recurring_arr_usd_mn,
    ROUND(first_year_revenue_usd_mn, 2) AS base_first_year_revenue_usd_mn,
    revenue_basis,
    model_confidence,
    scenario_confidence,
    competitor_count,
    avg_competitor_score,
    primary_validation_need
FROM vw_portfolio_summary
ORDER BY base_recurring_arr_usd_mn DESC;
