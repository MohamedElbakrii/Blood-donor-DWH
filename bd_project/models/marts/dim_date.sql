-- models/marts/dim_date.sql
with source as (
    select distinct created_at
    from {{ ref('stg_date') }}
)

select
    row_number() over (order by created_at) as date_key,  -- surrogate primary key
    created_at,
    extract(year from created_at) as year,
    extract(month from created_at) as month,
    extract(day from created_at) as day
from source
