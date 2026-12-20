select
    cast(subscription_id as integer) as subscription_id,
    cast(customer_id as integer) as customer_id,
    plan,
    cast(mrr_cents as integer) as mrr_cents,
    cast(setup_fee_cents as integer) as setup_fee_cents,
    cast(acv_usd as integer) as acv_usd,
    status,
    cast(started_at as timestamp) as started_at,
    cast(last_active_at as timestamp) as last_active_at
from {{ ref('raw_subscriptions') }}
