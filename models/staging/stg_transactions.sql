with atm as (
    select
        transaction_id,
        account_id,
        transaction_type,
        amount,
        currency,
        location,
        transaction_ts
    from {{ source('bronze_raw', 'transaction_atm') }}
),

card as (
    select
        transaction_id,
        account_id,
        transaction_type,
        amount,
        currency,
        location,
        transaction_ts
    from {{ source('bronze_raw', 'transactions') }}
),

unioned as (
    select * from atm
    union all
    select * from card
)

select * from unioned
