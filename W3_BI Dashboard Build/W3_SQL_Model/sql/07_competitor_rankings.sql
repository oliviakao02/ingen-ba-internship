SELECT
    r.product_id,
    p.product_name,
    r.product_rank,
    r.competitor_id,
    r.competitor_name,
    r.competitor_category,
    r.average_score,
    r.competitive_role,
    r.target_verticals,
    r.pricing_signal,
    r.recent_traction,
    r.validation_caveat
FROM vw_competitor_rank r
JOIN dim_product p ON p.product_id = r.product_id
ORDER BY r.product_id, r.product_rank, r.competitor_name;
