
with catchment_area as(
    select * 
    from {{ source('staging_data','STORE_CATCHMENT')}}
),

store_catchment as(
    select
    lower(trim(cast(store_id as varchar(30)))) as store_id,
    cast(latitude as float) as latitude,
    cast(longitude as float) as longitude,
    lower(trim(cast(city as varchar(30)))) as city,
    TO_GEOGRAPHY(location) as location,
    TO_GEOGRAPHY(catchment_wkt,32644) as catchment_area
    from catchment_area
)

select * from store_catchment