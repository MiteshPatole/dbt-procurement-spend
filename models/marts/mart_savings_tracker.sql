-- Mart: Savings Tracker KPIs per category - active projects, spend under management, realised savings
select
    category,
    count(*) as active_savings_projects,
    sum(spend_eur) as spend_under_management_eur,
    sum(spend_eur * savings_pct / 100) as realised_savings_eur,
    round(sum(spend_eur * savings_pct / 100) / sum(spend_eur) * 100, 2) as savings_rate_pct
from {{ ref('stg_spend_orders') }}
where in_savings_project = true
group by category
order by realised_savings_eur desc
