with interact_data as(
    select *
    from {{ ref('stg_interact_data')}}
),
hourly_visit as(
    select 
    store_id,
    hourly,
    count(distinct device_id) as unique_visitors
    from interact_data
    group by store_id,hourly
)

select * from hourly_visit