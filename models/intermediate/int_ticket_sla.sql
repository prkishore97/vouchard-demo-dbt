select
    ticket_id,
    customer_id,
    priority,
    first_response_minutes,
    first_response_minutes <= 120 as met_sla,
    created_at
from {{ ref('stg_support_tickets') }}
where is_business_hours = true
