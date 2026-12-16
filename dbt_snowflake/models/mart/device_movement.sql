WITH interactions AS (
    SELECT *
    FROM {{ ref('stg_interact_data') }}
),

device_movement AS (
    SELECT
        CAST(timestamp AS DATE) AS visit_date,
        device_id,
        COUNT(DISTINCT store_id) AS stores_visited,
        MIN(timestamp) AS first_visit,
        MAX(timestamp) AS last_visit
    FROM interactions
    GROUP BY 1, 2
)

SELECT *
FROM device_movement