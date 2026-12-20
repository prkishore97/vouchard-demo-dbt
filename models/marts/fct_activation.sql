select
    customer_id,
    total_events,
    first_14d_events,
    first_14d_events >= 3 as is_activated
from {{ ref('int_customer_activity') }}
where first_14d_events >= 3
