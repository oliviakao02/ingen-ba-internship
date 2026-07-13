SELECT
    product_id,
    product_name,
    competitor_id,
    competitor_name,
    competitor_category,
    dimension_group,
    dimension_name,
    score,
    evidence
FROM vw_competitor_heatmap
ORDER BY product_id, competitor_name, dimension_group, dimension_name;
