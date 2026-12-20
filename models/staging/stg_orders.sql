select
    cast(order_id as integer) as order_id,
    cast(customer_id as integer) as customer_id,
    cast(order_amount as {{ dbt.type_float() }}) as order_amount,
    cast(discount_pct as integer) as discount_pct,
    status,
    cast(ordered_at as timestamp) as ordered_at
from {{ ref('raw_orders') }}
