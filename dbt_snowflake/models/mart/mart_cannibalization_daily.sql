WITH device_movement AS (
    SELECT *
    FROM {{ ref('device_movement') }}
)

SELECT
    visit_date,
    COUNT(DISTINCT device_id) AS total_devices,

    COUNT_IF(stores_visited = 1)
        AS single_store_devices,

    COUNT_IF(stores_visited > 1)
        AS multi_store_devices,

    ROUND(
        100.0 * COUNT_IF(stores_visited > 1)
        / NULLIF(COUNT(DISTINCT device_id), 0),
        2
    ) AS cannibalization_pct

FROM device_movement
GROUP BY visit_date