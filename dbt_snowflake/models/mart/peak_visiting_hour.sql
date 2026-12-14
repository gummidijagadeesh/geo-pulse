with hourly_peak as(
    select *
    from {{ ref('unique_visit_hour')}}
),
peak_hour as (
    SELECT
    store_id,
    hourly,
    unique_visitors,
    CASE
        WHEN DATE_PART('hour', hourly) >= 8
         AND DATE_PART('hour', hourly) <= 11
            THEN 'morning_peak'

        WHEN DATE_PART('hour', hourly) >= 17
         AND DATE_PART('hour', hourly) <= 23
            THEN 'evening_peak'
        
        else 'off_peak'

    END AS traffic_period
FROM hourly_peak
)

select * from peak_hour