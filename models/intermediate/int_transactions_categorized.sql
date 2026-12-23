with transactions as (
    select * from {{ ref('stg_transactions') }}
),

mappings as (
    select * from {{ ref('merchant_mapping') }}
),

matched as (
    select
        t.*,
        m.clean_merchant,
        m.category as mapped_category,
        coalesce(m.category, t.raw_category, 'Uncategorized') as final_category,
        case when m.merchant_pattern is not null then true else false end as is_mapped
    from transactions t
    left join mappings m
        on upper(t.transaction_description) like '%' || upper(m.merchant_pattern) || '%'
)

select * from matched