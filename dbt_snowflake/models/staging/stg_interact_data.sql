with interact_data as(
    select * 
    from {{ source('staging_data','INTERACT_DATA_WITH_CATCHMENT')}}
),

user_interact_store as(
    select 
    lower(trim(cast(store_id as varchar(30)))) as store_id,
    cast(ping_id as int) as ping_id,
    lower(trim(cast(device_id as varchar(30)))) as device_id,
    cast(timestamp as timestamp) as timestamp,
    cast(hourly as timestamp) as hourly
    from interact_data
)

select * from user_interact_store