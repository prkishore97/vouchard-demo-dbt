select
    subscription_id,
    customer_id,
    plan,
    mrr_usd,
    acv_usd,
    acv_usd >= 20000 as is_enterprise_acv
from {{ ref('int_subscription_revenue') }}
where status = 'active'
