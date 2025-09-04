-- models/staging/stg_date.sql

with source as (
    select created_at
    from {{ source('donor_source', 'donor_clean') }}
)

select
    created_at,
    year(created_at) as year,
    month(created_at) as month,
    day(created_at) as day
from source
