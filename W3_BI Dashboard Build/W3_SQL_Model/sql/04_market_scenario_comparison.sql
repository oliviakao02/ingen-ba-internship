SELECT
    product_id,
    product_name,
    scenario,
    scenario_sort,
    target_units,
    units_per_target,
    price_primary_usd,
    price_recurring_usd,
    ROUND(adoption_rate * 100.0, 2) AS adoption_rate_pct,
    ROUND(hardware_revenue_usd_mn, 3) AS hardware_revenue_usd_mn,
    ROUND(recurring_arr_usd_mn, 3) AS recurring_arr_usd_mn,
    ROUND(first_year_revenue_usd_mn, 3) AS first_year_revenue_usd_mn,
    recurring_share_pct,
    revenue_basis,
    confidence,
    validation_needed
FROM vw_market_scenario_detail
ORDER BY product_id, scenario_sort;
