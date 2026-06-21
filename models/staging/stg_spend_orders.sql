-- Staging: clean and type-cast the raw seed
select
    order_id,
    country,
    category,
    supplier,
    cast(spend_eur as double) as spend_eur,
    cast(in_savings_project as boolean) as in_savings_project,
    cast(savings_pct as double) as savings_pct
from {{ ref('spend_orders') }}
