select
    c.customer_id,
    c.tier,
    c.region,
    count(o.order_id) as total_orders,
    coalesce(sum(case when o.status = 'completed' then o.order_amount else 0 end), 0) as total_spend,
    max(case when o.status = 'completed' then o.ordered_at end) as last_order_at,
    {{ v_datediff('day', "max(case when o.status = 'completed' then o.ordered_at end)", 'current_date') }} as days_since_order
from {{ ref('stg_customers') }} c
left join {{ ref('stg_orders') }} o on c.customer_id = o.customer_id
group by 1, 2, 3
