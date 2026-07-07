with source as (
    select * from {{ source('bronze_raw', 'accounts_individual') }}
)

select
    account_id,
    customer_id,
    account_type,
    opened_at,
    status
from source
