select
    subscription_id,
    customer_id,
    plan,
    mrr_cents / 100.0 as mrr_usd,
    acv_usd,
    status,
    started_at,
    last_active_at,
    {{ v_datediff('day', 'last_active_at', 'current_date') }} as days_inactive
from {{ ref('stg_subscriptions') }}
where status != 'paused'
