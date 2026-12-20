select
    priority,
    count(*) as total_tickets,
    sum(case when met_sla then 1 else 0 end) as sla_met_tickets
from {{ ref('int_ticket_sla') }}
group by 1
