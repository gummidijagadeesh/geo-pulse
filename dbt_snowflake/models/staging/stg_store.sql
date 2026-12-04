with store as (
    select * 
    from {{ source('raw_data','store_data')}}
),
store_data as(
    select 
    lower(trim(cast(store_id as varchar(30)))) as store_id,
    cast(latitude as float) as latitude,
    cast(longitude as float) as longitude,
    lower(trim(cast(city as varchar(30)))) as city,
    cast(location as geography) as location
    from store 
)

select * from store_data