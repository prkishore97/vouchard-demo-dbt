select
    {{ v_date_trunc('month', 'started_at') }} as cohort_month,
    count(distinct customer_id) as cohort_customers,
    sum(case when status = 'active' then mrr_usd else 0 end) as retained_mrr_usd,
    sum(mrr_usd) as starting_mrr_usd
from {{ ref('int_subscription_revenue') }}
where {{ v_datediff('month', 'started_at', 'current_date') }} <= 12
group by 1
