select
    cast(ticket_id as integer) as ticket_id,
    cast(customer_id as integer) as customer_id,
    priority,
    cast(first_response_minutes as integer) as first_response_minutes,
    cast(is_business_hours as integer) = 1 as is_business_hours,
    cast(created_at as timestamp) as created_at
from {{ ref('raw_support_tickets') }}
