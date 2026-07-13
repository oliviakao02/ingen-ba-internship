SELECT
    source_id,
    product_id,
    source_name,
    source_type,
    used_for,
    reliability,
    limitation,
    url,
    access_date
FROM dim_source
ORDER BY product_id, source_type, source_name;
