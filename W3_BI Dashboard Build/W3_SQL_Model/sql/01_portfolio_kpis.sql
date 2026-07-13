WITH ranked_recurring AS (
    SELECT
        product_name,
        recurring_arr_usd_mn,
        ROW_NUMBER() OVER (
            ORDER BY recurring_arr_usd_mn DESC, product_name
        ) AS rn
    FROM vw_portfolio_summary
),
validation_priority AS (
    SELECT
        product_name,
        primary_validation_need,
        ROW_NUMBER() OVER (
            ORDER BY
                CASE model_confidence
                    WHEN 'Low' THEN 1
                    WHEN 'Medium-low' THEN 2
                    WHEN 'Medium' THEN 3
                    WHEN 'Medium-high' THEN 4
                    WHEN 'High' THEN 5
                    ELSE 99
                END,
                product_name
        ) AS rn
    FROM vw_portfolio_summary
)
SELECT
    (SELECT COUNT(*) FROM dim_product) AS products_assessed,
    (SELECT COUNT(*) FROM dim_competitor) AS competitors_profiled,
    (SELECT ROUND(recurring_arr_usd_mn, 2)
       FROM ranked_recurring WHERE rn = 1) AS highest_recurring_base_usd_mn,
    (SELECT product_name
       FROM ranked_recurring WHERE rn = 1) AS highest_recurring_base_product,
    (SELECT product_name
       FROM validation_priority WHERE rn = 1) AS primary_validation_priority,
    (SELECT primary_validation_need
       FROM validation_priority WHERE rn = 1) AS primary_validation_need;
