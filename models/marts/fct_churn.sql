select
    subscription_id,
    customer_id,
    plan,
    mrr_usd,
    last_active_at
from {{ ref('int_subscription_revenue') }}
where {{ v_datediff('day', 'last_active_at', 'current_date') }} > 60
