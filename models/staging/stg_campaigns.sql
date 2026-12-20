select
    cast(campaign_id as integer) as campaign_id,
    utm_source,
    channel,
    cast(spend_usd as {{ dbt.type_float() }}) as spend_usd,
    cast(window_days as integer) as window_days
from {{ ref('raw_campaigns') }}
