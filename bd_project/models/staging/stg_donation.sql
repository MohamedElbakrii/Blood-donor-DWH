-- models/staging/stg_donation.sql

with source as (
    select
        donor_id,
        months_since_first_donation,
        number_of_donation,
        pints_donated,
        created_at       
    from {{ source('donor_source','donor_clean') }}
)

select *
from source

