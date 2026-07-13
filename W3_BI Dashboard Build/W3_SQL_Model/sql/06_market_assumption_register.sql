SELECT
    product_id,
    product_name,
    assumption_area,
    assumption_description,
    assumption_value,
    assumption_value_numeric,
    unit,
    confidence,
    source_proxy,
    validation_needed,
    source_url
FROM vw_assumption_register
ORDER BY
    product_id,
    CASE confidence
        WHEN 'Low' THEN 1
        WHEN 'Low-medium' THEN 2
        WHEN 'Medium-low' THEN 3
        WHEN 'Medium' THEN 4
        WHEN 'Medium-high' THEN 5
        WHEN 'High' THEN 6
        ELSE 99
    END,
    assumption_area;
