select
    cast(customer_id as integer) as customer_id,
    lower(trim(email)) as email,
    tier,
    region,
    cast(is_internal as integer) = 1 as is_internal,
    cast(created_at as timestamp) as created_at
from {{ ref('raw_customers') }}
where cast(is_internal as integer) = 0
