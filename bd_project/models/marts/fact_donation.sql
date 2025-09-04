-- models/marts/fact_donation.sql

with s as (
    select *
    from {{ ref('stg_donation') }}
),

d as (
    select *
    from {{ ref('dim_donor') }}
),

dt as (
    select *
    from {{ ref('dim_date') }}
)

select
    d.donor_key,
    dt.date_key,
    s.months_since_first_donation,
    s.number_of_donation,
    s.pints_donated
from s
join d
    on s.donor_id = d.donor_id
join dt
    on s.created_at = dt.created_at
