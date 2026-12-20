select
    order_id,
    customer_id,
    order_amount,
    discount_pct,
    ordered_at
from {{ ref('stg_orders') }}
where status = 'completed'
  and order_amount >= 250
  and discount_pct <= 30
