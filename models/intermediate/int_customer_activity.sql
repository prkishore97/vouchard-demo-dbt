select
    e.customer_id,
    count(e.event_id) as total_events,
    count(case when {{ v_datediff('day', 'c.created_at', 'e.occurred_at') }} <= 14 then 1 end) as first_14d_events,
    max(e.occurred_at) as last_event_at
from {{ ref('stg_events') }} e
join {{ ref('stg_customers') }} c on e.customer_id = c.customer_id
group by 1
