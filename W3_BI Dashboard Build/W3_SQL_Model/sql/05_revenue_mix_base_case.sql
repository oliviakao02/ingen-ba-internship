SELECT
    product_id,
    product_name,
    'Hardware / one-time revenue' AS revenue_component,
    ROUND(hardware_revenue_usd_mn, 3) AS revenue_usd_mn,
    1 AS component_sort
FROM vw_market_scenario_detail
WHERE scenario = 'Base'

UNION ALL

SELECT
    product_id,
    product_name,
    'Recurring ARR' AS revenue_component,
    ROUND(recurring_arr_usd_mn, 3) AS revenue_usd_mn,
    2 AS component_sort
FROM vw_market_scenario_detail
WHERE scenario = 'Base'

ORDER BY product_id, component_sort;
