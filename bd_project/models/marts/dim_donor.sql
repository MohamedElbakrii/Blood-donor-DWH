-- models/marts/dim_donor.sql
with source as (
    select *
    from {{ ref('stg_donor') }}
)

select
    row_number() over (order by donor_id) as donor_key,  -- surrogate primary key
    donor_id,
    name,
    email,
    contact_number,
    initcap(city) as city,
    upper(blood_group) as blood_group
from source
