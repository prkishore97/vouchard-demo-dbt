select
    campaign_id,
    utm_source,
    channel,
    spend_usd,
    window_days
from {{ ref('stg_campaigns') }}
where window_days <= 30
