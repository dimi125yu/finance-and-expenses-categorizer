with tx as (
    select * from {{ ref('int_transactions_categorized') }}
    where transaction_type != 'INCOME'
),

budgets as (
    select * from {{ ref('monthly_budgets') }}
),

monthly_spend as (
    select
        date_trunc('month', transaction_date) as spend_month,
        final_category as category,
        sum(amount) as actual_spend,
        count(*) as transaction_count
    from tx
    group by 1, 2
)

select
    s.spend_month,
    s.category,
    s.transaction_count,
    round(s.actual_spend, 2) as actual_spend,
    b.monthly_budget,
    round(b.monthly_budget - s.actual_spend, 2) as variance_remaining,
    case
        when b.monthly_budget is null then 'NO_BUDGET'
        when s.actual_spend > b.monthly_budget then 'OVER_BUDGET'
        else 'ON_TRACK'
    end as budget_status
from monthly_spend s
left join budgets b
    on lower(s.category) = lower(b.category)
order by s.spend_month desc, s.actual_spend desc