with source as (
    select * from {{ source('bronze_raw', 'customer') }}
)

select
    customer_id,
    full_name,
    kyc_status,
    country,
    created_at
from source
