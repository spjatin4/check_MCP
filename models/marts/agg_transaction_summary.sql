with transactions as (
    select * from {{ ref('stg_transactions') }}
),

accounts as (
    select * from {{ ref('stg_accounts') }}
),

joined as (
    select
        t.transaction_type,
        a.account_type,
        t.currency,
        t.location as transaction_location,
        t.amount
    from transactions t
    left join accounts a
        on t.account_id = a.account_id
)

select
    transaction_type,
    account_type,
    currency,
    transaction_location,
    sum(amount) as total_amount,
    count(*) as transaction_count
from joined
group by 1, 2, 3, 4
