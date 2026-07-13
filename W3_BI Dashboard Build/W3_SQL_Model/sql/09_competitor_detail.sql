WITH ranked_dimensions AS (
    SELECT
        h.*,
        ROW_NUMBER() OVER (
            PARTITION BY competitor_id
            ORDER BY score DESC, dimension_name
        ) AS strongest_rank,
        ROW_NUMBER() OVER (
            PARTITION BY competitor_id
            ORDER BY score ASC, dimension_name
        ) AS weakest_rank
    FROM vw_competitor_heatmap h
),
dimension_summary AS (
    SELECT
        competitor_id,
        MAX(CASE WHEN strongest_rank = 1 THEN dimension_name END) AS strongest_dimension,
        MAX(CASE WHEN strongest_rank = 1 THEN score END) AS strongest_score,
        MAX(CASE WHEN weakest_rank = 1 THEN dimension_name END) AS weakest_dimension,
        MAX(CASE WHEN weakest_rank = 1 THEN score END) AS weakest_score
    FROM ranked_dimensions
    GROUP BY competitor_id
)
SELECT
    r.product_id,
    p.product_name,
    r.competitor_id,
    r.competitor_name,
    r.competitor_category,
    r.product_rank,
    r.average_score,
    d.strongest_dimension,
    d.strongest_score,
    d.weakest_dimension,
    d.weakest_score,
    r.competitive_role,
    r.target_verticals,
    r.pricing_signal,
    r.recent_traction,
    r.validation_caveat
FROM vw_competitor_rank r
JOIN dim_product p ON p.product_id = r.product_id
LEFT JOIN dimension_summary d ON d.competitor_id = r.competitor_id
ORDER BY r.product_id, r.product_rank, r.competitor_name;
