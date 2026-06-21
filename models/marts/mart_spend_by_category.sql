-- Mart: total spend per country x category, the core "Spend Cube"
select
    country,
    category,
    sum(spend_eur) as total_spend_eur,
    count(*) as order_count
from {{ ref('stg_spend_orders') }}
group by country, category
order by total_spend_eur desc
