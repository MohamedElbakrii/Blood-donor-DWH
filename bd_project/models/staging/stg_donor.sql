-- models/staging/stg_donor.sql

-- models/staging/stg_donor.sql
with source as (
    select *
    from {{ source('donor_source', 'donor_clean') }}
)

select
    donor_id,
    name,
    email,
    contact_number,
    initcap(city) as city,                 -- Capitalize first letter
    upper(blood_group) as blood_group,     -- Uppercase
    case
        when lower(availability) in ('yes','available','true','1') then 'Available'
        when lower(availability) in ('no','false','0') then 'Not Available'
        else 'Unknown'
    end as availability
from source


