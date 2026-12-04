with gps_ping_data as(
    select * 
    from {{ source('raw_data','gps_pings')}}
),

gps_ping as(
    select
    cast(ping_id as int) as ping_id,
    lower(trim(cast(device_id as varchar(30)))) as device_id,
    cast(latitude as float) as latitude,
    cast(longitude as float) as longitude,
    cast(timestamp as timestamp) as timestamp,
    cast(speed as float) as speed,
    lower(trim(cast(movement as varchar(30)))) as movement,
    lower(trim(cast(city as varchar(30)))) as city,
    cast(location as geography) as location
    from gps_ping_data
)

select * from gps_ping