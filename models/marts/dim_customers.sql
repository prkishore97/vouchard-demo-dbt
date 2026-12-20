select
    customer_id,
    tier,
    region,
    total_orders,
    total_spend,
    days_since_order
from {{ ref('int_customer_orders') }}
where days_since_order <= 60
